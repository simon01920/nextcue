import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/services/justwatch_api.dart';
import 'package:showtrack/state/app_state.dart';

void main() {
  test('service list keeps subscription/free services, drops rent-only stores',
      () {
    const body = '{"data":{"packages":['
        '{"clearName":"Netflix","monetizationTypes":["FLATRATE"],"icon":"/icon/1/s100/netflix.{format}"},'
        '{"clearName":"Pluto TV","monetizationTypes":["ADS"],"icon":"/icon/2/s100/pluto.{format}"},'
        '{"clearName":"Google Play","monetizationTypes":["RENT","BUY"],"icon":"/icon/3/s100/play.{format}"}'
        ']}}';
    final list = JustWatchApi.parseServices(body);
    expect(list.map((s) => s.name), ['Netflix', 'Pluto TV']);
    expect(list.first.iconUrl,
        'https://images.justwatch.com/icon/1/s100/netflix.png');
  });

  test('picked services persist per account', () async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState();
    await state.bind('u1');
    state.toggleService('Netflix');
    expect(state.hasService('Netflix'), isTrue);
    await state.syncNow();

    final again = AppState();
    await again.bind('u1');
    expect(again.services, {'Netflix'});
    again.toggleService('Netflix');
    expect(again.hasService('Netflix'), isFalse);
  });

  test('Upcoming network filter and hide-watched persist per account',
      () async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState();
    await state.bind('u1');
    state.toggleNetwork('Netflix');
    state.setUpcomingHideWatched(true);
    await Future<void>.delayed(Duration.zero);

    final again = AppState();
    await again.bind('u1');
    expect(again.hiddenNetworks, {'Netflix'});
    expect(again.upcomingHideWatched, isTrue);
    await again.bind('u2');
    expect(again.hiddenNetworks, isEmpty, reason: 'another account');
  });
}
