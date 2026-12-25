import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/repository.dart';
import '../models/models.dart';
import '../services/recommender.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/poster.dart';
import 'taste_screen.dart' show tasteGenreOptions;

/// What the recommender has learned, and the knobs to correct it: genres,
/// titles you love and titles that aren't for you (like Instagram's "your
/// algorithm" page). Replaces retaking the quiz after onboarding.
class TasteProfileScreen extends StatelessWidget {
  const TasteProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(
        // Also when opened from a link or after a reload (nothing to pop).
        leading: BackButton(
            onPressed: () => context.canPop()
                ? context.pop()
                : context.go('/explore/discover')),
        title: const Text('Your taste profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.xl),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
            child: Text(
                'NextCue learns from what you love, rate and watch. Fine-tune '
                'it here; Explore’s “for you” rails update right away.',
                style: AppTextStyles.subtitle),
          ),
          const _Heading('What we think you like'),
          _GenreBars(state: s),
          const _Heading('Your genres'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final (g, emoji) in tasteGenreOptions)
                  FilterChip(
                    label: Text('$emoji  $g'),
                    selected: s.tasteGenres.contains(g),
                    showCheckmark: false,
                    selectedColor: AppColors.accent,
                    labelStyle: AppTextStyles.body.copyWith(
                        color: s.tasteGenres.contains(g)
                            ? AppColors.accentInk
                            : AppColors.textPrimary),
                    backgroundColor: AppColors.surface,
                    onSelected: (on) {
                      HapticFeedback.selectionClick();
                      final next = s.tasteGenres;
                      on ? next.add(g) : next.remove(g);
                      s.setTasteGenres(next);
                    },
                  ),
              ],
            ),
          ),
          const _Heading('Titles you love',
              action: _AddButton(loved: true)),
          _TitleRail(
              ids: s.tasteSeeds,
              empty: 'Add titles you love and we’ll find more like them.',
              onRemove: (id) => s.setTasteOpinion(id, null)),
          const _Heading('Not for you', action: _AddButton(loved: false)),
          _TitleRail(
              ids: s.tasteDisliked,
              empty: 'Titles here, and ones like them, are shown less.',
              onRemove: (id) => s.setTasteOpinion(id, null)),
          const _Heading('Also learning from'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Text(
              '• ${s.ratings.entries.where((e) => !e.key.contains(':') && e.value >= 8).length} '
              'titles you rated 8 or more\n'
              '• The shows you watch most\n'
              '• Trakt’s personal suggestions, when Trakt is connected',
              style: AppTextStyles.subtitle.copyWith(height: 1.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text, {this.action});
  final String text;
  final Widget? action;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.md, AppSpacing.lg, AppSpacing.sm, AppSpacing.sm),
        child: Row(children: [
          Expanded(child: Text(text, style: AppTextStyles.sectionHeader)),
          if (action != null) action!,
        ]),
      );
}

/// The taste model's top genres as bars (and the ones it steers away from).
class _GenreBars extends StatelessWidget {
  const _GenreBars({required this.state});
  final AppState state;

  Future<TasteModel> _model(ContentRepository repo) async {
    Future<Set<String>> genresOf(String id) => repo
        .titleById(id)
        .then((t) => t.genres.toSet(), onError: (Object _) => <String>{});
    return TasteModel.build(
      quizGenres: state.tasteGenres,
      lovedTitleGenres: await Future.wait(state.tasteSeeds.map(genresOf)),
      dislikedTitleGenres: await Future.wait(state.tasteDisliked.map(genresOf)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<TasteModel>(
      // Keyed by the inputs so it recomputes only when they change.
      key: ValueKey('${state.tasteGenres}${state.tasteSeeds}${state.tasteDisliked}'),
      future: _model(context.read<ContentRepository>()),
      builder: (context, snap) {
        final w = snap.data?.weights ?? const <String, double>{};
        final likes = (w.entries.where((e) => e.value > 0).toList()
              ..sort((a, b) => b.value.compareTo(a.value)))
            .take(6)
            .toList();
        final less = w.entries.where((e) => e.value < 0).map((e) => e.key);
        if (!snap.hasData) {
          return const SizedBox(
              height: 80, child: Center(child: CircularProgressIndicator()));
        }
        if (likes.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Text('Pick some genres or titles below to get started.',
                style: AppTextStyles.subtitle),
          );
        }
        final top = likes.first.value;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Column(children: [
            for (final e in likes)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Row(children: [
                  SizedBox(
                      width: 110,
                      child: Text(_pretty(e.key), style: AppTextStyles.body)),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: e.value / top),
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeOutCubic,
                        builder: (_, v, __) => LinearProgressIndicator(
                          value: v,
                          minHeight: 10,
                          color: AppColors.accent,
                          backgroundColor: AppColors.borderSubtle,
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
            if (less.isNotEmpty)
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Less into: ${less.map(_pretty).join(', ')}',
                    style: AppTextStyles.subtitle),
              ),
          ]),
        );
      },
    );
  }

