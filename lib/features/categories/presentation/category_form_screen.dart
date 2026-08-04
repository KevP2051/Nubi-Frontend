import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/enums/transaction_type.dart';
import '../../../core/icons/nubi_icons.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/color_hex.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_icon_badge.dart';
import '../../../core/widgets/nubi_pickers.dart';
import '../../../core/widgets/nubi_segmented_control.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../application/category_actions.dart';
import '../data/models/category.dart';

class CategoryFormScreen extends ConsumerStatefulWidget {
  const CategoryFormScreen({super.key, this.initial});
  final Category? initial;

  @override
  ConsumerState<CategoryFormScreen> createState() => _CategoryFormScreenState();
}

class _CategoryFormScreenState extends ConsumerState<CategoryFormScreen> {
  late final _name = TextEditingController(text: widget.initial?.name ?? '');
  late TransactionType _type = widget.initial?.type ?? TransactionType.expense;
  late String _icon = widget.initial?.icon ?? NubiIcons.names.first;
  late String _color = widget.initial?.color ?? nubiCategoryPalette.first;

  bool _busy = false;
  String? _nameError;

  bool get _isEdit => widget.initial != null;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final nameError = Validators.required(_name.text, message: 'Ponle un nombre');
    setState(() => _nameError = nameError);
    if (_busy || nameError != null) return;

    setState(() => _busy = true);
    final actions = ref.read(categoryActionsProvider);
    final error = _isEdit
        ? await actions.update(widget.initial!.id, name: _name.text.trim(), icon: _icon, color: _color)
        : await actions.create(name: _name.text.trim(), icon: _icon, color: _color, type: _type.name.toUpperCase());
    if (!mounted) return;
    setState(() => _busy = false);

    if (error != null) {
      showApiError(context, error, onField: (f, m) {
        if (f == 'name') setState(() => _nameError = m);
      });
      return;
    }
    NubiSnackbar.show(context, message: _isEdit ? 'Categoría actualizada' : 'Categoría creada', tone: NubiSnackTone.success);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final color = ColorHex.parse(_color);
    return Scaffold(
      appBar: NubiAppBar(title: _isEdit ? 'Editar categoría' : 'Nueva categoría'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(NubiSpace.lg),
            children: [
              Center(child: NubiIconBadge(icon: NubiIcons.resolve(_icon), color: color, size: 72)),
              const SizedBox(height: NubiSpace.lg),
              NubiTextField(
                controller: _name,
                label: 'Nombre',
                hint: 'Ej: Mascotas',
                errorText: _nameError,
                onChanged: (_) => _nameError == null ? null : setState(() => _nameError = null),
              ),
              const SizedBox(height: NubiSpace.md),
              if (!_isEdit) ...[
                Text('Tipo', style: context.text.labelMedium),
                const SizedBox(height: NubiSpace.xs),
                NubiSegmentedControl<TransactionType>(
                  value: _type,
                  onChanged: (t) => setState(() => _type = t),
                  segments: const [
                    NubiSegment(value: TransactionType.expense, label: 'Gasto'),
                    NubiSegment(value: TransactionType.income, label: 'Ingreso'),
                  ],
                ),
                const SizedBox(height: NubiSpace.md),
              ],
              Text('Ícono', style: context.text.labelMedium),
              const SizedBox(height: NubiSpace.sm),
              NubiIconPicker(selected: _icon, color: color, onSelected: (i) => setState(() => _icon = i)),
              const SizedBox(height: NubiSpace.md),
              Text('Color', style: context.text.labelMedium),
              const SizedBox(height: NubiSpace.sm),
              NubiColorPicker(selected: _color, onSelected: (c) => setState(() => _color = c)),
              const SizedBox(height: NubiSpace.xl),
              NubiButton(label: 'Guardar', busy: _busy, onPressed: _save),
              if (_isEdit && !widget.initial!.isSystemLocked) ...[
                const SizedBox(height: NubiSpace.xs),
                NubiButton(
                  label: 'Archivar categoría',
                  variant: NubiButtonVariant.ghost,
                  onPressed: _busy ? null : _archive,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _archive() async {
    setState(() => _busy = true);
    final error = await ref.read(categoryActionsProvider).archive(widget.initial!.id);
    if (!mounted) return;
    setState(() => _busy = false);
    if (error != null) {
      showApiError(context, error);
      return;
    }
    NubiSnackbar.show(context, message: 'Categoría archivada', tone: NubiSnackTone.success);
    context.pop();
  }
}