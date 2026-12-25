import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/api_cache.dart';
import '../services/auth_service.dart';
import '../services/demo_seed.dart' show demoEmail;
import '../services/trakt_api.dart';
import '../services/trakt_auth.dart';
import '../services/trakt_sync.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/common.dart';
import '../widgets/password_rules.dart';
import '../widgets/trakt_widgets.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _tab = 0;
  bool _displayLanguage = false;
  bool _private = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ContentColumn(
        child: Column(
          children: [
            _SettingsTabs(index: _tab, onChanged: (i) => setState(() => _tab = i)),
            Expanded(child: _body()),
          ],
        ),
      ),
    );
  }

  Widget _body() {
    switch (_tab) {
      case 1:
        return _appTab();
      case 2:
        return _upcomingTab();
      default:
        return _accountTab();
    }
  }

  Widget _accountTab() {
    final account = context.watch<AuthController>().account;
    final trakt = context.watch<TraktAuth>();
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        _sectionHeaderRow('Identification', trailing: 'SAVE'),
        _labelValue('Username', account?.displayName ?? '—'),
        _labelValue('Email', account?.email ?? '—', link: true),
        _labelValue('User ID', account?.uid ?? '—'),
        if (account?.hasPassword ?? false)
          _navRow('Change password', onTap: _changePassword),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow('Connected apps'),
        if (trakt.isConfigured) ...[
          if (trakt.connected)
            TraktConnectedCard(
              username: trakt.username,
              sync: context.watch<TraktSync>(),
              categoryLabels: _categoryLabels,
              onDisconnect: _disconnectTrakt,
            )
          else
            TraktConnectCard(
              onConnect: _connectTrakt,
              blockedReason: account?.email == demoEmail &&
                      !TraktAuth.simulateAppLimit // preview builds only
                  ? 'Trakt isn\'t available on the demo account. Create your '
                      'own account to connect it.'
                  : null,
            ),
          if (account?.email != demoEmail)
            _navRow('Import from other apps',
                sub: 'Bring your history from TV Time, Letterboxd, IMDb and '
                    'more, through Trakt',
                onTap: () => context.push('/settings/import')),
        ] else
          Text('Trakt is not set up in this build.',
              style: AppTextStyles.subtitle),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow('Streaming services', beta: true),
        _navRow('My services',
            sub: context.watch<AppState>().services.isEmpty
                ? 'Pick the services you have'
                : context.watch<AppState>().services.join(', '),
            onTap: () => context.push('/settings/services')),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow('Privacy'),
        _labelValue('Read Privacy & Legal', ''),
        _toggleRow('Set profile to private',
            'If your profile is private, you must approve follow requests. '
            'Only followers can see your activity.',
            _private, (v) => setState(() => _private = v)),
        const SizedBox(height: AppSpacing.xl),
        BrandButton(
          label: 'LOG OUT',
          onTap: () => context.read<AuthController>().logout(),
        ),
        const SizedBox(height: AppSpacing.md),
        Center(
          child: TextButton(
            onPressed: _deleteAccount,
            child: Text('DELETE ACCOUNT',
                style: AppTextStyles.captionCaps
                    .copyWith(color: AppColors.error)),
          ),
        ),
      ],
    );
  }

  void _say(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _connectTrakt() async {
    final trakt = context.read<TraktAuth>();
    if (TraktAuth.usesDeviceCode) {
      await showDialog<void>(
          context: context, builder: (_) => _TraktDeviceDialog(trakt: trakt));
    } else {
      try {
        await trakt.connect();
      } on TraktAppLimitException {
        if (mounted) await showTraktAppLimitNotice(context);
        return;
      } on TraktException catch (e) {
        if (mounted) _say(e.message);
        return;
      } on PlatformException catch (e) {
        // The user closed Trakt's page.
        if (e.code != 'CANCELED' && mounted) _say('Trakt sign-in failed.');
        return;
      }
    }
    if (mounted && trakt.connected) {
      _say('Trakt connected${trakt.username == null ? '' : ' as ${trakt.username}'}.');
    }
  }

  static const _categoryLabels = {
    TraktCategory.history: ('Watch history', 'Episodes and movies you watched'),
    TraktCategory.ratings: ('Ratings', 'Your star ratings (1-10 on Trakt)'),
    TraktCategory.watchlist: ('Watchlist', 'Shows and movies to watch later'),
    TraktCategory.dropped: ('Stopped shows', 'Shown as "dropped" on Trakt'),
    TraktCategory.favorites: ('Favorites shelf', 'Your favorites on Trakt'),
  };

  Future<void> _disconnectTrakt() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Disconnect Trakt?'),
        content: const Text('NextCue stops using your Trakt account on all '
            'your devices. Your history on Trakt stays there.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Disconnect')),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      final sync = context.read<TraktSync>();
      await context.read<TraktAuth>().disconnect();
      await sync.reset(); // a new connection starts with a fresh merge
      if (mounted) _say('Trakt disconnected.');
    } on TraktException catch (e) {
      if (mounted) _say(e.message);
    }
  }

  Future<void> _changePassword() async {
    final auth = context.read<AuthController>();
    final current = TextEditingController();
    final next = TextEditingController();
    String? error;
    var busy = false;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Change password'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                    controller: current,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Current password')),
                TextField(
                    controller: next,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'New password')),
                const SizedBox(height: AppSpacing.sm),
                PasswordRulesList(
                    password: next,
                    email: () => auth.account?.email ?? '',
                    name: () => auth.account?.displayName ?? ''),
                if (error != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(error!, style: AppTextStyles.subtitle.copyWith(color: AppColors.error)),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            TextButton(
              onPressed: busy
                  ? null
                  : () async {
                      setLocal(() {
                        busy = true;
                        error = null;
                      });
                      try {
                        await auth.changePassword(current.text, next.text);
                        if (ctx.mounted) Navigator.pop(ctx);
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Password changed')));
                        }
                      } on AuthException catch (e) {
                        setLocal(() => error = e.message);
                      } finally {
                        if (ctx.mounted) setLocal(() => busy = false);
                      }
                    },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    current.dispose();
    next.dispose();
  }

  Future<void> _deleteAccount() async {
    final auth = context.read<AuthController>();
    final needsPassword = auth.account?.hasPassword ?? false;
    final password = TextEditingController();
    String? error;
    var busy = false;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Delete account?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('This permanently deletes your account, watch history, '
                  'lists and ratings, on every device. It cannot be undone.'),
              if (needsPassword)
                TextField(
                    controller: password,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Password to confirm')),
              if (error != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(error!, style: AppTextStyles.subtitle.copyWith(color: AppColors.error)),
              ],
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            TextButton(
              onPressed: busy
                  ? null
                  : () async {
                      setLocal(() {
                        busy = true;
                        error = null;
                      });
                      try {
                        await auth.deleteAccount(password: needsPassword ? password.text : null);
                        if (ctx.mounted) Navigator.pop(ctx);
                      } on AuthException catch (e) {
                        if (ctx.mounted) setLocal(() => error = e.message);
                      } catch (_) {
                        if (ctx.mounted) {
                          setLocal(() => error = 'Could not delete the account. Try again.');
                        }
                      } finally {
                        if (ctx.mounted) setLocal(() => busy = false);
                      }
                    },
              child: const Text('Delete forever', style: TextStyle(color: AppColors.error)),
            ),
          ],
        ),
      ),
    );
    password.dispose();
  }

  Widget _appTab() {
    final appState = context.watch<AppState>();
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        _sectionHeaderRow('Titles'),
        _toggleRow('Display in your language',
            'By default, titles will display in English', _displayLanguage,
            (v) => setState(() => _displayLanguage = v)),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow('Comments'),
        _navRow('Select comment languages',
            sub: 'By default, comments are displayed in English and your '
                'device language'),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow('Theme'),
        _radioRow('Automatically sync app with device setting',
            ThemeMode.system, appState),
        _radioRow('Light Mode', ThemeMode.light, appState),
        _radioRow('Dark Mode', ThemeMode.dark, appState),
        const SizedBox(height: AppSpacing.md),
        Text('Accent colour', style: AppTextStyles.body),
        const SizedBox(height: AppSpacing.sm),
        _AccentPicker(
            value: appState.accent, onChanged: (c) => appState.setAccent(c)),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow('Recommendations'),
        _navRow('Manage disliked shows and movies'),
        const SizedBox(height: AppSpacing.xl),
        BrandButton(
          label: 'CLEAR CACHE',
          onTap: () async {
            await context.read<ApiCache>().clear();
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                duration: Duration(seconds: 2),
                content: Text('API cache cleared')));
          },
        ),
        const SizedBox(height: AppSpacing.md),
        Center(
            child: Text('NEXTCUE 1.0.0 · TV data from TheTVDB',
                style: AppTextStyles.microCaps)),
      ],
    );
  }

  Widget _upcomingTab() {
    final appState = context.watch<AppState>();
    final hidden = appState.hiddenNetworks;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        _sectionHeaderRow('Episodes to display', beta: true),
        _navRow('Filter networks',
            sub: hidden.isEmpty
                ? 'Showing every network'
                : 'Hiding ${hidden.join(', ')}',
            onTap: () => context.push('/settings/networks')),
        _toggleRow(
            'Hide watched episodes',
            'Episodes you already marked as watched leave Upcoming',
            appState.upcomingHideWatched,
            appState.setUpcomingHideWatched),
      ],
    );
  }

  Widget _sectionHeaderRow(String title, {String? trailing, bool beta = false}) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md, bottom: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
              child: Row(children: [
            Flexible(
                child: Text(title,
                    style: AppTextStyles.sectionHeader.copyWith(fontSize: 18))),
            if (beta) ...[
              const SizedBox(width: AppSpacing.sm),
              const BetaBadge(),
            ],
          ])),
          if (trailing != null)
            Text(trailing,
                style: AppTextStyles.captionCaps
                    .copyWith(color: AppColors.textDisabled)),
        ],
      ),
    );
  }

  Widget _labelValue(String label, String value, {bool link = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.body),
          if (value.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(value,
                style: link
                    ? AppTextStyles.linkText
                    : AppTextStyles.subtitle
                        .copyWith(color: AppColors.textSecondary)),
          ],
        ],
      ),
    );
  }

  Widget _navRow(String label, {String? sub, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap ??
          // A chevron row must never be silently dead — until the target
          // screen exists it says so instead of ignoring the tap.
          () => ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(const SnackBar(
                duration: Duration(seconds: 2),
                content: Text('Not available yet — coming in an update'))),
      child: Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.body),
                if (sub != null) ...[
                  const SizedBox(height: 2),
                  Text(sub, style: AppTextStyles.subtitle),
                ],
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: AppColors.textMuted),
        ],
      ),
      ),
    );
  }

  Widget _toggleRow(
      String label, String sub, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.body),
                if (sub.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(sub, style: AppTextStyles.subtitle),
                ],
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }

  Widget _radioRow(String label, ThemeMode mode, AppState appState) {
    final selected = appState.themeMode == mode;
    return InkWell(
      onTap: () => appState.setThemeMode(mode),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Row(
          children: [
            Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off,
                color: selected ? AppColors.textPrimary : AppColors.textMuted),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Text(label, style: AppTextStyles.body)),
          ],
        ),
      ),
    );
  }
}

