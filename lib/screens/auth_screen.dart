import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../services/auth_service.dart';
import '../services/demo_seed.dart';
import '../theme/tokens.dart';
import '../widgets/password_rules.dart';
import '../widgets/brand.dart';
import '../widgets/common.dart';

/// Login / Register in the Bingely design language (dark surface, red
/// accent, Figtree).
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _register = false;
  bool _busy = false;
  String? _error;
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _name = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _name.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return; // keyboard "done" + button tap must not double-submit
    setState(() {
      _busy = true;
      _error = null;
    });
    final auth = context.read<AuthController>();
    try {
      if (_register) {
        await auth.register(_email.text, _password.text, _name.text);
      } else {
        await auth.login(_email.text, _password.text);
      }
      // Save exactly what was accepted to the browser's password manager.
      TextInput.finishAutofillContext();
      // Router redirect takes over on success.
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (e) {
      if (mounted) setState(() => _error = 'Something went wrong. Try again.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// One-tap demo session: logs into the shared demo account, registering
  /// it on first use. Content is seeded after login (see demo_seed.dart).
  Future<void> _forgot() async {
    final email = _email.text.trim();
    if (!email.contains('@')) {
      setState(() => _error = 'Enter your email above, then tap again.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await context.read<AuthController>().sendPasswordReset(email);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'If an account exists for $email, '
              'a reset link is on its way.',
            ),
          ),
        );
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _google() => _provider((a) => a.signInWithGoogle());

  Future<void> _apple() => _provider((a) => a.signInWithApple());

  Future<void> _provider(Future<void> Function(AuthController) signIn) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await signIn(context.read<AuthController>());
    } on AuthCancelled {
      // Closed the picker: stay on the screen without an error.
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = 'Something went wrong. Try again.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _demo() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final auth = context.read<AuthController>();
    try {
      try {
        await auth.login(demoEmail, demoPassword);
      } on AuthException {
        await auth.register(demoEmail, demoPassword, demoDisplayName);
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (e) {
      if (mounted) setState(() => _error = 'Something went wrong. Try again.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            // One autofill group, so password managers fill and save the
            // email + password pair the app actually sends.
            child: AutofillGroup(child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: BingelyWordmark()),
                const SizedBox(height: AppSpacing.sm),
                Center(
                  child: Text(
                    'Track every show. Miss nothing.',
                    style: AppTextStyles.subtitle,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                _Tabs(
                  register: _register,
                  onChanged:
                      (v) => setState(() {
                        _register = v;
                        _error = null;
                      }),
                ),
                const SizedBox(height: AppSpacing.xl),
                if (_register) ...[
                  _Field(
                    controller: _name,
                    hint: 'Display name',
                    icon: Icons.person_outline,
                    autofillHints: const [AutofillHints.name],
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                _Field(
                  controller: _email,
                  hint: 'Email',
                  icon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email, AutofillHints.username],
                ),
                const SizedBox(height: AppSpacing.md),
                _Field(
                  controller: _password,
                  hint: 'Password',
                  icon: Icons.lock_outline,
                  obscure: true,
                  autofillHints: [
                    _register ? AutofillHints.newPassword : AutofillHints.password
                  ],
                  onSubmitted: (_) => _submit(),
                ),
                if (_register)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.sm),
                    child: PasswordRulesList(
                      password: _password,
                      email: () => _email.text,
                      name: () => _name.text,
                    ),
                  ),
                if (!_register &&
                    context.read<AuthController>().supportsPasswordReset)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _busy ? null : _forgot,
                      child: Text(
                        'Forgot password?',
                        style: AppTextStyles.linkText,
                      ),
                    ),
                  ),
                if (_error == null &&
                    context.watch<AuthController>().notice != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(context.watch<AuthController>().notice!,
                      style: AppTextStyles.subtitle
                          .copyWith(color: AppColors.textPrimary)),
                ],
                if (_error != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    _error!,
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.xl),
                _busy
                    ? Center(
                      child: SizedBox(
                        width: 28,
                        height: 28,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: AppColors.accent,
                        ),
                      ),
                    )
                    : BrandButton(
                      label: _register ? 'CREATE ACCOUNT' : 'LOG IN',
                      onTap: _submit,
                    ),
                if (context.read<AuthController>().supportsApple) ...[
                  const SizedBox(height: AppSpacing.md),
                  FilledButton.icon(
                    key: const Key('appleSignIn'),
                    onPressed: _busy ? null : _apple,
                    icon: const Icon(Icons.apple, size: 22),
                    label: Text(
                      'CONTINUE WITH APPLE',
                      style: AppTextStyles.buttonPillCaps.copyWith(
                        color: AppColors.isLight ? Colors.white : Colors.black,
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor:
                          AppColors.isLight ? Colors.black : Colors.white,
                      foregroundColor:
                          AppColors.isLight ? Colors.white : Colors.black,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.lg,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                  ),
                ],
                if (context.read<AuthController>().supportsGoogle) ...[
                  const SizedBox(height: AppSpacing.md),
                  OutlinedButton.icon(
                    key: const Key('googleSignIn'),
                    onPressed: _busy ? null : _google,
                    icon: const _GoogleG(),
                    label: Text(
                      'CONTINUE WITH GOOGLE',
                      style: AppTextStyles.buttonPillCaps.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.borderSubtle),
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.lg,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                Center(
                  child: GestureDetector(
                    onTap:
                        () => setState(() {
                          _register = !_register;
                          _error = null;
                        }),
                    child: Text(
                      _register
                          ? 'Already have an account?  Log in'
                          : "Don't have an account?  Register",
                      style: AppTextStyles.linkText,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                OutlinedButton(
                  onPressed: _busy ? null : _demo,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.borderSubtle),
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.lg,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                  ),
                  child: Text(
                    'TRY THE DEMO',
                    style: AppTextStyles.buttonPillCaps.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Center(
                  child: Text(
                    'Preloaded account with shows to explore',
                    style: AppTextStyles.subtitle,
                  ),
                ),
              ],
            )),
          ),
        ),
      ),
    );
  }
}

class _Tabs extends StatelessWidget {
  final bool register;
  final ValueChanged<bool> onChanged;
  const _Tabs({required this.register, required this.onChanged});
  @override
  Widget build(BuildContext context) {
    Widget tab(String label, bool isRegister) {
      final active = register == isRegister;
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onChanged(isRegister),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style:
                      active
                          ? AppTextStyles.tabLabelActive
                          : AppTextStyles.tabLabel,
                ),
              ),
              Container(
                height: 3,
                color: active ? AppColors.accent : Colors.transparent,
              ),
            ],
          ),
        ),
      );
    }

    return Row(children: [tab('LOG IN', false), tab('REGISTER', true)]);
  }
}

