import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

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

const _genders = {
  'female': 'Female',
  'male': 'Male',
  'nonbinary': 'Non-binary',
  'other': 'Other',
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
      if (mounted) _error('Something went wrong. Try again.');
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  void _error(String message) => showDialog<void>(
        context: context,
        builder: (d) => AlertDialog(
          content: Text(message),
          actions: [
            TextButton(onPressed: () => Navigator.pop(d), child: const Text('OK')),
          ],
        ),
      );

  Future<void> _pickAvatar() async {
    if (kIsWeb) {
      // Drop, paste or choose, with the progress and verdict in one place.
      final done = await showAvatarUploadDialog(context,
          upload: _sendAvatar, appeal: _profile.appealAvatar);
      if (done && mounted) _snack('Profile picture updated');
      return;
    }
    final XFile? file;
    try {
      file = await ImagePicker()
          .pickImage(source: ImageSource.gallery, requestFullMetadata: false);
    } catch (e) {
      _error('Could not open your photos.');
      return;
    }
    if (file == null || !mounted) return;
    final bytes = await file.readAsBytes();
    ProfileException? refused;
    await _save('Checking your picture…', () async {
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
      _snack('Profile picture updated');
    } else {
      await _refused(r);
    }
  }

  /// A refused picture: why, the notice, and the option of a manual review.
  Future<void> _refused(ProfileException e) async {
    final appeal = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Picture not accepted'),
        content: Text('${e.message}\n\n$avatarRefusedNotice'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('OK')),
          TextButton(
              onPressed: () => Navigator.pop(d, true),
              child: const Text('ASK FOR A MANUAL REVIEW')),
        ],
      ),
    );
    if (appeal == true && mounted) {
      await _save('Sending for review…', () => _profile.appealAvatar(e.appealToken!),
          done: 'Sent for review');
    }
  }

  /// Compresses [bytes] and uploads them; the server reviews the picture.
  Future<void> _sendAvatar(Uint8List bytes) async {
    final EncodedAvatar enc;
    try {
      enc = await encodeAvatar(bytes);
    } catch (_) {
      throw ProfileException('That file isn’t a picture we can read.');
    }
    await _profile.uploadAvatar(enc.bytes, enc.contentType);
  }

  Future<void> _editName(String current) async {
    final c = TextEditingController(text: current);
    final name = await showDialog<String>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Display name'),
        content: TextField(
          controller: c,
          autofocus: true,
          maxLength: 40,
          textCapitalization: TextCapitalization.words,
          onSubmitted: (v) => Navigator.pop(d, v),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d), child: const Text('CANCEL')),
          TextButton(onPressed: () => Navigator.pop(d, c.text), child: const Text('SAVE')),
        ],
      ),
    );
    if (name == null || name.trim() == current || !mounted) return;
    final auth = context.read<AuthController>();
    await _save('Saving…', () => auth.updateDisplayName(name));
  }

  Future<void> _editBirthYear(int? current) async {
    final now = DateTime.now();
    final year = await showDialog<int>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Birth year'),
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
    await _save('Saving…', () => _profile.update({'birthYear': year}));
  }

  Future<void> _editGender(String? current) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.surfaceElevated,
      builder: (c) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (final e in [..._genders.entries, const MapEntry('', 'Prefer not to say')])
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
    await _save('Saving…',
        () => _profile.update({'gender': picked.isEmpty ? null : picked}));
  }

  Future<void> _editCountry(String? current) async {
    final code = await Navigator.of(context).push<String>(
        MaterialPageRoute(builder: (_) => _CountryPicker(current: current)));
    if (code == null || code == current) return;
    await _save('Saving…', () => _profile.update({'country': code}));
  }

  Future<void> _editCover() async {
    final pick = await Navigator.of(context).push<(String, String)>(
        MaterialPageRoute(builder: (_) => const _CoverTitlePicker()));
    if (pick == null) return;
    await _save(
        'Saving…',
        () => _profile.update({
              'cover': {'titleId': pick.$1, 'url': pick.$2}
            }),
        done: 'Cover updated');
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final info = context.watch<ProfileApi>().info;
    final account = auth.account;
    final name = account?.displayName ?? '';
    final demo = account?.email == demoEmail;

    Widget clear(VoidCallback onTap) => IconButton(
        tooltip: 'Remove',
        icon: Icon(Icons.cancel, color: AppColors.textMuted),
        onPressed: demo ? null : onTap);

    Widget row(String label, String? value,
            {VoidCallback? onTap, Widget? leading, Widget? trailing, String? hint}) =>
        ListTile(
          enabled: !demo,
          leading: leading,
          contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          title: Text(label, style: AppTextStyles.body),
          subtitle: Text(value ?? hint ?? 'Not set',
              style: value == null
                  ? AppTextStyles.subtitle
                  : AppTextStyles.linkText),
          trailing: trailing ?? Icon(Icons.chevron_right, color: AppColors.textMuted),
          onTap: onTap,
        );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            tooltip: 'Close',
            icon: const Icon(Icons.close),
            onPressed: () => context.pop()),
        title: const Text('Edit profile'),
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
                  label: 'Change profile picture',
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
              child: Text('The demo profile can’t be edited. Create a free '
                  'account to set your own picture and cover.',
                  style: AppTextStyles.subtitle),
            ),
          row('Profile photo',
              info.avatarUrl == null ? null : 'Your photo',
              hint: kIsWeb
                  ? 'Choose a file, drag one in or paste it (Ctrl+V)'
                  : 'Choose from your photos',
              onTap: _pickAvatar,
              trailing: info.avatarUrl == null
                  ? null
                  : clear(() => _save('Removing…', _profile.removeAvatar))),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.md, 0, AppSpacing.md, AppSpacing.sm),
            child: Text(
                switch (info.appeal) {
                  'pending' => 'Your last picture is waiting for a manual review.',
                  'rejected' => 'Your appealed picture was reviewed and not approved.',
                  _ => 'Pictures are checked automatically before they appear. '
                      'Nudity, gore and extremist symbols aren’t allowed.',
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
          row('Cover photo',
              info.coverUrl == null ? null : 'Artwork from one of your titles',
              hint: 'Pick artwork from your shows and movies',
              onTap: _editCover,
              trailing: info.coverUrl == null
                  ? null
                  : clear(() => _save('Removing…',
                      () => _profile.update({'cover': null})))),
          const Divider(),
          row('Display name', name, onTap: () => _editName(name)),
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Text('Personal information',
                style: AppTextStyles.sectionHeader.copyWith(fontSize: 18)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.md, AppSpacing.xs, AppSpacing.md, 0),
            child: Text('Only you see these.',
                style: AppTextStyles.subtitle.copyWith(fontSize: 12)),
          ),
          row('Birth year', info.birthYear?.toString(),
              onTap: () => _editBirthYear(info.birthYear),
              trailing: info.birthYear == null
                  ? null
                  : clear(() => _save(
                      'Saving…', () => _profile.update({'birthYear': null})))),
          row('Gender', _genders[info.gender],
              onTap: () => _editGender(info.gender)),
          row(
              'Country',
              info.country == null
                  ? null
                  : '${flagOf(info.country!)}  ${countries[info.country] ?? info.country}',
              onTap: () => _editCountry(info.country),
              trailing: info.country == null
                  ? null
                  : clear(() => _save(
                      'Saving…', () => _profile.update({'country': null})))),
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
      appBar: AppBar(title: const Text('Country')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: TextField(
            autofocus: true,
            decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search), hintText: 'Search countries'),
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
      appBar: AppBar(title: const Text('Choose a title')),
      body: ids.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Text('Add shows or movies first: covers come from '
                    'their artwork.',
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
                                ? 'Movie'
                                : 'Show',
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
                child: Text('TVDB has no artwork for this title yet.',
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
              label: 'Artwork ${i + 1}',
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
