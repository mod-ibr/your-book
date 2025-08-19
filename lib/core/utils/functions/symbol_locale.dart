const _symbolMap = {
  '%': '\u066A',
  '.': '\u066B',
  ',': '\u066C',
  '\'': '\u066D',
  '-': '\u066E',
};

String symbolLocale(String symbol) => _symbolMap[symbol] ?? symbol;