  static String _pretty(String canon) => const {
        'scifi': 'Sci-Fi',
        'action': 'Action',
      }[canon] ??
      canon[0].toUpperCase() + canon.substring(1);
}

class _TitleRail extends StatelessWidget {
  const _TitleRail({required this.ids, required this.empty, required this.onRemove});
  final List<String> ids;
  final String empty;
  final void Function(String id) onRemove;

  @override
  Widget build(BuildContext context) {
    if (ids.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Text(empty, style: AppTextStyles.subtitle),
      );
    }
    final repo = context.read<ContentRepository>();
    return SizedBox(
      height: 170,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        itemCount: ids.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (c, i) => FutureBuilder<MediaTitle>(
          key: ValueKey(ids[i]),
          future: repo.titleById(ids[i]),
          builder: (c, snap) {
            final t = snap.data;
            return SizedBox(
              width: 96,
              child: Column(children: [
                Expanded(
                  child: Stack(fit: StackFit.expand, children: [
                    GestureDetector(
                      onTap: t == null
                          ? null
                          : () => c.push(
                              '/${t.kind == MediaKind.movie ? 'movie' : 'series'}/${t.id}'),
                      child: Poster(
                          imageAsset: t?.poster,
                          radius: AppRadius.md,
                          label: t?.name),
                    ),
                    Positioned(
                      top: 2,
                      right: 2,
                      child: IconButton.filled(
                        tooltip: 'Remove ${t?.name ?? ''}',
                        iconSize: 16,
                        visualDensity: VisualDensity.compact,
                        style: IconButton.styleFrom(backgroundColor: Colors.black54),
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => onRemove(ids[i]),
                      ),
                    ),
                  ]),
                ),
                const SizedBox(height: 4),
                Text(t?.name ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.microCaps),
              ]),
            );
          },
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.loved});
  final bool loved;
  @override
  Widget build(BuildContext context) => TextButton.icon(
        onPressed: () => showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          backgroundColor: AppColors.surfaceElevated,
          builder: (_) => _AddSheet(loved: loved),
        ),
        icon: const Icon(Icons.add, size: 18),
        label: const Text('ADD'),
      );
}

/// Search any show or movie and mark it loved / not for me.
class _AddSheet extends StatefulWidget {
  const _AddSheet({required this.loved});
  final bool loved;
  @override
  State<_AddSheet> createState() => _AddSheetState();
}

class _AddSheetState extends State<_AddSheet> {
  Timer? _debounce;
  Future<List<MediaTitle>>? _results;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _search(String q) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() => _results = q.trim().length < 2
          ? null
          : context.read<ContentRepository>().search(q.trim(), null));
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final mine = widget.loved ? s.tasteSeeds : s.tasteDisliked;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.75,
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: TextField(
                autofocus: true,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: widget.loved
                      ? 'A show or movie you love'
                      : 'A show or movie that’s not for you',
                ),
                onChanged: _search,
              ),
            ),
            Expanded(
              child: FutureBuilder<List<MediaTitle>>(
                future: _results,
                builder: (c, snap) {
                  if (_results == null) return const SizedBox.shrink();
                  if (snap.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final list = snap.data ?? const <MediaTitle>[];
                  if (list.isEmpty) {
                    return Center(
                        child: Text('No matches', style: AppTextStyles.subtitle));
                  }
                  return ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (c, i) {
                      final t = list[i];
                      final added = mine.contains(t.id);
                      return ListTile(
                        leading: Poster(
                            width: 40, height: 60, imageAsset: t.poster, label: t.name),
                        title: Text(t.name, style: AppTextStyles.body),
                        subtitle: Text(
                            [t.yearLine, t.kind == MediaKind.movie ? 'Movie' : 'Show']
                                .where((x) => x.isNotEmpty)
                                .join(' · '),
                            style: AppTextStyles.subtitle),
                        trailing: Icon(
                            added ? Icons.check_circle : Icons.add_circle_outline,
                            color: added ? AppColors.accent : AppColors.textMuted),
                        onTap: () {
                          HapticFeedback.selectionClick();
                          s.setTasteOpinion(t.id, added ? null : widget.loved);
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
