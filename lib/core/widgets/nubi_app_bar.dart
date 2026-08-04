import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../theme/nubi_semantics.dart';
import 'nubi_button.dart';

class NubiAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NubiAppBar({
    super.key,
    this.title,
    this.showBack = true,
    this.onBack,
    this.actions = const [],
  });

  final String? title;
  final bool showBack;
  final VoidCallback? onBack;
  final List<Widget> actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: title == null ? null : Text(title!, style: context.text.titleLarge),
      leading: showBack
          ? Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Center(
                child: NubiIconButton(
                  icon: PhosphorIconsRegular.caretLeft,
                  onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                  size: 40,
                ),
              ),
            )
          : null,
      actions: [
        ...actions,
        const SizedBox(width: 8),
      ],
    );
  }
}