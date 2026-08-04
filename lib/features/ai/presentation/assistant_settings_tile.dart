import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/widgets/nubi_list_tile.dart';
import '../application/assistant_controller.dart';

class AssistantSettingsTile extends ConsumerWidget {
  const AssistantSettingsTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(assistantControllerProvider);
    final controller = ref.read(assistantControllerProvider.notifier);

    return switch (state.value) {
      null || AssistantUnknown() => NubiListTile(
          icon: PhosphorIconsRegular.sparkle,
          iconColor: context.nubi.accentInk,
          title: 'Asistente',
          subtitle: 'Comprobando…',
        ),
      AssistantNotInstalled() => NubiListTile(
          icon: PhosphorIconsRegular.sparkle,
          iconColor: context.nubi.accentInk,
          title: 'Asistente en el dispositivo',
          subtitle: 'Chatea y redacta tu resumen del mes sin enviar nada a '
              'internet. Ocupa 1,6 GB: descárgalo con wifi.',
          onTap: controller.download,
          trailing: const Icon(PhosphorIconsRegular.downloadSimple),
        ),
      AssistantDownloading(:final progress) => NubiListTile(
          icon: PhosphorIconsRegular.sparkle,
          iconColor: context.nubi.accentInk,
          title: 'Descargando asistente',
          subtitle: progress == null
              ? 'Preparando…'
              : '${(progress * 100).round()}%',
          trailing: SizedBox(
            width: NubiIconSize.md,
            height: NubiIconSize.md,

            child: CircularProgressIndicator(strokeWidth: 2, value: progress),
          ),
        ),
      AssistantReady() => NubiListTile(
          icon: PhosphorIconsFill.sparkle,
          iconColor: context.nubi.accentInk,
          title: 'Hablar con Nubi',
          subtitle: 'Responde dentro de tu teléfono, sin conexión',
          onTap: () => context.push(NubiRoutes.chat),
          trailing: IconButton(
            icon: const Icon(PhosphorIconsRegular.trash),
            tooltip: 'Borrar el asistente',
            onPressed: () => _confirmRemoval(context, controller),
          ),
        ),
      AssistantFailed(:final reason) => NubiListTile(
          icon: PhosphorIconsRegular.warning,
          iconColor: NubiColors.primary,
          title: 'Asistente',
          subtitle: reason,
          onTap: controller.download,
          trailing: const Icon(PhosphorIconsRegular.arrowClockwise),
        ),
    };
  }

  Future<void> _confirmRemoval(
      BuildContext context, AssistantController controller) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('¿Borrar el asistente?'),
        content: const Text(
            'Se libera el espacio que ocupa. Tus datos y tus resúmenes siguen '
            'igual: solo cambia la redacción. Puedes volver a descargarlo.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Borrar'),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await controller.remove();
  }
}