import 'package:flutter_test/flutter_test.dart';
import 'package:golly/app/env.dart';
import 'package:golly/app/golly_mascot.dart';
import 'package:golly/setup/widgets/welcome_step.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/pump_app.dart';

VoidCallback? next(WidgetTester tester) =>
    tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Avanti')).onPressed;

void main() {
  Future<void> pumpWelcome(WidgetTester tester, {bool isConsentGiven = false, VoidCallback? onAccepted}) =>
      pumpApp(tester, WelcomeStep(isConsentGiven: isConsentGiven, onAccepted: onAccepted ?? () {}));

  testWidgets('Avanti follows the checkbox', (tester) async {
    var accepted = 0;
    await pumpWelcome(tester, onAccepted: () => accepted++);
    expect(next(tester), isNull);
    await tester.tap(find.textContaining('Sono un adulto'));
    await tester.pump();
    await tester.tap(find.text('Avanti'));
    expect(accepted, 1);
    await tester.tap(find.textContaining('Sono un adulto'));
    await tester.pump();
    expect(next(tester), isNull);
  });

  testWidgets('consent already given starts ticked', (tester) async {
    await pumpWelcome(tester, isConsentGiven: true);
    expect(next(tester), isNotNull);
  });

  testWidgets('the sheet shows the real instructions', (tester) async {
    await pumpWelcome(tester);
    await tester.tap(find.text('Le istruzioni date a Golly'));
    await tester.pumpAndSettle();
    expect(find.text(Env.systemInstruction), findsOneWidget);
    await tester.tap(find.text('Chiudi'));
    await tester.pumpAndSettle();
    expect(find.text(Env.systemInstruction), findsNothing);
  });

  testWidgets('without MODEL_SIZE_BYTES the model sheet shows no size', (tester) async {
    await pumpWelcome(tester);
    await tester.tap(find.text('Il modello IA'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Gemma 4'), findsOneWidget);
    expect(find.textContaining('Dimensione'), findsNothing);
  });

  for (final (size, textScale) in onboardingWindows) {
    testWidgets('fits $size at text scale $textScale', (tester) async {
      setWindow(tester, size, textScale: textScale);
      await pumpWelcome(tester);
      expect(tester.takeException(), isNull);
      await expectReachable(tester, find.textContaining('Sono un adulto'));
      await expectReachable(tester, find.text('Avanti'));
      expect(find.byType(GollyMascot), findsOneWidget);
    });
  }

  testWidgets('narrow shows the step number, wide the step names', (tester) async {
    setWindow(tester, const Size(400, 800));
    await pumpWelcome(tester);
    expect(find.text('Passo 1 di 3'), findsOneWidget);
    expect(find.text('Controllo del dispositivo'), findsNothing);
    tester.view.physicalSize = const Size(1000, 800);
    await tester.pumpAndSettle();
    expect(find.text('Passo 1 di 3'), findsNothing);
    expect(find.text('Controllo del dispositivo'), findsOneWidget);
  });
}
