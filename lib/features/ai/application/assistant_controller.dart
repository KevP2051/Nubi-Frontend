import 'package:flutter_gemma/flutter_gemma.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/app_logger.dart';
import '../data/gemma_llm_runtime.dart';
import '../data/insights_repository.dart';

sealed class AssistantState {
  const AssistantState();
}

class AssistantUnknown extends AssistantState {
  const AssistantUnknown();
}

class AssistantNotInstalled extends AssistantState {
  const AssistantNotInstalled();
}

class AssistantDownloading extends AssistantState {
  const AssistantDownloading(this.progress);

  final double? progress;
}

class AssistantReady extends AssistantState {
  const AssistantReady();
}

class AssistantFailed extends AssistantState {
  const AssistantFailed(this.reason);

  final String reason;
}

class AssistantController extends AsyncNotifier<AssistantState> {
  @override
  Future<AssistantState> build() async {
    final installed = await ref.read(llmRuntimeProvider).isAvailable();
    return installed ? const AssistantReady() : const AssistantNotInstalled();
  }

  Future<void> download() async {
    if (state.value is AssistantDownloading) return;

    state = const AsyncData(AssistantDownloading(null));
    try {
      await for (final progress in FlutterGemmaPlugin.instance.modelManager
          .downloadModelWithProgress(nubiModelSpec)) {

        if (!ref.mounted) return;
        state = AsyncData(
            AssistantDownloading(progress.overallProgress.clamp(0, 100) / 100));
      }

      if (!ref.mounted) return;
      _forgetAvailability();
      state = const AsyncData(AssistantReady());
    } catch (error, stack) {
      ref.read(appLoggerProvider).error('Falló la descarga del modelo', error, stack);
      if (!ref.mounted) return;
      state = const AsyncData(AssistantFailed(
          'No pudimos descargar el asistente. Inténtalo con otra conexión.'));
    }
  }

  Future<void> remove() async {
    final runtime = ref.read(llmRuntimeProvider);
    if (runtime is GemmaLlmRuntime) await runtime.unload();

    await FlutterGemmaPlugin.instance.modelManager.deleteModel(nubiModelSpec);
    _forgetAvailability();
    state = const AsyncData(AssistantNotInstalled());
  }

  void _forgetAvailability() {
    final runtime = ref.read(llmRuntimeProvider);
    if (runtime is GemmaLlmRuntime) runtime.invalidateAvailability();

    ref.invalidate(monthInsightProvider);
  }
}

final assistantControllerProvider =
    AsyncNotifierProvider<AssistantController, AssistantState>(
  AssistantController.new,
);

final assistantReadyProvider = Provider<bool>(
  (ref) => ref.watch(assistantControllerProvider).value is AssistantReady,
);