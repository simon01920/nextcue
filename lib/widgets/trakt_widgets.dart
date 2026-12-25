import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/trakt_sync.dart';
import '../theme/tokens.dart';

/// Trakt's brand red (their mark is drawn in it).
const Color traktRed = Color(0xFFED1C24);

/// Trakt's logo mark (assets/brand/trakt.svg, from Simple Icons, CC0).
class TraktLogo extends StatelessWidget {
  const TraktLogo({super.key, this.size = 28});
  final double size;
  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/brand/trakt.svg',
    width: size,
    height: size,
    semanticsLabel: 'Trakt',
  );
}

/// Small "BETA" pill for features still being shaped.
class BetaBadge extends StatelessWidget {
  const BetaBadge({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.accentAlt.withValues(alpha: 0.6)),
      ),
      child: Text(
        'BETA',
        style: AppTextStyles.microCaps.copyWith(
          color: AppColors.accentAlt,
          fontWeight: FontWeight.w800,
          letterSpacing: 1,
        ),
      ),
    );
  }
}

/// The surface Trakt cards share: dark, with a Trakt-red glow and edge so
/// the integration is recognisable at a glance.
class _TraktSurface extends StatelessWidget {
  const _TraktSurface({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg + 4),
        border: Border.all(color: traktRed.withValues(alpha: 0.55)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [traktRed.withValues(alpha: 0.16), AppColors.surface],
        ),
      ),
      // Its own semantics node, so screen readers read the card's text.
      child: Semantics(container: true, child: child),
    );
  }
}

/// Settings card shown while Trakt is not connected.
class TraktConnectCard extends StatelessWidget {
  const TraktConnectCard({
    super.key,
    required this.onConnect,
    this.blockedReason,
  });
  final VoidCallback onConnect;

  /// Set when connecting isn't allowed (the demo account).
  final String? blockedReason;

  @override
  Widget build(BuildContext context) {
    Widget perk(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(text, style: AppTextStyles.subtitle)),
        ],
      ),
    );
    return _TraktSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const TraktLogo(size: 40),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Trakt', style: AppTextStyles.sectionHeader),
                    Text('Not connected', style: AppTextStyles.subtitle),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          perk(Icons.sync, 'Two-way sync of history, ratings and watchlist'),
          perk(Icons.devices, 'Connect once, works on all your devices'),
          perk(Icons.forum_outlined, 'Read and write comments on every title'),
          perk(Icons.auto_awesome, 'Better recommendations from your taste'),
          const SizedBox(height: AppSpacing.md),
          if (blockedReason != null)
            Text(
              blockedReason!,
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.textMuted,
              ),
            )
          else
            _TraktButton(
              label: 'Connect with Trakt',
              icon: null,
              onTap: onConnect,
            ),
        ],
      ),
    );
  }
}

/// Settings card shown once Trakt is connected: status, a big Sync button,
/// auto-sync and what to sync.
class TraktConnectedCard extends StatelessWidget {
  const TraktConnectedCard({
    super.key,
    required this.username,
    required this.sync,
    required this.categoryLabels,
    required this.onDisconnect,
  });
  final String? username;
  final TraktSync sync;
  final Map<TraktCategory, (String, String)> categoryLabels;
  final VoidCallback onDisconnect;

  static String ago(DateTime t) {
    final d = DateTime.now().difference(t);
    if (d.inSeconds < 60) return 'just now';
    if (d.inMinutes < 60) return '${d.inMinutes} min ago';
    if (d.inHours < 24) return '${d.inHours} h ago';
    return '${d.inDays} d ago';
  }

