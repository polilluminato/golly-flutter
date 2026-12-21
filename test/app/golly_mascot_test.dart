import 'package:flutter_test/flutter_test.dart';
import 'package:golly/app/golly_mascot.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/pump_app.dart';

void main() {
  for (final motion in [GollyMotion.float, GollyMotion.scan, GollyMotion.breathe]) {
    testWidgets('$motion animates', (tester) async {
      await pumpApp(tester, GollyMascot(height: 100, motion: motion));
      await tester.pump();
      expect(tester.hasRunningAnimations, isTrue);
    });
  }

  for (final motion in GollyMotion.values) {
    testWidgets('$motion stays still when animations are disabled', (tester) async {
      await pumpApp(
        tester,
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: GollyMascot(height: 100, motion: motion),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.hasRunningAnimations, isFalse);
      expect(find.image(const AssetImage('assets/mascotte/golly.png')), findsOneWidget);
    });
  }

  testWidgets('switching to still stops the animation', (tester) async {
    await pumpApp(tester, const GollyMascot(height: 100, motion: GollyMotion.scan));
    await tester.pump();
    await pumpApp(tester, const GollyMascot(height: 100));
    await tester.pumpAndSettle();
    expect(tester.hasRunningAnimations, isFalse);
  });
}
