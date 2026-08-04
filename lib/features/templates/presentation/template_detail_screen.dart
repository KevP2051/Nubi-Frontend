import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/icons/nubi_icons.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/color_hex.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_bottom_sheet.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_dialog.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_list_tile.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_tag.dart';
import '../application/template_actions.dart';
import '../data/models/template.dart';
import '../data/templates_api.dart';
import 'widgets/template_item_sheet.dart';

class TemplateDetailScreen extends ConsumerWidget {
  const TemplateDetailScreen({super.key, required this.id});
  final String id;

  Future<void> _addItem(BuildContext context, WidgetRef ref) async {
    final draft = await showNubiBottomSheet<TemplateItemDraft>(
      context: context,
      builder: (_) => const TemplateItemSheet(),
    );
    if (draft == null || !context.mounted) return;
    final error = await ref.read(templateActionsProvider).addItem(
          id,
          categoryId: draft.categoryId,
          amount: draft.amount,
          description: draft.description,
          dayOfMonth: draft.dayOfMonth,
        );
    if (!context.mounted) return;
    if (error != null) showApiError(context, error);
  }

  Future<void> _editItem(
      BuildContext context, WidgetRef ref, TemplateItem item) async {
    final draft = await showNubiBottomSheet<TemplateItemDraft>(
      context: context,
      builder: (_) => TemplateItemSheet(initial: item),
    );
    if (draft == null || !context.mounted) return;
    final error = await ref.read(templateActionsProvider).updateItem(
          id,
          item.id,
          categoryId: draft.categoryId,
          amount: draft.amount,
          description: draft.description,
          dayOfMonth: draft.dayOfMonth,
        );
    if (!context.mounted) return;
    if (error != null) showApiError(context, error);
  }

  Future<void> _removeItem(
      BuildContext context, WidgetRef ref, TemplateItem item) async {
    final confirmed = await showNubiConfirm(
      context: context,
      title: 'Quitar línea',
      message: '¿Quitar "${item.description}" de la plantilla?',
      confirmLabel: 'Quitar',
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    final error =
        await ref.read(templateActionsProvider).removeItem(id, item.id);
    if (!context.mounted) return;
    if (error != null) showApiError(context, error);
  }

  Future<void> _delete(BuildContext context, WidgetRef ref, Template t) async {
    final confirmed = await showNubiConfirm(
      context: context,
      title: 'Eliminar plantilla',
      message: 'Los movimientos ya creados desde ella se conservan: '
          'fueron gastos reales.',
      confirmLabel: 'Eliminar',
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    final error = await ref.read(templateActionsProvider).delete(t.id);
    if (!context.mounted) return;
    if (error != null) {
      showApiError(context, error);
      return;
    }
    NubiSnackbar.show(context,
        message: 'Plantilla eliminada', tone: NubiSnackTone.success);
    context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(templateProvider(id));

    return Scaffold(
      appBar: NubiAppBar(
        title: async.maybeWhen(data: (t) => t.name, orElse: () => 'Plantilla'),
        actions: [
          async.maybeWhen(
            data: (t) => PopupMenuButton<String>(
              onSelected: (v) {
                if (v == 'edit') {
                  context.push(NubiRoutes.templateEdit(t.id), extra: t);
                } else if (v == 'delete') {
                  _delete(context, ref, t);
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Editar')),
                PopupMenuItem(value: 'delete', child: Text('Eliminar')),
              ],
            ),
            orElse: () => const SizedBox.shrink(),
          ),
        ],
      ),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: Text('No pudimos cargar la plantilla',
                  style: context.text.bodyMedium),
            ),
            data: (t) => ListView(
              padding: const EdgeInsets.fromLTRB(
                  NubiSpace.lg, NubiSpace.sm, NubiSpace.lg, 96),
              children: [
                NubiCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Total fijo', style: context.text.bodyMedium),
                      const SizedBox(height: NubiSpace.xxs),
                      Text(Money.format(t.fixedTotal),
                          style: context.text.headlineMedium),
                      if (t.hasVariableItems) ...[
                        const SizedBox(height: NubiSpace.xs),
                        Text(
                          '${t.itemsRequiringAmount} '
                          '${t.itemsRequiringAmount == 1 ? "línea pide" : "líneas piden"} '
                          'importe al aplicar.',
                          style: context.text.bodySmall,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: NubiSpace.md),
                NubiButton(
                  label: 'Aplicar a un mes',
                  icon: PhosphorIconsRegular.calendarPlus,
                  onPressed: t.items.isEmpty
                      ? null
                      : () => context.push(NubiRoutes.templateApply(t.id)),
                ),
                if (t.items.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: NubiSpace.xs),
                    child: Text(
                      'Añade al menos una línea para poder aplicarla.',
                      style: context.text.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ),
                const SizedBox(height: NubiSpace.lg),
                Row(
                  children: [
                    Expanded(
                        child:
                            Text('Líneas', style: context.text.titleMedium)),
                    TextButton.icon(
                      onPressed: () => _addItem(context, ref),
                      icon: const Icon(PhosphorIconsBold.plus, size: 16),
                      label: const Text('Añadir'),
                    ),
                  ],
                ),
                for (final item in t.items)
                  NubiListTile(
                    icon: NubiIcons.resolve(item.categoryIcon),
                    iconColor: ColorHex.parse(item.categoryColor),
                    title: item.description,
                    subtitle: item.dayOfMonth == null
                        ? item.categoryName
                        : '${item.categoryName} · día ${item.dayOfMonth}',
                    onTap: () => _editItem(context, ref, item),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (item.hasFixedAmount)
                          Text(Money.format(item.amount!),
                              style: context.text.titleSmall)
                        else
                          const NubiTag(
                              label: 'Variable', tone: NubiTagTone.warning),
                        IconButton(
                          onPressed: () => _removeItem(context, ref, item),
                          icon: const Icon(PhosphorIconsRegular.trash,
                              size: NubiIconSize.sm),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}