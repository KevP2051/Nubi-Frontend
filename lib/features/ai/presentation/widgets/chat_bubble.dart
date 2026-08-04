import 'package:flutter/material.dart';

import '../../../../core/theme/nubi_colors.dart';
import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../application/chat_controller.dart';
import 'typing_dots.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message});

  final ChatMessage message;

  static const _tail = Radius.circular(6);
  static const _round = Radius.circular(20);

  @override
  Widget build(BuildContext context) {
    final mine = message.fromUser;

    final surface = context.isDark
        ? context.colors.surfaceContainerHigh
        : context.colors.surface;

    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: NubiSpace.sm),
        padding: const EdgeInsets.symmetric(
          horizontal: NubiSpace.md,
          vertical: NubiSpace.sm + 2,
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.80,
        ),
        decoration: BoxDecoration(
          color: mine ? NubiColors.primary : surface,
          borderRadius: BorderRadius.only(
            topLeft: _round,
            topRight: _round,
            bottomLeft: mine ? _round : _tail,
            bottomRight: mine ? _tail : _round,
          ),
          border: mine || context.isDark
              ? null
              : Border.all(color: context.colors.outlineVariant),
        ),
        child: message.streaming && message.text.isEmpty
            ? const Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: TypingDots(),
              )
            : SelectableText(
                message.text,
                style: context.text.bodyMedium?.copyWith(
                  color:
                      mine ? context.colors.onPrimary : context.colors.onSurface,
                  height: 1.45,
                ),
              ),
      ),
    );
  }
}