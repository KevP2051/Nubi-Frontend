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
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_chip.dart';
import '../../../core/widgets/nubi_empty_state.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_icon_badge.dart';
import '../../../core/widgets/nubi_skeleton.dart';
import '../application/transaction_list_controller.dart';
import '../application/tx_filter.dart';
import '../data/models/transaction.dart';
import '../data/transactions_repository.dart';
import 'widgets/filter_sheet.dart';

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  final _scroll = ScrollController();
  final _search = TextEditingController();
  bool _searchOpen = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.extentAfter < 320) {
        ref.read(transactionListControllerProvider.notifier).loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    _search.dispose();
    super.dispose();
  }

  TransactionListController get _ctrl =>
      ref.read(transactionListControllerProvider.notifier);

  void _setType(TransactionType? type) {
    final f = ref.read(transactionListControllerProvider).filter;
    _ctrl.setFilter(TxFilter(
      type: type,
      search: f.search,
      categoryId: f.categoryId,
      from: f.from,
      to: f.to,
      minAmount: f.minAmount,
      maxAmount: f.maxAmount,
    ));
  }

  void _submitSearch(String value) {
    final f = ref.read(transactionListControllerProvider).filter;
    _ctrl.setFilter(TxFilter(
      type: f.type,
      search: value,
      categoryId: f.categoryId,
      from: f.from,
      to: f.to,
      minAmount: f.minAmount,
      maxAmount: f.maxAmount,
    ));
  }

  Future<void> _openFilters() async {
    final current = ref.read(transactionListControllerProvider).filter;
    final result = await openFilterSheet(context, ref, current);
    if (result != null) _ctrl.setFilter(result);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(transactionListControllerProvider);

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(NubiRoutes.transactionNew),
        child: const Icon(PhosphorIconsBold.plus),
      ),
      body: NubiGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              _TopBar(
                searchOpen: _searchOpen,
                searchController: _search,
                hasAdvanced: state.filter.hasAdvanced,
                onToggleSearch: () {
                  setState(() => _searchOpen = !_searchOpen);
                  if (!_searchOpen && _search.text.isNotEmpty) {
                    _search.clear();
                    _submitSearch('');
                  }
                },
                onSubmitSearch: _submitSearch,
                onFilters: _openFilters,
              ),
              const SizedBox(height: NubiSpace.sm),
              _TypeChips(type: state.filter.type, onChanged: _setType),

              if (state.filter.summarizable && state.items.isNotEmpty)
                _TotalsCard(filter: state.filter),
              const SizedBox(height: NubiSpace.sm),
              Expanded(child: _Body(state: state, scroll: _scroll, onRetry: _ctrl.refresh)),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.searchOpen,
    required this.searchController,
    required this.hasAdvanced,
    required this.onToggleSearch,
    required this.onSubmitSearch,
    required this.onFilters,
  });

  final bool searchOpen;
  final TextEditingController searchController;
  final bool hasAdvanced;
  final VoidCallback onToggleSearch;
  final ValueChanged<String> onSubmitSearch;
  final VoidCallback onFilters;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(NubiSpace.lg, NubiSpace.xl, NubiSpace.lg, 0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text('Transacciones', style: context.text.headlineSmall)),
              _CircleIcon(icon: PhosphorIconsRegular.magnifyingGlass, onTap: onToggleSearch),
              const SizedBox(width: NubiSpace.xs),
              _CircleIcon(
                icon: PhosphorIconsRegular.slidersHorizontal,
                onTap: onFilters,
                dot: hasAdvanced,
              ),
            ],
          ),
          if (searchOpen) ...[
            const SizedBox(height: NubiSpace.md),
            TextField(
              controller: searchController,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onSubmitted: onSubmitSearch,
              decoration: InputDecoration(
                hintText: 'Buscar por descripción',
                prefixIcon: const Icon(PhosphorIconsRegular.magnifyingGlass, size: NubiIconSize.md),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  const _CircleIcon({required this.icon, required this.onTap, this.dot = false});
  final IconData icon;
  final VoidCallback onTap;
  final bool dot;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.colors.surfaceContainerHighest,
              border: Border.all(color: context.colors.outline),
            ),
            child: Icon(icon, size: NubiIconSize.md, color: context.colors.onSurface),
          ),
          if (dot)
            const Positioned(
              right: 0,
              top: 0,
              child: CircleAvatar(radius: 5, backgroundColor: NubiColors.primary),
            ),
        ],
      ),
    );
  }
}

class _TotalsCard extends ConsumerWidget {
  const _TotalsCard({required this.filter});
  final TxFilter filter;

  static String? _iso(DateTime? d) => d?.toIso8601String().split('T').first;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(transactionSummaryProvider(
      (from: _iso(filter.from), to: _iso(filter.to)),
    ));

