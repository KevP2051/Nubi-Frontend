import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_chip.dart';
import '../../../core/widgets/nubi_empty_state.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../application/notification_actions.dart';
import '../data/models/app_notification.dart';
import '../data/notifications_api.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {

  bool? _readFilter;

  Future<void> _markAllRead() async {
    final error = await ref.read(notificationActionsProvider).markAllRead();
    if (!mounted) return;
    if (error != null) showApiError(context, error);
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(notificationsProvider(_readFilter));

    return Scaffold(
      appBar: NubiAppBar(
        title: 'Notificaciones',
        actions: [
          IconButton(
            tooltip: 'Preferencias',
            onPressed: () => context.push(NubiRoutes.notificationPreferences),
            icon: const Icon(PhosphorIconsRegular.slidersHorizontal),
          ),
        ],
      ),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    NubiSpace.lg, NubiSpace.sm, NubiSpace.lg, 0),
                child: Row(
                  children: [
                    NubiChip(
                      label: 'Todas',
                      selected: _readFilter == null,
                      onTap: () => setState(() => _readFilter = null),
                    ),
                    const SizedBox(width: NubiSpace.xs),
                    NubiChip(
                      label: 'Sin leer',
                      selected: _readFilter == false,
                      onTap: () => setState(() => _readFilter = false),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: _markAllRead,
                      child: const Text('Marcar todas'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: async.when(
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (_, _) => Center(
                    child: Text('No pudimos cargar tus notificaciones',
                        style: context.text.bodyMedium),
                  ),
                  data: (page) {
                    if (page.content.isEmpty) {
                      return NubiEmptyState(
                        icon: PhosphorIconsRegular.bellSlash,
                        title: _readFilter == false
                            ? 'Nada sin leer'
                            : 'Sin notificaciones',
                        message: _readFilter == false
                            ? 'Estás al día con todo lo que te avisamos.'
                            : 'Aquí te avisamos de topes, recurrentes y metas.',
                      );
                    }
                    return ListView(
                      padding: const EdgeInsets.all(NubiSpace.lg),
                      children: [
                        for (final n in page.content)
                          _NotificationCard(notification: n),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationCard extends ConsumerWidget {
  const _NotificationCard({required this.notification});
  final AppNotification notification;

  Future<void> _markRead(BuildContext context, WidgetRef ref) async {
    if (notification.read) return;
    final error =
        await ref.read(notificationActionsProvider).markRead(notification.id);
    if (!context.mounted) return;
    if (error != null) showApiError(context, error);
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final error =
        await ref.read(notificationActionsProvider).delete(notification.id);
    if (!context.mounted) return;
    if (error != null) showApiError(context, error);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.sm),
      child: NubiCard(
        onTap: () => _markRead(context, ref),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: notification.read
                      ? Colors.transparent
                      : context.nubi.gold,
                ),
              ),
            ),
            const SizedBox(width: NubiSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: notification.read
                        ? context.text.titleSmall
                        : context.text.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(notification.message, style: context.text.bodyMedium),
                  const SizedBox(height: NubiSpace.xxs),
                  Text(Dates.relativeDay(notification.createdAt),
                      style: context.text.bodySmall),
                ],
              ),
            ),
            IconButton(
              onPressed: () => _delete(context, ref),
              icon: const Icon(PhosphorIconsRegular.trash,
                  size: NubiIconSize.sm),
            ),
          ],
        ),
      ),
    );
  }
}