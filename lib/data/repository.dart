import '../models/models.dart';

/// Repository interface — the seam the Extend stage swaps for live TVDB/AniList.
/// The UI depends only on this, never on a concrete source.
abstract class ContentRepository {
  /// Drops loaded titles: their texts are in the old language.
  void languageChanged() {}

  Future<List<WatchlistEntry>> showWatchlist();
  Future<List<UpcomingItem>> showUpcoming();
  Future<List<MediaTitle>> movieWatchlist();
  Future<MediaTitle> titleById(String id);
  /// Comments on a title, or on one of its episodes ([episodeId]):
  /// most liked first, or [newest] first.
  Future<List<Comment>> comments(String titleId,
      {String? episodeId, bool newest = false});

  /// Replies to a comment (oldest first).
  Future<List<Comment>> replies(Comment parent) => Future.value(const []);

  /// Posts a comment on a title or episode, or a reply to [parent], as the
  /// connected Trakt user. Returns it as posted.
  Future<Comment> postComment(String titleId, String text,
          {String? episodeId, Comment? parent, bool spoiler = false}) =>
      Future.error(UnsupportedError('Comments need a Trakt connection.'));

  /// Likes or un-likes a comment as the connected Trakt user.
  Future<void> likeComment(Comment comment, {required bool like}) =>
      Future.value();

  /// The community rating (0-10) and vote count, when known.
  Future<(double, int)?> communityRating(String titleId) => Future.value(null);

  /// Titles people are waiting for (not yet out), when known.
  Future<List<MediaTitle>> anticipated(MediaKind kind) =>
      Future.value(const []);
  Future<List<MediaTitle>> trending(MediaKind kind);
  Future<List<MediaTitle>> topForYou();

  /// Movies picked for this user (taste + Trakt), like [topForYou].
  Future<List<MediaTitle>> moviesForYou();

  /// Titles like [titleId] (the taste quiz's "more like this"). Empty when
  /// nothing is known.
  Future<List<MediaTitle>> similar(String titleId, {int limit = 8}) =>
      Future.value(const []);

  /// Popular titles in any of [genres] (taste-quiz labels such as "Sci-Fi");
  /// trending when [genres] is empty or the source can't filter.
  Future<List<MediaTitle>> popularIn(MediaKind kind, List<String> genres) =>
      trending(kind);
  Future<List<GroupInfo>> groups();
  Future<GroupInfo> groupById(String id);
  Future<List<Person>> following();
  Future<UserProfile> profile();
  Future<List<StatRow>> statTable(String key);
  Future<List<MediaTitle>> search(String query, MediaKind? kind);

  /// Alternate artwork (poster or banner/background) URLs for the picker.
  Future<List<String>> artworkUrls(String titleId, {required bool posters}) =>
      Future.value(const []);

  /// Clear-logo + background art for the VHS favourites shelf.
  Future<BrandArt> brandArt(String titleId) =>
      Future.value(const BrandArt());
}
