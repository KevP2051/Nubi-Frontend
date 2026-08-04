import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/enums/transaction_type.dart';
import '../../../core/icons/nubi_icons.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/color_hex.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_chip.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_icon_badge.dart';
import '../../../core/widgets/nubi_pressable.dart';
import '../../../core/widgets/nubi_tag.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../application/category_actions.dart';
import '../data/categories_api.dart';
import '../data/models/category.dart';

class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({super.key});

  @override
  ConsumerState<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends ConsumerState<CategoriesScreen> {
  final _search = TextEditingController();
  String _query = '';
  TransactionType? _type;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(allCategoriesProvider);

    return Scaffold(
      appBar: NubiAppBar(
        title: 'Categorías',
        actions: [
          _AddButton(onTap: () => context.push(NubiRoutes.categoryNew)),
        ],
      ),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: Text('No pudimos cargar tus categorías',
                  style: context.text.bodyMedium),
            ),
            data: (cats) {
              final q = _query.trim().toLowerCase();
              final active = cats.where((c) => !c.isArchived).where((c) {
                final matchesType = _type == null || c.type == _type;
                final matchesQuery =
                    q.isEmpty || c.name.toLowerCase().contains(q);
                return matchesType && matchesQuery;
              }).toList();
              final archived = cats.where((c) => c.isArchived).toList();

              return ListView(
                padding: const EdgeInsets.fromLTRB(
                    NubiSpace.lg, NubiSpace.xs, NubiSpace.lg, 96),
                children: [
                  NubiTextField(
                    controller: _search,
                    hint: 'Buscar categoría...',
                    leadingIcon: PhosphorIconsRegular.magnifyingGlass,
                    onChanged: (v) => setState(() => _query = v),
                  ),
                  const SizedBox(height: NubiSpace.md),
                  Row(
                    children: [
                      NubiChip(
                        label: 'Todas',
                        selected: _type == null,
                        onTap: () => setState(() => _type = null),
                      ),
                      const SizedBox(width: NubiSpace.xs),
                      NubiChip(
                        label: 'Ingresos',
                        selected: _type == TransactionType.income,
                        onTap: () =>
                            setState(() => _type = TransactionType.income),
                      ),
                      const SizedBox(width: NubiSpace.xs),
                      NubiChip(
                        label: 'Gastos',
                        selected: _type == TransactionType.expense,
                        onTap: () =>
                            setState(() => _type = TransactionType.expense),
                      ),
                    ],
                  ),
                  const SizedBox(height: NubiSpace.md),
                  if (active.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: NubiSpace.xl),
                      child: Center(
                        child: Text('Sin categorías que coincidan',
                            style: context.text.bodyMedium?.copyWith(
                                color: context.colors.onSurfaceVariant)),
                      ),
                    )
                  else
                    for (final c in active)
                      Padding(
                        padding: const EdgeInsets.only(bottom: NubiSpace.sm),
                        child: _CategoryCard(category: c),
                      ),
                  if (active.isNotEmpty) ...[
                    const SizedBox(height: NubiSpace.xs),
                    Center(
                      child: Text(
                        '${active.length} ${active.length == 1 ? 'categoría' : 'categorías'}',
                        style: context.text.bodySmall?.copyWith(
                            color: context.colors.onSurfaceVariant),
                      ),
                    ),
                  ],
                  if (_type == null && _query.isEmpty && archived.isNotEmpty) ...[
                    const SizedBox(height: NubiSpace.lg),
                    Text('Archivadas', style: context.text.titleMedium),
                    const SizedBox(height: NubiSpace.sm),
                    for (final c in archived)
                      Padding(
                        padding: const EdgeInsets.only(bottom: NubiSpace.sm),
                        child: _CategoryCard(category: c, archived: true),
                      ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: NubiPressable(
        onTap: onTap,
        borderRadius: BorderRadius.circular(NubiRadius.pill),
        child: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: NubiColors.primary,
          ),
          child: const Icon(PhosphorIconsBold.plus,
              color: Colors.white, size: NubiIconSize.md),
        ),
      ),
    );
  }
}

class _CategoryCard extends ConsumerWidget {
  const _CategoryCard({required this.category, this.archived = false});
  final Category category;
  final bool archived;

  Future<void> _restore(BuildContext context, WidgetRef ref) async {
    final error = await ref.read(categoryActionsProvider).restore(category.id);
    if (!context.mounted) return;
    if (error != null) showApiError(context, error);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isIncome = category.type == TransactionType.income;
    return Opacity(
      opacity: archived ? 0.55 : 1,
      child: NubiCard(
        padding: const EdgeInsets.all(NubiSpace.md),
        onTap: archived
            ? null
            : () => context.push(NubiRoutes.categoryEdit(category.id),
                extra: category),
        child: Row(
          children: [
            NubiIconBadge(
              icon: NubiIcons.resolve(category.icon),
              color: ColorHex.parse(category.color),
              size: 46,
            ),
            const SizedBox(width: NubiSpace.md),
            Expanded(
              child: Text(
                category.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleMedium,
              ),
            ),
            const SizedBox(width: NubiSpace.sm),
            if (archived)
              TextButton(
                onPressed: () => _restore(context, ref),
                child: const Text('Restaurar'),
              )
            else ...[
              NubiTag(
                label: isIncome ? 'Ingreso' : 'Gasto',
                tone: isIncome ? NubiTagTone.positive : NubiTagTone.negative,
              ),
              const SizedBox(width: NubiSpace.xs),
              Icon(
                category.isSystemLocked
                    ? PhosphorIconsRegular.lockSimple
                    : PhosphorIconsRegular.caretRight,
                size: NubiIconSize.sm,
                color: context.colors.onSurfaceVariant,
              ),
            ],
          ],
        ),
      ),
    );
  }
}