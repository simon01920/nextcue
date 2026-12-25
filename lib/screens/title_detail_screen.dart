import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/countries.dart';
import '../l10n/l10n.dart';
import '../data/repository.dart';
import '../models/models.dart';
import '../services/api_cache.dart';
import '../services/justwatch_api.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/ad_slot.dart';
import '../widgets/brand.dart';
import '../widgets/common.dart';
import '../widgets/half_star_rating.dart';
import '../widgets/poster.dart';
import '../widgets/remove_titles.dart';
import '../widgets/top_tabs.dart';

class TitleDetailScreen extends StatefulWidget {
  final String titleId;
  final MediaKind kind;
  final String initialTab;
  const TitleDetailScreen({
    super.key,
    required this.titleId,
    required this.kind,
    this.initialTab = 'about',
  });

  @override
  State<TitleDetailScreen> createState() => _TitleDetailScreenState();
}

class _TitleDetailScreenState extends State<TitleDetailScreen> {
  late int _tab = widget.initialTab == 'episodes' ? 1 : 0;

  @override
  Widget build(BuildContext context) {
    final repo = context.read<ContentRepository>();
    return Scaffold(
      body: ContentColumn(
        child: FutureBuilder<MediaTitle>(
          future: repo.titleById(widget.titleId),
          builder: (context, snap) {
            if (!snap.hasData) {
              return Center(
                  child: CircularProgressIndicator(color: AppColors.accent));
            }
            final title = snap.data!;
            final tabs = title.isShow
                ? [caps(l10n.about), caps(l10n.episodes)]
                : [caps(l10n.about), caps(l10n.more)];
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _Banner(title: title)),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _TabsHeader(
                    tabs: tabs,
                    index: _tab,
                    onChanged: (i) => setState(() => _tab = i),
                  ),
                ),
                if (_tab == 0)
                  _AboutTab(title: title, repo: repo)
                else if (title.isShow)
                  _EpisodesTab(title: title)
                else
                  SliverToBoxAdapter(
                      child: _MoreTab(title: title)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  final MediaTitle title;
  const _Banner({required this.title});
  @override
  Widget build(BuildContext context) {
    final appState = context.read<AppState>();
    final banner = context.select((AppState a) => a.bannerOverride(title.id));
    return SizedBox(
      height: AppLayout.bannerExpanded,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Poster(
              radius: 0,
              imageAsset: banner ?? title.banner,
              label: title.name),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, AppColors.bannerScrim],
              ),
            ),
          ),
          Positioned(
            top: AppSpacing.sm,
            left: AppSpacing.xs,
            child: IconButton(
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
              onPressed: () => context.pop(),
            ),
          ),
          Positioned(
            top: AppSpacing.sm,
            right: AppSpacing.xs,
            child: IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.white),
              onPressed: () => _overflow(context, appState),
            ),
          ),
          Positioned(
            left: AppSpacing.md,
            bottom: AppSpacing.md,
            right: AppSpacing.md,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title.name,
                          style: AppTextStyles.screenTitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                      Text(title.metaLine, style: AppTextStyles.subtitle),
                    ],
                  ),
                ),
                if (title.scorePercent != null)
                  Row(
                    children: [
                      const _TLogo(),
                      const SizedBox(width: AppSpacing.xs),
                      Text('${title.scorePercent!.toInt()}%',
                          style: AppTextStyles.rowTitleList
                              .copyWith(color: AppColors.accent)),
                    ],
                  )
                else
                  _CommunityRating(titleId: title.id),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _statusLabel(TrackStatus? s) => switch (s) {
        TrackStatus.watching => l10n.watching,
        TrackStatus.planToWatch => l10n.watchLater,
        TrackStatus.stopped => l10n.stopped,
        TrackStatus.completed => l10n.completed,
        null => l10n.notAdded,
      };

  void _overflow(BuildContext context, AppState appState) {
    final status = appState.statusOf(title.id);
    final fav = appState.isFavorite(title.id);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceElevated,
      builder: (c) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  Text(_statusLabel(status),
                      style: AppTextStyles.rowTitleList),
                  const SizedBox(height: AppSpacing.xs),
                  Container(height: 3, width: 72, color: AppColors.accent),
                ],
              ),
            ),
            if (status != TrackStatus.watching)
              _sheetItem(c, Icons.play_circle_outline, l10n.startWatching,
                  () => appState.setStatus(title.id, TrackStatus.watching)),
            _sheetItem(c, Icons.edit, l10n.customize, () => _customize(context)),
            _sheetItem(
                c,
                fav ? Icons.favorite : Icons.favorite_border,
                fav ? l10n.takeOffShelf : l10n.addToShelf,
                () {
              if (!appState.toggleFavorite(title.id)) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  backgroundColor: AppColors.surfaceElevated,
                  behavior: SnackBarBehavior.floating,
                  content: Text(
                    l10n.shelfFull(AppState.favoriteLimitFree),
                    style: AppTextStyles.body,
                  ),
                ));
              }
            }),
            _sheetItem(c, Icons.schedule, l10n.watchLater,
                () => appState.setStatus(title.id, TrackStatus.planToWatch)),
            _sheetItem(c, Icons.cancel_outlined, l10n.stopWatching,
                () => appState.setStatus(title.id, TrackStatus.stopped)),
            _sheetItem(
                c,
                Icons.remove_circle_outline,
                title.isShow ? l10n.removeShow : l10n.removeMovie,
                () => confirmRemoveTitles(context, [title.id])),
            _sheetItem(c, Icons.ios_share, l10n.share, () {
              Clipboard.setData(ClipboardData(
                  text: l10n.shareTitle(title.name)));
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  duration: const Duration(seconds: 2),
                  content: Text(l10n.copied)));
            }),
          ],
        ),
      ),
    );
  }

  void _customize(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surfaceElevated,
      builder: (c) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _sheetItem(c, Icons.image, l10n.changePoster,
                () => _artworkPicker(context, poster: true)),
            _sheetItem(c, Icons.panorama, l10n.changeBanner,
                () => _artworkPicker(context, poster: false)),
          ],
        ),
      ),
    );
  }

  void _artworkPicker(BuildContext context, {required bool poster}) {
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => _ArtworkPicker(title: title, poster: poster),
    ));
  }

  Widget _sheetItem(
      BuildContext c, IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textPrimary),
      title: Text(label, style: AppTextStyles.body),
      onTap: () {
        Navigator.pop(c);
        // Defer to the next frame so a nested sheet/route (Customize →
        // pickers) opens *after* this sheet finishes popping, instead of
        // racing the dismiss animation and being swallowed.
        WidgetsBinding.instance.addPostFrameCallback((_) => onTap());
      },
    );
  }
}

