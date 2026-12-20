const int _maxTitleLength = 40;

/// The first message on one line, cut to [_maxTitleLength] characters.
String titleFromFirstMessage(String text) {
  final oneLine = text.trim().split(RegExp(r'\s+')).join(' ');
  if (oneLine.length <= _maxTitleLength) return oneLine;
  return '${oneLine.substring(0, _maxTitleLength)}…';
}
