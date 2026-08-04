import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/error/error_code.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/mascot_view.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_otp_field.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../application/auth_controller.dart';
import 'widgets/auth_feedback.dart';
import 'widgets/auth_shell.dart';
import 'widgets/password_strength_bar.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key, this.email});

  final String? email;

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  static const _codeLength = 6;

  final _otpKey = GlobalKey<NubiOtpFieldState>();
  late final _email = TextEditingController(text: widget.email ?? '');
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  String _code = '';
  bool _busy = false;
  String? _emailError;
  String? _codeError;
  String? _passwordError;
  String? _confirmError;

  bool get _emailIsKnown => (widget.email ?? '').trim().isNotEmpty;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  bool _validate() {
    final emailError = Validators.email(_email.text);
    final codeError = _code.length == _codeLength
        ? null
        : 'Escribe los $_codeLength dígitos del código';
    final passwordError = Validators.newPassword(_password.text);
    final confirmError =
        Validators.confirmPassword(_confirm.text, _password.text);

    setState(() {
      _emailError = emailError;
      _codeError = codeError;
      _passwordError = passwordError;
      _confirmError = confirmError;
    });
    return emailError == null &&
        codeError == null &&
        passwordError == null &&
        confirmError == null;
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (_busy || !_validate()) return;

    setState(() => _busy = true);
    final error = await ref.read(authControllerProvider).resetPassword(
          email: _email.text,
          code: _code,
          newPassword: _password.text,
        );
    if (!mounted) return;
    setState(() => _busy = false);

    if (error == null) {
      NubiSnackbar.show(
        context,
        message: 'Contraseña actualizada. Inicia sesión con la nueva.',
        tone: NubiSnackTone.success,
      );
      context.go(NubiRoutes.login);
      return;
    }

    showAuthError(context, error, onField: (f, m) {
      setState(() {
        if (f == 'newPassword') _passwordError = m;
        if (f == 'email') _emailError = m;
        if (f == 'code') _codeError = m;
      });
    });

    if (error.code == ErrorCode.tokenInvalid) {
      _otpKey.currentState?.clear();
      setState(() {
        _code = '';
        _codeError = 'El código no es válido o ya caducó';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      showBack: true,
      headerLogo: true,
      mascotMood: MascotMood.thinking,
      title: 'Nueva contraseña',
      subtitle: _emailIsKnown
          ? 'Escribe el código que enviamos a'
          : 'Escribe el código que te enviamos y elige una contraseña nueva.',
      children: [
        if (_emailIsKnown) ...[
          Center(
            child: Text(
              _email.text.trim(),
              textAlign: TextAlign.center,
              style: context.text.labelLarge
                  ?.copyWith(color: context.colors.primary),
            ),
          ),
          const SizedBox(height: NubiSpace.lg),
        ] else ...[
          NubiTextField(
            controller: _email,
            label: 'Correo electrónico',
            hint: 'El correo al que llegó el código',
            leadingIcon: PhosphorIconsRegular.envelopeSimple,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
            errorText: _emailError,
            onChanged: (_) =>
                _emailError == null ? null : setState(() => _emailError = null),
          ),
          const SizedBox(height: NubiSpace.md),
        ],

        NubiOtpField(
          key: _otpKey,
          length: _codeLength,
          hasError: _codeError != null,
          onChanged: (v) => setState(() {
            _code = v;
            _codeError = null;
          }),
        ),
        if (_codeError != null) ...[
          const SizedBox(height: NubiSpace.xs),
          Center(
            child: Text(
              _codeError!,
              textAlign: TextAlign.center,
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.error),
            ),
          ),
        ],
        const SizedBox(height: NubiSpace.xs),
        Center(
          child: Text(
            'Caduca en 10 minutos y admite 5 intentos.',
            textAlign: TextAlign.center,
            style: context.text.bodySmall
                ?.copyWith(color: context.colors.onSurfaceVariant),
          ),
        ),
        const SizedBox(height: NubiSpace.lg),

        NubiTextField(
          controller: _password,
          label: 'Nueva contraseña',
          hint: 'Mínimo 8 caracteres',
          leadingIcon: PhosphorIconsRegular.lock,
          obscure: true,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.newPassword],
          errorText: _passwordError,
          onChanged: (_) => setState(() => _passwordError = null),
        ),
        PasswordStrengthBar(password: _password.text),
        const SizedBox(height: NubiSpace.md),
        NubiTextField(
          controller: _confirm,
          label: 'Confirmar contraseña',
          hint: 'Repite la contraseña',
          leadingIcon: PhosphorIconsRegular.lockKey,
          obscure: true,
          textInputAction: TextInputAction.done,
          errorText: _confirmError,
          onChanged: (_) => _confirmError == null
              ? null
              : setState(() => _confirmError = null),
          onSubmitted: (_) => _submit(),
        ),
        const SizedBox(height: NubiSpace.md),
        NubiButton(label: 'Guardar contraseña', busy: _busy, onPressed: _submit),
      ],
    );
  }
}