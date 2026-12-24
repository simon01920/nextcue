import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'auth_provider_config.dart';
import 'demo_seed.dart' show demoEmail;
import 'password_policy.dart';
import 'tvdb_api.dart' show TvdbApi;

/// A signed-in Bingely account.
@immutable
class Account {
  final String uid;
  final String email;
  final String displayName;

  /// False until the owner clicks the link in the verification email
  /// (Firebase email/password accounts only).
  final bool emailVerified;

  /// Signs in with a password (so changing it / re-entering it applies).
  final bool hasPassword;
  const Account({
    required this.uid,
    required this.email,
    required this.displayName,
    this.emailVerified = true,
    this.hasPassword = true,
  });
}

abstract class AuthService {
  Future<Account?> restore();
  Future<Account> register(String email, String password, String displayName);
  Future<Account> login(String email, String password);
  Future<void> logout();

  /// Whether [sendPasswordReset] can do anything (needs an email backend).
  bool get supportsPasswordReset => false;

  Future<void> sendPasswordReset(String email) async =>
      throw AuthException('Password reset needs an online account.');

  /// The signed-in user's Firebase ID token, for the NextCue API server
  /// (Trakt connection); null for on-device accounts.
  Future<String?> idToken() async => null;

  /// Whether [signInWithGoogle] is available (Firebase-backed only).
  bool get supportsGoogle => false;

  /// Signs in with a Google account. Throws [AuthCancelled] when the user
  /// closes the account picker.
  Future<Account> signInWithGoogle() async =>
      throw AuthException('Google sign-in needs an online account.');

  /// Whether [signInWithApple] is offered (Firebase-backed, and enabled in
  /// auth_provider_config.dart once Apple is configured).
  bool get supportsApple => false;

  Future<Account> signInWithApple() async =>
      throw AuthException('Apple sign-in needs an online account.');

  /// (Re)sends the verification email to the signed-in account. True when
  /// it carries a code to type in ([confirmVerificationCode]); false when
  /// it is Firebase's link email (the code backend isn't deployed).
  Future<bool> sendEmailVerification() async => false;

  /// Whether the most recent verification email was a link, not a code.
  bool lastEmailWasLink = false;

  /// Completes a link from a Firebase email inside the app. Firebase's own
  /// link page can't be used: emails embed the project's original API key,
  /// which was revoked, so that page always reports "expired".
  /// Confirms the address from a verification link's `oobCode`.
  Future<void> applyVerificationLink(String oobCode) async =>
      throw AuthException('Links need an online account.');

  /// Confirms the address with the emailed code.
  Future<void> confirmVerificationCode(String code) async =>
      throw AuthException('Codes need an online account.');

  /// The signed-in account re-read from the backend (to pick up a
  /// verification made in another tab or app).
  Future<Account?> reload() => restore();

  /// Proves it's still the owner before a sensitive change. [password] is
  /// required for password accounts.
  Future<void> reauthenticate(String? password);

  Future<void> changePassword(String current, String next);

  /// Renames the signed-in account.
  Future<void> updateDisplayName(String name);

  /// Deletes the signed-in account's login. Call [reauthenticate] first.
  Future<void> deleteAccount();
}

/// The user dismissed a sign-in prompt: not an error to show.
class AuthCancelled extends AuthException {
  AuthCancelled() : super('Sign-in cancelled.');
}

class AuthException implements Exception {
  final String message;
  AuthException(this.message);
  @override
  String toString() => message;
}

/// On-device account store: salted SHA-256 password hashes in
/// shared_preferences. Active whenever Firebase isn't configured, so the
/// login/register flow works out of the box.
class LocalAuthService extends AuthService {
  static const _usersKey = 'bingely.users';
  static const _sessionKey = 'bingely.session';

  Future<Map<String, dynamic>> _users(SharedPreferences p) async =>
      (jsonDecode(p.getString(_usersKey) ?? '{}') as Map<String, dynamic>);

  String _hash(String password, String salt) =>
      sha256.convert(utf8.encode('$salt::$password')).toString();

