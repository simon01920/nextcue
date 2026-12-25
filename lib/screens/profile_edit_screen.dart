import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../data/countries.dart';
import '../data/repository.dart';
import '../models/models.dart';
import '../services/auth_service.dart';
import '../services/avatar_codec.dart';
import '../services/demo_seed.dart' show demoEmail;
import '../services/profile_api.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/poster.dart';
import '../widgets/avatar_upload_dialog.dart';
import '../widgets/profile_avatar.dart';

Map<String, String> get _genders => {
  'female': l10n.female,
  'male': l10n.male,
  'nonbinary': l10n.nonBinary,
  'other': l10n.otherGender,
};

/// Edits the profile. Every change saves at once (no SAVE step), the
/// picture after the server has reviewed it.
class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});
  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  String? _busy; // what is being saved, shown over the screen

  ProfileApi get _profile => context.read<ProfileApi>();

  void _snack(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text), duration: const Duration(seconds: 3)));

  /// Runs [save] with a busy overlay; errors become a message.
  Future<void> _save(String busy, Future<void> Function() save,
      {String? done}) async {
    setState(() => _busy = busy);
    try {
      await save();
      if (done != null && mounted) _snack(done);
    } on ProfileException catch (e) {
      if (mounted) _error(e.message);
    } on AuthException catch (e) {
      if (mounted) _error(e.message);
    } catch (_) {
      if (mounted) _error(l10n.errorTryAgain);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  void _error(String message) => showDialog<void>(
        context: context,
        builder: (d) => AlertDialog(
          content: Text(message),
          actions: [
            TextButton(onPressed: () => Navigator.pop(d), child: Text(l10n.rateOk)),
          ],
        ),
      );

  Future<void> _pickAvatar() async {
    if (kIsWeb) {
      // Drop, paste or choose, with the progress and verdict in one place.
      final done = await showAvatarUploadDialog(context,
          upload: _sendAvatar, appeal: _profile.appealAvatar);
      if (done && mounted) _snack(l10n.pictureUpdated);
      return;
    }
    final XFile? file;
    try {
      file = await ImagePicker()
          .pickImage(source: ImageSource.gallery, requestFullMetadata: false);
    } catch (e) {
      _error(l10n.photosFailed);
      return;
    }
    if (file == null || !mounted) return;
    final bytes = await file.readAsBytes();
    ProfileException? refused;
    await _save(l10n.checkingPicture, () async {
      try {
        await _sendAvatar(bytes);
      } on ProfileException catch (e) {
        if (e.appealToken == null) rethrow;
        refused = e;
      }
    });
    if (!mounted) return;
    final r = refused;
    if (r == null) {
      _snack(l10n.pictureUpdated);
    } else {
      await _refused(r);
    }
  }

  /// A refused picture: why, the notice, and the option of a manual review.
  Future<void> _refused(ProfileException e) async {
    final appeal = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(l10n.pictureRefused),
        content: Text('${e.message}\n\n${l10n.pictureRefusedNotice}'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d, false), child: Text(l10n.rateOk)),
          TextButton(
              onPressed: () => Navigator.pop(d, true),
              child: Text(caps(l10n.askForReview))),
        ],
      ),
    );
    if (appeal == true && mounted) {
      await _save(l10n.sendingForReview, () => _profile.appealAvatar(e.appealToken!),
          done: l10n.sentForReview);
    }
  }

  /// Compresses [bytes] and uploads them; the server reviews the picture.
  Future<void> _sendAvatar(Uint8List bytes) async {
    final EncodedAvatar enc;
    try {
      enc = await encodeAvatar(bytes);
    } catch (_) {
      throw ProfileException(l10n.pictureUnreadable);
    }
    await _profile.uploadAvatar(enc.bytes, enc.contentType);
  }

  Future<void> _editName(String current) async {
    final c = TextEditingController(text: current);
    final name = await showDialog<String>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(l10n.displayName),
        content: TextField(
          controller: c,
          autofocus: true,
          maxLength: 40,
          textCapitalization: TextCapitalization.words,
          onSubmitted: (v) => Navigator.pop(d, v),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d), child: Text(caps(l10n.cancel))),
          TextButton(onPressed: () => Navigator.pop(d, c.text), child: Text(caps(l10n.save))),
        ],
      ),
    );
    if (name == null || name.trim() == current || !mounted) return;
    final auth = context.read<AuthController>();
    await _save(l10n.saving, () => auth.updateDisplayName(name));
  }

  Future<void> _editBirthYear(int? current) async {
    final now = DateTime.now();
    final year = await showDialog<int>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(l10n.birthYear),
        content: SizedBox(
          width: 300,
          height: 320,
          child: YearPicker(
            firstDate: DateTime(1900),
            lastDate: DateTime(now.year - 13),
            selectedDate: DateTime(current ?? 2000),
            onChanged: (d2) => Navigator.pop(d, d2.year),
          ),
        ),
      ),
    );
    if (year == null || year == current) return;
    await _save(l10n.saving, () => _profile.update({'birthYear': year}));
  }

  Future<void> _editGender(String? current) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.surfaceElevated,
      builder: (c) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (final e in [..._genders.entries, MapEntry('', l10n.preferNotToSay)])
            ListTile(
              title: Text(e.value, style: AppTextStyles.body),
              trailing: (current ?? '') == e.key
                  ? Icon(Icons.check, color: AppColors.accent)
                  : null,
              onTap: () => Navigator.pop(c, e.key),
            ),
        ]),
      ),
    );
    if (picked == null || picked == (current ?? '')) return;
    await _save(l10n.saving,
        () => _profile.update({'gender': picked.isEmpty ? null : picked}));
  }

  Future<void> _editCountry(String? current) async {
    final code = await Navigator.of(context).push<String>(
        MaterialPageRoute(builder: (_) => _CountryPicker(current: current)));
    if (code == null || code == current) return;
    await _save(l10n.saving, () => _profile.update({'country': code}));
  }

  Future<void> _editCover() async {
    final pick = await Navigator.of(context).push<(String, String)>(
        MaterialPageRoute(builder: (_) => const _CoverTitlePicker()));
    if (pick == null) return;
    await _save(
        l10n.saving,
        () => _profile.update({
              'cover': {'titleId': pick.$1, 'url': pick.$2}
            }),
        done: l10n.coverUpdated);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final info = context.watch<ProfileApi>().info;
    final account = auth.account;
    final name = account?.displayName ?? '';
    final demo = account?.email == demoEmail;

    Widget clear(VoidCallback onTap) => IconButton(
        tooltip: l10n.remove,
        icon: Icon(Icons.cancel, color: AppColors.textMuted),
        onPressed: demo ? null : onTap);

    Widget row(String label, String? value,
            {VoidCallback? onTap, Widget? leading, Widget? trailing, String? hint}) =>
        ListTile(
          enabled: !demo,
          leading: leading,
          contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          title: Text(label, style: AppTextStyles.body),
          subtitle: Text(value ?? hint ?? l10n.notSet,
              style: value == null
                  ? AppTextStyles.subtitle
                  : AppTextStyles.linkText),
          trailing: trailing ?? Icon(Icons.chevron_right, color: AppColors.textMuted),
          onTap: onTap,
        );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            tooltip: l10n.close,
            icon: const Icon(Icons.close),
            onPressed: () => context.pop()),
        title: Text(l10n.editProfile),
      ),
      body: Stack(children: [
        ListView(children: [
          // Live preview of the header.
          SizedBox(
            height: 170,
            child: Stack(fit: StackFit.expand, children: [
              Poster(imageAsset: info.coverUrl, radius: 0),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black87],
                  ),
                ),
              ),
              Positioned(
                left: AppSpacing.md,
                bottom: AppSpacing.md,
                child: Semantics(
                  button: true,
                  label: l10n.changePicture,
                  child: GestureDetector(
                    onTap: demo ? null : _pickAvatar,
                    child: Stack(clipBehavior: Clip.none, children: [
                      ProfileAvatar(url: info.avatarUrl, name: name, radius: 40),
                      Positioned(
                        right: -2,
                        bottom: -2,
                        child: CircleAvatar(
                          radius: 14,
                          backgroundColor: AppColors.surfaceElevated,
                          child: Icon(Icons.photo_camera,
                              size: 16, color: AppColors.textPrimary),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
            ]),
          ),
          if (demo)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Text('${l10n.demoReadOnly} ${l10n.demoReadOnlyHint}',
                  style: AppTextStyles.subtitle),
            ),
          row(l10n.profilePhoto,
              info.avatarUrl == null ? null : l10n.yourPhoto,
              hint: kIsWeb
                  ? l10n.photoHintWeb
                  : l10n.photoHintPhone,
              onTap: _pickAvatar,
              trailing: info.avatarUrl == null
                  ? null
                  : clear(() => _save(l10n.removing, _profile.removeAvatar))),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.md, 0, AppSpacing.md, AppSpacing.sm),
            child: Text(
                switch (info.appeal) {
                  'pending' => l10n.reviewPending,
                  'rejected' => l10n.reviewRejected,
                  _ => '${l10n.pictureRules} ${l10n.pictureChecked}',
                },
                style: AppTextStyles.subtitle.copyWith(
                    fontSize: 12,
                    color: info.appeal == 'pending' ? AppColors.textPrimary : null)),
          ),
          if (info.admin)
            row('Picture reviews', null,
                hint: 'Appealed profile pictures waiting for you',
                leading: const Icon(Icons.fact_check_outlined),
                onTap: () => context.push('/admin/reviews')),
          const Divider(),
          row(l10n.coverPhoto,
              info.coverUrl == null ? null : l10n.coverSet,
              hint: l10n.coverHint,
              onTap: _editCover,
              trailing: info.coverUrl == null
                  ? null
                  : clear(() => _save(l10n.removing,
                      () => _profile.update({'cover': null})))),
          const Divider(),
          row(l10n.displayName, name, onTap: () => _editName(name)),
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Text(l10n.personalInfo,
                style: AppTextStyles.sectionHeader.copyWith(fontSize: 18)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.md, AppSpacing.xs, AppSpacing.md, 0),
            child: Text(l10n.onlyYouSee,
                style: AppTextStyles.subtitle.copyWith(fontSize: 12)),
          ),
          row(l10n.birthYear, info.birthYear?.toString(),
              onTap: () => _editBirthYear(info.birthYear),
              trailing: info.birthYear == null
                  ? null
                  : clear(() => _save(
                      l10n.saving, () => _profile.update({'birthYear': null})))),
          row(l10n.gender, _genders[info.gender],
              onTap: () => _editGender(info.gender)),
          row(
              l10n.country,
              info.country == null
                  ? null
                  : '${flagOf(info.country!)}  ${countries[info.country] ?? info.country}',
              onTap: () => _editCountry(info.country),
              trailing: info.country == null
                  ? null
                  : clear(() => _save(
                      l10n.saving, () => _profile.update({'country': null})))),
          const SizedBox(height: AppSpacing.xl),
        ]),
        if (_busy != null)
          Positioned.fill(
            child: ColoredBox(
              color: Colors.black54,
              child: Center(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: AppSpacing.md),
                  Text(_busy!, style: AppTextStyles.body),
                ]),
              ),
            ),
          ),
      ]),
    );
  }
}

