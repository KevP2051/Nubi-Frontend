import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/widgets/mascot_view.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_otp_field.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import 'widgets/auth_shell.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key, this.email});

  final String? email;

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  static const _resendSeconds = 45;

  String _code = '';
  int _remaining = _resendSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    setState(() => _remaining = _resendSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_remaining <= 1) {
        t.cancel();
        setState(() => _remaining = 0);
      } else {
        setState(() => _remaining--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onVerify() {
    NubiSnackbar.show(
      context,
      message: 'La verificación por código aún no está disponible.',
    );
  }

  String get _target => widget.email ?? 'tu correo';

  @override
  Widget build(BuildContext context) {
    final canResend = _remaining == 0;

    return AuthShell(
      showBack: true,
      headerLogo: true,
      mascotMood: MascotMood.celebrating,
      title: 'Verifica tu correo',
      subtitle: 'Hemos enviado un código a $_target',
      children: [
        NubiOtpField(
          length: 6,
          onChanged: (v) => setState(() => _code = v),
          onCompleted: (v) => setState(() => _code = v),
        ),
        const SizedBox(height: NubiSpace.lg),
        Center(
          child: canResend
              ? GestureDetector(
                  onTap: _startCountdown,
                  child: Text(
                    'Reenviar código',
                    style: context.text.labelMedium
                        ?.copyWith(color: context.colors.primary),
                  ),
                )
              : Text.rich(
                  TextSpan(
                    text: 'Reenviar código en ',
                    style: context.text.bodySmall,
                    children: [
                      TextSpan(
                        text: '00:${_remaining.toString().padLeft(2, '0')}',
                        style: context.text.labelMedium
                            ?.copyWith(color: context.colors.onSurface),
                      ),
                    ],
                  ),
                ),
        ),
        const SizedBox(height: NubiSpace.lg),
        NubiButton(
          label: 'Verificar',
          onPressed: _code.length == 6 ? _onVerify : null,
        ),
        const SizedBox(height: NubiSpace.xs),
        NubiButton(
          label: 'Volver',
          variant: NubiButtonVariant.ghost,
          onPressed: () => context.canPop() ? context.pop() : context.go(NubiRoutes.login),
        ),
      ],
    );
  }
}