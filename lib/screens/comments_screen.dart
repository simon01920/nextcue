import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../data/repository.dart';
import '../models/models.dart';
import '../services/auth_service.dart';
import '../services/demo_seed.dart' show demoEmail;
import '../services/trakt_api.dart';
import '../services/trakt_auth.dart';
import '../theme/tokens.dart';

/// Words in [text] (letters/digits runs), as Trakt counts them roughly.
int commentWords(String text) =>
    RegExp(r"[\p{L}\p{N}][\p{L}\p{N}'’-]*", unicode: true)
        .allMatches(text)
        .length;

/// Trakt's comment rules the app enforces before posting: at least 5
/// words. (English only and spoiler marking are shown as notices; nothing
/// app-specific is ever added to the text, or Trakt may block the app.)
String? commentProblem(String text) =>
    commentWords(text) < 5 ? l10n.commentMinWords : null;

/// Trakt turns comments of 200+ words into reviews.
bool isReview(String text) => commentWords(text) >= 200;

/// Writing needs a connected Trakt account: true when connected, otherwise
/// offers the Settings connect row and returns false.
Future<bool> ensureTraktConnected(BuildContext context) async {
  final trakt = context.read<TraktAuth>();
  String? email;
  try {
    email = context.read<AuthController>().account?.email;
  } on ProviderNotFoundException {
    email = null; // screens hosted without sign-in (tests, previews)
  }
  if (email == demoEmail) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
          content: Text(l10n.commentDemo)));
    return false;
  }
  if (trakt.connected) return true;
  final go = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.commentConnectTitle),
      content: Text(l10n.commentConnectBody),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.notNow)),
        TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.openSettings)),
      ],
    ),
  );
  if (go == true && context.mounted) unawaited(context.push('/settings'));
  return false;
}

/// The comment composer (a bottom sheet). Returns the posted comment.
Future<Comment?> showCommentComposer(BuildContext context,
    {required String titleId, String? episodeId, Comment? parent}) async {
  if (!await ensureTraktConnected(context) || !context.mounted) return null;
  return showModalBottomSheet<Comment>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surfaceElevated,
    builder: (_) => _Composer(
        titleId: titleId, episodeId: episodeId, parent: parent),
  );
}

class _Composer extends StatefulWidget {
  const _Composer({required this.titleId, this.episodeId, this.parent});
  final String titleId;
  final String? episodeId;
  final Comment? parent;
  @override
  State<_Composer> createState() => _ComposerState();
}

class _ComposerState extends State<_Composer> {
  final _text = TextEditingController();
  bool _spoiler = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _post() async {
    final text = _text.text.trim();
    final problem = commentProblem(text);
    if (problem != null) return setState(() => _error = problem);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final posted = await context.read<ContentRepository>().postComment(
          widget.titleId, text,
          episodeId: widget.episodeId,
          parent: widget.parent,
          spoiler: _spoiler);
      if (mounted) Navigator.pop(context, posted);
    } on TraktException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = l10n.postFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final words = commentWords(_text.text);
    return Padding(
      // Keep the field above the on-screen keyboard.
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.lg,
        bottom: MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.parent == null ? l10n.addComment : l10n.replyTo(widget.parent!.user),
              style: AppTextStyles.sectionHeader.copyWith(fontSize: 20)),
          const SizedBox(height: AppSpacing.xs),
          Text(l10n.commentRules,
              style: AppTextStyles.subtitle),
          const SizedBox(height: AppSpacing.md),
          TextField(
            key: const Key('commentField'),
            controller: _text,
            autofocus: true,
            maxLines: 6,
            minLines: 3,
            enabled: !_busy,
            textCapitalization: TextCapitalization.sentences,
            style: AppTextStyles.body,
            onChanged: (_) => setState(() => _error = null),
            decoration: InputDecoration(
              hintText: l10n.commentHint,
              hintStyle: AppTextStyles.subtitle,
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
              isReview(_text.text)
                  ? l10n.commentReview(words)
                  : '$words ${words == 1 ? 'word' : 'words'}',
              style: AppTextStyles.subtitle),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _spoiler,
            onChanged: _busy ? null : (v) => setState(() => _spoiler = v),
            title: Text(l10n.containsSpoilers, style: AppTextStyles.body),
            subtitle: Text(l10n.containsSpoilersHint,
                style: AppTextStyles.subtitle),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(_error!,
                  style: AppTextStyles.subtitle
                      .copyWith(color: AppColors.error)),
            ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _busy ? null : _post,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill)),
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              ),
              child: Text(_busy ? caps(l10n.posting) : caps(l10n.post),
                  style: AppTextStyles.buttonPillCaps),
            ),
          ),
        ],
      ),
    );
  }
}

/// A title's comments, from Trakt (docs/TRAKT_PLAN.md phase 4): readable by
/// everyone; writing comes with a connected Trakt account.
class CommentsScreen extends StatefulWidget {
  final String titleId;
  const CommentsScreen({super.key, required this.titleId});
  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  bool _newest = false;
  late Future<List<Comment>> _future = _load();

  /// Posted from this screen; shown first (the fetched list is cached).
  final List<Comment> _posted = [];

  Future<void> _write() async {
    final c = await showCommentComposer(context, titleId: widget.titleId);
    if (c != null && mounted) setState(() => _posted.insert(0, c));
  }

  Future<List<Comment>> _load() => context
      .read<ContentRepository>()
      .comments(widget.titleId, newest: _newest);