    return Padding(
      padding: const EdgeInsets.fromLTRB(
          NubiSpace.lg, NubiSpace.sm, NubiSpace.lg, 0),
      child: async.when(

        loading: () => const NubiSkeleton(height: 62, radius: NubiRadius.card),
        error: (_, _) => const SizedBox.shrink(),
        data: (s) => NubiCard(
          padding: const EdgeInsets.symmetric(
              horizontal: NubiSpace.md, vertical: NubiSpace.sm),
          child: Row(
            children: [
              _Total(
                label: 'Ingresos',
                value: s.totalIncome,
                color: context.nubi.income,
              ),
              _Total(
                label: 'Gastos',
                value: s.totalExpense,
                color: context.nubi.expense,
              ),
              _Total(
                label: 'Neto',
                value: s.net,
                color: s.net < 0 ? context.nubi.negative : context.nubi.positive,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({required this.label, required this.value, required this.color});

  final String label;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(label, style: context.text.bodySmall, textAlign: TextAlign.center),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              Money.format(value),
              style: context.text.titleSmall?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypeChips extends StatelessWidget {
  const _TypeChips({required this.type, required this.onChanged});
  final TransactionType? type;
  final ValueChanged<TransactionType?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: NubiSpace.lg),
        children: [
          NubiChip(label: 'Todas', selected: type == null, onTap: () => onChanged(null)),
          const SizedBox(width: NubiSpace.xs),
          NubiChip(
            label: 'Gastos',
            selected: type == TransactionType.expense,
            onTap: () => onChanged(TransactionType.expense),
          ),
          const SizedBox(width: NubiSpace.xs),
          NubiChip(
            label: 'Ingresos',
            selected: type == TransactionType.income,
            onTap: () => onChanged(TransactionType.income),
          ),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.state, required this.scroll, required this.onRetry});
  final TxListState state;
  final ScrollController scroll;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    if (state.loading) return const _ListSkeleton();
    if (state.error != null && state.items.isEmpty) {
      return _ErrorState(onRetry: onRetry);
    }
    if (state.items.isEmpty) return const _EmptyState();

    final rows = <Widget>[];
    String? currentDay;
    for (final t in state.items) {
      final day = Dates.relativeDay(t.transactionDate);
      if (day != currentDay) {
        currentDay = day;
        rows.add(Padding(
          padding: const EdgeInsets.fromLTRB(NubiSpace.xs, NubiSpace.md, 0, NubiSpace.xs),
          child: Text(day, style: context.text.labelMedium),
        ));
      }
      rows.add(_TxTile(tx: t));
    }
    if (state.loadingMore) {
      rows.add(const Padding(
        padding: EdgeInsets.all(NubiSpace.md),
        child: Center(child: CircularProgressIndicator()),
      ));
    }

    return RefreshIndicator(
      color: NubiColors.primary,
      onRefresh: onRetry,
      child: ListView(
        controller: scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(NubiSpace.lg, 0, NubiSpace.lg, 96),
        children: rows,
      ),
    );
  }
}

class _TxTile extends StatelessWidget {
  const _TxTile({required this.tx});
  final TransactionResponse tx;

  @override
  Widget build(BuildContext context) {
    final amountColor =
        tx.isIncome ? context.nubi.income : context.colors.onSurface;
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.sm),
      child: NubiCard(
        padding: const EdgeInsets.all(NubiSpace.md),
        onTap: () =>
            context.push(NubiRoutes.transactionDetail(tx.id), extra: tx),
        child: Row(
          children: [
            NubiIconBadge(
              icon: NubiIcons.resolve(tx.category.icon),
              color: ColorHex.parse(tx.category.color),
              size: 46,
            ),
            const SizedBox(width: NubiSpace.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tx.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    tx.category.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: NubiSpace.sm),
            Text(
              (tx.isIncome ? '+' : '-') + Money.format(tx.amount),
              style: context.text.titleMedium?.copyWith(color: amountColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _ListSkeleton extends StatelessWidget {
  const _ListSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(NubiSpace.lg),
      itemCount: 8,
      separatorBuilder: (_, _) => const SizedBox(height: NubiSpace.md),
      itemBuilder: (_, _) => Row(
        children: [
          const NubiSkeleton.circle(size: 44),
          const SizedBox(width: NubiSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                NubiSkeleton(width: 160, height: 14),
                SizedBox(height: 6),
                NubiSkeleton(width: 90, height: 12),
              ],
            ),
          ),
          const NubiSkeleton(width: 60, height: 14),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const NubiEmptyState(
      icon: PhosphorIconsRegular.receipt,
      title: 'Aún no hay movimientos',
      message: 'Registra tu primer ingreso o gasto con el botón +.',
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(NubiSpace.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('No pudimos cargar tus movimientos', style: context.text.titleMedium),
            const SizedBox(height: NubiSpace.md),
            NubiButton(
              label: 'Reintentar',
              expand: false,
              onPressed: () => onRetry(),
            ),
          ],
        ),
      ),
    );
  }
}