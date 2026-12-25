import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';

/// Asks before removing [ids] from the library and, when any has watched
/// episodes, whether to keep them in the watch history or delete them too.
/// Returns true when the titles were removed.
Future<bool> confirmRemoveTitles(BuildContext context, List<String> ids) async {
  final appState = context.read<AppState>();
  final movies = ids.every((i) => i.startsWith('movie'));
  final episodes = ids.fold<int>(0, (n, id) => n + appState.watchedCountFor(id));
  final what =
      movies ? l10n.moviesCount(ids.length) : l10n.showsCount(ids.length);
  // null = cancel; false = keep watch history; true = delete it too.
  final withHistory = await showDialog<bool>(
    context: context,
    builder: (d) => AlertDialog(
      title: Text(ids.length > 1
          ? l10n.removeManyQ(what)
          : movies
              ? l10n.removeMovieQ
              : l10n.removeShowQ),
      content: Text(episodes == 0
          ? l10n.removeSure(what)
          : l10n.removeKeepQ(episodes)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(d), child: Text(caps(l10n.cancel))),
        if (episodes == 0)
          TextButton(
              onPressed: () => Navigator.pop(d, false),
              child: Text(caps(l10n.remove), style: const TextStyle(color: AppColors.love)))
        else ...[
          TextButton(
              onPressed: () => Navigator.pop(d, false),
              child: Text(caps(l10n.keepHistory))),
          TextButton(
              onPressed: () => Navigator.pop(d, true),
              child: Text(caps(l10n.deleteEpisodes),
                  style: const TextStyle(color: AppColors.love))),
        ],
      ],
    ),
  );
  if (withHistory == null) return false;
  for (final id in ids) {
    appState.removeTitle(id, withWatchHistory: withHistory);
  }
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        duration: const Duration(seconds: 3),
        content: Text(withHistory
            ? l10n.removedTitlesHistory(what)
            : l10n.removedTitles(what))));
  }
  return true;
}
