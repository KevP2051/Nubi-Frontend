import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/widgets/nubi_pressable.dart';
import '../../../../core/widgets/nubi_snackbar.dart';

class AuthDivider extends StatelessWidget {
  const AuthDivider(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Divider(color: context.colors.outline, thickness: 1),
    );
    return Row(
      children: [
        line,
        Flexible(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: NubiSpace.sm),
            child: Text(
              label,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
        line,
      ],
    );
  }
}

class AuthSocialRow extends StatelessWidget {
  const AuthSocialRow({super.key, required this.onEmail});

  final VoidCallback onEmail;

  void _soon(BuildContext context, String provider) {
    NubiSnackbar.show(
      context,
      message: 'Continuar con $provider estará disponible pronto.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SocialButton(
            icon: PhosphorIconsBold.googleLogo,
            label: 'Continuar con Google',
            onTap: () => _soon(context, 'Google'),
          ),
        ),
        const SizedBox(width: NubiSpace.sm),
        Expanded(
          child: _SocialButton(
            icon: PhosphorIconsFill.appleLogo,
            label: 'Continuar con Apple',
            onTap: () => _soon(context, 'Apple'),
          ),
        ),
        const SizedBox(width: NubiSpace.sm),
        Expanded(
          child: _SocialButton(
            icon: PhosphorIconsRegular.envelopeSimple,
            label: 'Continuar con tu correo',
            onTap: onEmail,
          ),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: NubiPressable(
        onTap: onTap,
        borderRadius: BorderRadius.circular(NubiRadius.button),
        child: Container(
          height: NubiSizes.buttonHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(NubiRadius.button),
            border: Border.all(color: context.colors.outline),
          ),
          child: Icon(
            icon,
            size: NubiIconSize.md,
            color: context.colors.onSurface,
          ),
        ),
      ),
    );
  }
}

class AuthAltLink extends StatelessWidget {
  const AuthAltLink({
    super.key,
    required this.question,
    required this.action,
    required this.onTap,
  });

  final String question;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: '$question ',
        style: context.text.bodyMedium,
        children: [
          TextSpan(
            text: action,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.primary,
              fontWeight: FontWeight.w600,
            ),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}