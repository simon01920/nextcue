import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/services/auth_service.dart';
import 'package:showtrack/services/profile_api.dart';

/// A signed-in online account (any token will do for the fake server).
class _OnlineAuth extends LocalAuthService {
  @override
  Future<String?> idToken() async => 'tok';
}

void main() {
  test('a refused picture can be appealed; admins list and decide', () async {
    SharedPreferences.setMockInitialValues({});
    final auth = AuthController(_OnlineAuth());
    await auth.register('jane@b.co', 'Tape4Rewind', 'Jane');
    final sent = <String>[];
    final api = ProfileApi(auth, client: MockClient((req) async {
      sent.add('${req.method} ${req.url.path} ${req.body}');
      return switch ('${req.method} ${req.url.path}') {
        'POST /profile/avatar' => http.Response(
            jsonEncode({'error': 'This picture looks too revealing or sexual.', 'reason': 'sexual', 'appealToken': 't1'}), 422),
        'POST /profile/avatar/appeal' => http.Response(jsonEncode({'appeal': 'pending'}), 200),
        'GET /admin/appeals' => http.Response(
            jsonEncode({
              'appeals': [
                {
                  'id': 'a1', 'email': 'jane@b.co', 'created': 0, 'reason': 'sexual',
                  'scores': {'description': 'a beach', 'sexual': 2}, 'image': base64Encode([1, 2, 3]),
                }
              ]
            }),
            200),
        _ => http.Response('{}', 200),
      };
    }));

    final refused = await api
        .uploadAvatar(Uint8List(4), 'image/webp')
        .then<ProfileException?>((_) => null, onError: (Object e) => e as ProfileException);
    expect(refused?.message, contains('revealing'));
    expect(refused?.appealToken, 't1');

    await api.appealAvatar('t1');
    expect(api.info.appeal, 'pending');
    expect(sent, contains('POST /profile/avatar/appeal {"token":"t1"}'));

    final [item] = await api.pendingAppeals();
    expect(item.reason, 'sexual');
    expect(item.image, [1, 2, 3]);
  });
}
