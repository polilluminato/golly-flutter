import 'package:flutter_local_ai/chat/widgets/message_bubble.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/pump_app.dart';

Finder shown(String text) => find.textContaining(text, findRichText: true);

void main() {
  testWidgets('model replies render markdown without the markup', (tester) async {
    await pumpApp(tester, const Scaffold(body: MessageBubble(text: '### Idee\n\n* **Collage:** carta oro', isUser: false)));
    expect(shown('Idee'), findsWidgets);
    expect(shown('Collage:'), findsWidgets);
    expect(shown('###'), findsNothing);
    expect(shown('**'), findsNothing);
  });

  testWidgets('user messages stay plain text', (tester) async {
    await pumpApp(tester, const Scaffold(body: MessageBubble(text: 'uso **due** asterischi', isUser: true)));
    expect(shown('**due**'), findsWidgets);
  });

  testWidgets('markdown images never load from the network', (tester) async {
    await pumpApp(
      tester,
      const Scaffold(body: MessageBubble(text: '![x](https://example.com/a.png)', isUser: false)),
    );
    expect(find.byType(Image), findsNothing);
  });
}
