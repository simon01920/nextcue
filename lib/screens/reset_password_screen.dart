import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/auth_service.dart';
import '../theme/tokens.dart';
import '../widgets/brand.dart';
import '../widgets/common.dart';
import '../widgets/password_rules.dart';

/// Opened by a password-reset email link: choose the new password.
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await context.read<AuthController>().completePasswordReset(_password.text);
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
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
                  Text('Choose a new password',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.sectionHeader),
                  const SizedBox(height: AppSpacing.sm),
                  Text('For ${auth.resetEmail ?? 'your account'}',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.subtitle),
                  const SizedBox(height: AppSpacing.xl),
                  TextField(
                    key: const Key('newPasswordField'),
                    controller: _password,
                    obscureText: true,
                    autofocus: true,
                    onSubmitted: (_) => _save(),
                    decoration:
                        const InputDecoration(labelText: 'New password'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  PasswordRulesList(
                      password: _password,
                      email: () => auth.resetEmail ?? '',
                      name: () => ''),
                  if (_error != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text(_error!,
                        style: AppTextStyles.subtitle
                            .copyWith(color: AppColors.error)),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  _busy
                      ? const Center(
                          child: SizedBox(
                              width: 28,
                              height: 28,
                              child: CircularProgressIndicator(
                                  strokeWidth: 3, color: AppColors.accent)))
                      : BrandButton(label: 'SAVE PASSWORD', onTap: _save),
                  TextButton(
                    onPressed: _busy ? null : () => auth.cancelPasswordReset(),
                    child: Text('Cancel', style: AppTextStyles.linkText),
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
