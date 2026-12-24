import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:showtrack/theme/tokens.dart';
import 'package:showtrack/widgets/swipe_to_watch.dart';

/// The swipe to mark an episode watched follows the tint picked in Settings.
void main() {
  tearDown(() => AppColors.applyAccent(AccentChoice.purple));

  for (final tint in AccentChoice.values) {
    testWidgets('swipe is drawn in ${tint.label}', (tester) async {
      AppColors.applyAccent(tint);
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: SwipeToWatch(
            watched: false,
            onConfirm: () {},
            child: const SizedBox(height: 100, width: double.infinity),
          ),
        ),
      ));
      BoxDecoration ring() => tester
          .widget<AnimatedContainer>(find.descendant(
              of: find.byType(SwipeToWatch),
              matching: find.byType(AnimatedContainer)))
          .decoration! as BoxDecoration;
      Color? glyph() => tester
          .widget<Icon>(find.descendant(
              of: find.byType(SwipeToWatch), matching: find.byType(Icon)))
          .color;

      final finger =
          await tester.startGesture(tester.getCenter(find.byType(SwipeToWatch)));
      await finger.moveBy(const Offset(-30, 0));
      await finger.moveBy(const Offset(-30, 0));
      await tester.pump();
      expect((ring().border! as Border).top.color, tint.alt);
      expect(glyph(), tint.alt);

      await finger.moveBy(const Offset(-80, 0));
      await tester.pump();
      expect(ring().color, tint.base);
      expect(glyph(), tint.ink);

      await finger.up();
      await tester.pumpAndSettle();
    });
  }
}
