import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/tokens.dart';

/// A reserved place for one banner ad (the standard 320x50 size).
///
/// Off by default: renders nothing, so layouts are unchanged. Turn on with
/// `--dart-define=ADS=true` (or ADS=true in .env). Until an ad network is
/// connected it draws a quiet placeholder so placement can be judged.
///
/// To connect a network (e.g. google_mobile_ads), set [AdSlot.banner] once
/// at startup to a builder that returns the network's banner widget; every
/// slot then shows real ads with the same subtle frame and label.
class AdSlot extends StatelessWidget {
  const AdSlot({super.key, required this.placement});

  /// Where this slot is, for per-placement ad units/reporting
  /// ("watchlist", "title_about").
  final String placement;

  static const bool enabled = bool.fromEnvironment('ADS');

  /// Builds the network's 320x50 banner for a placement; null = placeholder.
  static Widget Function(BuildContext context, String placement)? banner;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      child: Semantics(
        container: true,
        label: l10n.advertisement,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(caps(l10n.sponsored),
                style: AppTextStyles.microCaps
                    .copyWith(color: AppColors.textDisabled)),
            const SizedBox(height: 2),
            Container(
              height: 50,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: banner?.call(context, placement) ??
                  Text('Ad space',
                      style: AppTextStyles.microCaps
                          .copyWith(color: AppColors.textDisabled)),
            ),
          ],
        ),
      ),
    );
  }
}
