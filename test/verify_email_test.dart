import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showtrack/screens/verify_email_screen.dart';
import 'package:showtrack/services/auth_service.dart';

/// Local accounts, plus a code backend that accepts 123456.
class _CodeAuth extends LocalAuthService {
  final confirmed = <String>[];
  int sends = 0;
  final applied = <String>[];
  bool verified = true;
  @override
  Future<void> applyVerificationLink(String oobCode) async {
    if (oobCode == 'bad') throw AuthException('That link has expired or was already used. Ask for a new email.');
    applied.add(oobCode);
  }

  @override
  Future<String> checkPasswordResetLink(String oobCode) async => 'jane@b.co';
  String? newPassword;
  @override
  Future<void> confirmPasswordReset(String oobCode, String newPassword) async =>
      this.newPassword = newPassword;
  @override
  Future<bool> sendEmailVerification() async {
    sends++;
    return true;
  }

  @override
  Future<void> confirmVerificationCode(String code) async {
    confirmed.add(code);
    if (code != '123456') throw AuthException("That code isn't right. 4 tries left.");
  }
}

Future<(AuthController, _CodeAuth)> _pump(WidgetTester t, {String? code}) async {
  SharedPreferences.setMockInitialValues({});
  final service = _CodeAuth();
  final auth = AuthController(service);
  await t.runAsync(() => auth.register('jane@b.co', 'Tape4Rewind', 'Jane'));
  await t.pumpWidget(ChangeNotifierProvider.value(
    value: auth,
    child: MaterialApp(home: VerifyEmailScreen(initialCode: code, codes: true)),
  ));
  return (auth, service);
}

void main() {
  test('typed and pasted codes format as XXX-XXX', () {
    expect(CodeInputFormatter.format('123'), '123');
    expect(CodeInputFormatter.format('1234'), '123-4');
    expect(CodeInputFormatter.format('123-456'), '123-456');
    expect(CodeInputFormatter.format(' 123 456 99'), '123-456');
    expect(CodeInputFormatter.digits('123-456'), '123456');
  });

  testWidgets('typing the 6th digit submits; a wrong code shows the reason',
      (t) async {
    final (_, service) = await _pump(t);
    await t.enterText(find.byKey(const Key('verifyCodeField')), '000000');
    await t.pumpAndSettle();
    expect(service.confirmed, ['000000']);
    expect(find.textContaining("isn't right"), findsOneWidget);
    await t.enterText(find.byKey(const Key('verifyCodeField')), '123456');
    await t.pumpAndSettle();
    expect(service.confirmed.last, '123456');
    expect(find.textContaining("isn't right"), findsNothing);
  });

  testWidgets('the email link pre-fills and confirms the code', (t) async {
    final (_, service) = await _pump(t, code: '123456');
    await t.pumpAndSettle();
    expect(find.text('123-456'), findsOneWidget);
    expect(service.confirmed, ['123456']);
  });

  testWidgets('resend sends once, then counts down', (t) async {
    final (_, service) = await _pump(t);
    await t.tap(find.text('Send the email again'));
    await t.pump();
    await t.pump(const Duration(seconds: 1));
    expect(service.sends, 1);
    expect(find.textContaining('Send again in'), findsOneWidget);
    expect(find.textContaining('Sent a new code'), findsOneWidget);
    await t.pump(const Duration(seconds: 61));
    expect(find.text('Send the email again'), findsOneWidget);
  });

  group('email links opened in the app', () {
    Uri link(String mode, String code) =>
        Uri.parse('http://localhost:8099/?mode=$mode&oobCode=$code&apiKey=x&lang=en#/login');

    test('a verification link confirms the address', () async {
      SharedPreferences.setMockInitialValues({});
      final service = _CodeAuth();
      final auth = AuthController(service);
      await auth.handleEmailLink(link('verifyEmail', 'abc'));
      expect(service.applied, ['abc']);
      expect(auth.notice, 'Email confirmed. Log in to continue.');
    });

    test('a dead link says so; a normal launch does nothing', () async {
      SharedPreferences.setMockInitialValues({});
      final auth = AuthController(_CodeAuth());
      await auth.handleEmailLink(Uri.parse('http://localhost:8099/#/login'));
      expect(auth.notice, isNull);
      await auth.handleEmailLink(link('verifyEmail', 'bad'));
      expect(auth.notice, contains('expired'));
    });

    test('a reset link asks for a new password and enforces the rules', () async {
      SharedPreferences.setMockInitialValues({});
      final service = _CodeAuth();
      final auth = AuthController(service);
      await auth.handleEmailLink(link('resetPassword', 'r1'));
      expect(auth.resetCode, 'r1');
      expect(auth.resetEmail, 'jane@b.co');
      expect(() => auth.completePasswordReset('jane1234'), throwsA(isA<AuthException>()));
      await auth.completePasswordReset('Tape4Rewind');
      expect(service.newPassword, 'Tape4Rewind');
      expect(auth.resetCode, isNull);
      expect(auth.notice, contains('Password changed'));
    });
  });

  testWidgets('link mode: no code field, a button to re-check', (t) async {
    SharedPreferences.setMockInitialValues({});
    final auth = AuthController(_CodeAuth());
    await t.runAsync(() => auth.register('jane@b.co', 'Tape4Rewind', 'Jane'));
    await t.pumpWidget(ChangeNotifierProvider.value(
        value: auth, child: const MaterialApp(home: VerifyEmailScreen(codes: false))));
    expect(find.byKey(const Key('verifyCodeField')), findsNothing);
    expect(find.text("I'VE OPENED THE LINK"), findsOneWidget);
    expect(find.textContaining('confirmation link'), findsOneWidget);
  });
}