class _Field extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String>? autofillHints;
  const _Field({
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.keyboardType,
    this.onSubmitted,
    this.autofillHints,
  });

  @override
  State<_Field> createState() => _FieldState();
}

class _FieldState extends State<_Field> {
  bool _shown = false;

  @override
  Widget build(BuildContext context) {
    final w = widget;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          Icon(w.icon, size: 20, color: AppColors.textMuted),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: TextField(
              controller: w.controller,
              obscureText: w.obscure && !_shown,
              keyboardType: w.keyboardType,
              onSubmitted: w.onSubmitted,
              autofillHints: w.autofillHints,
              autocorrect: !w.obscure,
              enableSuggestions: !w.obscure,
              style: AppTextStyles.body,
              cursorColor: AppColors.accent,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: w.hint,
                hintStyle: AppTextStyles.body.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ),
          if (w.obscure)
            IconButton(
              tooltip: _shown ? 'Hide password' : 'Show password',
              icon: Icon(_shown ? Icons.visibility_off : Icons.visibility,
                  size: 20, color: AppColors.textMuted),
              onPressed: () => setState(() => _shown = !_shown),
            ),
        ],
      ),
    );
  }
}

/// The four-colour Google "G", drawn so no image asset is needed.
class _GoogleG extends StatelessWidget {
  const _GoogleG();
  @override
  Widget build(BuildContext context) => const SizedBox(
    width: 18,
    height: 18,
    child: CustomPaint(painter: _GPainter()),
  );
}

class _GPainter extends CustomPainter {
  const _GPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final stroke = s * 0.2;
    final rect = Rect.fromLTWH(stroke / 2, stroke / 2, s - stroke, s - stroke);
    Paint p(Color c) =>
        Paint()
          ..color = c
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke;
    const deg = 3.14159265 / 180;
    canvas.drawArc(
      rect,
      -40 * deg,
      -100 * deg,
      false,
      p(const Color(0xFFEA4335)),
    );
    canvas.drawArc(
      rect,
      -140 * deg,
      -90 * deg,
      false,
      p(const Color(0xFFFBBC05)),
    );
    canvas.drawArc(
      rect,
      130 * deg,
      -90 * deg,
      false,
      p(const Color(0xFF34A853)),
    );
    canvas.drawArc(
      rect,
      40 * deg,
      -40 * deg,
      false,
      p(const Color(0xFF4285F4)),
    );
    canvas.drawRect(
      Rect.fromLTWH(s / 2, s / 2 - stroke / 2, s / 2 - stroke / 4, stroke),
      Paint()..color = const Color(0xFF4285F4),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
