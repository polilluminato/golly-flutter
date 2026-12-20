import 'package:flutter_local_ai/chat/conversation_title.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('trims surrounding spaces', () => expect(titleFromFirstMessage('  ciao  '), 'ciao'));
  test('joins lines and collapses spaces', () {
    expect(titleFromFirstMessage('riga uno\n  riga   due'), 'riga uno riga due');
  });
  test('truncates past 40 characters with an ellipsis', () => expect(titleFromFirstMessage('a' * 41), '${'a' * 40}…'));
  test('keeps exactly 40 characters', () => expect(titleFromFirstMessage('a' * 40), 'a' * 40));
  test('never splits an emoji at the cut', () {
    expect(titleFromFirstMessage('${'a' * 39}😀😀'), '${'a' * 39}😀…');
  });
}
