import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../services/api_cache.dart';
import '../services/justwatch_api.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/common.dart';
import '../widgets/poster.dart';

/// "My services": the streaming services the user has. Title pages list
/// these first under "Where to watch" and mark them as yours.
class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});
  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  late Future<List<({String name, String iconUrl})>?> _list = _load();

  Future<List<({String name, String iconUrl})>?> _load() =>
      JustWatchApi(cache: context.read<ApiCache>()).services();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('My services')),
      body: ContentColumn(
        child: FutureBuilder(
          future: _list,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final list = snap.data;
            if (list == null) {
              return Center(
                child: TextButton(
                  onPressed: () => setState(() => _list = _load()),
                  child: const Text("Couldn't load services. Tap to retry."),
                ),
              );
            }
            // Picked services first, then JustWatch's popularity order.
            final sorted = [
              ...list.where((s) => state.hasService(s.name)),
              ...list.where((s) => !state.hasService(s.name)),
            ];
            return ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                Text(
                    'Pick the services you pay for or use. Where to watch '
                    'shows them first. Services in ${JustWatchApi.country}.',
                    style: AppTextStyles.subtitle),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.md,
                  children: [
                    for (final s in sorted)
                      _ServiceTile(
                        name: s.name,
                        iconUrl: s.iconUrl,
                        on: state.hasService(s.name),
                        onTap: () {
                          HapticFeedback.selectionClick();
                          state.toggleService(s.name);
                        },
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text('Data from JustWatch', style: AppTextStyles.microCaps),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  const _ServiceTile(
      {required this.name,
      required this.iconUrl,
      required this.on,
      required this.onTap});
  final String name;
  final String iconUrl;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: on,
      label: name,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: AppLayout.providerSquare + 8,
          child: Column(
            children: [
              Stack(
                children: [
                  AnimatedOpacity(
                    duration: AppMotion.fast,
                    opacity: on ? 1 : 0.45,
                    child: Poster(
                        width: AppLayout.providerSquare,
                        height: AppLayout.providerSquare,
                        radius: AppRadius.md,
                        imageAsset: iconUrl,
                        label: name),
                  ),
                  if (on)
                    const Positioned(
                      right: 2,
                      top: 2,
                      child: Icon(Icons.check_circle,
                          size: 20, color: AppColors.success),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(name,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.microCaps),
            ],
          ),
        ),
      ),
    );
  }
}
