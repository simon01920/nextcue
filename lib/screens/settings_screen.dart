import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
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
  bool _private = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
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
        _sectionHeaderRow(l10n.identification, trailing: caps(l10n.save)),
        _labelValue(l10n.username, account?.displayName ?? '—'),
        _labelValue(l10n.email, account?.email ?? '—', link: true),
        _labelValue(l10n.userId, account?.uid ?? '—'),
        if (account?.hasPassword ?? false)
          _navRow(l10n.changePassword, onTap: _changePassword),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow(l10n.connectedApps),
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
                  ? l10n.traktDemo
                  : null,
            ),
          if (account?.email != demoEmail)
            _navRow(l10n.importFromApps,
                sub: l10n.importFromAppsHint,
                onTap: () => context.push('/settings/import')),
        ] else
          Text(l10n.traktOff,
              style: AppTextStyles.subtitle),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow(l10n.streamingServices, beta: true),
        _navRow(l10n.myServices,
            sub: context.watch<AppState>().services.isEmpty
                ? l10n.pickServices
                : context.watch<AppState>().services.join(', '),
            onTap: () => context.push('/settings/services')),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow(l10n.privacy),
        _labelValue(l10n.readPrivacy, ''),
        _toggleRow(l10n.privateProfile,
            l10n.privateProfileHint,
            _private, (v) => setState(() => _private = v)),
        const SizedBox(height: AppSpacing.xl),
        BrandButton(
          label: caps(l10n.logOut),
          onTap: () => context.read<AuthController>().logout(),
        ),
        const SizedBox(height: AppSpacing.md),
        Center(
          child: TextButton(
            onPressed: _deleteAccount,
            child: Text(caps(l10n.deleteAccount),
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
        if (e.code != 'CANCELED' && mounted) _say(l10n.traktFailed);
        return;
      }
    }
    if (mounted && trakt.connected) {
      _say(trakt.username == null
        ? l10n.traktConnected
        : l10n.traktConnectedAs(trakt.username!));
    }
  }

  static Map<TraktCategory, (String, String)> get _categoryLabels => {
    TraktCategory.history: (l10n.watchHistory, l10n.syncHistory),
    TraktCategory.ratings: (l10n.ratings, l10n.syncRatings),
    TraktCategory.watchlist: (l10n.watchlist, l10n.syncWatchlist),
    TraktCategory.dropped: (l10n.stoppedShows, l10n.syncStopped),
    TraktCategory.favorites: (l10n.favouritesShelf, l10n.syncFavourites),
  };

  Future<void> _disconnectTrakt() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.disconnectTraktQ),
        content: Text(l10n.disconnectTraktBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel)),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.disconnect)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      final sync = context.read<TraktSync>();
      await context.read<TraktAuth>().disconnect();
      await sync.reset(); // a new connection starts with a fresh merge
      if (mounted) _say(l10n.traktDisconnected);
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
          title: Text(l10n.changePassword),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                    controller: current,
                    obscureText: true,
                    decoration: InputDecoration(labelText: l10n.currentPassword)),
                TextField(
                    controller: next,
                    obscureText: true,
                    decoration: InputDecoration(labelText: l10n.newPassword)),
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
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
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
                              SnackBar(content: Text(l10n.passwordChanged)));
                        }
                      } on AuthException catch (e) {
                        setLocal(() => error = e.message);
                      } finally {
                        if (ctx.mounted) setLocal(() => busy = false);
                      }
                    },
              child: Text(l10n.save),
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
          title: Text(l10n.deleteAccountQ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.deleteAccountBody),
              if (needsPassword)
                TextField(
                    controller: password,
                    obscureText: true,
                    decoration: InputDecoration(labelText: l10n.passwordToConfirm)),
              if (error != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(error!, style: AppTextStyles.subtitle.copyWith(color: AppColors.error)),
              ],
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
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
                          setLocal(() => error = l10n.deleteFailed);
                        }
                      } finally {
                        if (ctx.mounted) setLocal(() => busy = false);
                      }
                    },
              child: Text(l10n.deleteForever, style: const TextStyle(color: AppColors.error)),
            ),
          ],
        ),
      ),
    );
    password.dispose();
  }

  /// Each language in its own words, so anyone finds theirs.
  Future<void> _pickLanguage() async {
    final appState = context.read<AppState>();
    final pick = await showDialog<(Locale?,)>(
      context: context,
      builder: (d) => SimpleDialog(
        title: Text(l10n.language),
        children: [
          for (final (locale, name) in [
            (null, l10n.languageDevice),
            ...appLanguages,
          ])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(d, (locale,)),
              child: Semantics(
                selected: locale == appState.language,
                child: Row(children: [
                  Icon(
                      locale == appState.language
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      size: 20),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: Text(name, locale: locale)),
                ]),
              ),
            ),
        ],
      ),
    );
    if (pick != null) await appState.setLanguage(pick.$1);
  }

  Widget _appTab() {
    final appState = context.watch<AppState>();
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        _sectionHeaderRow(l10n.language),
        _navRow(
            appLanguages
                    .where((l) => l.$1 == appState.language)
                    .firstOrNull
                    ?.$2 ??
                l10n.languageDevice,
            sub: l10n.languageHint,
            onTap: _pickLanguage),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow(l10n.comments),
        _navRow(l10n.commentLanguages,
            sub: l10n.commentLanguagesHint),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow(l10n.theme),
        _radioRow(l10n.themeSystem,
            ThemeMode.system, appState),
        _radioRow(l10n.themeLight, ThemeMode.light, appState),
        _radioRow(l10n.themeDark, ThemeMode.dark, appState),
        const SizedBox(height: AppSpacing.md),
        Text(l10n.accentColour, style: AppTextStyles.body),
        const SizedBox(height: AppSpacing.sm),
        _AccentPicker(
            value: appState.accent, onChanged: (c) => appState.setAccent(c)),
        const Divider(height: AppSpacing.xxl),
        _sectionHeaderRow(l10n.recommendations),
        _navRow(l10n.manageDisliked),
        const SizedBox(height: AppSpacing.xl),
        BrandButton(
          label: caps(l10n.clearCache),
          onTap: () async {
            await context.read<ApiCache>().clear();
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                duration: const Duration(seconds: 2),
                content: Text(l10n.cacheCleared)));
          },
        ),
        const SizedBox(height: AppSpacing.md),
        Center(
            child: Text('NEXTCUE 1.0.0 · ${l10n.tvDataCredit}',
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
        _sectionHeaderRow(l10n.episodesToDisplay, beta: true),
        _navRow(l10n.filterNetworks,
            sub: hidden.isEmpty
                ? l10n.showingAllNetworks
                : l10n.hidingNetworks(hidden.join(', ')),
            onTap: () => context.push('/settings/networks')),
        _toggleRow(
            l10n.hideWatched,
            l10n.hideWatchedHint,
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
            ..showSnackBar(SnackBar(
                duration: const Duration(seconds: 2),
                content: Text(l10n.notAvailableYet))),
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
  static List<String> get _labels =>
      [caps(l10n.account), caps(l10n.app), caps(l10n.upcoming)];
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
            setState(() => _error = l10n.traktCodeExpired);
          } else {
            _schedule(_interval);
          }
        case 'slow_down':
          // Trakt asks for a slower pace from now on, not just once.
          _interval += const Duration(seconds: 5);
          _schedule(_interval);
        case 'denied':
          setState(() => _error = l10n.traktDenied);
        case 'app_limit':
          final host = Navigator.of(context).context;
          Navigator.pop(context);
          if (host.mounted) await showTraktAppLimitNotice(host);
        default:
          setState(() => _error = l10n.traktCodeExpired);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final code = _code;
    return AlertDialog(
      title: Text(l10n.traktConnectTitle),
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
                    Text(l10n.traktOpenAndEnter(code.verificationUrl),
                        style: AppTextStyles.subtitle),
                    const SizedBox(height: AppSpacing.md),
                    SelectableText(code.userCode,
                        style: AppTextStyles.screenTitle
                            .copyWith(letterSpacing: 4)),
                    const SizedBox(height: AppSpacing.sm),
                    Text(l10n.traktWindowCloses,
                        style: AppTextStyles.subtitle),
                  ],
                ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel)),
        if (code != null && _error == null)
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: code.userCode));
              launchUrl(Uri.parse(code.verificationUrl),
                  mode: LaunchMode.externalApplication);
            },
            child: Text(l10n.traktCopyAndOpen),
          ),
      ],
    );
  }
}

String _accentName(AccentChoice c) => switch (c) {
      AccentChoice.purple => l10n.purple,
      AccentChoice.red => l10n.red,
      AccentChoice.blue => l10n.blue,
      AccentChoice.green => l10n.green,
      AccentChoice.yellow => l10n.yellow,
      AccentChoice.orange => l10n.orange,
      AccentChoice.pink => l10n.pink,
      AccentChoice.teal => l10n.teal,
    };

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
            label: '${l10n.accentColour}: ${_accentName(c)}',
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
                    Text(_accentName(c),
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