class _SettingsTabs extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;
  const _SettingsTabs({required this.index, required this.onChanged});
  static const _labels = ['ACCOUNT', 'APP', 'UPCOMING'];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Row(
        children: [
          for (var i = 0; i < _labels.length; i++)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(i),
                // Label above the indicator, never under it (a Stack let
                // the tall label line run through the underline).
                child: Column(
                  children: [
                    Expanded(
                      child: Center(
                        child: Text(_labels[i],
                            style: i == index
                                ? AppTextStyles.tabLabelActive
                                : AppTextStyles.tabLabel),
                      ),
                    ),
                    Container(
                        height: 3,
                        color: i == index
                            ? AppColors.textPrimary
                            : Colors.transparent),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Desktop Trakt sign-in: shows the code to enter at trakt.tv/activate and
/// polls until the user approves, denies, or the code expires.
class _TraktDeviceDialog extends StatefulWidget {
  const _TraktDeviceDialog({required this.trakt});
  final TraktAuth trakt;
  @override
  State<_TraktDeviceDialog> createState() => _TraktDeviceDialogState();
}

class _TraktDeviceDialogState extends State<_TraktDeviceDialog> {
  TraktDeviceCode? _code;
  String? _error;
  Timer? _poll;
  DateTime? _deadline;
  Duration _interval = const Duration(seconds: 5);

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _start() async {
    try {
      final code = await widget.trakt.startDevice();
      if (!mounted) return;
      setState(() {
        _code = code;
        _deadline = DateTime.now().add(code.expiresIn);
        _interval = code.interval;
      });
      _schedule(_interval);
    } on TraktException catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
  }

  void _schedule(Duration wait) {
    _poll = Timer(wait, () async {
      final code = _code;
      if (!mounted || code == null) return;
      String state;
      try {
        state = await widget.trakt.pollDevice(code);
      } on TraktException catch (e) {
        if (mounted) setState(() => _error = e.message);
        return;
      }
      if (!mounted) return;
      switch (state) {
        case 'connected':
          Navigator.pop(context);
        case 'pending':
          if (DateTime.now().isAfter(_deadline!)) {
            setState(() => _error = 'The code expired. Try again.');
          } else {
            _schedule(_interval);
          }
        case 'slow_down':
          // Trakt asks for a slower pace from now on, not just once.
          _interval += const Duration(seconds: 5);
          _schedule(_interval);
        case 'denied':
          setState(() => _error = 'Access was denied on Trakt.');
        case 'app_limit':
          final host = Navigator.of(context).context;
          Navigator.pop(context);
          if (host.mounted) await showTraktAppLimitNotice(host);
        default:
          setState(() => _error = 'The code expired. Try again.');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final code = _code;
    return AlertDialog(
      title: const Text('Connect Trakt'),
      content: _error != null
          ? Text(_error!, style: const TextStyle(color: AppColors.error))
          : code == null
              ? const SizedBox(
                  height: 64,
                  child: Center(child: CircularProgressIndicator()))
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Open ${code.verificationUrl} and enter this code:',
                        style: AppTextStyles.subtitle),
                    const SizedBox(height: AppSpacing.md),
                    SelectableText(code.userCode,
                        style: AppTextStyles.screenTitle
                            .copyWith(letterSpacing: 4)),
                    const SizedBox(height: AppSpacing.sm),
                    Text('This window closes once you approve.',
                        style: AppTextStyles.subtitle),
                  ],
                ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel')),
        if (code != null && _error == null)
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: code.userCode));
              launchUrl(Uri.parse(code.verificationUrl),
                  mode: LaunchMode.externalApplication);
            },
            child: const Text('Copy code and open Trakt'),
          ),
      ],
    );
  }
}

/// Tint swatches (Settings > App > Theme).
class _AccentPicker extends StatelessWidget {
  const _AccentPicker({required this.value, required this.onChanged});
  final AccentChoice value;
  final ValueChanged<AccentChoice> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: [
        for (final c in AccentChoice.values)
          Semantics(
            button: true,
            selected: c == value,
            label: '${c.label} accent',
            excludeSemantics: true,
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                onChanged(c);
              },
              child: SizedBox(
                width: 64,
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: AppMotion.fast,
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: c.base,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: c == value
                                ? AppColors.textPrimary
                                : Colors.transparent,
                            width: 3),
                      ),
                      child: c == value
                          ? Icon(Icons.check, size: 20, color: c.ink)
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(c == AccentChoice.purple ? 'Purple' : c.label,
                        style: AppTextStyles.microCaps),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
