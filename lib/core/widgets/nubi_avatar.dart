import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/application/profile_photo_controller.dart';
import '../theme/nubi_semantics.dart';

class NubiAvatar extends ConsumerWidget {
  const NubiAvatar({
    super.key,
    required this.initial,
    this.size = 88,
    this.onTap,
  });

  final String initial;
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photo = ref.watch(profilePhotoProvider);

    final circle = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.nubi.brandFill,
      ),
      child: photo == null
          ? Text(
              initial,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: size * 0.4,
              ),
            )
          : Image.file(
              photo,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (context, _, _) => Text(
                initial,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: size * 0.4,
                ),
              ),
            ),
    );

    if (onTap == null) return circle;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          circle,
          Container(
            width: size * 0.3,
            height: size * 0.3,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.colors.surface,
            ),
            alignment: Alignment.center,
            child: Icon(Icons.photo_camera,
                size: size * 0.18, color: context.colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}