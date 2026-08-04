import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_motion.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/mascot_view.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_entrance.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../application/auth_controller.dart';
import 'widgets/auth_feedback.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _email = TextEditingController();
  final _emailFocus = FocusNode();

  bool _busy = false;
  bool _sent = false;
  String? _emailError;

  @override
  void dispose() {
    _email.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final emailError = Validators.email(_email.text);
    setState(() => _emailError = emailError);
    if (_busy || emailError != null) {
      if (emailError != null) _emailFocus.requestFocus();
      return;
    }

    setState(() => _busy = true);
    final error = await ref
        .read(authControllerProvider)
        .forgotPassword(_email.text);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _sent = error == null;
    });
    if (error != null) {
      showAuthError(
        context,
        error,
        onField: (f, m) {
          if (f == 'email') setState(() => _emailError = m);
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.transparent,
      body: SizedBox.expand(
        child: SafeArea(
          child: Stack(
            children: [
              AnimatedSwitcher(
                duration: NubiDuration.medium,
                switchInCurve: NubiCurves.easeOut,
                child: _sent
                    ? _Sent(
                        key: const ValueKey('sent'),
                        email: _email.text.trim().toLowerCase(),
                        onRetry: () => setState(() => _sent = false),
                      )
                    : _Form(
                        key: const ValueKey('form'),
                        controller: _email,
                        focusNode: _emailFocus,
                        error: _emailError,
                        busy: _busy,
                        onChanged: () => _emailError == null
                            ? null
                            : setState(() => _emailError = null),
                        onSubmit: _submit,
                      ),
              ),
              Positioned(
                top: NubiSpace.xs,
                left: NubiSpace.xs,
                child: NubiIconButton(
                  icon: PhosphorIconsRegular.caretLeft,
                  size: 40,
                  tooltip: 'Volver',
                  onPressed: () => context.canPop()
                      ? context.pop()
                      : context.go(NubiRoutes.login),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Form extends StatelessWidget {
  const _Form({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.error,
    required this.busy,
    required this.onChanged,
    required this.onSubmit,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String? error;
  final bool busy;
  final VoidCallback onChanged;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          NubiSpace.lg,
          NubiSpace.xxl,
          NubiSpace.lg,
          NubiSpace.lg,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight - NubiSpace.xxl - NubiSpace.lg,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const NubiEntrance(
                child: Center(
                  child: MascotView(
                    mood: MascotMood.thinking,
                    size: 132,
                    animate: false,
                  ),
                ),
              ),
              const SizedBox(height: NubiSpace.md),
              NubiEntrance(
                index: 1,
                child: Text(
                  '¿Olvidaste tu contraseña?',
                  textAlign: TextAlign.center,
                  style: context.text.headlineSmall,
                ),
              ),
              const SizedBox(height: NubiSpace.xxs),
              NubiEntrance(
                index: 2,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: Text(
                      'Escribe tu correo y te enviamos un código para crear una '
                      'nueva.',
                      textAlign: TextAlign.center,
                      style: context.text.bodyMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: NubiSpace.xl),
              NubiEntrance(
                index: 3,
                child: NubiTextField(
                  controller: controller,
                  focusNode: focusNode,
                  label: 'Correo electrónico',
                  hint: 'kevin@ejemplo.com',
                  leadingIcon: PhosphorIconsRegular.envelopeSimple,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.email],
                  errorText: error,
                  onChanged: (_) => onChanged(),
                  onSubmitted: (_) => onSubmit(),
                ),
              ),
              const SizedBox(height: NubiSpace.lg),
              NubiEntrance(
                index: 4,
                child: NubiButton(
                  label: 'Enviar enlace',
                  busy: busy,
                  onPressed: onSubmit,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Sent extends StatelessWidget {
  const _Sent({super.key, required this.email, required this.onRetry});

  final String email;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          NubiSpace.lg,
          NubiSpace.xxl,
          NubiSpace.lg,
          NubiSpace.lg,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight - NubiSpace.xxl - NubiSpace.lg,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const NubiEntrance(
                child: Center(
                  child: MascotView(
                    mood: MascotMood.celebrating,
                    size: 132,
                    animate: false,
                  ),
                ),
              ),
              const SizedBox(height: NubiSpace.md),
              NubiEntrance(
                index: 1,
                child: Text(
                  'Revisa tu correo',
                  textAlign: TextAlign.center,
                  style: context.text.headlineSmall,
                ),
              ),
              const SizedBox(height: NubiSpace.sm),
              NubiEntrance(index: 2, child: _EmailChip(email: email)),
              const SizedBox(height: NubiSpace.sm),
              NubiEntrance(
                index: 3,
                child: Text(
                  'Si esa dirección tiene una cuenta, le acaba de llegar un código '
                  'de 6 dígitos para restablecer la contraseña.',
                  textAlign: TextAlign.center,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ),
              const SizedBox(height: NubiSpace.lg),
              const NubiEntrance(index: 4, child: _SpamHint()),
              const SizedBox(height: NubiSpace.lg),
              NubiEntrance(
                index: 5,
                child: NubiButton(
                  label: 'Ya tengo el código',
                  onPressed: () => context.push(
                    Uri(
                      path: NubiRoutes.resetPassword,
                      queryParameters: {'email': email},
                    ).toString(),
                  ),
                ),
              ),
              const SizedBox(height: NubiSpace.xs),
              NubiEntrance(
                index: 6,
                child: NubiButton(
                  label: 'Usar otro correo',
                  variant: NubiButtonVariant.ghost,
                  onPressed: onRetry,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmailChip extends StatelessWidget {
  const _EmailChip({required this.email});
  final String email;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: NubiSpace.md,
          vertical: NubiSpace.xs,
        ),
        decoration: BoxDecoration(
          color: NubiColors.primary.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(NubiRadius.pill),
        ),
        child: Text(
          email,
          textAlign: TextAlign.center,
          style: context.text.titleSmall?.copyWith(color: NubiColors.primary),
        ),
      ),
    );
  }
}

class _SpamHint extends StatelessWidget {
  const _SpamHint();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(NubiSpace.md),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(NubiRadius.card),
        border: Border.all(color: context.colors.outline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            PhosphorIconsRegular.info,
            size: NubiIconSize.md,
            color: context.colors.onSurfaceVariant,
          ),
          const SizedBox(width: NubiSpace.sm),
          Expanded(
            child: Text(
              '¿No lo ves? Mira en spam o correo no deseado — a veces el código '
              'aterriza ahí.',
              style: context.text.bodySmall?.copyWith(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}