import 'package:flutter/material.dart';
import 'package:flutter_gemma/flutter_gemma.dart';
import 'package:flutter_gemma_mediapipe/flutter_gemma_mediapipe.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/config/app_config.dart';
import 'core/error/api_exception.dart';
import 'core/storage/prefs_storage.dart';

Duration? nubiRetry(int retryCount, Object error) =>
    error is ApiException && error.status != 0
        ? null
        : ProviderContainer.defaultRetry(retryCount, error);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('es');

  await FlutterGemma.initialize(
    inferenceEngines: [MediaPipeEngine()],
  );

  final config = AppConfig.resolve();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      retry: nubiRetry,
      overrides: [
        appConfigProvider.overrideWithValue(config),
        prefsStorageProvider.overrideWithValue(PrefsStorage(prefs)),
      ],
      child: const NubiApp(),
    ),
  );
}