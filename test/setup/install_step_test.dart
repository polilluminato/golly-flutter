import 'package:flutter_test/flutter_test.dart';
import 'package:golly/app/golly_mascot.dart';
import 'package:golly/setup/widgets/check_row.dart';
import 'package:golly/setup/widgets/install_step.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/pump_app.dart';

void main() {
  late List<String> calls;
  setUp(() => calls = []);

  Future<void> pumpInstall(
    WidgetTester tester, {
    double download = 1,
    double? verify,
    String? downloadError,
    String? verifyError,
  }) => pumpApp(
    tester,
    InstallStep(
      downloadFraction: download,
      verifyFraction: verify,
      downloadError: downloadError,
      verifyError: verifyError,
      onRetry: () => calls.add('retry'),
      onFinish: () => calls.add('finish'),
    ),
  );

  GollyMotion motion(WidgetTester tester) => tester.widget<GollyMascot>(find.byType(GollyMascot)).motion;
  List<bool> done(WidgetTester tester) => [for (final row in tester.widgetList<CheckRow>(find.byType(CheckRow))) row.isDone];
  VoidCallback? start(WidgetTester tester) =>
      tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Inizia a chattare')).onPressed;

  testWidgets('downloading: Golly floats, verification waits', (tester) async {
    await pumpInstall(tester, download: 0.64);
    expect(find.text('64%'), findsOneWidget);
    expect(find.text('In attesa'), findsOneWidget);
    expect(done(tester), [false, false]);
    expect(start(tester), isNull);
    expect(motion(tester), GollyMotion.float);
  });

  testWidgets('verifying: Golly is scanned, the download is ticked', (tester) async {
    await pumpInstall(tester, verify: 0.3);
    expect(find.text('30%'), findsOneWidget);
    expect(done(tester), [true, false]);
    expect(start(tester), isNull);
    expect(motion(tester), GollyMotion.scan);
  });

  testWidgets('finished: both ticked and the chat can start', (tester) async {
    await pumpInstall(tester, verify: 1);
    expect(find.text('Golly è pronto'), findsOneWidget);
    expect(tester.getSemantics(find.text('Golly è pronto')), isSemantics(isLiveRegion: true));
    expect(done(tester), [true, true]);
    expect(motion(tester), GollyMotion.still);
    await tester.tap(find.text('Inizia a chattare'));
    expect(calls, ['finish']);
  });

  for (final (index, name) in ['download', 'verify'].indexed) {
    testWidgets('a $name error shows on its own row with retry', (tester) async {
      await pumpInstall(
        tester,
        download: index == 0 ? 0 : 1,
        downloadError: index == 0 ? 'x' : null,
        verifyError: index == 1 ? 'x' : null,
      );
      final row = find.byType(CheckRow).at(index);
      expect(find.descendant(of: row, matching: find.text('x')), findsOneWidget);
      expect(find.text('Golly non è ancora pronto'), findsOneWidget);
      expect(motion(tester), GollyMotion.still);
      expect(start(tester), isNull);
      await tester.tap(find.descendant(of: row, matching: find.text('Riprova')));
      expect(calls, ['retry']);
    });
  }

  for (final (size, textScale) in onboardingWindows) {
    testWidgets('fits $size at text scale $textScale', (tester) async {
      setWindow(tester, size, textScale: textScale);
      await pumpInstall(tester, verify: 1);
      expect(tester.takeException(), isNull);
      await expectReachable(tester, find.text('Inizia a chattare'));
    });
  }
}
