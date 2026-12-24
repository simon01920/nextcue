import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../data/repository.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/common.dart';
import '../widgets/trakt_widgets.dart' show BetaBadge;

/// Settings > Upcoming > Filter networks: which networks' episodes the
/// Upcoming list shows. Lists the networks of the shows you have coming up.
class NetworkFilterScreen extends StatefulWidget {
  const NetworkFilterScreen({super.key});
  @override
  State<NetworkFilterScreen> createState() => _NetworkFilterScreenState();
}

class _NetworkFilterScreenState extends State<NetworkFilterScreen> {
  late final Future<List<UpcomingItem>> _items =
      context.read<ContentRepository>().showUpcoming();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(
        title: const Row(mainAxisSize: MainAxisSize.min, children: [
          Text('Filter networks'),
          SizedBox(width: AppSpacing.sm),
          BetaBadge(),
        ]),
        actions: [
          if (state.hiddenNetworks.isNotEmpty)
            TextButton(
                onPressed: state.showAllNetworks,
                child: const Text('Show all')),
        ],
      ),
      body: ContentColumn(
        child: FutureBuilder<List<UpcomingItem>>(
          future: _items,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            // Network -> how many upcoming episodes it has.
            final counts = <String, int>{};
            for (final i in snap.data ?? const <UpcomingItem>[]) {
              final n = i.network;
              if (n != null && n.isNotEmpty) counts[n] = (counts[n] ?? 0) + 1;
            }
            // Hidden networks stay listed even with nothing upcoming, so
            // they can always be switched back on.
            for (final n in state.hiddenNetworks) {
              counts.putIfAbsent(n, () => 0);
            }
            final names = counts.keys.toList()
              ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
            if (names.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Text(
                    'No networks yet. Track some shows and their networks '
                    'appear here.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.subtitle),
              );
            }
            return ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                Text(
                    'Switch off a network to hide its episodes from '
                    'Upcoming.',
                    style: AppTextStyles.subtitle),
                const SizedBox(height: AppSpacing.sm),
                for (final n in names)
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: Text(n, style: AppTextStyles.body),
                    subtitle: Text(
                        counts[n] == 0
                            ? 'Nothing upcoming'
                            : '${counts[n]} upcoming episode${counts[n] == 1 ? '' : 's'}',
                        style: AppTextStyles.subtitle),
                    value: !state.hiddenNetworks.contains(n),
                    onChanged: (_) {
                      HapticFeedback.selectionClick();
                      state.toggleNetwork(n);
                    },
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