  @override
  Future<Account?> restore() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_sessionKey);
    if (raw == null) return null;
    final s = jsonDecode(raw) as Map<String, dynamic>;
    return Account(
      uid: s['uid'] as String,
      email: s['email'] as String,
      displayName: s['name'] as String,
    );
  }

  @override
  Future<Account> register(
    String email,
    String password,
    String displayName,
  ) async {
    final p = await SharedPreferences.getInstance();
    final users = await _users(p);
    final key = email.trim().toLowerCase();
    if (key.isEmpty || !key.contains('@')) {
      throw AuthException('Enter a valid email address.');
    }
    if (password.length < 6) {
      throw AuthException('Password must be at least 6 characters.');
    }
    if (users.containsKey(key)) {
      throw AuthException('An account with this email already exists.');
    }
    final salt = DateTime.now().microsecondsSinceEpoch.toString();
    final uid =
        'local-${sha256.convert(utf8.encode(key)).toString().substring(0, 12)}';
    users[key] = {
      'salt': salt,
      'hash': _hash(password, salt),
      'name': displayName.trim().isEmpty ? key.split('@').first : displayName,
      'uid': uid,
    };
    await p.setString(_usersKey, jsonEncode(users));
    final account = Account(
      uid: uid,
      email: key,
      displayName: (users[key] as Map<String, dynamic>)['name'] as String,
    );
    await p.setString(
      _sessionKey,
      jsonEncode({
        'uid': account.uid,
        'email': key,
        'name': account.displayName,
      }),
    );
    return account;
  }

  @override
  Future<Account> login(String email, String password) async {
    final p = await SharedPreferences.getInstance();
    final users = await _users(p);
    final key = email.trim().toLowerCase();
    final u = users[key] as Map<String, dynamic>?;
    if (u == null) {
      throw AuthException('No account found for this email — register first.');
    }
    if (_hash(password, u['salt'] as String) != u['hash']) {
      throw AuthException('Incorrect password.');
    }
    final account = Account(
      uid: u['uid'] as String,
      email: key,
      displayName: u['name'] as String,
    );
    await p.setString(
      _sessionKey,
      jsonEncode({
        'uid': account.uid,
        'email': key,
        'name': account.displayName,
      }),
    );
    return account;
  }

  @override
  Future<void> logout() async {
    final p = await SharedPreferences.getInstance();
    await p.remove(_sessionKey);
  }

  Future<String> _sessionEmail() async =>
      (await restore())?.email ?? (throw AuthException('Not signed in.'));

  @override
  Future<void> reauthenticate(String? password) async {
    final p = await SharedPreferences.getInstance();
    final u = (await _users(p))[await _sessionEmail()] as Map<String, dynamic>?;
    if (u == null || _hash(password ?? '', u['salt'] as String) != u['hash']) {
      throw AuthException('Incorrect password.');
    }
  }

  @override
  Future<void> changePassword(String current, String next) async {
    await reauthenticate(current);
    final p = await SharedPreferences.getInstance();
    final users = await _users(p);
    final u = users[await _sessionEmail()] as Map<String, dynamic>;
    final salt = DateTime.now().microsecondsSinceEpoch.toString();
    u['salt'] = salt;
    u['hash'] = _hash(next, salt);
    await p.setString(_usersKey, jsonEncode(users));
  }

  @override
  Future<void> updateDisplayName(String name) async {
    final p = await SharedPreferences.getInstance();
    final users = await _users(p);
    final email = await _sessionEmail();
    (users[email] as Map<String, dynamic>)['name'] = name;
    await p.setString(_usersKey, jsonEncode(users));
    final session = jsonDecode(p.getString(_sessionKey)!) as Map<String, dynamic>;
    await p.setString(_sessionKey, jsonEncode({...session, 'name': name}));
  }

  @override
  Future<void> deleteAccount() async {
    final p = await SharedPreferences.getInstance();
    final users = await _users(p)..remove(await _sessionEmail());
    await p.setString(_usersKey, jsonEncode(users));
    await p.remove(_sessionKey);
  }
}

/// Firebase-backed accounts. Selected automatically when
/// main.dart finds a generated firebase_options.dart (`flutterfire configure`).
class FirebaseAuthService extends AuthService {
  fb.FirebaseAuth get _auth => fb.FirebaseAuth.instance;

