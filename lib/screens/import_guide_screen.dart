import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/trakt_auth.dart';
import '../services/trakt_sync.dart';
import '../theme/tokens.dart';
import '../widgets/common.dart';
import '../widgets/trakt_widgets.dart';

/// "Import from other apps": a step-by-step guide. Importing is Trakt's job
/// (it reads exports from TV Time, Letterboxd, IMDb and others); NextCue then
/// merges Trakt both ways, so no importer code lives in the app.
class ImportGuideScreen extends StatelessWidget {
  const ImportGuideScreen({super.key});

  // shortcut: Trakt's importers live under Settings > Data; the page is behind
  // Cloudflare, so this address couldn't be checked automatically.
  static final traktImportUrl = Uri.parse('https://trakt.tv/settings/data');

  @override
  Widget build(BuildContext context) {
    final trakt = context.watch<TraktAuth>();
    return Scaffold(
      appBar: AppBar(title: const Text('Import from other apps')),
      body: ContentColumn(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.xxl),
          children: [
            _Hero(),
            const SizedBox(height: AppSpacing.xl),
            const _Step(
              n: 1,
              title: 'Export your data from your old app',
              body: 'Most trackers let you download your history as a file. '
                  'Pick your app below to see where to find it.',
              art: _ExportArt(),
              extra: _AppTips(),
            ),
            _Step(
              n: 2,
              title: 'Import the file on Trakt',
              body: 'Sign in at trakt.tv, open Settings, then Data, and '
                  'choose your old app under Import. Trakt matches the shows '
                  'and movies for you.',
              art: const _TraktImportArt(),
              extra: Padding(
                padding: const EdgeInsets.only(top: AppSpacing.md),
                child: _OutlineAction(
                  icon: Icons.open_in_new,
                  label: 'Open Trakt import',
                  onTap: () => launchUrl(traktImportUrl,
                      mode: LaunchMode.externalApplication),
                ),
              ),
            ),
            _Step(
              n: 3,
              title: trakt.connected
                  ? 'Sync NextCue'
                  : 'Connect Trakt in NextCue',
              body: trakt.connected
                  ? 'Come back and tap Sync now. NextCue merges your Trakt '
                      'history, ratings and watchlist with what you already '
                      'track here. Nothing is deleted.'
                  : 'Connect Trakt in Settings. The first connect merges your '
                      'Trakt history, ratings and watchlist with what you '
                      'already track here. Nothing is deleted.',
              art: const _SyncArt(),
              last: true,
            ),
            const SizedBox(height: AppSpacing.md),
            const _Note(
                'Big imports can take Trakt a while to process. If something '
                'is missing, sync again a bit later.'),
            const SizedBox(height: AppSpacing.xl),
            if (trakt.connected)
              _PrimaryAction(
                label: 'Sync now',
                onTap: () {
                  context.read<TraktSync>().pull(force: true);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('Syncing with Trakt…')));
                },
              )
            else
              _PrimaryAction(
                label: 'Go to Connect Trakt',
                onTap: () => context.pop(),
              ),
          ],
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg + 4),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.accent.withValues(alpha: 0.35),
            traktRed.withValues(alpha: 0.25),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const _AppDot('TV Time', Color(0xFFFFD100), Colors.black),
            const _Arrow(),
            const TraktLogo(size: 34),
            const _Arrow(),
            _AppDot('NextCue', AppColors.accent, AppColors.accentInk),
          ]),
          const SizedBox(height: AppSpacing.lg),
          Text('Bring your watch history with you',
              style: AppTextStyles.screenTitle),
          const SizedBox(height: AppSpacing.sm),
          Text(
              'Three steps, about five minutes. Trakt does the importing, '
              'NextCue picks it up from Trakt.',
              style: AppTextStyles.body
                  .copyWith(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _AppDot extends StatelessWidget {
  const _AppDot(this.label, this.color, this.ink);
  final String label;
  final Color color;
  final Color ink;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: color, borderRadius: BorderRadius.circular(9)),
      child: Text(label.substring(0, 1),
          style: AppTextStyles.rowTitle.copyWith(color: ink)),
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow();
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        child: Icon(Icons.arrow_forward, size: 18, color: AppColors.textPrimary),
      );
}

/// One numbered step with an illustration, joined to the next by a line.
class _Step extends StatelessWidget {
  const _Step({
    required this.n,
    required this.title,
    required this.body,
    required this.art,
    this.extra,
    this.last = false,
  });
  final int n;
  final String title;
  final String body;
  final Widget art;
  final Widget? extra;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: AppColors.accent, shape: BoxShape.circle),
              child: Text('$n',
                  style:
                      AppTextStyles.rowTitle.copyWith(color: AppColors.accentInk)),
            ),
            if (!last)
              Expanded(
                child: Container(
                  width: 2,
                  margin: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  color: AppColors.borderSubtle,
                ),
              ),
          ]),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(title, style: AppTextStyles.rowTitle),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(body,
                      style: AppTextStyles.body
                          .copyWith(color: AppColors.textSecondary)),
                  const SizedBox(height: AppSpacing.md),
                  art,
                  if (extra != null) extra!,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A small "screen" frame the illustrations draw into.
class _Frame extends StatelessWidget {
  const _Frame({required this.child, this.chrome});
  final Widget child;