class _TLogo extends StatelessWidget {
  const _TLogo();
  @override
  Widget build(BuildContext context) => const BingelyMark(size: 18);
}

class _TabsHeader extends SliverPersistentHeaderDelegate {
  final List<String> tabs;
  final int index;
  final ValueChanged<int> onChanged;
  _TabsHeader(
      {required this.tabs, required this.index, required this.onChanged});
  @override
  double get minExtent => AppLayout.topTabBarHeight;
  @override
  double get maxExtent => AppLayout.topTabBarHeight;
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    return ColoredBox(
      color: AppColors.bgPrimary,
      child: TopTabs(labels: tabs, index: index, onChanged: onChanged),
    );
  }

  @override
  bool shouldRebuild(covariant _TabsHeader old) => old.index != index;
}

class _AboutTab extends StatelessWidget {
  final MediaTitle title;
  final ContentRepository repo;
  const _AboutTab({required this.title, required this.repo});
  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        _WhereToWatch(title: title),
        const Divider(),
        _Survey(title: title),
        const Divider(),
        _ShowInfo(title: title),
        const AdSlot(placement: 'title_about'),
        if (title.cast.isNotEmpty) ...[
          SectionHeader(l10n.cast),
          _CastRail(cast: title.cast),
        ],
        SectionHeader(l10n.peopleAlsoWatched,
            onMore: () => context.push(
                '/browse?kind=${title.isShow ? 'show' : 'movie'}')),
        _AlsoWatchedRail(repo: repo),
        _CommentsRow(title: title),
        const SizedBox(height: AppSpacing.xl),
      ]),
    );
  }
}

