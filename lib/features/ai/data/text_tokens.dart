library;

const _stopWords = {
  'del', 'las', 'los', 'una', 'unos', 'unas', 'por', 'para', 'con', 'sin',
  'pago', 'compra', 'gasto', 'cuenta', 'mes', 'este', 'esta', 'que',
};

const _minTokenLength = 3;

Set<String> tokenize(String text) {
  final normalized = _stripDiacritics(text.toLowerCase());
  final tokens = <String>{};

  for (final word in normalized.split(RegExp(r'[^a-z0-9ñ]+'))) {
    if (word.length < _minTokenLength) continue;
    if (_stopWords.contains(word)) continue;
    tokens.add(word);
  }
  return tokens;
}

String _stripDiacritics(String text) {
  const accented = 'áàäâãéèëêíìïîóòöôõúùüûç';
  const plain = 'aaaaaeeeeiiiiooooouuuuc';

  final buffer = StringBuffer();
  for (final rune in text.runes) {
    final char = String.fromCharCode(rune);
    final index = accented.indexOf(char);
    buffer.write(index == -1 ? char : plain[index]);
  }
  return buffer.toString();
}