  /// Browser-style top bar text (for the trakt.tv illustration).
  final String? chrome;
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (chrome != null)
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md, vertical: 6),
              color: AppColors.surfaceElevated,
              child: Row(children: [
                for (final c in const [
                  Color(0xFFFF5F57),
                  Color(0xFFFEBC2E),
                  Color(0xFF28C840)
                ])
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(right: 4),
                    decoration:
                        BoxDecoration(color: c, shape: BoxShape.circle),
                  ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm, vertical: 2),
                    decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadius.pill)),
                    child: Text(chrome!,
                        style: AppTextStyles.microCaps
                            .copyWith(letterSpacing: 0)),
                  ),
                ),
              ]),
            ),
          Padding(
              padding: const EdgeInsets.all(AppSpacing.md), child: child),
        ],
      ),
    );
  }
}

class _ExportArt extends StatelessWidget {
  const _ExportArt();
  @override
  Widget build(BuildContext context) {
    Widget row(IconData i, String t, {bool hot = false}) => Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm, vertical: 8),
          decoration: BoxDecoration(
            color: hot
                ? AppColors.accent.withValues(alpha: 0.2)
                : AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: hot ? Border.all(color: AppColors.accentAlt) : null,
          ),
          child: Row(children: [
            Icon(i, size: 16, color: AppColors.textSecondary),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Text(t, style: AppTextStyles.subtitle)),
            if (hot)
              Icon(Icons.touch_app, size: 18, color: AppColors.accentAlt),
          ]),
        );
    return _Frame(
      child: Column(children: [
        row(Icons.person_outline, 'Account'),
        row(Icons.lock_outline, 'Privacy'),
        row(Icons.download, 'Export my data', hot: true),
        Row(children: [
          const Icon(Icons.insert_drive_file_outlined,
              size: 16, color: AppColors.success),
          const SizedBox(width: AppSpacing.xs),
          Text('history.csv saved', style: AppTextStyles.subtitle),
        ]),
      ]),
    );
  }
}

class _TraktImportArt extends StatelessWidget {
  const _TraktImportArt();
  @override
  Widget build(BuildContext context) {
    Widget side(String t, {bool hot = false}) => Container(
          margin: const EdgeInsets.only(bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(
            color: hot ? traktRed.withValues(alpha: 0.25) : null,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Text(t,
              style: AppTextStyles.subtitle.copyWith(
                  color: hot ? AppColors.textPrimary : AppColors.textMuted,
                  fontWeight: hot ? FontWeight.w700 : null)),
        );
    Widget chip(String t) => Container(
          margin: const EdgeInsets.only(right: 6, bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderSubtle),
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Text(t, style: AppTextStyles.microCaps),
        );
    return _Frame(
      chrome: 'trakt.tv/settings/data',
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 92,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                side('Profile'),
                side('Apps'),
                side('Data', hot: true),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const TraktLogo(size: 16),
                  const SizedBox(width: 6),
                  Text('Import', style: AppTextStyles.rowTitle),
                ]),
                const SizedBox(height: AppSpacing.sm),
                Wrap(children: [
                  chip('TV TIME'),
                  chip('LETTERBOXD'),
                  chip('IMDB'),
                  chip('NETFLIX'),
                  chip('CSV'),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SyncArt extends StatelessWidget {
  const _SyncArt();
  @override
  Widget build(BuildContext context) {
    return _Frame(
      child: Row(children: [
        const TraktLogo(size: 28),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Trakt', style: AppTextStyles.rowTitle),
              Text('Connected', style: AppTextStyles.subtitle),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md, vertical: 6),
          decoration: BoxDecoration(
              color: traktRed,
              borderRadius: BorderRadius.circular(AppRadius.pill)),
          child: Row(children: [
            const Icon(Icons.sync, size: 14, color: Colors.white),
            const SizedBox(width: 4),
            Text('SYNC NOW',
                style: AppTextStyles.microCaps.copyWith(color: Colors.white)),
          ]),
        ),
      ]),
    );
  }
}

/// Where each common app hides its export (wording kept general: apps move
/// these menus around).
class _AppTips extends StatelessWidget {
  const _AppTips();
  static const _tips = [
    ('TV Time',
        'Request a copy of your data from TV Time (Settings or their support '
            'page, "download my data"). They email you a file.'),
    ('Letterboxd', 'Settings, then Import & Export, then Export your data.'),
    ('IMDb', 'Your Ratings or Watchlist, then the menu, then Export.'),
    ('Netflix',
        'Account, Profile, Viewing activity, then Download all (at the '
            'bottom of the page).'),
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Column(
        children: [
          for (final (app, how) in _tips)
            Theme(
              data:
                  Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding:
                    const EdgeInsets.only(bottom: AppSpacing.sm),
                expandedAlignment: Alignment.centerLeft,
                title: Text(app, style: AppTextStyles.body),
                children: [Text(how, style: AppTextStyles.subtitle)],
              ),
            ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note(this.text);
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(children: [
        Icon(Icons.info_outline, size: 18, color: AppColors.textSecondary),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(text, style: AppTextStyles.subtitle)),
      ]),
    );
  }
}

class _OutlineAction extends StatelessWidget {
  const _OutlineAction(
      {required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16, color: AppColors.textPrimary),
      label: Text(label.toUpperCase(),
          style: AppTextStyles.buttonPillCaps
              .copyWith(color: AppColors.textPrimary)),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: traktRed.withValues(alpha: 0.7)),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      ),
    );
  }
}

class _PrimaryAction extends StatelessWidget {
  const _PrimaryAction({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) =>
      BrandButton(label: label.toUpperCase(), onTap: onTap);
}
