import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_motion.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_pressable.dart';
import '../application/chat_controller.dart';
import 'widgets/chat_bubble.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _input = TextEditingController();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();

    _input.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send([String? preset]) {
    final text = preset ?? _input.text;
    if (text.trim().isEmpty) return;
    _input.clear();
    ref.read(chatControllerProvider.notifier).send(text);
  }

  void _stickToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.jumpTo(_scroll.position.maxScrollExtent);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatControllerProvider);
    if (state.messages.isNotEmpty) _stickToBottom();

    return Scaffold(
      backgroundColor: context.colors.surface,
      appBar: NubiAppBar(
        title: 'Nubi',
        actions: [
          if (state.messages.isNotEmpty)
            IconButton(
              icon: const Icon(PhosphorIconsRegular.arrowCounterClockwise),
              tooltip: 'Empezar de nuevo',
              onPressed: state.busy
                  ? null
                  : ref.read(chatControllerProvider.notifier).clear,
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: state.messages.isEmpty
                ? _EmptyChat(onPick: _send)
                : ListView.builder(
                    controller: _scroll,
                    padding: const EdgeInsets.fromLTRB(
                        NubiSpace.lg, NubiSpace.md, NubiSpace.lg, NubiSpace.md),
                    itemCount: state.messages.length,
                    itemBuilder: (_, i) =>
                        ChatBubble(message: state.messages[i]),
                  ),
          ),
          _Composer(
            controller: _input,
            busy: state.busy,
            onSend: _send,
          ),
        ],
      ),
    );
  }
}

class _EmptyChat extends StatelessWidget {
  const _EmptyChat({required this.onPick});

  final ValueChanged<String> onPick;

  static const _starters = [
    '¿En qué se me fue la plata este mes?',
    '¿Cuánto tengo disponible hoy?',
    '¿Gasté más que el mes pasado?',
    'Dame una idea para gastar menos',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
          NubiSpace.lg, NubiSpace.xxl, NubiSpace.lg, NubiSpace.lg),
      children: [
        Center(
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: NubiColors.gradientPrimary,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(PhosphorIconsFill.sparkle,
                size: 28, color: Colors.white),
          ),
        ),
        const SizedBox(height: NubiSpace.lg),
        Text(
          'Pregúntame por tu mes',
          style: context.text.titleLarge?.copyWith(fontWeight: FontWeight.w600),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: NubiSpace.xs),
        Text(
          'Veo tus cifras de este mes y respondo dentro de tu teléfono, sin '
          'enviar nada a internet.',
          style: context.text.bodyMedium
              ?.copyWith(color: context.colors.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: NubiSpace.xl),
        for (final starter in _starters) ...[
          _Starter(text: starter, onTap: () => onPick(starter)),
          const SizedBox(height: NubiSpace.xs),
        ],
      ],
    );
  }
}

class _Starter extends StatelessWidget {
  const _Starter({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return NubiPressable(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
            horizontal: NubiSpace.md, vertical: NubiSpace.sm + 2),
        decoration: BoxDecoration(
          color: context.isDark
              ? context.colors.surfaceContainerHigh
              : context.colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(NubiRadius.button),
          border: Border.all(color: context.colors.outlineVariant),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(text, style: context.text.bodyMedium),
            ),
            const SizedBox(width: NubiSpace.xs),
            Icon(PhosphorIconsRegular.arrowUpRight,
                size: 16, color: context.colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.busy,
    required this.onSend,
  });

  final TextEditingController controller;
  final bool busy;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final canSend = !busy && controller.text.trim().isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border(
          top: BorderSide(color: context.colors.outlineVariant),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
              NubiSpace.md, NubiSpace.sm, NubiSpace.md, NubiSpace.sm),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Container(
                  constraints: const BoxConstraints(minHeight: 48),
                  padding: const EdgeInsets.symmetric(
                      horizontal: NubiSpace.md, vertical: 4),
                  decoration: BoxDecoration(
                    color: context.isDark
                        ? context.colors.surfaceContainerHigh
                        : context.colors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(NubiRadius.pill),
                    border: Border.all(color: context.colors.outlineVariant),
                  ),
                  child: TextField(
                    controller: controller,
                    enabled: !busy,
                    minLines: 1,
                    maxLines: 5,
                    textCapitalization: TextCapitalization.sentences,
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    style: context.text.bodyMedium,
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      hintText: busy ? 'Nubi está escribiendo…' : 'Escribe aquí',
                      hintStyle: context.text.bodyMedium
                          ?.copyWith(color: context.colors.onSurfaceVariant),
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: NubiSpace.sm),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: NubiSpace.xs),
              _SendButton(enabled: canSend, onTap: onSend),
            ],
          ),
        ),
      ),
    );
  }
}

class _SendButton extends StatelessWidget {
  const _SendButton({required this.enabled, required this.onTap});

  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Enviar mensaje',
      child: NubiPressable(
        onTap: enabled ? onTap : null,
        child: AnimatedContainer(
          duration: NubiDuration.fast,
          width: NubiSizes.minTouchTarget,
          height: NubiSizes.minTouchTarget,
          decoration: BoxDecoration(
            color: enabled
                ? NubiColors.primary
                : context.colors.surfaceContainerHighest,
            shape: BoxShape.circle,
          ),
          child: Icon(
            PhosphorIconsFill.arrowUp,
            size: 20,
            color: enabled
                ? context.colors.onPrimary
                : context.colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}