import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/widgets/mascot_view.dart';
import '../../../../core/widgets/nubi_button.dart';
import '../../../../core/widgets/nubi_entrance.dart';

class AuthShell extends StatelessWidget {
  const AuthShell({
    super.key,
    required this.children,
    this.title,
    this.subtitle,
    this.mascotMood = MascotMood.happy,
    this.mascotSize = 150,
    this.headerLogo = false,
    this.showBack = false,
    this.footer,
  });

  final List<Widget> children;
  final String? title;
  final String? subtitle;
  final MascotMood mascotMood;
  final double mascotSize;

  final bool headerLogo;
  final bool showBack;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SizedBox.expand(
        child: SafeArea(
          child: Column(
            children: [
              if (showBack)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: NubiSpace.xs,
                      top: NubiSpace.xs,
                    ),
                    child: NubiIconButton(
                      icon: PhosphorIconsRegular.caretLeft,
                      size: 40,
                      onPressed: () => context.canPop() ? context.pop() : null,
                    ),
                  ),
                ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: NubiSpace.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: showBack ? NubiSpace.md : NubiSpace.xl),
                      Center(
                        child: headerLogo
                            ? Image.asset(
                                'assets/logo/logo.png',
                                height: 44,
                                errorBuilder: (context, _, _) => MascotView(
                                  mood: mascotMood,
                                  size: mascotSize,
                                  animate: false,
                                ),
                              )
                            : MascotView(
                                mood: mascotMood,
                                size: mascotSize,
                                animate: false,
                              ),
                      ),
                      const SizedBox(height: NubiSpace.md),
                      if (title != null)
                        Text(
                          title!,
                          textAlign: TextAlign.center,
                          style: context.text.headlineSmall,
                        ),
                      if (subtitle != null) ...[
                        const SizedBox(height: NubiSpace.xs),
                        Center(
                          child: Text(
                            subtitle!,
                            textAlign: TextAlign.center,
                            style: context.text.bodyMedium?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: NubiSpace.lg),
                      for (var i = 0; i < children.length; i++)
                        NubiEntrance(index: i + 1, child: children[i]),
                      const SizedBox(height: NubiSpace.lg),
                    ],
                  ),
                ),
              ),
              if (footer != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    NubiSpace.lg,
                    0,
                    NubiSpace.lg,
                    NubiSpace.md,
                  ),
                  child: footer,
                ),
            ],
          ),
        ),
      ),
    );
  }
}