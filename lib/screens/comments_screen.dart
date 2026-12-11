import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/repository.dart';
import '../models/models.dart';
import '../theme/tokens.dart';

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
            const Text('Comments'),
            Text('from Trakt', style: AppTextStyles.subtitle),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Text('SORT BY ', style: AppTextStyles.captionCaps),
                for (final (label, newest) in const [
                  ('Popular', false),
                  ('Newest', true),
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
                    child: Text("Comments couldn't load. Try again later.",
                        style: AppTextStyles.subtitle),
                  );
                }
                if (!snap.hasData) {
                  return const Center(
                      child:
                          CircularProgressIndicator(color: AppColors.accent));
                }
                final comments = snap.data!;
                if (comments.isEmpty) {
                  return Center(
                      child: Text('No comments yet.',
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
          label: 'Spoiler. Tap to show.',
          excludeSemantics: true,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                  child: body),
              Text('SPOILER · TAP TO SHOW', style: AppTextStyles.captionCaps),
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
                          if (c.review) 'Review',
                          if (c.userRating != null) 'rated ${c.userRating}/10',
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
              Icon(Icons.favorite_border, size: 18, color: AppColors.textMuted),
              const SizedBox(width: AppSpacing.xs),
              Text('${c.likes}', style: AppTextStyles.subtitle),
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
                            : '${c.replies} ${c.replies == 1 ? 'reply' : 'replies'}',
                        style: AppTextStyles.subtitle),
                  ],
                ),
              ),
            ],
          ),
          if (_replies != null)
            FutureBuilder<List<Comment>>(
              future: _replies,
              builder: (context, snap) => snap.hasError
                  ? Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.md),
                      child: Text("Replies couldn't load.",
                          style: AppTextStyles.subtitle))
                  : !snap.hasData
                  ? const Padding(
                      padding: EdgeInsets.all(AppSpacing.md),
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