class _CountryPicker extends StatefulWidget {
  const _CountryPicker({this.current});
  final String? current;
  @override
  State<_CountryPicker> createState() => _CountryPickerState();
}

class _CountryPickerState extends State<_CountryPicker> {
  String _q = '';
  @override
  Widget build(BuildContext context) {
    final list = countries.entries
        .where((e) => e.value.toLowerCase().contains(_q.toLowerCase()))
        .toList()
      ..sort((a, b) => a.value.compareTo(b.value));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.country)),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: TextField(
            autofocus: true,
            decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search), hintText: l10n.searchCountries),
            onChanged: (v) => setState(() => _q = v),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: list.length,
            itemBuilder: (c, i) => ListTile(
              leading: Text(flagOf(list[i].key), style: const TextStyle(fontSize: 22)),
              title: Text(list[i].value, style: AppTextStyles.body),
              trailing: list[i].key == widget.current
                  ? Icon(Icons.check, color: AppColors.accent)
                  : null,
              onTap: () => Navigator.pop(context, list[i].key),
            ),
          ),
        ),
      ]),
    );
  }
}

/// Cover step 1: the user's shows and movies. Pops (titleId, url).
class _CoverTitlePicker extends StatelessWidget {
  const _CoverTitlePicker();
  @override
  Widget build(BuildContext context) {
    final repo = context.read<ContentRepository>();
    // TVDB titles only: covers must be TVDB artwork.
    final ids = context
        .read<AppState>()
        .trackedIds
        .where((i) => RegExp(r'^(series|movie)-\d+$').hasMatch(i))
        .toList();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.chooseTitle)),
      body: ids.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Text(l10n.coverNeedsTitles,
                    textAlign: TextAlign.center, style: AppTextStyles.subtitle),
              ),
            )
          : ListView.builder(
              itemCount: ids.length,
              itemBuilder: (c, i) => FutureBuilder<MediaTitle>(
                future: repo.titleById(ids[i]),
                builder: (c, snap) {
                  final t = snap.data;
                  return ListTile(
                    leading: Poster(
                        width: 40, height: 60, imageAsset: t?.poster, label: t?.name),
                    title: Text(t?.name ?? '', style: AppTextStyles.body),
                    subtitle: Text(
                        t == null
                            ? ''
                            : t.kind == MediaKind.movie
                                ? l10n.movie
                                : l10n.show,
                        style: AppTextStyles.subtitle),
                    trailing: Icon(Icons.chevron_right, color: AppColors.textMuted),
                    onTap: t == null
                        ? null
                        : () async {
                            final url = await Navigator.of(context).push<String>(
                                MaterialPageRoute(
                                    builder: (_) => _CoverArtPicker(title: t)));
                            if (url != null && context.mounted) {
                              Navigator.pop(context, (t.id, url));
                            }
                          },
                  );
                },
              ),
            ),
    );
  }
}

