import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/error/api_exception.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_avatar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../../user/data/user_api.dart';
import '../application/profile_photo_controller.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _name = TextEditingController();
  bool _seeded = false;
  bool _busy = false;
  String? _nameError;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    try {
      await ref.read(profilePhotoProvider.notifier).pick();
    } on Exception catch (_) {

      if (!mounted) return;
      NubiSnackbar.show(context,
          message: 'No pudimos abrir tus fotos', tone: NubiSnackTone.error);
    }
  }

  Future<void> _removePhoto() =>
      ref.read(profilePhotoProvider.notifier).remove();

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final error = Validators.fullName(_name.text);
    setState(() => _nameError = error);
    if (_busy || error != null) return;

    setState(() => _busy = true);

    ApiException? failure;
    try {
      await ref.read(userApiProvider).updateProfile(fullName: _name.text.trim());
    } on ApiException catch (e) {
      failure = e;
    }
    if (!mounted) return;
    setState(() => _busy = false);

    if (failure != null) {
      showApiError(context, failure, onField: (f, m) {
        setState(() {
          if (f == 'fullName') _nameError = m;
        });
      });
      return;
    }
    ref.invalidate(currentUserProvider);
    NubiSnackbar.show(context,
        message: 'Perfil actualizado', tone: NubiSnackTone.success);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: const NubiAppBar(title: 'Perfil'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: user.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: Text('No pudimos cargar tu perfil',
                  style: context.text.bodyMedium),
            ),
            data: (u) {

              if (!_seeded) {
                _name.text = u.fullName;
                _seeded = true;
              }
              return ListView(
                padding: const EdgeInsets.all(NubiSpace.lg),
                children: [
                  Center(
                    child: NubiAvatar(
                      initial: u.initial,
                      onTap: _pickPhoto,
                    ),
                  ),
                  const SizedBox(height: NubiSpace.xs),
                  Center(
                    child: TextButton(
                      onPressed: ref.watch(profilePhotoProvider) == null
                          ? _pickPhoto
                          : _removePhoto,
                      child: Text(ref.watch(profilePhotoProvider) == null
                          ? 'Añadir foto'
                          : 'Quitar foto'),
                    ),
                  ),
                  Center(
                    child: Text(
                      'La foto se queda en este dispositivo. No la subimos a '
                      'ningún lado.',
                      style: context.text.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: NubiSpace.lg),
                  NubiTextField(
                    controller: _name,
                    label: 'Nombre',
                    errorText: _nameError,
                    textCapitalization: TextCapitalization.words,
                    onChanged: (_) => _nameError == null
                        ? null
                        : setState(() => _nameError = null),
                  ),
                  const SizedBox(height: NubiSpace.md),
                  NubiCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Correo', style: context.text.labelMedium),
                        const SizedBox(height: 2),
                        Text(u.email, style: context.text.bodyLarge),
                        const SizedBox(height: NubiSpace.xs),
                        Text(
                          'El correo no se cambia aquí: es tu identidad de '
                          'acceso y tu vía de recuperación, así que un cambio '
                          'sin verificar convertiría un error de tecleo en una '
                          'cuenta perdida.',
                          style: context.text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: NubiSpace.xl),
                  NubiButton(label: 'Guardar', busy: _busy, onPressed: _save),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}