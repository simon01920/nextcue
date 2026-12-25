import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/state/app_state.dart';

void main() {
  test('a brand-new account starts with nothing tracked or watched', () async {
    // Regression: registering with an email listed in CLAIMED_EMAILS seeded
    // Your Lie in April with 11 episodes watched into the new account.
    SharedPreferences.setMockInitialValues({});
    final state = AppState();
    await state.bind('fresh-uid');
    expect(state.watchedEpisodeTotal, 0);
    expect(state.trackedIds, isEmpty);
  });
}
