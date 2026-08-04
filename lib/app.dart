import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/nubi_router.dart';
import 'core/session/session_controller.dart';
import 'core/sync/sync_scheduler.dart';
import 'core/theme/nubi_theme.dart';
import 'features/settings/application/settings_controller.dart';

class NubiApp extends ConsumerWidget {
  const NubiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final settings = ref.watch(settingsControllerProvider);

    ref.listen<SessionStatus>(sessionControllerProvider, (previous, next) {
      if (next == SessionStatus.signedIn) {
        ref.read(settingsControllerProvider.notifier).syncFromServer();
      }
    });

    return MaterialApp.router(
      title: 'Nubi',
      debugShowCheckedModeBanner: false,
      theme: NubiTheme.light(),
      darkTheme: NubiTheme.dark(),
      themeMode: settings.theme.themeMode,
      routerConfig: router,
      supportedLocales: const [Locale('es'), Locale('en')],
      locale: Locale(settings.languageCode),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      builder: (context, child) => SyncScheduler(child: child ?? const SizedBox()),
    );
  }
}