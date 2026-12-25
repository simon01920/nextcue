import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../l10n/l10n.dart';
import '../theme/tokens.dart';

/// Five stars rated in half steps. [value] is 0 (unrated) to 10, the
/// app's rating scale (Trakt's 1-10): tapping the left half of a star
/// gives the half step. Screen readers adjust it like a slider.
class HalfStarRating extends StatelessWidget {
  const HalfStarRating({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
  });

  final int value;
  final ValueChanged<int> onChanged;
  /// What is being rated, for screen readers ("Episode rating").
  final String? label;

  static List<String> get labels => [
        caps(l10n.rateBad),
        caps(l10n.rateOk),
        caps(l10n.rateGood),
        caps(l10n.rateGreat),
        caps(l10n.rateWow),
      ];

  static String spoken(int v) =>
      v == 0
      ? l10n.notRated
      : l10n.starsOf(NumberFormat.decimalPattern().format(v / 2));

  @override
  Widget build(BuildContext context) {
    return Semantics(
      slider: true,
      label: label ?? l10n.rating,
      value: spoken(value),
      increasedValue: spoken((value + 1).clamp(1, 10)),
      decreasedValue: spoken((value - 1).clamp(1, 10)),
      onIncrease: () => onChanged((value + 1).clamp(1, 10)),
      onDecrease: () => onChanged((value - 1).clamp(1, 10)),
      excludeSemantics: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < 5; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: Column(
                children: [
                  SizedBox(
                    width: AppLayout.starSize,
                    height: AppLayout.starSize,
                    child: Stack(
                      children: [
                        Icon(
                          value >= i * 2 + 2
                              ? Icons.star
                              : value == i * 2 + 1
                                  ? Icons.star_half
                                  : Icons.star,
                          size: AppLayout.starSize,
                          color: value >= i * 2 + 1
                              ? AppColors.accent
                              : AppColors.textDisabled,
                        ),
                        Row(
                          children: [
                            // Left and right halves of the star are
                            // separate targets: i*2+1 and i*2+2 of 10.
                            for (final half in const [1, 2])
                              Expanded(
                                child: GestureDetector(
                                  key: Key('star-${i * 2 + half}'),
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => onChanged(i * 2 + half),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Text(labels[i], style: AppTextStyles.microCaps),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
