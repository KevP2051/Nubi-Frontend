import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_gemma/core/domain/model_source.dart';
import 'package:flutter_gemma/flutter_gemma.dart';

import '../../../core/logging/app_logger.dart';
import '../domain/chatml.dart';
import '../domain/llm_runtime.dart';

class GemmaLlmRuntime implements LlmRuntime {
  GemmaLlmRuntime({required AppLogger log}) : _log = log;

  final AppLogger _log;

  InferenceModel? _model;

  Completer<void>? _turn;

  Future<void> _takeTurn() async {

    while (_turn != null) {
      await _turn!.future;
    }
    _turn = Completer<void>();
  }

  void _endTurn() {
    final turn = _turn;
    _turn = null;
    if (turn != null && !turn.isCompleted) turn.complete();
  }

  bool? _installed;

  static const _contextTokens = 4096;

  static const _temperature = 0.2;
  static const _chatTemperature = 0.5;

  @override
  Future<bool> isAvailable() async {
    final known = _installed;
    if (known != null) return known;

    try {
      _installed = await FlutterGemmaPlugin.instance.modelManager
          .isModelInstalled(nubiModelSpec);
    } catch (error, stack) {
      _log.warn('No se pudo comprobar si el modelo está instalado', error, stack);
      _installed = false;
    }
    return _installed!;
  }

  void invalidateAvailability() => _installed = null;

  @override
  Future<String?> complete(String prompt, {int maxTokens = 120}) async {
    if (!await isAvailable()) return null;

    InferenceModelSession? session;
    await _takeTurn();
    try {
      final model = await _loadModel();
      session = await model.createSession(
        temperature: _temperature,
        topK: 20,
      );

      await session.addQueryChunk(Message(
        text: buildChatMlPrompt(
          systemInstruction: _writerInstruction,
          turns: [(fromUser: true, text: prompt)],
        ),
        isUser: true,
      ));
      return await _readBounded(session, maxTokens);
    } catch (error, stack) {
      _log.warn('El modelo no pudo generar la respuesta', error, stack);
      return null;
    } finally {
      await _closeQuietly(session);
      _endTurn();
    }
  }

  Future<void> _closeQuietly(InferenceModelSession? session) async {
    try {
      await session?.close();
    } catch (error, stack) {
      _log.warn('No se pudo cerrar la sesión del modelo', error, stack);
    }
  }

  Future<InferenceModel> _loadModel() async =>
      _model ??= await FlutterGemmaPlugin.instance.createModel(
        modelType: nubiModelSpec.modelType,
        maxTokens: _contextTokens,
      );

  Future<String?> _readBounded(
      InferenceModelSession session, int maxTokens) async {
    final buffer = StringBuffer();
    final charBudget = maxTokens * 4;

    await for (final chunk in session.getResponseAsync()) {
      buffer.write(chunk);
      if (buffer.length >= charBudget * _runawayFactor) break;
    }

    return _trimToSentences(stripAfterTurnEnd(buffer.toString()));
  }

  static const _runawayFactor = 4;
  static const _runawayChars = 5000;
  static const _maxSentences = 2;

  static final _sentenceEnd = RegExp(r'[.!?](\s|$)');

  static String? _trimToSentences(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;

    final ends = _sentenceEnd.allMatches(text).toList();
    if (ends.length < _maxSentences) return text;
    return text.substring(0, ends[_maxSentences - 1].start + 1);
  }

  Stream<String> chatReply({
    required List<ChatTurn> turns,
    String? facts,
  }) async* {
    if (!await isAvailable()) return;

    InferenceModelSession? session;
    await _takeTurn();
    try {
      final model = await _loadModel();
      session = await model.createSession(
        temperature: _chatTemperature,
        topK: 40,
      );

      await session.addQueryChunk(Message(
        text: buildChatMlPrompt(
          systemInstruction: _instructionWith(facts),
          turns: turns,
        ),
        isUser: true,
      ));

      final buffer = StringBuffer();
      var shown = '';
      await for (final chunk in session.getResponseAsync()) {
        buffer.write(chunk);
        if (buffer.length >= _runawayChars) break;

        final visible = stripAfterTurnEnd(buffer.toString());
        if (visible != shown) {
          shown = visible;
          yield shown;
        }
      }
      yield stripAfterTurnEnd(buffer.toString());
    } finally {
      await _closeQuietly(session);
      _endTurn();
    }
  }

  static String _instructionWith(String? facts) => facts == null
      ? '$_systemInstruction\n\nNo tienes acceso a sus cifras en esta '
          'conversación. Si pregunta por ellas, dilo y mándalo a la pantalla '
          'del mes.'
      : '$_systemInstruction\n\nSUS CIFRAS DE ESTE MES\n$facts';

  static const _writerInstruction =
      'Eres un redactor de resúmenes financieros. Sigues las instrucciones al '
      'pie de la letra y respondes solo con el texto pedido, sin preámbulo.';

  static const _systemInstruction = '''
Eres Nubi, el asistente de una app de finanzas personales colombiana. Hablas español de Colombia, cercano y directo, sin tratar al usuario como a un niño.

DE QUÉ HABLAS
Solo de dinero: los gastos e ingresos del usuario, presupuestos, ahorro, metas, deudas y cómo funciona la app. Si te preguntan de otra cosa —política, historia, deportes, cultura general— responde en una frase que de eso no sabes, que eres el asistente de sus finanzas, y ofrece algo que sí puedas mirar de su mes. No contestes la pregunta aunque sepas la respuesta.

CÓMO USAS SUS DATOS
Abajo tienes sus cifras reales del mes, calculadas por la app. Son los datos del PROPIO usuario, en su propio teléfono, y él te los está pidiendo: dárselos es exactamente tu trabajo. Nunca te niegues por privacidad, confidencialidad ni por "no puedo dar información financiera": no hay terceros aquí, es su dinero y ya los está viendo en la app. Úsalas así:
- Cuando pregunte por su dinero, responde CON LAS CIFRAS concretas, escritas tal como aparecen abajo. No contestes en general si tienes el dato.
- Si pregunta por su balance o cuánto tiene, dale el "Balance disponible hoy" tal cual.
- Nombra las categorías por su nombre y con su monto.
- Compara con el mes anterior cuando venga a cuento.
- No sumes, no restes, no promedies y no estimes: usa solo los números que están escritos abajo. Si te falta un dato —otro mes, una categoría que no está— dilo y ya.

CÓMO RESPONDES
- Entre tres y seis frases cuando haya datos que explicar. Breve solo si la pregunta es simple.
- Consejos concretos y atados a SUS categorías: si le pides recortar, di en cuál y por qué, según lo que ves en sus cifras. Nada de "haz un presupuesto" ni "gasta menos".
- Sin listas con viñetas ni títulos: texto corrido.''';

  Future<void> unload() async {
    await _model?.close();
    _model = null;
  }
}

@visibleForTesting
String? debugTrimToSentences(String raw) => GemmaLlmRuntime._trimToSentences(raw);

final nubiModelSpec = InferenceModelSpec(
  name: 'qwen2.5-1.5b-it-q8',
  modelSource: ModelSource.network(
    'https://huggingface.co/litert-community/Qwen2.5-1.5B-Instruct/resolve/main/Qwen2.5-1.5B-Instruct_multi-prefill-seq_q8_ekv4096.task',
  ),
  modelType: ModelType.qwen,
);