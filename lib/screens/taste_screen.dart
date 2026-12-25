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
import '../widgets/common.dart';
import '../widgets/poster.dart';

/// Quiz genres: label and emoji. Labels double as Trakt genre names
/// (TvdbRepository.popularIn maps the odd one out).
const tasteGenreOptions = [
  ('Drama', '🎭'), ('Comedy', '😂'), ('Crime', '🕵️'), ('Thriller', '😰'),
  ('Sci-Fi', '🚀'), ('Fantasy', '🐉'), ('Anime', '🍥'), ('Action', '💥'),
  ('Mystery', '🔍'), ('Horror', '👻'), ('Romance', '💘'), ('Animation', '✏️'),
  ('Documentary', '🎥'), ('Reality', '📺'), ('Family', '👨‍👩‍👧'),
  ('History', '🏛️'), ('War', '🪖'), ('Western', '🤠'),
];

/// The one-time taste quiz a new account sees: genres, then titles they
/// love. Each pick brings three similar titles in (popping in next to it),
/// so a pick of romance anime surfaces more romance anime; once the picks
/// say enough ([tasteConfidence] reaches 1) no more are added. Afterwards
/// the answers are edited on the taste profile (/taste/profile).
class TasteScreen extends StatefulWidget {
  const TasteScreen({super.key});
  @override
  State<TasteScreen> createState() => _TasteScreenState();
}

class _TasteScreenState extends State<TasteScreen> {
  int _page = 0;
  late final Set<String> _genres = {...context.read<AppState>().tasteGenres};
  final List<String> _picked = [];
  final List<MediaTitle> _pool = [];
  final Set<String> _fresh = {}; // pop in when first shown
  final Set<String> _expanded = {};
  final Map<String, String> _because = {}; // added id -> picked title's name
  bool _loading = true;
  String? _loadedKey; // genres the pool holds titles for
  String? _loadingKey; // genres being fetched
  Timer? _debounce;

  ContentRepository get _repo => context.read<ContentRepository>();

  @override
  void initState() {
    super.initState();
    // Start now, while the genres are chosen, so the titles are there by
    // the time the second page opens.
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadPool());
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  double get _confidence {
    final genres = <String>{
      for (final t in _pool)
        if (_picked.contains(t.id)) ...t.genres.map(canonGenre),
    };
    return tasteConfidence(
        picks: _picked.length,
        genresCovered: genres.length,
        hasQuizGenres: _genres.isNotEmpty);
  }

  bool get _enough => _confidence >= 1;

  Future<void> _loadPool() async {
    final genres = _genres.toList()..sort();
    final key = genres.join(',');
    if (key == _loadedKey || key == _loadingKey) return;
    _loadingKey = key;
    // Titles fetched for other genres must not be tappable on the picks page.
    if (_page == 1) setState(() => _loading = true);
    // One list per genre and kind, so Anime + Action shows anime *and*
    // action instead of whatever "anime or action" Trakt ranks first.
    final lists = await Future.wait([
      for (final String? g in genres.isEmpty ? const <String?>[null] : genres.take(6))
        for (final kind in MediaKind.values)
          _repo
              .popularIn(kind, [if (g != null) g])
              .catchError((Object _) => <MediaTitle>[]),
    ]);
    if (!mounted || key != _loadingKey) return;
    _loadingKey = null;
    _loadedKey = key;
    // Round-robin: every chosen genre and both kinds are on the first screen.
    final out = <MediaTitle>[];
    final have = <String>{};
    for (var i = 0; i < 18 && out.length < 36; i++) {
      for (final l in lists) {
        if (i < l.length && l[i].poster != null && have.add(l[i].id)) {
          out.add(l[i]);
        }
      }
    }
    setState(() {
      // Picks (and the suggestions they brought) stay, in place.
      final kept = _pool
          .where((t) => _picked.contains(t.id) || _because.containsKey(t.id))
          .toList();
      final ids = kept.map((t) => t.id).toSet();
      _pool
        ..clear()
        ..addAll(kept)
        ..addAll(out.where((t) => ids.add(t.id)));
      _loading = false;
    });
  }