class _WhereToWatch extends StatefulWidget {
  final MediaTitle title;
  const _WhereToWatch({required this.title});
  @override
  State<_WhereToWatch> createState() => _WhereToWatchState();
}

class _WhereToWatchState extends State<_WhereToWatch> {
  late final Future<List<WatchOffer>?> _offers = watchOffersFor(context, widget.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.whereToWatch,
              style: AppTextStyles.sectionHeader.copyWith(fontSize: 18)),
          const SizedBox(height: AppSpacing.sm),
          FutureBuilder<List<WatchOffer>?>(
            future: _offers,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return Text(l10n.lookingUp, style: AppTextStyles.subtitle);
              }
              final mine = context.watch<AppState>();
              final all = snap.data;
              // The user's own services first, marked as theirs.
              final offers = all == null
                  ? null
                  : [
                      ...all.where((o) => mine.hasService(o.service)),
                      ...all.where((o) => !mine.hasService(o.service)),
                    ];
              if (offers == null) {
                return Text(l10n.offersFailed,
                    style: AppTextStyles.subtitle);
              }
              if (offers.isEmpty) {
                return Text(l10n.notOnJustWatch(
                      countries[JustWatchApi.country] ?? JustWatchApi.country),
                    style: AppTextStyles.subtitle);
              }
              return SizedBox(
                height: AppLayout.providerSquare + 34,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: offers.length,
                  separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.md),
                  itemBuilder: (context, i) => _OfferTile(
                      offer: offers[i],
                      yours: mine.hasService(offers[i].service)),
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(l10n.dataFromJustWatch, style: AppTextStyles.microCaps),
        ],
      ),
    );
  }
}

/// Offers for [title] in the user's country, via JustWatch.
Future<List<WatchOffer>?> watchOffersFor(BuildContext context, MediaTitle title) {
  final year = int.tryParse(RegExp(r'\d{4}').firstMatch(title.yearLine)?[0] ?? '');
  return JustWatchApi(cache: context.read<ApiCache>())
      .offers(
          name: title.name, isShow: title.isShow, year: year, imdbId: title.imdbId);
}

class _OfferTile extends StatelessWidget {
  final WatchOffer offer;
  final bool yours;
  const _OfferTile({required this.offer, this.yours = false});
  static Map<String, String> get _types => {
        'FLATRATE': caps(l10n.offerStream),
        'FREE': caps(l10n.offerFree),
        'ADS': caps(l10n.offerFree),
        'RENT': caps(l10n.offerRent),
        'BUY': caps(l10n.offerBuy),
      };
  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${offer.service}, ${_types[offer.type] ?? offer.type}'
          '${yours ? ', ${l10n.offerYourService}' : ''}',
      child: GestureDetector(
        onTap: offer.url.isEmpty
            ? null
            : () => launchUrl(Uri.parse(offer.url), mode: LaunchMode.externalApplication),
        child: Column(
          children: [
            Poster(
                width: AppLayout.providerSquare,
                height: AppLayout.providerSquare,
                radius: AppRadius.md,
                imageAsset: offer.iconUrl,
                label: offer.service),
            const SizedBox(height: AppSpacing.xs),
            Text(yours ? caps(l10n.offerYours) : (_types[offer.type] ?? offer.type),
                style: AppTextStyles.microCaps.copyWith(
                    color: yours ? AppColors.success : null)),
          ],
        ),
      ),
    );
  }
}

