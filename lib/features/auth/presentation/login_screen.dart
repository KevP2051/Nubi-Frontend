import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_entrance.dart';
import '../../../core/widgets/nubi_gradient_text.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../application/auth_controller.dart';
import 'widgets/auth_feedback.dart';
import 'widgets/auth_footer.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _busy = false;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  bool _validate() {
    final emailError = Validators.email(_email.text);
    final passwordError = Validators.loginPassword(_password.text);
    setState(() {
      _emailError = emailError;
      _passwordError = passwordError;
    });
    if (emailError != null) {
      _emailFocus.requestFocus();
    } else if (passwordError != null) {
      _passwordFocus.requestFocus();
    }
    return emailError == null && passwordError == null;
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (_busy || !_validate()) return;

    setState(() => _busy = true);
    final error = await ref
        .read(authControllerProvider)
        .login(email: _email.text, password: _password.text);
    if (!mounted) return;
    setState(() => _busy = false);

    if (error != null) {
      showAuthError(context, error, onField: _applyFieldError);
    }
  }

  void _applyFieldError(String field, String message) {
    setState(() {
      if (field == 'email') _emailError = message;
      if (field == 'password') _passwordError = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SizedBox.expand(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: NubiSpace.lg,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 80),
                        ...NubiEntrance.stagger([
                          Center(
                            child: Image.asset(
                              'assets/logo/logo.png',
                              height: 48,
                              errorBuilder: (context, _, _) => NubiGradientText(
                                'nubi',
                                style: const TextStyle(
                                  fontSize: 44,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -1.5,
                                ),
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              const SizedBox(height: NubiSpace.md),
                              Text(
                                '¡Bienvenido de nuevo!',
                                textAlign: TextAlign.center,
                                style: context.text.headlineSmall,
                              ),
                              const SizedBox(height: NubiSpace.xxs),
                              Text(
                                'Nos alegra verte otra vez',
                                textAlign: TextAlign.center,
                                style: context.text.bodyMedium?.copyWith(
                                  color: context.colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: NubiSpace.lg),
                            child: NubiTextField(
                              controller: _email,
                              focusNode: _emailFocus,
                              label: 'Correo electrónico',
                              hint: 'kevin@ejemplo.com',
                              leadingIcon: PhosphorIconsRegular.envelopeSimple,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.email],
                              errorText: _emailError,
                              onChanged: (_) => _emailError == null
                                  ? null
                                  : setState(() => _emailError = null),
                              onSubmitted: (_) => _passwordFocus.requestFocus(),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: NubiSpace.md),
                            child: NubiTextField(
                              controller: _password,
                              focusNode: _passwordFocus,
                              label: 'Contraseña',
                              hint: '••••••••',
                              leadingIcon: PhosphorIconsRegular.lock,
                              obscure: true,
                              textInputAction: TextInputAction.done,
                              autofillHints: const [AutofillHints.password],
                              errorText: _passwordError,
                              onChanged: (_) => _passwordError == null
                                  ? null
                                  : setState(() => _passwordError = null),
                              onSubmitted: (_) => _submit(),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: NubiSpace.xs),
                              Align(
                                alignment: Alignment.centerRight,
                                child: GestureDetector(
                                  onTap: () =>
                                      context.push(NubiRoutes.forgotPassword),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: NubiSpace.xs,
                                    ),
                                    child: Text(
                                      '¿Olvidaste tu contraseña?',
                                      style: context.text.labelMedium?.copyWith(
                                        color: context.colors.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: NubiSpace.sm),
                              NubiButton(
                                label: 'Iniciar sesión',
                                busy: _busy,
                                onPressed: _submit,
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: NubiSpace.lg),
                              const AuthDivider('o continúa con'),
                              const SizedBox(height: NubiSpace.md),
                              AuthSocialRow(
                                onEmail: () => _emailFocus.requestFocus(),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: NubiSpace.lg),
                            child: AuthAltLink(
                              question: '¿No tienes cuenta?',
                              action: 'Regístrate',
                              onTap: () => context.push(NubiRoutes.register),
                            ),
                          ),
                        ]),
                        const SizedBox(height: NubiSpace.md),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}