  void _sortBy(bool newest) {
    if (newest == _newest) return;
    setState(() {
      _newest = newest;
      _future = _load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Text(l10n.comments),
            Text(l10n.fromTrakt, style: AppTextStyles.subtitle),
          ],
        ),
      ),
      floatingActionButton: context.watch<TraktAuth>().isConfigured
          ? FloatingActionButton(
              tooltip: l10n.writeComment,
              onPressed: _write,
              shape: const CircleBorder(),
              child: Icon(Icons.edit, color: AppColors.accentInk),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Text('${caps(l10n.sortBy)} ', style: AppTextStyles.captionCaps),
                for (final (label, newest) in [
                  (l10n.popular, false),
                  (l10n.newest, true),
                ]) ...[
                  const SizedBox(width: AppSpacing.sm),
                  ChoiceChip(
                    label: Text(label),
                    selected: _newest == newest,
                    onSelected: (_) => _sortBy(newest),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Comment>>(
              future: _future,
              builder: (context, snap) {
                if (snap.hasError) {
                  return Center(
                    child: Text(l10n.commentsFailed,
                        style: AppTextStyles.subtitle),
                  );
                }
                if (!snap.hasData) {
                  return Center(
                      child:
                          CircularProgressIndicator(color: AppColors.accent));
                }
                final comments = [..._posted, ...snap.data!];
                if (comments.isEmpty) {
                  return Center(
                      child: Text(l10n.noComments,
                          style: AppTextStyles.subtitle));
                }
                return ListView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  children: [
                    for (final c in comments)
                      CommentCard(key: ValueKey(c.id ?? c), comment: c),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// One comment: spoilers stay hidden until tapped, replies open in place.
class CommentCard extends StatefulWidget {
  final Comment comment;
  const CommentCard({super.key, required this.comment});
  @override
  State<CommentCard> createState() => _CommentCardState();
}

class _CommentCardState extends State<CommentCard> {
  bool _revealed = false;
  Future<List<Comment>>? _replies;
  final List<Comment> _myReplies = [];

  /// Trakt doesn't say whether you liked a comment before, so this tracks
  /// likes made here.
  bool _liked = false;
  bool _liking = false;

  Future<void> _toggleLike() async {
    if (_liking || !await ensureTraktConnected(context) || !mounted) return;
    final like = !_liked;
    setState(() {
      _liked = like;
      _liking = true;
    });
    try {
      await context
          .read<ContentRepository>()
          .likeComment(widget.comment, like: like);
    } catch (_) {
      if (mounted) setState(() => _liked = !like);
    } finally {
      if (mounted) setState(() => _liking = false);
    }
  }

  Future<void> _reply() async {
    final r = await showCommentComposer(context,
        titleId: '', parent: widget.comment);
    if (r != null && mounted) setState(() => _myReplies.add(r));
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.comment;
    final hidden = c.spoiler && !_revealed;
    Widget body = Text(c.body, style: AppTextStyles.body);
    if (hidden) {
      body = GestureDetector(
        onTap: () => setState(() => _revealed = true),
        child: Semantics(
          button: true,
          label: l10n.spoilerTap,
          excludeSemantics: true,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                  child: body),
              Text(caps(l10n.spoilerTap), style: AppTextStyles.captionCaps),
            ],
          ),
        ),
      );
    }
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.surfaceElevated,
                child: Text(c.user.isEmpty ? '?' : c.user[0].toUpperCase(),
                    style: AppTextStyles.rowTitleList),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(c.user,
                        style:
                            AppTextStyles.rowTitleList.copyWith(fontSize: 15)),
                    Text(
                        [
                          c.date,
                          if (c.review) l10n.review,
                          if (c.userRating != null) l10n.ratedOf(c.userRating!),
                        ].where((s) => s.isNotEmpty).join(' · '),
                        style: AppTextStyles.subtitle),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          body,
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              if (c.id == null)
                Icon(Icons.favorite_border, size: 18, color: AppColors.textMuted)
              else
                InkWell(
                  onTap: _toggleLike,
                  child: Icon(_liked ? Icons.favorite : Icons.favorite_border,
                      semanticLabel: _liked ? l10n.unlike : l10n.like,
                      size: 18,
                      color: _liked ? AppColors.accent : AppColors.textMuted),
                ),
              const SizedBox(width: AppSpacing.xs),
              Text('${c.likes + (_liked ? 1 : 0)}',
                  style: AppTextStyles.subtitle),
              const SizedBox(width: AppSpacing.lg),
              InkWell(
                onTap: c.replies == 0 || _replies != null
                    ? null
                    : () => setState(() => _replies =
                        context.read<ContentRepository>().replies(c)),
                child: Row(
                  children: [
                    Icon(Icons.chat_bubble_outline,
                        size: 16, color: AppColors.textMuted),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                        c.replies == 0
                            ? '0'
                            : l10n.repliesCount(c.replies),
                        style: AppTextStyles.subtitle),
                  ],
                ),
              ),
              const Spacer(),
              if (c.id != null && context.watch<TraktAuth>().isConfigured)
                TextButton(onPressed: _reply, child: Text(l10n.reply)),
            ],
          ),
          for (final r in _myReplies)
            Padding(
              padding: const EdgeInsets.only(left: AppSpacing.lg),
              child: CommentCard(comment: r),
            ),
          if (_replies != null)
            FutureBuilder<List<Comment>>(
              future: _replies,
              builder: (context, snap) => snap.hasError
                  ? Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.md),
                      child: Text(l10n.repliesFailed,
                          style: AppTextStyles.subtitle))
                  : !snap.hasData
                  ? Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: LinearProgressIndicator(color: AppColors.accent))
                  : Padding(
                      padding: const EdgeInsets.only(
                          left: AppSpacing.lg, top: AppSpacing.md),
                      child: Column(children: [
                        for (final r in snap.data!) CommentCard(comment: r),
                      ]),
                    ),
            ),
        ],
      ),
    );
  }
}
