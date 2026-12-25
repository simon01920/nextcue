import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../data/repository.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/common.dart';
import '../widgets/poster.dart';
import '../widgets/remove_titles.dart';

Map<TrackStatus, String> get _statusLabel => {
  TrackStatus.watching: l10n.watching,
  TrackStatus.planToWatch: l10n.planToWatch,
  TrackStatus.stopped: l10n.stopped,
  TrackStatus.completed: l10n.completed,
};

/// Every show (or movie) in the library, full screen: a list with genres
/// and a short description, or a poster grid. Tick titles to remove them.
class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key, required this.kind});
  final MediaKind kind;
  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  bool _grid = false;
  final Set<String> _selected = {};

  bool get _movies => widget.kind == MediaKind.movie;
  String _count(int n) => _movies ? l10n.moviesCount(n) : l10n.showsCount(n);

  void _toggle(String id) {
    HapticFeedback.selectionClick();
    setState(() => _selected.contains(id) ? _selected.remove(id) : _selected.add(id));
  }

  void _open(MediaTitle t) =>
      context.push('/${_movies ? 'movie' : 'series'}/${t.id}');

  Future<void> _remove() async {
    if (await confirmRemoveTitles(context, _selected.toList()) && mounted) {
      setState(_selected.clear);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final prefix = _movies ? 'movie' : 'series';
    final ids = appState.trackedIds.where((i) => i.startsWith(prefix)).toList();
    _selected.retainAll(ids);
    final title = _movies ? l10n.movies : l10n.shows;

    return Scaffold(
      appBar: AppBar(
        title: Text(_selected.isEmpty
            ? '$title · ${ids.length}'
            : l10n.selectedCount(_selected.length)),
        leading: _selected.isEmpty
            ? BackButton(
                onPressed: () =>
                    context.canPop() ? context.pop() : context.go('/profile'))
            : IconButton(
                tooltip: l10n.clearSelection,
                icon: const Icon(Icons.close),
                onPressed: () => setState(_selected.clear)),
        actions: [
          IconButton(
            tooltip: _grid ? l10n.listView : l10n.tileView,
            icon: Icon(_grid ? Icons.view_list : Icons.grid_view),
            onPressed: () => setState(() => _grid = !_grid),
          ),
        ],
      ),
      body: ids.isEmpty
          ? EmptyState(
              title: _movies ? l10n.noMoviesYet : l10n.noShowsYet,
              subtitle: _movies ? l10n.addMoviesHint : l10n.addShowsHint,
              ctaLabel: caps(l10n.explore),
              onCta: () => context.go('/explore/discover'),
            )
          : _grid
              ? _gridView(ids)
              : _listView(ids, appState),
      bottomNavigationBar: _selected.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: BrandButton(
                  label: caps(l10n.removeTitles(_count(_selected.length))),
                  onTap: _remove,
                ),
              ),
            ),
    );
  }

  Widget _check(String id) {
    final on = _selected.contains(id);
    // Its own node: not merged into the row, which opens the title.
    return Semantics(
      container: true,
      checked: on,
      label: l10n.selectForRemoval,
      child: InkResponse(
        onTap: () => _toggle(id),
        radius: 24,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: AnimatedContainer(
            duration: AppMotion.fast,
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: on ? AppColors.accent : Colors.black45,
              border: Border.all(
                  color: on ? AppColors.accent : AppColors.textSecondary, width: 2),
            ),
            child: on
                ? Icon(Icons.check, size: 16, color: AppColors.accentInk)
                : null,
          ),
        ),
      ),
    );
  }

  Widget _listView(List<String> ids, AppState appState) {
    final repo = context.read<ContentRepository>();
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      itemCount: ids.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (c, i) => FutureBuilder<MediaTitle>(
        key: ValueKey(ids[i]),
        future: repo.titleById(ids[i]),
        builder: (c, snap) {
          final t = snap.data;
          final status = appState.statusOf(ids[i]);
          final watched = appState.watchedCountFor(ids[i]);
          return InkWell(
            onTap: t == null
                ? null
                : _selected.isNotEmpty
                    ? () => _toggle(ids[i])
                    : () => _open(t),
            onLongPress: () => _toggle(ids[i]),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md, AppSpacing.sm, 0, AppSpacing.sm),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Poster(
                    width: 64,
                    height: 96,
                    imageAsset: t == null
                        ? null
                        : (appState.posterOverride(t.id) ?? t.poster),
                    label: t?.name),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t?.name ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.rowTitle),
                      const SizedBox(height: 2),
                      Text(
                          [
                            if (t != null && t.yearLine.isNotEmpty) t.yearLine,
                            if (status != null) _statusLabel[status]!,
                            if (!_movies && watched > 0) l10n.watchedCount(watched),
                          ].join(' · '),
                          style: AppTextStyles.subtitle),
                      if (t != null && t.genres.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(t.genres.take(3).map(genreLabel).join(', '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.microCaps
                                .copyWith(color: AppColors.accentAlt)),
                      ],
                      if ((t?.synopsis ?? '').isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(t!.synopsis!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.subtitle.copyWith(fontSize: 12)),
                      ],
                    ],
                  ),
                ),
                _check(ids[i]),
              ]),
            ),
          );
        },
      ),
    );
  }

  Widget _gridView(List<String> ids) {
    final repo = context.read<ContentRepository>();
    final appState = context.read<AppState>();
    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 130,
        childAspectRatio: 2 / 3,
        crossAxisSpacing: AppSpacing.sm,
        mainAxisSpacing: AppSpacing.sm,
      ),
      itemCount: ids.length,
      itemBuilder: (c, i) => FutureBuilder<MediaTitle>(
        key: ValueKey(ids[i]),
        future: repo.titleById(ids[i]),
        builder: (c, snap) {
          final t = snap.data;
          final on = _selected.contains(ids[i]);
          return GestureDetector(
            onTap: t == null
                ? null
                : _selected.isNotEmpty
                    ? () => _toggle(ids[i])
                    : () => _open(t),
            onLongPress: () => _toggle(ids[i]),
            child: Stack(fit: StackFit.expand, children: [
              Semantics(button: true, label: t?.name ?? ''),
              Poster(
                  radius: AppRadius.md,
                  imageAsset: t == null
                      ? null
                      : (appState.posterOverride(t.id) ?? t.poster),
                  label: t?.name),
              AnimatedContainer(
                duration: AppMotion.fast,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(
                      color: on ? AppColors.accent : Colors.transparent, width: 3),
                  color: on ? Colors.black38 : null,
                ),
              ),
              Positioned(top: 0, right: 0, child: _check(ids[i])),
            ]),
          );
        },
      ),
    );
  }
}
