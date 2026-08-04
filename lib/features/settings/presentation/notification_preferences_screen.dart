import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../notifications/application/notification_actions.dart';
import '../../notifications/data/models/app_notification.dart';
import '../../notifications/data/notifications_api.dart';

class NotificationPreferencesScreen extends ConsumerWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(notificationPreferencesProvider);

    return Scaffold(
      appBar: const NubiAppBar(title: 'Notificaciones'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: Text('No pudimos cargar tus preferencias',
                  style: context.text.bodyMedium),
            ),
            data: (prefs) => ListView(
              padding: const EdgeInsets.all(NubiSpace.lg),
              children: [
                Text(
                  'Elige qué te avisamos. Lo que apagues deja de llegar; '
                  'el resto sigue activo.',
                  style: context.text.bodySmall,
                ),
                const SizedBox(height: NubiSpace.md),
                NubiCard(
                  child: Column(
                    children: [
                      for (final p in prefs) _PreferenceSwitch(preference: p),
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

class _PreferenceSwitch extends ConsumerStatefulWidget {
  const _PreferenceSwitch({required this.preference});
  final NotificationPreference preference;

  @override
  ConsumerState<_PreferenceSwitch> createState() => _PreferenceSwitchState();
}

class _PreferenceSwitchState extends ConsumerState<_PreferenceSwitch> {
  bool _busy = false;

  Future<void> _toggle(bool enabled) async {
    setState(() => _busy = true);
    final error = await ref
        .read(notificationActionsProvider)
        .setPreference(widget.preference.type, enabled);
    if (!mounted) return;
    setState(() => _busy = false);
    if (error != null) showApiError(context, error);
  }

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      value: widget.preference.enabled,
      onChanged: _busy ? null : _toggle,
      contentPadding: EdgeInsets.zero,
      title: Text(widget.preference.label, style: context.text.bodyLarge),
    );
  }
}