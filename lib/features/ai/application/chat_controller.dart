import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/app_logger.dart';
import '../data/gemma_llm_runtime.dart';
import '../data/insights_repository.dart';
import '../domain/chatml.dart';

class ChatMessage {
  const ChatMessage({
    required this.text,
    required this.fromUser,
    this.streaming = false,
  });

  final String text;
  final bool fromUser;
  final bool streaming;

  ChatMessage copyWith({String? text, bool? streaming}) => ChatMessage(
        text: text ?? this.text,
        fromUser: fromUser,
        streaming: streaming ?? this.streaming,
      );
}

class ChatState {
  const ChatState({
    this.messages = const [],
    this.busy = false,
    this.unavailable = false,
  });

  final List<ChatMessage> messages;
  final bool busy;
  final bool unavailable;

  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? busy,
    bool? unavailable,
  }) =>
      ChatState(
        messages: messages ?? this.messages,
        busy: busy ?? this.busy,
        unavailable: unavailable ?? this.unavailable,
      );
}

class ChatController extends Notifier<ChatState> {
  @override
  ChatState build() => const ChatState();

  Future<void> send(String text) async {
    final prompt = text.trim();
    if (prompt.isEmpty || state.busy) return;

    state = state.copyWith(
      messages: [
        ...state.messages,
        ChatMessage(text: prompt, fromUser: true),
        const ChatMessage(text: '', fromUser: false, streaming: true),
      ],
      busy: true,
    );

    final runtime = ref.read(llmRuntimeProvider);
    if (runtime is! GemmaLlmRuntime) {
      _finish('No pude abrir el asistente. Revisa que esté descargado en '
          'Ajustes.');
      state = state.copyWith(unavailable: true);
      return;
    }

    try {
      var last = '';
      await for (final text in runtime.chatReply(
        turns: _turnsForModel(),
        facts: _facts ??= await _readFacts(),
      )) {
        last = text;

        if (last.length >= _maxReplyChars) break;
        _updateStreaming(last);
      }

      _finish(last.trim());
    } catch (error, stack) {
      ref.read(appLoggerProvider).warn('El chat falló al responder', error, stack);
      _finish('Se me cruzaron los cables con esa. Inténtalo otra vez.');
    }
  }

  List<ChatTurn> _turnsForModel() => [
        for (final m in state.messages.where((m) => !m.streaming))
          (fromUser: m.fromUser, text: m.text),
      ];

  String? _facts;

  void clear() {
    if (state.busy) return;
    _facts = null;
    state = const ChatState();
  }

  Future<String?> _readFacts() async {
    try {
      final facts = await ref.read(insightsRepositoryProvider).currentFacts();
      return facts.asChatContext;
    } catch (error, stack) {
      ref
          .read(appLoggerProvider)
          .warn('No se pudieron leer las cifras para el chat', error, stack);
      return null;
    }
  }

  static const _maxReplyChars = 1200;

  void _updateStreaming(String text) {
    final messages = [...state.messages];
    messages[messages.length - 1] = messages.last.copyWith(text: text);
    state = state.copyWith(messages: messages);
  }

  void _finish(String text) {
    final messages = [...state.messages];
    messages[messages.length - 1] = messages.last.copyWith(
      text: text.isEmpty ? 'No se me ocurre nada para esto.' : text,
      streaming: false,
    );
    state = state.copyWith(messages: messages, busy: false);
  }
}

final chatControllerProvider =
    NotifierProvider<ChatController, ChatState>(ChatController.new);