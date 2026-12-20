import 'package:material_ui/material_ui.dart' show StringCharacters;

const int _maxTitleLength = 40;

/// The first message on one line, cut to [_maxTitleLength] characters (graphemes: an emoji is never split).
String titleFromFirstMessage(String text) {
  final oneLine = text.trim().split(RegExp(r'\s+')).join(' ').characters;
  if (oneLine.length <= _maxTitleLength) return oneLine.string;
  return '${oneLine.take(_maxTitleLength)}…';
}
