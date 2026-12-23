import 'package:flutter_test/flutter_test.dart';
import 'package:golly/chat/widgets/thinking_indicator.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/pump_app.dart';

/// The glyph, then the verb.
List<String> texts(WidgetTester tester) => tester
    .widgetList<Text>(find.descendant(of: find.byType(ThinkingIndicator), matching: find.byType(Text)))
    .map((t) => t.data!)
    .toList();

void main() {
  testWidgets('the glyph pulses', (tester) async {
    await pumpApp(tester, const ThinkingIndicator());
    expect(texts(tester).first, '·');
    await tester.pump(const Duration(milliseconds: 1500));
    expect(texts(tester).first, '✻');
  });

  testWidgets('every round shows a different verb', (tester) async {
    await pumpApp(tester, const ThinkingIndicator());
    for (var i = 0; i < 20; i++) {
      final before = texts(tester).last;
      await tester.pump(const Duration(milliseconds: 2700));
      await tester.pump();
      expect(texts(tester).last, isNot(before));
      expect(texts(tester).last, endsWith('…'));
    }
  });

  testWidgets('turning animations off mid-wait freezes glyph and verb, turning them on resumes', (tester) async {
    await pumpApp(tester, const MediaQuery(data: MediaQueryData(), child: ThinkingIndicator()));
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pump(const Duration(seconds: 1));
    await pumpApp(
      tester,
      const MediaQuery(data: MediaQueryData(disableAnimations: true), child: ThinkingIndicator()),
    );
    await tester.pump();
    expect(tester.hasRunningAnimations, isFalse);
    final frozen = texts(tester);
    expect(frozen.first, '✻');
    await tester.pump(const Duration(seconds: 6));
    expect(texts(tester), frozen);
    await pumpApp(tester, const MediaQuery(data: MediaQueryData(), child: ThinkingIndicator()));
    expect(tester.hasRunningAnimations, isTrue);
  });

  testWidgets('a screen reader hears one label, not the verbs', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpApp(tester, const ThinkingIndicator());
    expect(find.bySemanticsLabel('Golly sta pensando'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('…')), findsNothing);
    handle.dispose();
  });

  testWidgets('large text on a narrow screen does not overflow', (tester) async {
    setWindow(tester, const Size(200, 640), textScale: 2);
    await pumpApp(tester, const Scaffold(body: ThinkingIndicator()));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 2700));
      expect(tester.takeException(), isNull);
    }
  });
}
