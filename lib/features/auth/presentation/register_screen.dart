import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_motion.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/mascot_view.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_entrance.dart';
import '../../../core/widgets/nubi_pressable.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../application/auth_controller.dart';
import 'widgets/auth_feedback.dart';
import 'widgets/auth_footer.dart';
import 'widgets/password_strength_bar.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();

  bool _busy = false;
  bool _acceptedTerms = false;
  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmError;
  String? _termsError;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  bool _validate() {
    final nameError = Validators.fullName(_name.text);
    final emailError = Validators.email(_email.text);
    final passwordError = Validators.newPassword(_password.text);
    final confirmError = Validators.confirmPassword(_confirm.text, _password.text);
    setState(() {
      _nameError = nameError;
      _emailError = emailError;
      _passwordError = passwordError;
      _confirmError = confirmError;
      _termsError = _acceptedTerms ? null : 'Acepta los términos para continuar';
    });

    if (nameError != null) {
      _nameFocus.requestFocus();
    } else if (emailError != null) {
      _emailFocus.requestFocus();
    } else if (passwordError != null) {
      _passwordFocus.requestFocus();
    } else if (confirmError != null) {
      _confirmFocus.requestFocus();
    }

    return nameError == null &&
        emailError == null &&
        passwordError == null &&
        confirmError == null &&
        _acceptedTerms;
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (_busy || !_validate()) return;

    setState(() => _busy = true);
    final error = await ref.read(authControllerProvider).register(
          fullName: _name.text,
          email: _email.text,
          password: _password.text,
        );
    if (!mounted) return;
    setState(() => _busy = false);

    if (error != null) {
      showAuthError(context, error, onField: _applyFieldError);
    }
  }

  void _applyFieldError(String field, String message) {
    setState(() {
      if (field == 'fullName') _nameError = message;
      if (field == 'email') _emailError = message;
      if (field == 'password') _passwordError = message;
    });
  }

  void _openLegal(String document) {
    NubiSnackbar.show(context, message: '$document estará disponible pronto.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SizedBox.expand(
        child: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  NubiSpace.lg,
                  0,
                  NubiSpace.lg,
                  NubiSpace.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: NubiSpace.xxl),
                    ...NubiEntrance.stagger([
                      Center(
                        child: MascotView(
                          mood: MascotMood.hello,
                          size: 132,
                          animate: false,
                        ),
                      ),
                      Column(
                        children: [
                          const SizedBox(height: NubiSpace.md),
                          Text(
                            '¡Crea tu cuenta!',
                            textAlign: TextAlign.center,
                            style: context.text.headlineSmall,
                          ),
                          const SizedBox(height: NubiSpace.xxs),
                          Text(
                            'Empieza a tomar el control',
                            textAlign: TextAlign.center,
                            style: context.text.bodyMedium?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: NubiSpace.xl),
                        child: NubiTextField(
                          controller: _name,
                          focusNode: _nameFocus,
                          label: 'Nombre completo',
                          hint: 'Kevin Poveda',
                          leadingIcon: PhosphorIconsRegular.user,
                          textCapitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.name],
                          errorText: _nameError,
                          onChanged: (_) => _nameError == null
                              ? null
                              : setState(() => _nameError = null),
                          onSubmitted: (_) => _emailFocus.requestFocus(),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: NubiSpace.md),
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: NubiSpace.md),
                          NubiTextField(
                            controller: _password,
                            focusNode: _passwordFocus,
                            label: 'Contraseña',
                            hint: 'Mínimo 8 caracteres',
                            leadingIcon: PhosphorIconsRegular.lock,
                            obscure: true,
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.newPassword],
                            errorText: _passwordError,
                            onChanged: (_) => setState(() {
                              _passwordError = null;
                              _confirmError = null;
                            }),
                            onSubmitted: (_) => _confirmFocus.requestFocus(),
                          ),
                          const SizedBox(height: NubiSpace.md),
                          NubiTextField(
                            controller: _confirm,
                            focusNode: _confirmFocus,
                            label: 'Confirma tu contraseña',
                            hint: 'Repite la contraseña',
                            leadingIcon: PhosphorIconsRegular.lock,
                            obscure: true,
                            textInputAction: TextInputAction.done,
                            autofillHints: const [AutofillHints.newPassword],
                            errorText: _confirmError,
                            onChanged: (_) => _confirmError == null
                                ? null
                                : setState(() => _confirmError = null),
                            onSubmitted: (_) => _submit(),
                          ),
                          PasswordStrengthBar(password: _password.text),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: NubiSpace.md),
                        child: _TermsCheckbox(
                          value: _acceptedTerms,
                          error: _termsError,
                          onChanged: (v) => setState(() {
                            _acceptedTerms = v;
                            if (v) _termsError = null;
                          }),
                          onOpenTerms: () =>
                              _openLegal('Los Términos y Condiciones'),
                          onOpenPrivacy: () =>
                              _openLegal('La Política de Privacidad'),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: NubiSpace.lg),
                        child: NubiButton(
                          label: 'Crear cuenta',
                          busy: _busy,
                          onPressed: _submit,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: NubiSpace.lg),
                          const AuthDivider('o continúa con'),
                          const SizedBox(height: NubiSpace.md),
                          AuthSocialRow(
                              onEmail: () => _emailFocus.requestFocus()),
                          const SizedBox(height: NubiSpace.lg),
                          AuthAltLink(
                            question: '¿Ya tienes cuenta?',
                            action: 'Inicia sesión',
                            onTap: () => context.canPop()
                                ? context.pop()
                                : context.go('/login'),
                          ),
                        ],
                      ),
                    ]),
                  ],
                ),
              ),

              Positioned(
                top: NubiSpace.xs,
                left: NubiSpace.xs,
                child: NubiIconButton(
                  icon: PhosphorIconsRegular.caretLeft,
                  size: 40,
                  tooltip: 'Volver',
                  onPressed: () => context.canPop() ? context.pop() : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TermsCheckbox extends StatelessWidget {
  const _TermsCheckbox({
    required this.value,
    required this.error,
    required this.onChanged,
    required this.onOpenTerms,
    required this.onOpenPrivacy,
  });

  final bool value;
  final String? error;
  final ValueChanged<bool> onChanged;
  final VoidCallback onOpenTerms;
  final VoidCallback onOpenPrivacy;

  @override
  Widget build(BuildContext context) {
    final link = context.text.bodySmall?.copyWith(
      color: context.colors.primary,
      fontWeight: FontWeight.w600,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              checked: value,
              label: 'Acepto los términos y condiciones',
              child: NubiPressable(
                onTap: () => onChanged(!value),
                borderRadius: BorderRadius.circular(NubiRadius.xs),
                child: Padding(

                  padding: const EdgeInsets.all(NubiSpace.sm),
                  child: AnimatedContainer(
                    duration: NubiDuration.fast,
                    curve: NubiCurves.easeOut,
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: value ? NubiColors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(
                        color: value
                            ? NubiColors.primary
                            : (error != null
                                ? context.colors.error
                                : context.colors.outline),
                        width: 1.5,
                      ),
                    ),
                    child: value
                        ? const Icon(
                            PhosphorIconsBold.check,
                            size: 14,
                            color: Colors.white,
                          )
                        : null,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: NubiSpace.sm),
                child: Text.rich(
                  TextSpan(
                    text: 'Acepto los ',
                    style: context.text.bodySmall,
                    children: [
                      TextSpan(
                        text: 'Términos y Condiciones',
                        style: link,
                        recognizer: TapGestureRecognizer()
                          ..onTap = onOpenTerms,
                      ),
                      const TextSpan(text: ' y la '),
                      TextSpan(
                        text: 'Política de Privacidad',
                        style: link,
                        recognizer: TapGestureRecognizer()
                          ..onTap = onOpenPrivacy,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        if (error != null)
          Padding(

            padding: const EdgeInsets.only(left: 46, top: NubiSpace.xxs),
            child: Text(
              error!,
              style: context.text.labelSmall?.copyWith(
                color: context.colors.error,
              ),
            ),
          ),
      ],
    );
  }
}