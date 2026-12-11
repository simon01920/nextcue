import '../models/models.dart';

/// Repository interface — the seam the Extend stage swaps for live TVDB/AniList.
/// The UI depends only on this, never on a concrete source.
abstract class ContentRepository {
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

  /// The community rating (0-10) and vote count, when known.
  Future<(double, int)?> communityRating(String titleId) => Future.value(null);

  /// Titles people are waiting for (not yet out), when known.
  Future<List<MediaTitle>> anticipated(MediaKind kind) =>
      Future.value(const []);
  Future<List<MediaTitle>> trending(MediaKind kind);
  Future<List<MediaTitle>> topForYou();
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
