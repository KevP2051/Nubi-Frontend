import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../../auth/application/auth_controller.dart';
import '../../auth/presentation/widgets/password_strength_bar.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _current = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  bool _busy = false;
  String? _currentError;
  String? _passwordError;
  String? _confirmError;

  @override
  void dispose() {
    _current.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final currentError =
        Validators.required(_current.text, message: 'Escribe tu contraseña actual');
    final passwordError = Validators.newPassword(_password.text);
    final confirmError =
        Validators.confirmPassword(_confirm.text, _password.text);

    setState(() {
      _currentError = currentError;
      _passwordError = passwordError;
      _confirmError = confirmError;
    });
    if (_busy ||
        currentError != null ||
        passwordError != null ||
        confirmError != null) {
      return;
    }

    setState(() => _busy = true);
    final error = await ref.read(authControllerProvider).changePassword(
          currentPassword: _current.text,
          newPassword: _password.text,
        );
    if (!mounted) return;
    setState(() => _busy = false);

    if (error != null) {
      showApiError(context, error, onField: (f, m) {
        setState(() {
          if (f == 'currentPassword') _currentError = m;
          if (f == 'newPassword') _passwordError = m;
        });
      });
      return;
    }
    NubiSnackbar.show(context,
        message: 'Contraseña actualizada', tone: NubiSnackTone.success);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NubiAppBar(title: 'Cambiar contraseña'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(NubiSpace.lg),
            children: [
              NubiTextField(
                controller: _current,
                label: 'Contraseña actual',
                obscure: true,
                errorText: _currentError,
                autofillHints: const [AutofillHints.password],
              ),
              const SizedBox(height: NubiSpace.md),
              NubiTextField(
                controller: _password,
                label: 'Nueva contraseña',
                obscure: true,
                errorText: _passwordError,
                autofillHints: const [AutofillHints.newPassword],
                onChanged: (_) => setState(() {
                  if (_passwordError != null) _passwordError = null;
                }),
              ),
              const SizedBox(height: NubiSpace.xs),
              PasswordStrengthBar(password: _password.text),
              const SizedBox(height: NubiSpace.md),
              NubiTextField(
                controller: _confirm,
                label: 'Confirma la nueva contraseña',
                obscure: true,
                errorText: _confirmError,
                autofillHints: const [AutofillHints.newPassword],
              ),
              const SizedBox(height: NubiSpace.md),
              Text(
                'Aquí sigues dentro, pero se cerrará la sesión en tus otros '
                'dispositivos.',
                style: context.text.bodySmall,
              ),
              const SizedBox(height: NubiSpace.xl),
              NubiButton(label: 'Guardar', busy: _busy, onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}