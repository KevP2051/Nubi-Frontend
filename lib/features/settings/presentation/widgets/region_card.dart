import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/enums/app_theme.dart';
import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/widgets/api_error.dart';
import '../../../../core/widgets/nubi_card.dart';
import '../../../../core/widgets/nubi_segmented_control.dart';
import '../../../../core/widgets/nubi_snackbar.dart';
import '../../../user/data/models/user_preferences.dart';
import '../../application/settings_controller.dart';

class RegionCard extends ConsumerStatefulWidget {
  const RegionCard({super.key, required this.preferences});

  final UserPreferences preferences;

  @override
  ConsumerState<RegionCard> createState() => _RegionCardState();
}

class _RegionCardState extends ConsumerState<RegionCard> {
  bool _busy = false;

  static const _timezones = [
    'America/Bogota',
    'America/Mexico_City',
    'America/Lima',
    'America/Santiago',
    'America/Argentina/Buenos_Aires',
    'America/New_York',
    'Europe/Madrid',
    'UTC',
  ];

  Future<void> _save(UserPreferences next) async {
    setState(() => _busy = true);
    final error =
        await ref.read(settingsControllerProvider.notifier).savePreferences(next);
    if (!mounted) return;
    setState(() => _busy = false);
    if (error != null) {
      showApiError(context, error);
      return;
    }
    NubiSnackbar.show(context,
        message: 'Configuración guardada', tone: NubiSnackTone.success);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.preferences;

    final timezones = {..._timezones, p.timezone}.toList()..sort();

    return NubiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Zona horaria', style: context.text.labelMedium),
          DropdownButton<String>(
            value: p.timezone,
            isExpanded: true,
            underline: const SizedBox.shrink(),
            items: [
              for (final t in timezones)
                DropdownMenuItem(value: t, child: Text(t)),
            ],
            onChanged: _busy
                ? null
                : (v) => v == null ? null : _save(p.copyWith(timezone: v)),
          ),
          const SizedBox(height: NubiSpace.sm),

          Text('Primer día de la semana', style: context.text.labelMedium),
          const SizedBox(height: NubiSpace.xs),
          NubiSegmentedControl<WeekStartDay>(
            value: p.weekStartDay,
            onChanged: _busy
                ? (_) {}
                : (v) => _save(p.copyWith(weekStartDay: v)),
            segments: [
              for (final d in WeekStartDay.values)
                NubiSegment(value: d, label: d.label),
            ],
          ),
        ],
      ),
    );
  }
}