/// Two quick questions per title; answers are saved and synced.
class _Survey extends StatelessWidget {
  final MediaTitle title;
  const _Survey({required this.title});
  @override
  Widget build(BuildContext context) {
    final isShow = title.isShow;
    final appState = context.watch<AppState>();
    final interests = appState.answersOf(title.id, 'interests');
    final recommend = appState.answerOf(title.id, 'recommend');
    const interestOptions = [
      'THE CAST', 'THE PREMISE', 'THE CREATORS', 'THE NETWORK/PLATFORM',
      'THE FRANCHISE OR UNIVERSE', 'THE REVIEWS', 'A FRIEND RECOMMENDED IT',
    ];
    Widget chip(String label, bool on, VoidCallback onTap) => Semantics(
          button: true,
          selected: on,
          child: GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              onTap();
            },
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm + 2),
              decoration: BoxDecoration(
                color: on ? AppColors.surfaceElevated : AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: on ? Border.all(color: AppColors.accent) : null,
              ),
              child: Text(answerLabel(label),
                textAlign: TextAlign.center,
                style: AppTextStyles.captionCaps.copyWith(
                      color: on ? AppColors.accentAlt : AppColors.textPrimary)),
            ),
          ),
        );
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          Text(caps(isShow ? l10n.askInterestShow : l10n.askInterestMovie),
              textAlign: TextAlign.center, style: AppTextStyles.captionCaps),
          Text(l10n.pickAny, style: AppTextStyles.microCaps),
          const SizedBox(height: AppSpacing.md),
          for (final o in interestOptions)
            chip(isShow || o != 'THE NETWORK/PLATFORM' ? o : 'THE STUDIO',
                interests.contains(o),
                () => context.read<AppState>().toggleAnswer(title.id, 'interests', o)),
          const SizedBox(height: AppSpacing.lg),
          Text(caps(l10n.askRecommend), style: AppTextStyles.captionCaps),
          const SizedBox(height: AppSpacing.md),
          for (final o in const ['YES', 'MAYBE', 'NO'])
            chip(o, recommend == o,
                () => context.read<AppState>().setAnswer(
                    title.id, 'recommend', recommend == o ? null : o)),
        ],
      ),
    );
  }
}

/// The count comes in thousands.
String _thousands(int k) => NumberFormat.compact().format(k * 1000);

