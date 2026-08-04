import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/icons/nubi_icons.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_list_tile.dart';
import '../data/templates_api.dart';

class TemplatesScreen extends ConsumerWidget {
  const TemplatesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(templatesProvider);

    return Scaffold(
      appBar: const NubiAppBar(title: 'Plantillas'),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(NubiRoutes.templateNew),
        child: const Icon(PhosphorIconsBold.plus),
      ),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: Text('No pudimos cargar tus plantillas',
                  style: context.text.bodyMedium),
            ),
            data: (templates) {
              if (templates.isEmpty) return const _EmptyTemplates();
              return ListView(
                padding: const EdgeInsets.fromLTRB(
                    NubiSpace.lg, NubiSpace.sm, NubiSpace.lg, 96),
                children: [
                  for (final t in templates)
                    NubiListTile(
                      icon: NubiIcons.resolve(t.icon ?? 'receipt'),
                      iconColor: NubiColors.primary,
                      title: t.name,
                      subtitle: t.description,
                      onTap: () => context.push(NubiRoutes.templateDetail(t.id)),
                      trailing: Icon(Icons.chevron_right,
                          color: context.colors.onSurfaceVariant),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _EmptyTemplates extends StatelessWidget {
  const _EmptyTemplates();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(NubiSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(PhosphorIconsRegular.receipt,
                size: 56, color: context.colors.onSurfaceVariant),
            const SizedBox(height: NubiSpace.md),
            Text('Sin plantillas todavía',
                style: context.text.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: NubiSpace.xs),
            Text(
              'Agrupa los movimientos que repites cada mes y créalos todos '
              'de una sola vez.',
              style: context.text.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}