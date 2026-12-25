import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/services/auth_service.dart';
import 'package:showtrack/services/cloud_sync.dart';
import 'package:showtrack/state/app_state.dart';

/// In-memory stand-in for Firestore: one merged map per uid.
class FakeCloud implements CloudSync {
  @override
  Future<void> delete(String uid) async => docs.remove(uid);

  final Map<String, Map<String, Object?>> docs = {};
  int saves = 0;
  bool offline = false;
  int loads = 0;
  /// Saves wait for this (to edit while a sync is out).
  Future<void>? hold;

  @override
  Future<Map<String, Object?>?> load(String uid) async {
    loads++;
    if (offline) throw StateError('offline');
    final d = docs[uid];
    return d == null ? null : Map.of(d);
  }

  @override
  Future<void> save(String uid, Map<String, Object?> fields) async {
    if (offline) throw StateError('offline');
    await hold;
    saves++;
    (docs[uid] ??= {}).addAll(fields);
  }
}

Future<void> _settle() async {
  for (var i = 0; i < 5; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('first sign-in uploads this device\'s data', () async {
    final cloud = FakeCloud();
    final s = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    await s.bind('u');
    s.setStatus('series-1', TrackStatus.watching);
    await _settle();
    await s.syncNow();
    expect(cloud.docs['u']!['statuses'], contains('series-1'));
    expect(cloud.docs['u']!.keys, containsAll(AppState.persistedKeys));
  });

  test('a second device picks up the cloud copy', () async {
    final cloud = FakeCloud();
    final a = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    await a.bind('u');
    a.setManyWatched(['series-1:1:1', 'series-1:1:2'], true);
    a.setThemeMode(ThemeMode.light);
    await a.syncNow();

    // Fresh device: empty local storage, same account.
    SharedPreferences.setMockInitialValues({});
    final b = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    await b.bind('u');
    await _settle();
    expect(b.watchedCountFor('series-1'), 2);
    expect(b.themeMode, ThemeMode.light);
  });

  test('edits made before the cloud copy arrives are kept', () async {
    final cloud = FakeCloud()
      ..docs['u'] = {'statuses': '{"series-9":"completed"}'};
    final s = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    final bound = s.bind('u');
    await bound;
    // Edit immediately, before the pull has been applied.
    s.setStatus('series-2', TrackStatus.watching);
    await _settle();
    expect(s.statusOf('series-2'), TrackStatus.watching);
  });

  test('rapid edits become one cloud write', () async {
    final cloud = FakeCloud();
    final s = AppState(
        cloud: cloud, cloudDebounce: const Duration(milliseconds: 50));
    await s.bind('u');
    await _settle();
    await s.syncNow(); // initial upload
    final before = cloud.saves;
    for (var i = 1; i <= 20; i++) {
      s.setWatched('series-1:1:$i', true);
    }
    await Future<void>.delayed(const Duration(milliseconds: 120));
    expect(cloud.saves - before, 1);
    expect(s.watchedCountFor('series-1'), 20);
  });

  test('a cloud merge leaves the settings kept on this device alone', () async {
    final cloud = FakeCloud();
    final a = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    await a.bind('u1');
    a.toggleService('Netflix');
    a.toggleNetwork('HBO');
    a.setUpcomingHideWatched(true);
    a.saveTaste(genres: ['Drama'], seeds: ['series-1']);
    await a.syncNow();
    expect(cloud.docs['u1']!.keys.toSet(), AppState.persistedKeys.toSet(),
        reason: 'the database rules refuse any other field');

    // Another device adds a show; taking it in reloads the synced fields.
    cloud.docs['u1']!['statuses'] = '{"series-9":"watching"}';
    await a.syncNow();
    expect(a.trackedIds, ['series-9']);
    expect(a.services, {'Netflix'});
    expect(a.hiddenNetworks, {'HBO'});
    expect(a.upcomingHideWatched, isTrue);
    expect(a.tasteGenres, ['Drama']);

    // And another account on the same device starts without them.
    await a.bind('u2');
    expect(a.services, isEmpty);
    expect(a.hiddenNetworks, isEmpty);
    expect(a.tasteAsked, isFalse);
  });

  test('cloudReady waits for a real answer (the taste quiz depends on it)',
      () async {
    final cloud = FakeCloud()..docs['u1'] = {'watched': ['series-1:1:1']};
    final a = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    cloud.offline = true;
    await a.bind('u1');
    await _settle();
    expect(a.cloudReady, isFalse,
        reason: 'an existing account must not look new while offline');
    cloud.offline = false;
    var told = 0;
    a.addListener(() => told++);
    await a.syncNow();
    expect(a.cloudReady, isTrue);
    expect(told, greaterThan(0));
    a.dispose();
  });

  test('offline at sign-in: nothing is uploaded over the cloud copy',
      () async {
    final cloud = FakeCloud()
      ..docs['u'] = {
        'watched': ['series-1:1:1', 'series-1:1:2'],
        'statuses': '{"series-1":"watching"}',
      };
    cloud.offline = true;
    // A new device: nothing local. Offline, it must not push its empty state.
    final s = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    await s.bind('u');
    await _settle();
    await s.syncNow();
    expect(cloud.docs['u']!['watched'], ['series-1:1:1', 'series-1:1:2']);
    expect(cloud.saves, 0);
    expect(cloud.loads, greaterThanOrEqualTo(1));
    s.dispose(); // cancels the scheduled retry
  });

  test('offline save is retried on the next sync', () async {
    final cloud = FakeCloud();
    final s = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    await s.bind('u');
    await _settle();
    cloud.offline = true;
    s.rate('series-1:1:1', 5);
    await s.syncNow();
    cloud.offline = false;
    await s.syncNow();
    expect(cloud.docs['u']!['ratings'], contains('series-1:1:1'));
  });

  test('corrupt cloud fields are ignored, not loaded', () async {
    final cloud = FakeCloud()
      ..docs['u'] = {'ratings': 'not json', 'themeMode': 99};
    final s = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    await s.bind('u');
    await _settle();
    expect(s.ratingOf('x'), isNull);
    expect(s.themeMode, ThemeMode.values.last);
  });

  group('three-way merge across devices', () {
    Future<AppState> device(FakeCloud cloud) async {
      SharedPreferences.setMockInitialValues({}); // its own storage
      final s = AppState(cloud: cloud, cloudDebounce: const Duration(days: 1));
      await s.bind('u');
      await _settle();
      return s;
    }

    test('two open devices: neither overwrites the other', () async {
      final cloud = FakeCloud();
      final phone = await device(cloud);
      final laptop = await device(cloud);
      phone.setWatched('series-1:1:1', true);
      await phone.syncNow();
      laptop.setWatched('series-1:1:2', true);
      laptop.setStatus('series-2', TrackStatus.planToWatch);
      await laptop.syncNow();
      expect(cloud.docs['u']!['watched'],
          containsAll(['series-1:1:1', 'series-1:1:2']));
      expect(laptop.isWatched('series-1:1:1'), isTrue,
          reason: "the laptop took in the phone's edit");
      await phone.syncNow();
      expect(phone.isWatched('series-1:1:2'), isTrue);
      expect(phone.statusOf('series-2'), TrackStatus.planToWatch);
      expect(phone.statusOf('series-1'), TrackStatus.watching);
    });

    test('a removal on one device reaches the other, not resurrected',
        () async {
      final cloud = FakeCloud();
      final phone = await device(cloud);
      final laptop = await device(cloud);
      phone.setWatched('series-1:1:1', true);
      await phone.syncNow();
      await laptop.syncNow();
      expect(laptop.isWatched('series-1:1:1'), isTrue);
      phone.setWatched('series-1:1:1', false);
      await phone.syncNow();
      await laptop.syncNow();
      expect(laptop.isWatched('series-1:1:1'), isFalse);
      expect(cloud.docs['u']!['watched'], isNot(contains('series-1:1:1')));
    });

    test('edits made offline in an earlier session survive a restart',
        () async {
      final cloud = FakeCloud();
      final phone = await device(cloud);
      cloud.offline = true;
      phone.setWatched('series-1:1:1', true);
      await phone.syncNow(); // fails: offline
      phone.dispose();
      // Another device added an episode meanwhile.
      cloud.docs['u']!['watched'] = ['series-9:1:1'];
      cloud.offline = false;
      final restarted = AppState(cloud: cloud, cloudDebounce: const Duration(days: 1));
      await restarted.bind('u'); // same storage: same device
      await restarted.syncNow();
      expect(cloud.docs['u']!['watched'],
          containsAll(['series-1:1:1', 'series-9:1:1']));
      expect(restarted.isWatched('series-9:1:1'), isTrue);
      expect(restarted.isWatched('series-1:1:1'), isTrue);
    });

    test('an edit made while a sync is out is not lost', () async {
      final cloud = FakeCloud();
      final phone = await device(cloud);
      cloud.docs['u']!['watched'] = ['series-9:1:1']; // from another device
      phone.setWatched('series-1:1:1', true);
      final gate = Completer<void>();
      cloud.hold = gate.future;
      final round = phone.syncNow();
      await _settle();
      phone.setWatched('series-1:1:2', true); // during the save
      cloud.hold = null;
      gate.complete();
      await round;
      await phone.syncNow();
      for (final id in ['series-1:1:1', 'series-1:1:2', 'series-9:1:1']) {
        expect(phone.isWatched(id), isTrue, reason: id);
        expect(cloud.docs['u']!['watched'], contains(id));
      }
    });

    test('a deleted account is not uploaded again', () async {
      final cloud = FakeCloud();
      final s = await device(cloud);
      s.setWatched('series-1:1:1', true);
      await s.syncNow();
      await s.eraseAccount('u');
      await s.syncNow(); // e.g. the app is paused right after
      expect(cloud.docs['u'], isNull);
    });

    test('merge rules', () {
      // Sets: this device's adds and removes since base, applied to remote.
      expect(AppState.merge3({'a', 'b'}, {'a', 'c'}, {'a', 'b', 'd'}), {'a', 'c', 'd'});
      // No base: united, nothing removed.
      expect(AppState.merge3(null, {'a'}, {'b'}), {'a', 'b'});
      // Maps: changed entries win, untouched ones follow the cloud.
      expect(
          AppState.merge3({'x': 1, 'y': 1}, {'x': 2, 'y': 1}, {'x': 1, 'y': 3, 'z': 4}),
          {'x': 2, 'y': 3, 'z': 4});
      expect(AppState.merge3({'x': 1}, <String, Object?>{}, {'x': 1, 'z': 2}), {'z': 2});
      // No base: united, the cloud wins conflicts.
      expect(AppState.merge3(null, {'x': 1, 'w': 5}, {'x': 9}), {'x': 9, 'w': 5});
      // Scalars: a local change wins, else the cloud.
      expect(AppState.merge3(0, 1, 2), 1);
      expect(AppState.merge3(0, 0, 2), 2);
      expect(AppState.merge3(null, 0, 2), 2);
    });
  });

  test('logout runs the sync hook first', () async {
    var synced = false;
    final auth = AuthController(LocalAuthService(), beforeLogout: () async {
      synced = true;
    });
    await auth.register('a@b.co', 'Tape4Rewind', 'A');
    await auth.logout();
    expect(synced, isTrue);
    expect(auth.loggedIn, isFalse);
  });

  test('Firebase error codes map to readable messages', () {
    expect(friendlyFirebaseError('invalid-credential', 'Login'),
        'Incorrect email or password.');
    expect(friendlyFirebaseError('weird-code', 'Login'),
        'That didn’t work (weird-code). Try again.');
  });

  test('watching an episode adds the show; an explicit status stays', () async {
    final s = AppState();
    await s.bind('u1');
    s.setWatched('series-1:1:1', true);
    expect(s.statusOf('series-1'), TrackStatus.watching);
    s.setStatus('series-2', TrackStatus.completed);
    s.setManyWatched(['series-2:1:1', 'series-2:1:2'], true);
    expect(s.statusOf('series-2'), TrackStatus.completed);
  });

  test('password policy, change password, and delete erases everything',
      () async {
    final cloud = FakeCloud();
    final state = AppState(cloud: cloud, cloudDebounce: Duration.zero);
    final auth = AuthController(LocalAuthService(), eraseData: state.eraseAccount);
    expect(() => auth.register('jane@b.co', 'jane1234', 'Jane'),
        throwsA(isA<AuthException>()));
    await auth.register('jane@b.co', 'Tape4Rewind', 'Jane');
    final uid = auth.account!.uid;
    await state.bind(uid);
    state.setWatched('series-9:1:1', true);
    await state.syncNow();
    expect(cloud.docs[uid], isNotNull);

    expect(() => auth.changePassword('wrong', 'Vhs2Cassette'),
        throwsA(isA<AuthException>()));
    await auth.changePassword('Tape4Rewind', 'Vhs2Cassette');

    await expectLater(auth.deleteAccount(password: 'Tape4Rewind'),
        throwsA(isA<AuthException>()));
    await auth.deleteAccount(password: 'Vhs2Cassette');
    expect(auth.loggedIn, isFalse);
    expect(cloud.docs[uid], isNull);
    final p = await SharedPreferences.getInstance();
    expect(p.getKeys().where((k) => k.startsWith('bingely.$uid.')), isEmpty);
    expect(() => LocalAuthService().login('jane@b.co', 'Vhs2Cassette'),
        throwsA(isA<AuthException>()));
  });
}
