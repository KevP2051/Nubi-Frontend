import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/enums/transaction_type.dart';
import '../../../../core/icons/nubi_icons.dart';
import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/color_hex.dart';
import '../../../../core/widgets/nubi_bottom_sheet.dart';
import '../../../../core/widgets/nubi_icon_badge.dart';
import '../../../../core/widgets/nubi_list_tile.dart';
import '../../../../core/widgets/nubi_segmented_control.dart';
import '../../../categories/data/categories_api.dart';
import '../../../categories/data/models/category.dart';

Future<Category?> pickCategory(
  BuildContext context,
  WidgetRef ref, {
  TransactionType? type,
}) {
  return showNubiBottomSheet<Category>(
    context: context,
    builder: (context) => _CategoryPickerSheet(type: type),
  );
}

class _CategoryPickerSheet extends ConsumerStatefulWidget {
  const _CategoryPickerSheet({required this.type});
  final TransactionType? type;

  @override
  ConsumerState<_CategoryPickerSheet> createState() =>
      _CategoryPickerSheetState();
}

class _CategoryPickerSheetState extends ConsumerState<_CategoryPickerSheet> {

  TransactionType _tab = TransactionType.income;

  @override
  Widget build(BuildContext context) {
    final type = widget.type;
    final async = ref.watch(categoriesProvider);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          switch (type) {
            TransactionType.expense => 'Categoría de gasto',
            TransactionType.income => 'Categoría de ingreso',
            null => 'Elige una categoría',
          },
          style: context.text.titleMedium,
          textAlign: TextAlign.center,
        ),
        if (type == null) ...[
          const SizedBox(height: NubiSpace.md),
          NubiSegmentedControl<TransactionType>(
            value: _tab,
            onChanged: (v) => setState(() => _tab = v),
            segments: const [
              NubiSegment(value: TransactionType.income, label: 'Ingresos'),
              NubiSegment(value: TransactionType.expense, label: 'Gastos'),
            ],
          ),
        ],
        const SizedBox(height: NubiSpace.md),
        async.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(NubiSpace.lg),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, _) => Padding(
            padding: const EdgeInsets.all(NubiSpace.lg),
            child: Text('No pudimos cargar las categorías', style: context.text.bodyMedium),
          ),
          data: (all) {

            final shown =
                all.where((c) => c.type == (type ?? _tab)).toList();
            if (shown.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: NubiSpace.lg),
                child: Text(
                  'No tienes categorías de '
                  '${(type ?? _tab) == TransactionType.income ? 'ingreso' : 'gasto'}.',
                  style: context.text.bodyMedium
                      ?.copyWith(color: context.colors.onSurfaceVariant),
                  textAlign: TextAlign.center,
                ),
              );
            }
            return Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final c in shown)
                    NubiListTile(
                      icon: NubiIcons.resolve(c.icon),
                      iconColor: ColorHex.parse(c.color),
                      title: c.name,
                      onTap: () => Navigator.of(context).pop(c),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class CategorySelectorField extends StatelessWidget {
  const CategorySelectorField({super.key, required this.category, required this.onTap});
  final Category? category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = category;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: NubiSizes.inputHeight,
        padding: const EdgeInsets.symmetric(horizontal: NubiSpace.md),
        decoration: BoxDecoration(
          color: context.colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(NubiRadius.input),
        ),
        child: Row(
          children: [
            if (c != null) ...[
              NubiIconBadge(icon: NubiIcons.resolve(c.icon), color: ColorHex.parse(c.color), size: 36),
              const SizedBox(width: NubiSpace.sm),
              Expanded(child: Text(c.name, style: context.text.bodyLarge)),
            ] else
              Expanded(
                child: Text(
                  'Elige una categoría',
                  style: context.text.bodyLarge?.copyWith(color: context.colors.onSurfaceVariant),
                ),
              ),
            Icon(Icons.chevron_right, color: context.colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}