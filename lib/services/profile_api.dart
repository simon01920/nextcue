import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';
import 'auth_service.dart';
import 'tvdb_api.dart';

/// The editable parts of a profile (display name lives in the account).
@immutable
class ProfileInfo {
  const ProfileInfo({
    this.birthYear,
    this.gender,
    this.country,
    this.coverUrl,
    this.coverTitleId,
    this.avatarUrl,
    this.appeal,
    this.admin = false,
  });

  final int? birthYear;
  final String? gender; // female | male | nonbinary | other
  final String? country; // ISO 3166-1 alpha-2
  final String? coverUrl;
  final String? coverTitleId;

  /// Absolute URL of the profile picture (versioned, cacheable forever).
  final String? avatarUrl;

  /// The latest manual review of a refused picture: 'pending', 'approved',
  /// 'rejected' or null.
  final String? appeal;

  /// Reviews appealed pictures (the picture-review dashboard).
  final bool admin;

  factory ProfileInfo.fromJson(Map<String, dynamic> j) {
    final cover = j['cover'] as Map<String, dynamic>?;
    final avatar = j['avatar'] as String?;
    return ProfileInfo(
      birthYear: j['birthYear'] as int?,
      gender: j['gender'] as String?,
      country: j['country'] as String?,
      coverUrl: cover?['url'] as String?,
      coverTitleId: cover?['titleId'] as String?,
      avatarUrl: avatar == null
          ? null
          : avatar.startsWith('http')
              ? avatar
              : '${TvdbApi.server}$avatar',
      appeal: j['appeal'] as String?,
      admin: j['admin'] == true,
    );
  }

  Map<String, dynamic> toJson() => {
        if (birthYear != null) 'birthYear': birthYear,
        if (gender != null) 'gender': gender,
        if (country != null) 'country': country,
        if (coverUrl != null)
          'cover': {'url': coverUrl, 'titleId': coverTitleId},
        if (avatarUrl != null) 'avatar': avatarUrl,
        if (appeal != null) 'appeal': appeal,
        if (admin) 'admin': true,
      };
}

class ProfileException implements Exception {
  ProfileException(this.message, {this.appealToken});

  /// The server's refusals, in the app's language.
  factory ProfileException.from(int status, String path, Map<String, dynamic> body) {
    final picture = path == '/profile/avatar';
    return ProfileException(
        switch (status) {
          422 => switch (body['reason']) {
              'sexual' => l10n.refusedSexual,
              'gore' => l10n.refusedGore,
              'hate' => l10n.refusedHate,
              _ => l10n.refusedOther,
            },
          400 when picture => l10n.pictureUnreadable,
          413 when picture => l10n.pictureTooLarge,
          429 when picture => l10n.pictureTooMany,
          503 when picture => l10n.pictureCheckDown,
          410 => l10n.pictureGone,
          401 => l10n.authSessionExpired,
          403 => l10n.demoReadOnly,
          _ => l10n.errorWithCode(status),
        },
        appealToken: body['appealToken'] as String?);
  }
  final String message;

  /// Set when the picture check refused an upload: lets the user ask for a
  /// manual review of that picture (valid for an hour).
  final String? appealToken;
  @override
  String toString() => message;
}

/// Reads and edits the signed-in user's profile on the NextCue API.
/// Keeps the last copy on the device so the profile shows instantly.
class ProfileApi extends ChangeNotifier {
  ProfileApi(this.auth, {http.Client? client})
      : _client = client ?? http.Client() {
    auth.addListener(_onAuth);
    _onAuth();
  }

  final AuthController auth;
  final http.Client _client;
  String? _uid;
  ProfileInfo _info = const ProfileInfo();

  ProfileInfo get info => _info;

  /// Online (Firebase) accounts only: on-device accounts have no server.
  Future<bool> get online async => await auth.service.idToken() != null;

  String _key(String uid) => 'nextcue.profile.$uid';

  void _onAuth() {
    final uid = auth.account?.uid;
    if (uid == _uid) return;
    _uid = uid;
    _info = const ProfileInfo();
    notifyListeners();
    if (uid != null) _restore(uid);
  }

