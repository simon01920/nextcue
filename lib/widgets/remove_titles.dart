import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/tokens.dart';

/// Asks before removing [ids] from the library and, when any has watched
/// episodes, whether to keep them in the watch history or delete them too.
/// Returns true when the titles were removed.
Future<bool> confirmRemoveTitles(BuildContext context, List<String> ids) async {
  final appState = context.read<AppState>();
  final movies = ids.every((i) => i.startsWith('movie'));
  final noun = movies
      ? (ids.length == 1 ? 'movie' : 'movies')
      : (ids.length == 1 ? 'show' : 'shows');
  final episodes = ids.fold<int>(0, (n, id) => n + appState.watchedCountFor(id));
  final what = '${ids.length} $noun';
  // null = cancel; false = keep watch history; true = delete it too.
  final withHistory = await showDialog<bool>(
    context: context,
    builder: (d) => AlertDialog(
      title: Text(ids.length == 1 ? 'Remove this $noun?' : 'Remove $what?'),
      content: Text(episodes == 0
          ? 'Are you sure you want to remove ${ids.length == 1 ? 'it' : 'them'} '
              'from your library?'
          : 'You’ve watched $episodes episode${episodes == 1 ? '' : 's'} of '
              '${ids.length == 1 ? 'this show' : 'these shows'}. Keep them in '
              'your watch history and stats, or delete them too?'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(d), child: const Text('CANCEL')),
        if (episodes == 0)
          TextButton(
              onPressed: () => Navigator.pop(d, false),
              child: const Text('REMOVE', style: TextStyle(color: AppColors.love)))
        else ...[
          TextButton(
              onPressed: () => Navigator.pop(d, false),
              child: const Text('KEEP HISTORY')),
          TextButton(
              onPressed: () => Navigator.pop(d, true),
              child: const Text('DELETE EPISODES',
                  style: TextStyle(color: AppColors.love))),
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
        content: Text('Removed $what'
            '${withHistory ? ' and their watched episodes' : ''}')));
  }
  return true;
}
