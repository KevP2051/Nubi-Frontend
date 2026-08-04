import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/enums/app_theme.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_list_tile.dart';
import '../../ai/presentation/assistant_settings_tile.dart';
import '../../../core/widgets/nubi_segmented_control.dart';
import '../../user/data/user_api.dart';
import '../application/settings_controller.dart';
import 'widgets/region_card.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsControllerProvider);
    final controller = ref.read(settingsControllerProvider.notifier);
    final serverPrefs = ref.watch(userPreferencesProvider);

    return Scaffold(
      appBar: const NubiAppBar(title: 'Configuración'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(NubiSpace.lg),
            children: [
              Text('Apariencia', style: context.text.titleMedium),
              const SizedBox(height: NubiSpace.sm),
              NubiCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tema', style: context.text.labelMedium),
                    const SizedBox(height: NubiSpace.xs),
                    NubiSegmentedControl<AppTheme>(
                      value: settings.theme,
                      onChanged: controller.setTheme,
                      segments: [
                        for (final t in AppTheme.values)
                          NubiSegment(value: t, label: t.label),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: NubiSpace.lg),

              Text('Cuenta', style: context.text.titleMedium),
              const SizedBox(height: NubiSpace.sm),
              NubiListTile(
                icon: PhosphorIconsRegular.userCircle,
                iconColor: NubiColors.primary,
                title: 'Perfil',
                subtitle: 'Tu nombre y correo',
                onTap: () => context.push(NubiRoutes.profile),
                trailing: const Icon(Icons.chevron_right),
              ),
              NubiListTile(
                icon: PhosphorIconsRegular.lockKey,
                iconColor: NubiColors.accent,
                title: 'Cambiar contraseña',
                onTap: () => context.push(NubiRoutes.changePassword),
                trailing: const Icon(Icons.chevron_right),
              ),
              NubiListTile(
                icon: PhosphorIconsRegular.bell,
                iconColor: NubiColors.gold,
                title: 'Notificaciones',
                subtitle: 'Qué avisos quieres recibir',
                onTap: () => context.push(NubiRoutes.notificationPreferences),
                trailing: const Icon(Icons.chevron_right),
              ),
              const SizedBox(height: NubiSpace.lg),

              Text('Asistente', style: context.text.titleMedium),
              const SizedBox(height: NubiSpace.sm),
              const AssistantSettingsTile(),
              const SizedBox(height: NubiSpace.lg),

              Text('Región', style: context.text.titleMedium),
              const SizedBox(height: NubiSpace.xxs),
              Text(
                'Definen qué significa "hoy" y "esta semana" en el resumen y '
                'los reportes.',
                style: context.text.bodySmall,
              ),
              const SizedBox(height: NubiSpace.sm),
              serverPrefs.when(
                loading: () => const NubiCard(
                  child: SizedBox(
                    height: 80,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
                error: (_, _) => NubiCard(
                  child: Text('No pudimos cargar tu configuración regional',
                      style: context.text.bodyMedium),
                ),
                data: (p) => RegionCard(preferences: p),
              ),
            ],
          ),
        ),
      ),
    );
  }
}