  void _toggleGenre(String g, bool on) {
    HapticFeedback.selectionClick();
    setState(() => on ? _genres.add(g) : _genres.remove(g));
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), _loadPool);
  }

  void _togglePick(MediaTitle t) {
    HapticFeedback.selectionClick();
    final on = !_picked.contains(t.id);
    setState(() => on ? _picked.add(t.id) : _picked.remove(t.id));
    if (on && !_enough && _expanded.add(t.id)) _expand(t);
  }

  /// Adds three titles like [t] right after it: Trakt's related titles,
  /// topped up with popular ones in [t]'s genres when those run short.
  Future<void> _expand(MediaTitle t) async {
    Future<List<MediaTitle>> safe(Future<List<MediaTitle>> f) =>
        f.catchError((Object _) => <MediaTitle>[]);
    final add = <MediaTitle>[];
    void take(List<MediaTitle> from) {
      final have = {..._pool.map((x) => x.id), ...add.map((x) => x.id)};
      add.addAll(from
          .where((m) => m.poster != null && !have.contains(m.id))
          .take(3 - add.length));
    }

    take(await safe(_repo.similar(t.id, limit: 12)));
    if (add.length < 3 && t.genres.isNotEmpty) {
      take(await safe(_repo.popularIn(t.kind, t.genres.take(2).toList())));
    }
    if (!mounted || _enough) return;
    // Drop any that reached the pool meanwhile.
    add.removeWhere((m) => _pool.any((x) => x.id == m.id));
    final at = _pool.indexWhere((x) => x.id == t.id);
    if (add.isEmpty || at < 0) return;
    setState(() {
      _pool.insertAll(at + 1, add);
      for (final m in add) {
        _fresh.add(m.id);
        _because[m.id] = t.name;
      }
    });
  }

  void _finish({bool skipped = false}) {
    context.read<AppState>().saveTaste(
          genres: skipped ? const [] : _genres.toList(),
          seeds: skipped ? const [] : _picked,
        );
    if (context.canPop()) {
      context.pop();
    } else {
      // A link opened before this account existed waits behind the quiz.
      context.go(GoRouterState.of(context).uri.queryParameters['from'] ??
          '/explore/discover');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ContentColumn(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg, AppSpacing.md, AppSpacing.sm, 0),
                child: Row(children: [
                  for (var i = 0; i < 2; i++)
                    Expanded(
                      child: AnimatedContainer(
                        duration: AppMotion.fast,
                        height: 4,
                        margin: const EdgeInsets.only(right: AppSpacing.xs),
                        decoration: BoxDecoration(
                          color: i <= _page
                              ? AppColors.accent
                              : AppColors.borderSubtle,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  TextButton(
                      onPressed: () => _finish(skipped: true),
                      child: const Text('Skip')),
                ]),
              ),
              Expanded(child: _page == 0 ? _genrePage() : _titlePage()),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(children: [
                  if (_page == 1)
                    TextButton(
                        onPressed: () => setState(() => _page = 0),
                        child: const Text('Back')),
                  const Spacer(),
                  ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 200),
                    child: BrandButton(
                      expand: false,
                      label: _page == 0 ? 'NEXT' : 'SHOW MY PICKS',
                      onTap: _page == 0
                          ? () {
                              _debounce?.cancel();
                              setState(() => _page = 1);
                              _loadPool();
                            }
                          : _finish,
                    ),
                  ),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(String title, String sub) => Padding(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.screenTitle),
            const SizedBox(height: AppSpacing.xs),
            Text(sub,
                style: AppTextStyles.body
                    .copyWith(color: AppColors.textSecondary)),
          ],
        ),
      );

  Widget _genrePage() {
    return ListView(
      children: [
        _header('What do you like to watch?',
            'Pick as many as you like. It shapes what NextCue recommends.'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final (g, emoji) in tasteGenreOptions)
                FilterChip(
                  label: Text('$emoji  $g'),
                  selected: _genres.contains(g),
                  showCheckmark: false,
                  selectedColor: AppColors.accent,
                  labelStyle: AppTextStyles.body.copyWith(
                      color: _genres.contains(g)
                          ? AppColors.accentInk
                          : AppColors.textPrimary),
                  backgroundColor: AppColors.surface,
                  shape: StadiumBorder(
                      side: BorderSide(
                          color: _genres.contains(g)
                              ? AppColors.accent
                              : AppColors.borderSubtle)),
                  onSelected: (on) => _toggleGenre(g, on),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _meter() {
    final c = _confidence;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(_enough ? Icons.check_circle : Icons.auto_awesome,
                size: 16, color: AppColors.accent),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                _enough
                    ? 'That’s plenty. We’ve got a feel for your taste.'
                    : _picked.isEmpty
                        ? 'Tap a title and we’ll suggest a few like it.'
                        : 'Taste profile ${(c * 100).round()}%. Keep going or finish any time.',
                style: AppTextStyles.subtitle,
              ),
            ),
          ]),
          const SizedBox(height: AppSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: c),
              duration: AppMotion.fast,
              builder: (_, v, __) => LinearProgressIndicator(
                value: v,
                minHeight: 4,
                color: AppColors.accent,
                backgroundColor: AppColors.borderSubtle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _titlePage() {
    const grid = SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 130,
      childAspectRatio: 2 / 3.3,
      crossAxisSpacing: AppSpacing.sm,
      mainAxisSpacing: AppSpacing.sm,
    );
    return CustomScrollView(slivers: [
      SliverToBoxAdapter(
        child: _header('Pick a few you love',
            'Tap shows and movies you enjoyed. ${_picked.isEmpty ? 'Three or more works best.' : '${_picked.length} picked.'}'),
      ),
      SliverToBoxAdapter(child: _meter()),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        sliver: _loading
            // Placeholders in the grid's shape instead of a spinner.
            ? SliverGrid(
                gridDelegate: grid,
                delegate: SliverChildBuilderDelegate(
                  childCount: 12,
                  (c, i) => const Column(children: [
                    Expanded(child: Poster(radius: AppRadius.md)),
                    SizedBox(height: 18),
                  ]),
                ),
              )
            : SliverGrid(
                gridDelegate: grid,
                delegate: SliverChildBuilderDelegate(
                  childCount: _pool.length,
                  findChildIndexCallback: (key) {
                    final i = _pool.indexWhere(
                        (t) => key == ValueKey(t.id));
                    return i < 0 ? null : i;
                  },
                  (context, i) => _tile(_pool[i]),
                ),
              ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),
    ]);
  }

  Widget _tile(MediaTitle t) {
    final on = _picked.contains(t.id);
    final tile = Semantics(
      button: true,
      selected: on,
      label: t.name,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => _togglePick(t),
        child: Column(children: [
          Expanded(
            child: AnimatedScale(
              scale: on ? 0.94 : 1,
              duration: AppMotion.fast,
              child: Stack(fit: StackFit.expand, children: [
                Poster(imageAsset: t.poster, radius: AppRadius.md, label: t.name),
                AnimatedContainer(
                  duration: AppMotion.fast,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(
                        color: on ? AppColors.accent : Colors.transparent,
                        width: 3),
                    color: on ? AppColors.accent.withValues(alpha: 0.25) : null,
                  ),
                ),
                if (on)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: CircleAvatar(
                      radius: 12,
                      backgroundColor: AppColors.accent,
                      child:
                          Icon(Icons.check, size: 16, color: AppColors.accentInk),
                    ),
                  ),
              ]),
            ),
          ),
          const SizedBox(height: 4),
          Text(t.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.microCaps),
        ]),
      ),
    );
    if (!_fresh.contains(t.id)) return KeyedSubtree(key: ValueKey(t.id), child: tile);
    // A suggestion that just arrived pops in.
    return TweenAnimationBuilder<double>(
      key: ValueKey(t.id),
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutBack,
      builder: (_, v, child) => Opacity(
        opacity: v.clamp(0, 1),
        child: Transform.scale(scale: 0.6 + 0.4 * v, child: child),
      ),
      child: Tooltip(message: 'Like ${_because[t.id]}', child: tile),
    );
  }
}
