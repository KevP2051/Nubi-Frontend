import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_amount_field.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_segmented_control.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_tag.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../application/template_actions.dart';
import '../data/models/template.dart';
import '../data/templates_api.dart';

class TemplateApplyScreen extends ConsumerStatefulWidget {
  const TemplateApplyScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<TemplateApplyScreen> createState() =>
      _TemplateApplyScreenState();
}

class _TemplateApplyScreenState extends ConsumerState<TemplateApplyScreen> {
  DateTime _period = DateTime(DateTime.now().year, DateTime.now().month);
  String _target = 'TRANSACTIONS';

  final _amounts = <String, TextEditingController>{};

  ApplyResult? _preview;
  bool _busy = false;

  @override
  void dispose() {
    for (final c in _amounts.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _controllerFor(String itemId) =>
      _amounts.putIfAbsent(itemId, TextEditingController.new);

  void _invalidatePreview() {
    if (_preview != null) setState(() => _preview = null);
  }

  Map<String, num> _collectAmounts() {
    final out = <String, num>{};
    _amounts.forEach((itemId, controller) {

      final v = parseAmount(controller.text);
      if (v != null) out[itemId] = v;
    });
    return out;
  }

  Future<void> _run({required bool dryRun}) async {
    FocusScope.of(context).unfocus();
    setState(() => _busy = true);

    final outcome = await ref.read(templateActionsProvider).apply(
          widget.id,
          year: _period.year,
          month: _period.month,
          target: _target,
          amounts: _collectAmounts(),
          dryRun: dryRun,
        );
    if (!mounted) return;
    setState(() => _busy = false);

    final error = outcome.error;
    if (error != null) {
      showApiError(context, error);
      return;
    }
    if (dryRun) {
      setState(() => _preview = outcome.result);
      return;
    }

    final created = outcome.result?.applied.length ?? 0;
    NubiSnackbar.show(
      context,
      message: _target == 'TRANSACTIONS'
          ? 'Se crearon $created movimientos'
          : 'Se rellenó la planificación con $created líneas',
      tone: NubiSnackTone.success,
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(templateProvider(widget.id));
    final iso =
        '${_period.year}-${_period.month.toString().padLeft(2, '0')}-01';
    final m = Dates.monthName(iso);
    final monthLabel = '${m[0].toUpperCase()}${m.substring(1)} ${_period.year}';

    return Scaffold(
      appBar: const NubiAppBar(title: 'Aplicar plantilla'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: Text('No pudimos cargar la plantilla',
                  style: context.text.bodyMedium),
            ),
            data: (t) {
              final variable =
                  t.items.where((i) => !i.hasFixedAmount).toList();

              return ListView(
                padding: const EdgeInsets.all(NubiSpace.lg),
                children: [
                  Text('Mes destino', style: context.text.labelMedium),
                  const SizedBox(height: NubiSpace.xs),
                  _MonthStepper(
                    label: monthLabel,
                    onPrev: () {
                      setState(() => _period =
                          DateTime(_period.year, _period.month - 1));
                      _invalidatePreview();
                    },
                    onNext: () {
                      setState(() => _period =
                          DateTime(_period.year, _period.month + 1));
                      _invalidatePreview();
                    },
                  ),
                  const SizedBox(height: NubiSpace.md),

                  Text('Crear en', style: context.text.labelMedium),
                  const SizedBox(height: NubiSpace.xs),
                  NubiSegmentedControl<String>(
                    value: _target,
                    onChanged: (v) {
                      setState(() => _target = v);
                      _invalidatePreview();
                    },
                    segments: const [
                      NubiSegment(
                          value: 'TRANSACTIONS', label: 'Movimientos'),
                      NubiSegment(
                          value: 'MONTHLY_PLAN', label: 'Planificación'),
                    ],
                  ),
                  const SizedBox(height: NubiSpace.xs),
                  Text(
                    _target == 'TRANSACTIONS'
                        ? 'Crea movimientos reales que afectan tu balance.'
                        : 'Rellena la planificación del mes, que debe existir.',
                    style: context.text.bodySmall,
                  ),

                  if (variable.isNotEmpty) ...[
                    const SizedBox(height: NubiSpace.lg),
                    Text('Importes variables', style: context.text.titleMedium),
                    const SizedBox(height: NubiSpace.xxs),
                    Text(
                      'Si dejas alguno vacío, esa línea se omite y te decimos '
                      'por qué — no se cancela todo.',
                      style: context.text.bodySmall,
                    ),
                    const SizedBox(height: NubiSpace.xs),
                    for (final item in variable)
                      Padding(
                        padding: const EdgeInsets.only(bottom: NubiSpace.sm),
                        child: NubiTextField(
                          controller: _controllerFor(item.id),
                          label: item.description,
                          hint: '0',
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          onChanged: (_) => _invalidatePreview(),
                        ),
                      ),
                  ],

                  const SizedBox(height: NubiSpace.lg),
                  if (_preview == null)
                    NubiButton(
                      label: 'Ver qué se creará',
                      busy: _busy,
                      icon: PhosphorIconsRegular.eye,
                      onPressed: () => _run(dryRun: true),
                    )
                  else ...[
                    _PreviewCard(result: _preview!),
                    const SizedBox(height: NubiSpace.md),
                    NubiButton(
                      label: _preview!.applied.isEmpty
                          ? 'Nada que crear'
                          : 'Confirmar y crear',
                      busy: _busy,
                      onPressed: _preview!.applied.isEmpty
                          ? null
                          : () => _run(dryRun: false),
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

class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.result});
  final ApplyResult result;

  @override
  Widget build(BuildContext context) {
    return NubiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            result.applied.isEmpty
                ? 'No se creará nada'
                : 'Se crearán ${result.applied.length} '
                    '${result.applied.length == 1 ? "línea" : "líneas"}',
            style: context.text.titleSmall,
          ),
          const SizedBox(height: NubiSpace.sm),
          for (final a in result.applied)
            Padding(
              padding: const EdgeInsets.only(bottom: NubiSpace.xs),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(a.description, style: context.text.bodyLarge),
                        Text('${a.categoryName} · ${Dates.dayMonth(a.date)}',
                            style: context.text.bodySmall),
                      ],
                    ),
                  ),
                  Text(Money.format(a.amount),
                      style: context.text.titleSmall),
                ],
              ),
            ),
          if (result.skipped.isNotEmpty) ...[
            const SizedBox(height: NubiSpace.sm),
            Row(
              children: [
                const NubiTag(label: 'Omitidas', tone: NubiTagTone.warning),
                const SizedBox(width: NubiSpace.xs),
                Text('${result.skipped.length}', style: context.text.bodySmall),
              ],
            ),
            const SizedBox(height: NubiSpace.xxs),
            for (final s in result.skipped)
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text('· ${s.description}: ${s.reason}',
                    style: context.text.bodySmall),
              ),
          ],
          const Divider(height: NubiSpace.lg),
          Row(
            children: [
              Expanded(
                child: Text('Ingresos', style: context.text.bodyMedium),
              ),
              Text(Money.format(result.totalIncome),
                  style: context.text.titleSmall
                      ?.copyWith(color: context.nubi.income)),
            ],
          ),
          Row(
            children: [
              Expanded(child: Text('Gastos', style: context.text.bodyMedium)),
              Text(Money.format(result.totalExpense),
                  style: context.text.titleSmall
                      ?.copyWith(color: context.nubi.expense)),
            ],
          ),
        ],
      ),
    );
  }
}

class _MonthStepper extends StatelessWidget {
  const _MonthStepper({
    required this.label,
    required this.onPrev,
    required this.onNext,
  });

  final String label;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: NubiSizes.inputHeight,
      padding: const EdgeInsets.symmetric(horizontal: NubiSpace.xs),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(NubiRadius.input),
      ),
      child: Row(
        children: [
          IconButton(
              onPressed: onPrev,
              icon: const Icon(PhosphorIconsRegular.caretLeft)),
          Expanded(
            child: Text(label,
                style: context.text.bodyLarge, textAlign: TextAlign.center),
          ),
          IconButton(
              onPressed: onNext,
              icon: const Icon(PhosphorIconsRegular.caretRight)),
        ],
      ),
    );
  }
}