/// Cover step 2: every background TVDB has for [title]. Pops the URL.
class _CoverArtPicker extends StatelessWidget {
  const _CoverArtPicker({required this.title});
  final MediaTitle title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title.name)),
      body: FutureBuilder<List<String>>(
        future: context
            .read<ContentRepository>()
            .artworkUrls(title.id, posters: false),
        builder: (c, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final urls = (snap.data ?? const <String>[])
              .where((u) => u.startsWith('https://artworks.thetvdb.com/'))
              .toList();
          if (urls.isEmpty) {
            return Center(
                child: Text(l10n.noTvdbArtwork,
                    style: AppTextStyles.subtitle));
          }
          return GridView.builder(
            padding: const EdgeInsets.all(AppSpacing.md),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 360,
              childAspectRatio: 16 / 9,
              crossAxisSpacing: AppSpacing.sm,
              mainAxisSpacing: AppSpacing.sm,
            ),
            itemCount: urls.length,
            itemBuilder: (c, i) => Semantics(
              button: true,
              label: l10n.artworkN(i + 1),
              child: GestureDetector(
                onTap: () => Navigator.pop(context, urls[i]),
                child: Poster(imageAsset: urls[i], radius: AppRadius.md),
              ),
            ),
          );
        },
      ),
    );
  }
}