class _ShowInfo extends StatelessWidget {
  final MediaTitle title;
  const _ShowInfo({required this.title});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title.isShow ? l10n.showInfo : l10n.movieInfo,
              style: AppTextStyles.sectionHeader.copyWith(fontSize: 18)),
          const SizedBox(height: AppSpacing.xs),
          Text('${title.yearLine} • ${title.genres.map(genreLabel).join(', ')}',
              style: AppTextStyles.subtitle),
          const SizedBox(height: AppSpacing.sm),
          if (title.starRating != null)
            Row(
              children: [
                const _TLogo(),
                const SizedBox(width: AppSpacing.sm),
                for (var i = 0; i < 5; i++)
                  Icon(Icons.star, size: 14, color: AppColors.accent),
                const SizedBox(width: AppSpacing.xs),
                Text('${title.starRating}/5', style: AppTextStyles.subtitle),
              ],
            ),
          const SizedBox(height: AppSpacing.md),
          if (title.synopsis != null)
            Text(title.synopsis!, style: AppTextStyles.body),
          if (title.addedByCount != null) ...[
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Icon(Icons.people, size: 18, color: AppColors.textMuted),
                const SizedBox(width: AppSpacing.sm),
                Text(title.isShow
                    ? l10n.addedByShow(_thousands(title.addedByCount!))
                    : l10n.addedByMovie(_thousands(title.addedByCount!)),
                    style: AppTextStyles.subtitle),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _CastRail extends StatelessWidget {
  final List<CastMember> cast;
  const _CastRail({required this.cast});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        itemCount: cast.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (c, i) {
          final m = cast[i];
          return SizedBox(
            width: AppLayout.castCardW,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Poster(
                    width: AppLayout.castPhoto,
                    height: AppLayout.castPhoto,
                    radius: AppRadius.sm,
                    imageAsset: m.photo,
                    label: m.name),
                const SizedBox(height: AppSpacing.xs),
                Text(m.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.subtitle
                        .copyWith(color: AppColors.textPrimary)),
                Text(m.role.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.microCaps),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _AlsoWatchedRail extends StatelessWidget {
  final ContentRepository repo;
  const _AlsoWatchedRail({required this.repo});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppLayout.railPosterH,
      child: FutureBuilder<List<MediaTitle>>(
        future: repo.trending(MediaKind.show),
        builder: (context, snap) {
          if (!snap.hasData) return const SizedBox.shrink();
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            itemCount: snap.data!.length,
            separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
            itemBuilder: (c, i) => Stack(
              children: [
                Poster(
                    width: AppLayout.railPosterW,
                    height: AppLayout.railPosterH,
                    imageAsset: snap.data![i].poster,
                    label: snap.data![i].name),
                Positioned(
                  top: 4,
                  right: 4,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                        color: AppColors.accent, shape: BoxShape.circle),
                    child: Icon(Icons.check,
                        size: 16, color: AppColors.accentInk),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Trakt's community rating ("8.9 ★ · 12.3k votes"); nothing until it
/// loads, or when Trakt has none.
class _CommunityRating extends StatefulWidget {
  final String titleId;
  const _CommunityRating({required this.titleId});
  @override
  State<_CommunityRating> createState() => _CommunityRatingState();
}

class _CommunityRatingState extends State<_CommunityRating> {
  late final Future<(double, int)?> _future = context
      .read<ContentRepository>()
      .communityRating(widget.titleId)
      .catchError((Object _) => null);

  static String _count(int n) => NumberFormat.compact().format(n);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<(double, int)?>(
      future: _future,
      builder: (context, snap) {
        final r = snap.data;
        if (r == null) return const SizedBox.shrink();
        final (rating, votes) = r;
        return Semantics(
          label: l10n.traktRating(rating.toStringAsFixed(1), votes),
          excludeSemantics: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(mainAxisSize: MainAxisSize.min, children: [
                Text(rating.toStringAsFixed(1),
                    style: AppTextStyles.rowTitleList
                        .copyWith(color: AppColors.accent)),
                const SizedBox(width: 2),
                Icon(Icons.star, size: 16, color: AppColors.accent),
              ]),
              Text('Trakt · ${_count(votes)}',
                  style: AppTextStyles.microCaps),
            ],
          ),
        );
      },
    );
  }
}

class _CommentsRow extends StatelessWidget {
  final MediaTitle title;
  const _CommentsRow({required this.title});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push('/series/${title.id}/reviews'),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Expanded(
                child: Text(l10n.comments,
                    style: AppTextStyles.sectionHeader.copyWith(fontSize: 18))),
            Icon(Icons.chevron_right, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}

class _EpisodesTab extends StatefulWidget {
  final MediaTitle title;
  const _EpisodesTab({required this.title});
  @override
  State<_EpisodesTab> createState() => _EpisodesTabState();
}

class _EpisodesTabState extends State<_EpisodesTab> {
  final Set<int> _open = {}; // expanded season numbers

  @override
  Widget build(BuildContext context) {
    final title = widget.title;
    // One flat lazy list (season headers + the open seasons' episodes): an
    // open 100-episode season builds, and loads thumbnails for, only the
    // rows on screen instead of all of them at once.
    final rows = <Widget Function()>[
      () => Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Text(l10n.continueTracking,
                style: AppTextStyles.rowTitleList),
          ),
      () => _ContinueRail(title: title),
      () => Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Expanded(
                    child: Text(l10n.allEpisodes,
                        style: AppTextStyles.rowTitleList)),
                Icon(Icons.check_circle_outline, color: AppColors.textMuted),
              ],
            ),
          ),
      for (final s in title.seasons) ...[
        () => _SeasonGroup(
              key: ValueKey('season-${s.number}'),
              season: s,
              expanded: _open.contains(s.number),
              onToggle: () => setState(() =>
                  _open.contains(s.number) ? _open.remove(s.number) : _open.add(s.number)),
            ),
        if (_open.contains(s.number))
          for (final ep in s.episodes)
            () => _EpisodeRowExpanded(
                key: ValueKey(ep.id), title: title, ep: ep),
      ],
      () => const SizedBox(height: AppSpacing.xl),
    ];
    return SliverList.builder(
      itemCount: rows.length,
      itemBuilder: (context, i) => rows[i](),
    );
  }
}

class _ContinueRail extends StatelessWidget {
  final MediaTitle title;
  const _ContinueRail({required this.title});
  @override
  Widget build(BuildContext context) {
    final eps = title.seasons.isEmpty ? <EpisodeRef>[] : title.seasons.first.episodes;
    final slice = eps.length > 3 ? eps.sublist(eps.length - 3) : eps;
    return SizedBox(
      height: 88,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        itemCount: slice.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (c, i) {
          final ep = slice[i];
          return Container(
            width: 300,
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              children: [
                Poster(
                    width: 72,
                    height: 72,
                    imageAsset: title.poster,
                    label: title.name),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(ep.codeWithAbs,
                          style: AppTextStyles.rowTitle.copyWith(fontSize: 16)),
                      Text(ep.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.subtitle),
                    ],
                  ),
                ),
                _EpCheck(episodeId: ep.id),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SeasonGroup extends StatelessWidget {
  final SeasonRef season;
  final bool expanded;
  final VoidCallback onToggle;
  const _SeasonGroup({
    super.key,
    required this.season,
    required this.expanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final s = season;
    // Counts come from AppState (the live source of truth), not the model's
    // seed flags — otherwise the header and progress bar never move when you
    // tick episodes off. select: only this season's count rebuilds it.
    final ids = [for (final e in s.episodes) e.id];
    final watched = context
        .select((AppState a) => ids.where(a.isWatched).length);
    final total = ids.length;
    final allWatched = total > 0 && watched == total;
    final progress = total == 0 ? 0.0 : watched / total;

    return Column(
      children: [
        InkWell(
          onTap: onToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md, vertical: AppSpacing.md),
            child: Row(
              children: [
                Text(s.label, style: AppTextStyles.rowTitle),
                const SizedBox(width: AppSpacing.xs),
                Icon(expanded ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.textPrimary),
                const Spacer(),
                Text('$watched/$total', style: AppTextStyles.microCaps),
                const SizedBox(width: AppSpacing.md),
                // Season-level toggle: marks the whole season watched, or
                // clears it when everything is already ticked.
                WatchCheck(
                  key: Key('seasonCheck-${s.number}'),
                  watched: allWatched,
                  onTap: total == 0
                      ? null
                      : () {
                          HapticFeedback.mediumImpact();
                          context
                              .read<AppState>()
                              .setManyWatched(ids, !allWatched);
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(SnackBar(
                              duration: const Duration(seconds: 2),
                              content: Text(allWatched
                                  ? l10n.markedUnwatchedX(s.label)
                                  : l10n.markedWatchedX(s.label)),
                            ));
                        },
                ),
              ],
            ),
          ),
        ),
        WatchProgressBar(progress),
      ],
    );
  }
}

class _EpisodeRowExpanded extends StatelessWidget {
  final MediaTitle title;
  final EpisodeRef ep;
  const _EpisodeRowExpanded({super.key, required this.title, required this.ep});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push('/series/${title.id}/episode/${ep.id}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        child: Row(
          children: [
            Poster(
                width: 88,
                height: 60,
                imageAsset: ep.still ?? title.banner ?? title.poster,
                label: title.name),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ep.codeWithAbs,
                      style: AppTextStyles.rowTitle.copyWith(fontSize: 16)),
                  Text(ep.title, style: AppTextStyles.subtitle),
                ],
              ),
            ),
            _EpCheck(episodeId: ep.id),
          ],
        ),
      ),
    );
  }
}

