import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../services/profile_api.dart';
import '../theme/tokens.dart';

/// Admins: profile pictures the automatic check refused and their owners
/// asked a person to look at. Approve makes it their profile picture;
/// either way the stored picture is then deleted.
class PictureReviewsScreen extends StatefulWidget {
  const PictureReviewsScreen({super.key});
  @override
  State<PictureReviewsScreen> createState() => _PictureReviewsScreenState();
}

class _PictureReviewsScreenState extends State<PictureReviewsScreen> {
  List<AppealItem>? _items;
  String? _error;
  final Set<String> _deciding = {};

  ProfileApi get _api => context.read<ProfileApi>();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final items = await _api.pendingAppeals();
      if (mounted) setState(() => _items = items);
    } on ProfileException catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
  }

  Future<void> _decide(AppealItem a, bool approve) async {
    setState(() => _deciding.add(a.id));
    try {
      final items = await _api.decideAppeal(a.id, approve: approve);
      if (!mounted) return;
      setState(() => _items = items);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(approve ? 'Approved: it’s their profile picture now' : 'Rejected')));
    } on ProfileException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
        _load();
      }
    } finally {
      if (mounted) setState(() => _deciding.remove(a.id));
    }
  }

  static const _reasons = {
    'sexual': 'Too revealing / sexual',
    'gore': 'Gore',
    'self_harm': 'Self-harm',
    'hate': 'Extremist symbol',
  };

  /// The scores that mattered, in a line.
  static String _scoreLine(AppealItem a) {
    final n = (a.scores['nsfw'] as Map?)?.cast<String, dynamic>() ?? const {};
    final clip = (a.scores['clip'] as Map?)?.cast<String, dynamic>() ?? const {};
    final top = clip.entries.toList()
      ..sort((x, y) => (y.value as num).compareTo(x.value as num));
    String pct(Object? v) => '${(((v as num?) ?? 0) * 100).round()}%';
    return [
      if (n.isNotEmpty)
        'Explicitness: neutral ${pct(n['neutral'])}, low ${pct(n['low'])}, '
            'medium ${pct(n['medium'])}, high ${pct(n['high'])}',
      if (top.isNotEmpty)
        'Looks like: ${top.take(2).map((e) => '${e.key} ${pct(e.value)}').join('; ')}',
    ].join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
            onPressed: () => context.canPop() ? context.pop() : context.go('/profile/edit')),
        title: const Text('Picture reviews'),
        actions: [
          IconButton(tooltip: 'Refresh', onPressed: _load, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: _error != null
          ? Center(child: Text(_error!, style: AppTextStyles.subtitle))
          : items == null
              ? const Center(child: CircularProgressIndicator())
              : items.isEmpty
                  ? Center(
                      child: Text('Nothing waiting for review.',
                          style: AppTextStyles.subtitle))
                  : ListView.separated(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                      itemBuilder: (_, i) => _card(items[i]),
                    ),
    );
  }

  Widget _card(AppealItem a) {
    final busy = _deciding.contains(a.id);
    final img = a.image;
    return Card(
      color: AppColors.surface,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: img == null
                ? const SizedBox(width: 180, height: 180, child: Icon(Icons.image_not_supported))
                : Image.memory(img, width: 180, height: 180, fit: BoxFit.cover),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(_reasons[a.reason] ?? a.reason, style: AppTextStyles.rowTitleList),
              const SizedBox(height: 4),
              Text('${a.email ?? 'unknown account'} · '
                  '${MaterialLocalizations.of(context).formatShortDate(a.created)}',
                  style: AppTextStyles.subtitle),
              const SizedBox(height: AppSpacing.sm),
              Text(_scoreLine(a), style: AppTextStyles.subtitle.copyWith(fontSize: 12)),
              const SizedBox(height: AppSpacing.md),
              Wrap(spacing: AppSpacing.sm, children: [
                FilledButton.icon(
                  onPressed: busy ? null : () => _decide(a, true),
                  icon: const Icon(Icons.check),
                  label: const Text('APPROVE'),
                ),
                OutlinedButton.icon(
                  onPressed: busy ? null : () => _decide(a, false),
                  icon: const Icon(Icons.close),
                  label: const Text('REJECT'),
                ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}