  Future<void> _restore(String uid) async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_key(uid));
    if (raw != null && uid == _uid) {
      _info = ProfileInfo.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      notifyListeners();
    }
    try {
      await refresh();
    } catch (_) {
      // Offline: the saved copy stands.
    }
  }

  Future<void> _set(String uid, Map<String, dynamic> json) async {
    if (uid != _uid) return;
    _info = ProfileInfo.fromJson(json);
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setString(_key(uid), jsonEncode(_info.toJson()));
  }

  Future<Map<String, dynamic>> _call(String method, String path,
      {Object? json, Uint8List? bytes, String? contentType}) async {
    final token = await auth.service.idToken();
    if (token == null) {
      throw ProfileException(l10n.profileNeedsOnline);
    }
    final req = http.Request(method, Uri.parse('${TvdbApi.server}$path'))
      ..headers['Authorization'] = 'Bearer $token';
    if (json != null) {
      req.headers['Content-Type'] = 'application/json';
      req.body = jsonEncode(json);
    } else if (bytes != null) {
      req.headers['Content-Type'] = contentType ?? 'application/octet-stream';
      req.bodyBytes = bytes;
    }
    final http.Response res;
    try {
      res = await http.Response.fromStream(
          await _client.send(req).timeout(const Duration(seconds: 60)));
    } catch (_) {
      throw ProfileException(l10n.nextCueUnreachable);
    }
    Map<String, dynamic> body;
    try {
      body = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {
      body = const {};
    }
    if (res.statusCode != 200) {
      throw ProfileException.from(res.statusCode, path, body);
    }
    return body;
  }

  Future<void> refresh() async {
    final uid = _uid;
    if (uid == null || !await online) return;
    await _set(uid, await _call('GET', '/profile'));
  }

  /// Saves [fields] (birthYear, gender, country, cover); null clears one.
  Future<void> update(Map<String, Object?> fields) async {
    final uid = _uid!;
    await _set(uid, await _call('PUT', '/profile', json: fields));
  }

  /// Uploads an already-compressed picture; the server reviews it first and
  /// refuses nudity, gore and the like with a message to show.
  Future<void> uploadAvatar(Uint8List bytes, String contentType) async {
    final uid = _uid!;
    await _set(uid, await _call(caps(l10n.post), '/profile/avatar',
        bytes: bytes, contentType: contentType));
  }

  /// Asks for a person to review a refused picture ([ProfileException.appealToken]).
  Future<void> appealAvatar(String token) async {
    final uid = _uid!;
    await _set(uid, await _call(caps(l10n.post), '/profile/avatar/appeal', json: {'token': token}));
  }

  /// Admins: the pictures waiting for review.
  Future<List<AppealItem>> pendingAppeals() async => _appeals(await _call('GET', '/admin/appeals'));

  /// Admins: approve (it becomes their profile picture) or reject; returns
  /// what's still waiting.
  Future<List<AppealItem>> decideAppeal(String id, {required bool approve}) async =>
      _appeals(await _call(caps(l10n.post), '/admin/appeals/$id', json: {'approve': approve}));

  List<AppealItem> _appeals(Map<String, dynamic> j) => [
        for (final a in j['appeals'] as List? ?? const [])
          AppealItem.fromJson(a as Map<String, dynamic>)
      ];

  Future<void> removeAvatar() async {
    final uid = _uid!;
    await _set(uid, await _call('DELETE', '/profile/avatar'));
  }

  /// Account deletion: removes the profile and picture from the server.
  Future<void> erase() async {
    if (!await online) return;
    await _call('DELETE', '/profile');
  }

  @override
  void dispose() {
    auth.removeListener(_onAuth);
    super.dispose();
  }
}

/// A refused profile picture waiting for a person's decision.
class AppealItem {
  AppealItem({
    required this.id,
    required this.email,
    required this.created,
    required this.reason,
    required this.scores,
    required this.image,
  });

  final String id;
  final String? email;
  final DateTime created;
  final String reason; // sexual | gore | self_harm | hate
  final Map<String, dynamic> scores;
  final Uint8List? image; // WebP

  factory AppealItem.fromJson(Map<String, dynamic> j) => AppealItem(
        id: j['id'] as String,
        email: j['email'] as String?,
        created: DateTime.fromMillisecondsSinceEpoch((j['created'] as num).toInt()),
        reason: j['reason'] as String? ?? '',
        scores: (j['scores'] as Map?)?.cast<String, dynamic>() ?? const {},
        image: j['image'] == null ? null : base64Decode(j['image'] as String),
      );
}