class _EpCheck extends StatelessWidget {
  final String episodeId;
  const _EpCheck({required this.episodeId});
  @override
  Widget build(BuildContext context) {
    // AppState alone decides watched-ness. OR-ing the model's seed flag in
    // here used to pin seeded episodes to "watched" forever: the tap wrote
    // false, the flag forced true again, and the control looked dead.
    final watched = context.select((AppState a) => a.isWatched(episodeId));
    return WatchCheck(
      watched: watched,
      onTap: () =>
          context.read<AppState>().setWatched(episodeId, !watched),
    );
  }
}

class _MoreTab extends StatefulWidget {
  final MediaTitle title;
  const _MoreTab({required this.title});
  @override
  State<_MoreTab> createState() => _MoreTabState();
}

class _MoreTabState extends State<_MoreTab> {
  late final Future<List<WatchOffer>?> _offers = watchOffersFor(context, widget.title);

  @override
  Widget build(BuildContext context) {
    final id = widget.title.id;
    final appState = context.watch<AppState>();
    final where = appState.deviceOf(id);
    final rating = appState.ratingOf(id) ?? 0;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          Text(caps(l10n.whereWatched), style: AppTextStyles.captionCaps),
          const SizedBox(height: AppSpacing.md),
          FutureBuilder<List<WatchOffer>?>(
            future: _offers,
            builder: (context, snap) {
              final options = [
                for (final o in snap.data ?? const <WatchOffer>[])
                  (o.service, o.iconUrl, null as IconData?, false),
                ('THEATER', null, Icons.theaters, false),
                ('OTHER', null, Icons.more_horiz, false),
                ('UNOFFICIAL', null, Icons.block, true),
              ];
              return Wrap(
                alignment: WrapAlignment.center,
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: [
                  for (final (label, icon, glyph, red) in options)
                    _whereTile(label, icon, glyph, red, selected: where == label,
                        onTap: () => context.read<AppState>().setDevice(id, label)),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(caps(widget.title.isShow ? l10n.rateShow : l10n.rateMovie),
              style: AppTextStyles.captionCaps),
          const SizedBox(height: AppSpacing.sm),
          HalfStarRating(
            value: rating,
            label: widget.title.isShow ? l10n.showRating : l10n.movieRating,
            onChanged: (v) => context.read<AppState>().rate(id, v),
          ),
        ],
      ),
    );
  }

  Widget _whereTile(String label, String? iconUrl, IconData? glyph, bool red,
      {required bool selected, required VoidCallback onTap}) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: AppLayout.providerSquare + 8,
          child: Column(
            children: [
              Container(
                width: AppLayout.providerSquare,
                height: AppLayout.providerSquare,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: selected ? Border.all(color: AppColors.accent, width: 2) : null,
                ),
                child: iconUrl != null
                    ? Poster(imageAsset: iconUrl, label: label, radius: AppRadius.md)
                    : Icon(glyph,
                        color: red ? AppColors.unofficialRed : AppColors.textPrimary),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(answerLabel(label),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.microCaps),
            ],
          ),
        ),
      ),
    );
  }
}