  @override
  Widget build(BuildContext context) {
    final last = sync.lastSync;
    final status =
        sync.busy
            ? 'Syncing now…'
            : last == null
            ? 'Not synced yet'
            : 'Synced ${ago(last)}';
    return _TraktSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const TraktLogo(size: 40),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Trakt', style: AppTextStyles.sectionHeader),
                    Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          size: 14,
                          color: AppColors.success,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            'Connected as ${username ?? 'your Trakt account'}',
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.subtitle,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _TraktButton(
            label: sync.busy ? 'Syncing…' : 'Sync now',
            icon: Icons.sync,
            spinning: sync.busy,
            onTap:
                sync.busy
                    ? null
                    : () {
                      HapticFeedback.lightImpact();
                      sync.pull(force: true);
                    },
          ),
          const SizedBox(height: AppSpacing.sm),
          Center(
            child: Text(
              sync.pending > 0
                  ? '$status · ${sync.pending} change${sync.pending == 1 ? '' : 's'} waiting to send'
                  : status,
              style: AppTextStyles.subtitle,
            ),
          ),
          if (sync.lastError != null)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: Text(
                sync.lastError!,
                textAlign: TextAlign.center,
                style: AppTextStyles.subtitle.copyWith(color: AppColors.error),
              ),
            ),
          for (final m in sync.limits.entries)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: Text(
                '${categoryLabels[m.key]!.$1}: ${m.value}',
                style: AppTextStyles.subtitle.copyWith(color: AppColors.error),
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text('Auto-sync', style: AppTextStyles.body),
            subtitle: Text(
              sync.autoSync
                  ? 'Changes sync within seconds and Trakt is checked '
                      'when you open the app and every 15 minutes'
                  : 'Nothing syncs until you tap Sync now',
              style: AppTextStyles.subtitle,
            ),
            value: sync.autoSync,
            onChanged: sync.setAutoSync,
          ),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              childrenPadding: EdgeInsets.zero,
              title: Text('What to sync', style: AppTextStyles.body),
              subtitle: Text(
                TraktCategory.values
                    .where(sync.enabled)
                    .map((c) => categoryLabels[c]!.$1)
                    .join(', '),
                style: AppTextStyles.subtitle,
              ),
              children: [
                for (final c in TraktCategory.values)
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      categoryLabels[c]!.$1,
                      style: AppTextStyles.body,
                    ),
                    subtitle: Text(
                      categoryLabels[c]!.$2,
                      style: AppTextStyles.subtitle,
                    ),
                    value: sync.enabled(c),
                    onChanged: (v) => sync.setEnabled(c, v),
                  ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: onDisconnect,
              child: Text(
                'Disconnect Trakt',
                style: AppTextStyles.captionCaps.copyWith(
                  color: AppColors.error,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Full-width pill in Trakt red.
class _TraktButton extends StatelessWidget {
  const _TraktButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.spinning = false,
  });
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool spinning;
  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      button: true,
      enabled: onTap != null,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: SizedBox(
        width: double.infinity,
        height: 48,
        child: Material(
          color: onTap == null ? traktRed.withValues(alpha: 0.5) : traktRed,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (spinning)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                else if (icon != null)
                  Icon(icon, size: 20, color: Colors.white)
                else
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const TraktLogo(size: 18),
                  ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  label.toUpperCase(),
                  style: AppTextStyles.buttonPillCaps.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Explains Trakt's connected-app limit for free accounts and what to do.
Future<void> showTraktAppLimitNotice(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surfaceElevated,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder:
        (ctx) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.lg,
              AppSpacing.xl,
              AppSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.borderSubtle,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    const TraktLogo(size: 36),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        'Trakt app limit reached',
                        style: AppTextStyles.sectionHeader,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Your Trakt account already has the most connected apps a '
                  'free account allows, so Trakt didn\'t let NextCue connect.',
                  style: AppTextStyles.body,
                ),
                const SizedBox(height: AppSpacing.md),
                Text('To connect NextCue, you can:', style: AppTextStyles.body),
                const SizedBox(height: AppSpacing.sm),
                _limitStep(
                  '1',
                  'Disconnect an app you no longer use on trakt.tv, '
                      'then tap Connect with Trakt again.',
                ),
                _limitStep(
                  '2',
                  'Or get Trakt VIP, which lets you connect more '
                      'apps.',
                ),
                const SizedBox(height: AppSpacing.md),
                _TraktButton(
                  label: 'Manage connected apps',
                  icon: Icons.open_in_new,
                  onTap:
                      () => launchUrl(
                        Uri.parse(
                          'https://trakt.tv/oauth/authorized_applications',
                        ),
                        mode: LaunchMode.externalApplication,
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed:
                        () => launchUrl(
                          Uri.parse('https://trakt.tv/vip'),
                          mode: LaunchMode.externalApplication,
                        ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(44),
                      side: BorderSide(color: AppColors.borderSubtle),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'LEARN ABOUT TRAKT VIP',
                      style: AppTextStyles.buttonPillCaps.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.favorite, size: 14, color: AppColors.love),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Want NextCue to work without this limit? Supporting '
                        'NextCue helps us pay for Trakt\'s paid API, which '
                        'lifts it for everyone. Thank you for your support and '
                        'understanding.',
                        style: AppTextStyles.microCaps.copyWith(
                          letterSpacing: 0,
                          height: 1.4,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        ),
  );
}

Widget _limitStep(String n, String text) => Padding(
  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: 22,
        height: 22,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: traktRed,
          shape: BoxShape.circle,
        ),
        child: Text(
          n,
          style: AppTextStyles.microCaps.copyWith(
            color: Colors.white,
            letterSpacing: 0,
          ),
        ),
      ),
      const SizedBox(width: AppSpacing.sm),
      Expanded(child: Text(text, style: AppTextStyles.subtitle)),
    ],
  ),
);
