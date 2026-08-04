import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/nubi_icons.dart';
import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_icon_badge.dart';
import '../../../core/widgets/nubi_pickers.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../application/template_actions.dart';
import '../data/models/template.dart';

class TemplateFormScreen extends ConsumerStatefulWidget {
  const TemplateFormScreen({super.key, this.initial});
  final Template? initial;

  @override
  ConsumerState<TemplateFormScreen> createState() => _TemplateFormScreenState();
}

class _TemplateFormScreenState extends ConsumerState<TemplateFormScreen> {
  late final _name = TextEditingController(text: widget.initial?.name ?? '');
  late final _description =
      TextEditingController(text: widget.initial?.description ?? '');
  late String _icon = widget.initial?.icon ?? 'receipt';

  bool _busy = false;
  String? _nameError;

  bool get _isEdit => widget.initial != null;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final nameError = Validators.required(_name.text, message: 'Ponle un nombre');
    setState(() => _nameError = nameError);
    if (_busy || nameError != null) return;

    setState(() => _busy = true);
    final actions = ref.read(templateActionsProvider);
    final error = _isEdit
        ? await actions.update(widget.initial!.id,
            name: _name.text.trim(),
            description: _description.text.trim(),
            icon: _icon)
        : await actions.create(
            name: _name.text.trim(),
            description: _description.text.trim(),
            icon: _icon);
    if (!mounted) return;
    setState(() => _busy = false);

    if (error != null) {
      showApiError(context, error, onField: (f, m) {
        setState(() {
          if (f == 'name') _nameError = m;
        });
      });
      return;
    }
    NubiSnackbar.show(
      context,
      message: _isEdit ? 'Plantilla actualizada' : 'Plantilla creada',
      tone: NubiSnackTone.success,
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          NubiAppBar(title: _isEdit ? 'Editar plantilla' : 'Nueva plantilla'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(NubiSpace.lg),
            children: [
              Center(
                child: NubiIconBadge(
                  icon: NubiIcons.resolve(_icon),
                  color: NubiColors.primary,
                  size: 72,
                ),
              ),
              const SizedBox(height: NubiSpace.lg),
              NubiTextField(
                controller: _name,
                label: 'Nombre',
                hint: 'Ej: Gastos fijos',
                errorText: _nameError,
                onChanged: (_) =>
                    _nameError == null ? null : setState(() => _nameError = null),
              ),
              const SizedBox(height: NubiSpace.md),
              NubiTextField(
                controller: _description,
                label: 'Descripción (opcional)',
                hint: 'Ej: lo que pago todos los meses',
              ),
              const SizedBox(height: NubiSpace.md),
              Text('Ícono', style: context.text.labelMedium),
              const SizedBox(height: NubiSpace.sm),
              NubiIconPicker(
                selected: _icon,
                color: NubiColors.primary,
                onSelected: (i) => setState(() => _icon = i),
              ),
              const SizedBox(height: NubiSpace.xl),
              NubiButton(label: 'Guardar', busy: _busy, onPressed: _save),
              if (!_isEdit) ...[
                const SizedBox(height: NubiSpace.sm),
                Text(
                  'Después de crearla podrás añadirle las líneas.',
                  style: context.text.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}