/// Alternate-artwork picker backed by TVDB's artwork list; tapping an image
/// saves the choice to the signed-in account and applies it app-wide.
class _ArtworkPicker extends StatefulWidget {
  final MediaTitle title;
  final bool poster;
  const _ArtworkPicker({required this.title, required this.poster});
  @override
  State<_ArtworkPicker> createState() => _ArtworkPickerState();
}

class _ArtworkPickerState extends State<_ArtworkPicker> {
  late final Future<List<String>> _future = context
      .read<ContentRepository>()
      .artworkUrls(widget.title.id, posters: widget.poster);

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final current = widget.poster
        ? (appState.posterOverride(widget.title.id) ?? widget.title.poster)
        : (appState.bannerOverride(widget.title.id) ?? widget.title.banner);
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.poster ? l10n.changePoster : l10n.changeBanner)),
      body: FutureBuilder<List<String>>(
        future: _future,
        builder: (context, snap) {
          if (!snap.hasData) {
            return Center(
                child: CircularProgressIndicator(color: AppColors.accent));
          }
          final urls = snap.data!;
          if (urls.isEmpty) {
            return Center(
              child: Text(l10n.noArtwork,
                  style: AppTextStyles.body),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(AppSpacing.sm),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: widget.poster ? 4 : 2,
              childAspectRatio: widget.poster ? 2 / 3 : 16 / 9,
              crossAxisSpacing: AppSpacing.sm,
              mainAxisSpacing: AppSpacing.sm,
            ),
            itemCount: urls.length,
            itemBuilder: (c, i) {
              final url = urls[i];
              final selected = url == current;
              return GestureDetector(
                onTap: () {
                  final s = context.read<AppState>();
                  widget.poster
                      ? s.setPoster(widget.title.id, url)
                      : s.setBanner(widget.title.id, url);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    backgroundColor: AppColors.surfaceElevated,
                    content: Text(
                        widget.poster ? l10n.posterUpdated : l10n.bannerUpdated,
                        style: AppTextStyles.body),
                    duration: const Duration(seconds: 1),
                  ));
                },
                child: Stack(
                  children: [
                    Positioned.fill(
                        child: Poster(
                            imageAsset: url, label: widget.title.name)),
                    if (selected)
                      Positioned(
                        left: AppSpacing.xs,
                        bottom: AppSpacing.xs,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.xs, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.overlayScrim,
                            borderRadius:
                                BorderRadius.circular(AppRadius.xs),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.star,
                                  color: AppColors.accent, size: 14),
                              const SizedBox(width: 2),
                              Text(l10n.selected,
                                  style: AppTextStyles.microCaps.copyWith(
                                      color: AppColors.textPrimary)),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
