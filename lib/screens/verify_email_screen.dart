import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../services/auth_service.dart';
import '../theme/tokens.dart';
import '../widgets/brand.dart';
import '../widgets/common.dart';

/// Shown after registering until the account's email is confirmed with the
/// 6-digit code from the email. The router keeps unverified accounts here
/// (see buildRouter). The email's button opens `/verify-email?code=…`,
/// which arrives as [initialCode] and is submitted straight away.
class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key, this.initialCode, this.codes = true});
  final String? initialCode;

  /// Code entry; false forces the link view (the server falls back to
  /// Firebase's link email when codes aren't set up).
  final bool codes;
  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

/// Formats typed digits as "123-456" (pasting "123-456" works too).
class CodeInputFormatter extends TextInputFormatter {
  static const int length = 6;

  static String digits(String s) {
    final d = s.replaceAll(RegExp(r'\D'), '');
    return d.length > length ? d.substring(0, length) : d;
  }

  static String format(String s) {
    final d = digits(s);
    return d.length > 3 ? '${d.substring(0, 3)}-${d.substring(3)}' : d;
  }

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = format(newValue.text);
    return TextEditingValue(
        text: text, selection: TextSelection.collapsed(offset: text.length));
  }
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final _code = TextEditingController();
  bool _busy = false;
  String? _message;
  bool _isError = false;

  /// The last email was Firebase's link email, not a code (codes aren't set
  /// up on the API server): offer the "I opened the link" check as well.
  bool _linkSent = false;
  int _cooldown = 0;
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthController>();
    _linkSent = auth.lastEmailWasLink || !widget.codes;
    _message = auth.needsVerification ? auth.notice : null;
    _isError = _message != null;
    final initial = CodeInputFormatter.digits(widget.initialCode ?? '');
    if (initial.isNotEmpty) {
      _code.text = CodeInputFormatter.format(initial);
      if (initial.length == CodeInputFormatter.length) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _confirm());
      }
    }
  }

  @override
  void dispose() {
    _tick?.cancel();
    _code.dispose();
    super.dispose();
  }

  void _startCooldown() {
    _tick?.cancel();
    setState(() => _cooldown = 60);
    _tick = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted || _cooldown <= 1) t.cancel();
      if (mounted) setState(() => _cooldown--);
    });
  }

  Future<void> _run(Future<String?> Function(AuthController) action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      final m = await action(context.read<AuthController>());
      if (mounted) {
        setState(() {
          _message = m;
          _isError = false;
        });
      }
    } on AuthException catch (e) {
      if (mounted) {
        setState(() {
          _message = e.message;
          _isError = true;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirm() => _run((a) async {
        final digits = CodeInputFormatter.digits(_code.text);
        if (digits.length != CodeInputFormatter.length) {
          throw AuthException('Enter all 6 digits of the code.');
        }
        await a.confirmVerificationCode(digits);
        HapticFeedback.mediumImpact();
        return null; // the router moves on
      });

  Future<void> _resend() => _run((a) async {
        final code = await a.resendVerification();
        _startCooldown();
        if (mounted) setState(() => _linkSent = !code);
        final email = a.account?.email ?? 'your address';
        return code
            ? 'Sent a new code to $email.'
            : 'Sent a confirmation link to $email. Open it, then tap '
                '"I opened the link".';
      });

  @override
  Widget build(BuildContext context) {
    final email = context.watch<AuthController>().account?.email ?? '';
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: BingelyMark(size: 64)),
                  const SizedBox(height: AppSpacing.lg),
                  Text('Confirm your email',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.sectionHeader),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    _linkSent
                        ? 'We emailed a confirmation link to $email. Open it '
                            'on this device, then come back. Check your spam '
                            "folder if it isn't there."
                        : 'We emailed a 6-digit code to $email. Enter it below. '
                            "Check your spam folder if it isn't there.",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.subtitle,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  if (!_linkSent) ...[
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: TextField(
                      key: const Key('verifyCodeField'),
                      controller: _code,
                      autofocus: true,
                      enabled: !_busy,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      autofillHints: const [AutofillHints.oneTimeCode],
                      inputFormatters: [CodeInputFormatter()],
                      style: AppTextStyles.screenTitle
                          .copyWith(letterSpacing: 6, fontSize: 28),
                      cursorColor: AppColors.accent,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: '000-000',
                        hintStyle: AppTextStyles.screenTitle.copyWith(
                            letterSpacing: 6,
                            fontSize: 28,
                            color: AppColors.textDisabled),
                        semanticCounterText: '',
                      ),
                      onChanged: (v) {
                        if (CodeInputFormatter.digits(v).length ==
                            CodeInputFormatter.length) {
                          _confirm();
                        }
                      },
                      onSubmitted: (_) => _confirm(),
                    ),
                  ),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  _busy
                      ? const Center(
                          child: SizedBox(
                              width: 28,
                              height: 28,
                              child: CircularProgressIndicator(
                                  strokeWidth: 3, color: AppColors.accent)))
                      : _linkSent
                          ? BrandButton(
                              label: "I'VE OPENED THE LINK",
                              onTap: () => _run((a) async =>
                                  await a.refreshVerification()
                                      ? null
                                      : 'Not confirmed yet. Open the link in '
                                          'the email first.'))
                          : BrandButton(label: 'CONFIRM', onTap: _confirm),
                  if (_message != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    Semantics(
                      liveRegion: true,
                      child: Text(_message!,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.subtitle.copyWith(
                              color: _isError ? AppColors.error : null)),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  TextButton(
                    onPressed: _busy || _cooldown > 0 ? null : _resend,
                    child: Text(
                        _cooldown > 0
                            ? 'Send again in ${_cooldown}s'
                            : 'Send the email again',
                        style: AppTextStyles.linkText),
                  ),
                  TextButton(
                    onPressed: _busy
                        ? null
                        : () => context.read<AuthController>().logout(),
                    child: Text('Use a different account',
                        style: AppTextStyles.linkText),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
