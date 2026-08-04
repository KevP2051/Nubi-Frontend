library;

typedef ChatTurn = ({bool fromUser, String text});

const imStart = '<|im_start|>';
const imEnd = '<|im_end|>';

String buildChatMlPrompt({
  required String systemInstruction,
  required List<ChatTurn> turns,
}) {
  final buffer = StringBuffer()
    ..writeln('${imStart}system')
    ..writeln('$systemInstruction$imEnd');

  for (final turn in turns) {
    buffer
      ..writeln('$imStart${turn.fromUser ? 'user' : 'assistant'}')
      ..writeln('${turn.text}$imEnd');
  }

  buffer.write('${imStart}assistant\n');
  return buffer.toString();
}

String stripAfterTurnEnd(String raw) {
  final end = raw.indexOf(imEnd);
  final cut = end == -1 ? raw : raw.substring(0, end);

  final next = cut.indexOf(imStart);
  return (next == -1 ? cut : cut.substring(0, next)).trim();
}