  Account _map(fb.User u) {
    final hasPassword = u.providerData.any((p) => p.providerId == 'password');
    return Account(
      uid: u.uid,
      email: u.email ?? '',
      displayName: u.displayName ?? (u.email ?? 'user').split('@').first,
      // Google/Apple confirm the address themselves.
      emailVerified: u.emailVerified || !hasPassword,
      hasPassword: hasPassword,
    );
  }

  @override
  Future<Account?> restore() async {
    // currentUser is null until the persisted session has been restored
    // (asynchronous on web), so reading it right after initializeApp
    // signs returning users out. The first authStateChanges event is the
    // restored state.
    final u =
        _auth.currentUser ??
        await _auth.authStateChanges().first.timeout(
          const Duration(seconds: 5),
          onTimeout: () => null,
        );
    return u == null ? null : _map(u);
  }

  @override
  Future<Account> register(
    String email,
    String password,
    String displayName,
  ) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final name = displayName.trim();
      if (name.isNotEmpty) await cred.user!.updateDisplayName(name);
      try {
        await sendEmailVerification();
      } on AuthException {
        // The account exists; the verify screen offers to send again.
      }
      // The User object from the credential predates updateDisplayName.
      final a = _map(cred.user!);
      return name.isEmpty
          ? a
          : Account(
              uid: a.uid,
              email: a.email,
              displayName: name,
              emailVerified: a.emailVerified,
              hasPassword: a.hasPassword);
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(friendlyFirebaseError(e.code, 'Registration'));
    }
  }

  @override
  Future<Account> login(String email, String password) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return _map(cred.user!);
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(friendlyFirebaseError(e.code, 'Login'));
    }
  }

  @override
  Future<void> logout() async {
    // google_sign_in is only initialized off the web (the web flow is
    // Firebase's popup), and signOut on an uninitialized instance throws.
    if (!kIsWeb && _googleReady != null) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (_) {}
    }
    await _auth.signOut();
  }

  // Google ---------------------------------------------------------------

  /// OAuth "Web client" id of the Firebase project. Android needs it as the
  /// server client id to receive an ID token for Firebase; it is public (it
  /// ships in google-services.json as default_web_client_id).
  static const String googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
    defaultValue: kGoogleServerClientId,
  );

  /// iOS OAuth client id (also public; from GoogleService-Info.plist).
  static const String googleIosClientId = String.fromEnvironment(
    'GOOGLE_IOS_CLIENT_ID',
    defaultValue: kGoogleIosClientId,
  );

  Future<void>? _googleReady;

  Future<void> _initGoogle() =>
      _googleReady ??= GoogleSignIn.instance
          .initialize(
            clientId:
                defaultTargetPlatform == TargetPlatform.iOS &&
                        googleIosClientId.isNotEmpty
                    ? googleIosClientId
                    : null,
            serverClientId:
                googleServerClientId.isEmpty ? null : googleServerClientId,
          )
          .catchError((Object e) {
            _googleReady = null; // allow a retry after a config fix
            throw e;
          });

  @override
  bool get supportsGoogle => true;

  @override
  Future<Account> signInWithGoogle() async {
    try {
      final fb.UserCredential cred;
      if (kIsWeb) {
        // Firebase's popup flow: no client id or meta tag needed, and
        // google_sign_in's web init would hang without one.
        cred = await _auth.signInWithPopup(
          fb.GoogleAuthProvider()
            ..setCustomParameters({'prompt': 'select_account'}),
        );
      } else {
        await _initGoogle();
        final account = await GoogleSignIn.instance.authenticate();
        final idToken = account.authentication.idToken;
        if (idToken == null) {
          throw AuthException('Google did not return an ID token.');
        }
        cred = await _auth.signInWithCredential(
          fb.GoogleAuthProvider.credential(idToken: idToken),
        );
      }
      return _map(cred.user!);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled ||
          e.code == GoogleSignInExceptionCode.interrupted) {
        throw AuthCancelled();
      }
      throw AuthException('Google sign-in failed (${e.code.name}).');
    } on fb.FirebaseAuthException catch (e) {
      if (e.code == 'popup-closed-by-user' ||
          e.code == 'cancelled-popup-request') {
        throw AuthCancelled();
      }
      throw AuthException(friendlyFirebaseError(e.code, 'Google sign-in'));
    }
  }

  // Apple ----------------------------------------------------------------

  @override
  bool get supportsApple => kAppleSignInEnabled;

  @override
  Future<Account> signInWithApple() async {
    final provider =
        fb.AppleAuthProvider()
          ..addScope('email')
          ..addScope('name');
    try {
      // Native sheet on iOS/macOS; Apple's web flow (popup / Custom Tab)
      // elsewhere, which needs the Services ID configured in Firebase.
      final cred =
          kIsWeb
              ? await _auth.signInWithPopup(provider)
              : await _auth.signInWithProvider(provider);
      final user = cred.user!;
      // Apple sends the name only on the very first sign-in; keep it.
      final given = cred.additionalUserInfo?.profile?['name'];
      var name = user.displayName;
      if ((name == null || name.isEmpty) && given is Map) {
        name =
            [
              given['firstName'],
              given['lastName'],
            ].whereType<String>().join(' ').trim();
        if (name.isNotEmpty) await user.updateDisplayName(name);
      }
      final a = _map(user);
      return name == null || name.isEmpty
          ? a
          : Account(uid: a.uid, email: a.email, displayName: name);
    } on fb.FirebaseAuthException catch (e) {
      if (e.code == 'canceled' ||
          e.code == 'web-context-canceled' ||
          e.code == 'popup-closed-by-user' ||
          e.code == 'cancelled-popup-request') {
        throw AuthCancelled();
      }
      throw AuthException(friendlyFirebaseError(e.code, 'Apple sign-in'));
    }
  }

  @override
  bool get supportsPasswordReset => true;

  fb.User get _user =>
      _auth.currentUser ?? (throw AuthException('Not signed in.'));

  Future<T> _guard<T>(String action, Future<T> Function() fn) async {
    try {
      return await fn();
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(friendlyFirebaseError(e.code, action));
    }
  }

  @override
  Future<String?> idToken() async => _auth.currentUser?.getIdToken();

  /// POSTs to the NextCue API server (server/, docs/SERVER.md) as the
  /// signed-in user. Returns the status and the decoded JSON body.
  Future<(int, Map<String, dynamic>)> _api(String path,
      [Map<String, dynamic>? body]) async {
    final token = await _user.getIdToken();
    final res = await http
        .post(Uri.parse('${TvdbApi.server}$path'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode(body ?? const {}))
        .timeout(const Duration(seconds: 20));
    Map<String, dynamic> json;
    try {
      json = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {
      json = const {};
    }
    return (res.statusCode, json);
  }

  @override
  Future<void> applyVerificationLink(String oobCode) async {
    await _guard('Confirming the email', () => _auth.applyActionCode(oobCode));
    await _auth.currentUser?.reload();
  }

  @override
  Future<bool> sendEmailVerification() async {
    try {
      final (status, body) = await _api('/auth/send-code');
      if (status == 200) {
        lastEmailWasLink = false;
        return true;
      }
      // Our own refusals (rate limit, mail provider down) carry a message
      // for the user. 503 means codes aren't set up on the server yet.
      if (status != 503) {
        throw AuthException(
            body['error'] as String? ?? 'Could not send the code.');
      }
    } on AuthException {
      rethrow;
    } catch (e) {
      debugPrint('send-code unreachable ($e), sending link');
    }
    await _guard('Sending the email', () => _user.sendEmailVerification());
    lastEmailWasLink = true;
    return false;
  }

  @override
  Future<void> confirmVerificationCode(String code) async {
    final (int, Map<String, dynamic>) r;
    try {
      r = await _api('/auth/confirm-code', {'code': code});
    } catch (_) {
      throw AuthException('Could not check the code. Try again.');
    }
    if (r.$1 != 200) {
      throw AuthException(r.$2['error'] as String? ??
          'Could not check the code. Try again.');
    }
    // Pick up emailVerified on this device (and in the ID token).
    await _user.reload();
    await _auth.currentUser?.getIdToken(true);
  }

  @override
  Future<Account?> reload() async {
    await _auth.currentUser?.reload();
    final u = _auth.currentUser;
    return u == null ? null : _map(u);
  }

  @override
  Future<void> reauthenticate(String? password) => _guard('Confirming your identity', () async {
        final u = _user;
        if (_map(u).hasPassword) {
          await u.reauthenticateWithCredential(fb.EmailAuthProvider.credential(
              email: u.email ?? '', password: password ?? ''));
        } else if (kIsWeb) {
          await u.reauthenticateWithPopup(u.providerData.first.providerId == 'apple.com'
              ? fb.AppleAuthProvider()
              : fb.GoogleAuthProvider());
        } else {
          await u.reauthenticateWithProvider(u.providerData.first.providerId == 'apple.com'
              ? fb.AppleAuthProvider()
              : fb.GoogleAuthProvider());
        }
      });

  @override
  Future<void> changePassword(String current, String next) async {
    await reauthenticate(current);
    await _guard('Changing the password', () => _user.updatePassword(next));
  }

  @override
  Future<void> updateDisplayName(String name) =>
      _guard('Changing the name', () => _user.updateDisplayName(name));

  @override
  Future<void> deleteAccount() => _guard('Deleting the account', () => _user.delete());

  /// The NextCue API server emails a link to its reset page on nextcue.cc
  /// (server/web/reset.html). It answers the same whether or not the
  /// account exists.
  @override
  Future<void> sendPasswordReset(String email) async {
    final http.Response res;
    try {
      res = await http
          .post(Uri.parse('${TvdbApi.server}/auth/reset-request'),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({'email': email.trim()}))
          .timeout(const Duration(seconds: 20));
    } catch (_) {
      throw AuthException('No connection. Try again in a moment.');
    }
    if (res.statusCode == 200) return;
    String? message;
    try {
      message = (jsonDecode(res.body) as Map<String, dynamic>)['error'] as String?;
    } catch (_) {}
    throw AuthException(message ?? 'Could not send the email. Try again.');
  }
}

/// Firebase's own messages are developer-facing ("The supplied auth
/// credential is incorrect, malformed or has expired."); map the common
/// codes to plain sentences.
String friendlyFirebaseError(String code, String action) => switch (code) {
  _ when code.startsWith('requests-from-referer') =>
    'Sign-in is not allowed from this address. Open the app at localhost or the live site.',
  'invalid-email' => 'Enter a valid email address.',
  'weak-password' => 'That password is too weak.',
  'expired-action-code' ||
  'invalid-action-code' =>
    'That link has expired or was already used. Ask for a new email.',
  'requires-recent-login' =>
    'For security, log out and log in again, then retry.',
  'too-many-requests' when action == 'Sending the email' =>
    'An email was sent recently. Check your inbox, or wait a minute.',
  'email-already-in-use' => 'An account with this email already exists.',
  'invalid-credential' ||
  'wrong-password' ||
  'user-not-found' => 'Incorrect email or password.',
  'user-disabled' => 'This account has been disabled.',
  'too-many-requests' => 'Too many attempts. Wait a moment and try again.',
  'network-request-failed' => 'No connection. Check your network.',
  'operation-not-allowed' =>
    'This sign-in method is not enabled for this app yet.',
  'account-exists-with-different-credential' =>
    'This email already has an account. Log in with your password.',
  'popup-blocked' => 'Allow pop-ups for this site, then try again.',
  'unauthorized-domain' => 'This domain is not authorized for sign-in yet.',
  _ => '$action failed ($code).',
};

/// App-facing auth state. Router redirects hang off this notifier.
class AuthController extends ChangeNotifier {
  final AuthService service;
  Account? _account;
  bool _restored = false;

  AuthController(this.service, {this.beforeLogout, this.eraseData});

  /// Deletes the account's synced and local data; runs during
  /// [deleteAccount] while the account is still authenticated.
  final Future<void> Function(String uid)? eraseData;

  /// Runs before signing out while the account is still authenticated
  /// (Firestore rules reject writes after sign-out).
  final Future<void> Function()? beforeLogout;

  Account? get account => _account;
  bool get loggedIn => _account != null;
  bool get restored => _restored;

  Future<void> restore() async {
    _account = await service.restore();
    _restored = true;
    notifyListeners();
  }

  Future<void> register(String email, String password, String name) async {
    // The shared demo account keeps its published password.
    if (email.trim().toLowerCase() != demoEmail) {
      final problems = passwordProblems(password, email: email, name: name);
      if (problems.isNotEmpty) {
        throw AuthException('Password needs: ${problems.join(', ').toLowerCase()}.');
      }
    }
    _account = await service.register(email, password, name);
    notifyListeners();
  }

  /// Signed in with an email address that hasn't been confirmed yet.
  bool get needsVerification =>
      _account != null && !_account!.emailVerified && _account!.email != demoEmail;

  bool get lastEmailWasLink => service.lastEmailWasLink;

  /// A one-off message for the login/verify screens ("Email confirmed...").
  String? notice;

  /// Handles the `?mode=...&oobCode=...` a Firebase email link opens the
  /// app with. Call once at startup, after [restore].
  Future<void> handleEmailLink(Uri uri) async {
    final code = uri.queryParameters['oobCode'];
    if (code == null || code.isEmpty) return;
    try {
      switch (uri.queryParameters['mode']) {
        case 'verifyEmail':
          await service.applyVerificationLink(code);
          if (_account != null) await refreshVerification();
          notice =
              _account == null ? 'Email confirmed. Log in to continue.' : null;
      }
    } on AuthException catch (e) {
      // Reloading a used link is not an error once the address is confirmed.
      if (_account == null || needsVerification) notice = e.message;
    }
    notifyListeners();
  }

  /// Sends a fresh verification email; true when it contains a code.
  Future<bool> resendVerification() => service.sendEmailVerification();

  /// Confirms the emailed code; the router leaves the verify screen.
  Future<void> confirmVerificationCode(String code) async {
    await service.confirmVerificationCode(code);
    await refreshVerification();
  }

  /// Re-reads the account; true once the email has been verified.
  Future<bool> refreshVerification() async {
    final a = await service.reload();
    if (a != null) {
      _account = a;
      notifyListeners();
    }
    return !needsVerification;
  }

  Future<void> changePassword(String current, String next) async {
    final a = _account!;
    final problems = passwordProblems(next, email: a.email, name: a.displayName);
    if (problems.isNotEmpty) {
      throw AuthException('Password needs: ${problems.join(', ').toLowerCase()}.');
    }
    await service.changePassword(current, next);
  }

  /// Renames the account (1-40 characters).
  Future<void> updateDisplayName(String name) async {
    final a = _account!;
    final n = name.trim();
    if (n.isEmpty || n.length > 40) {
      throw AuthException('Names are 1 to 40 characters.');
    }
    if (a.email == demoEmail) {
      throw AuthException('The demo profile can’t be edited.');
    }
    await service.updateDisplayName(n);
    _account = Account(
        uid: a.uid,
        email: a.email,
        displayName: n,
        emailVerified: a.emailVerified,
        hasPassword: a.hasPassword);
    notifyListeners();
  }

  /// Permanently deletes the account and everything it stored.
  Future<void> deleteAccount({String? password}) async {
    final uid = _account!.uid;
    await service.reauthenticate(password);
    await eraseData?.call(uid);
    await service.deleteAccount();
    _account = null;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    _account = await service.login(email, password);
    notifyListeners();
  }

  bool get supportsPasswordReset => service.supportsPasswordReset;
  bool get supportsGoogle => service.supportsGoogle;
  bool get supportsApple => service.supportsApple;

  Future<void> signInWithApple() async {
    _account = await service.signInWithApple();
    notifyListeners();
  }

  Future<void> signInWithGoogle() async {
    _account = await service.signInWithGoogle();
    notifyListeners();
  }

  Future<void> sendPasswordReset(String email) =>
      service.sendPasswordReset(email);

  Future<void> logout() async {
    try {
      await beforeLogout?.call();
    } catch (_) {
      // Never block sign-out on a sync failure.
    }
    await service.logout();
    _account = null;
    notifyListeners();
  }
}
