import 'package:flutter_test/flutter_test.dart';
import 'package:golly/setup/compatibility.dart';
import 'package:golly/setup/widgets/device_step.dart';

import '../helpers/pump_app.dart';

DeviceReport report({int ram = 7800, int? disk = 50000, int requiredDisk = 8192}) =>
    DeviceReport(totalRamMb: ram, requiredRamMb: 5500, freeDiskMb: disk, requiredDiskMb: requiredDisk);

void main() {
  late List<String> calls;
  setUp(() => calls = []);

  Future<void> pumpDevice(WidgetTester tester, DeviceReport? report, {bool hasError = false}) => pumpApp(
    tester,
    DeviceStep(
      report: report,
      hasError: hasError,
      onDownload: () => calls.add('download'),
      onRecheck: () => calls.add('recheck'),
    ),
  );

  void expectButtons({bool hasDownload = false, bool hasRecheck = false, bool hasRetry = false}) {
    expect(find.text('Scarica il modello'), hasDownload ? findsOneWidget : findsNothing);
    expect(find.text('Ricontrolla'), hasRecheck ? findsOneWidget : findsNothing);
    expect(find.text('Riprova'), hasRetry ? findsOneWidget : findsNothing);
  }

  testWidgets('a good device offers the download', (tester) async {
    await pumpDevice(tester, report());
    expect(find.text('Questo dispositivo va bene'), findsOneWidget);
    expect(find.text('7,6 GB, ne servono 5,4'), findsOneWidget);
    expectButtons(hasDownload: true);
    await tester.tap(find.text('Scarica il modello'));
    expect(calls, ['download']);
  });

  testWidgets('low RAM blocks with no way forward', (tester) async {
    await pumpDevice(tester, report(ram: 4000));
    expect(find.text('Golly non può funzionare su questo dispositivo'), findsOneWidget);
    expectButtons();
  });

  testWidgets('low disk says how much to free and rechecks', (tester) async {
    await pumpDevice(tester, report(disk: 6144));
    expect(find.text('Serve più spazio'), findsOneWidget);
    expect(find.textContaining('Libera almeno 2,0 GB'), findsOneWidget);
    expectButtons(hasRecheck: true);
    await tester.tap(find.text('Ricontrolla'));
    expect(calls, ['recheck']);
  });

  testWidgets('just below the threshold the row does not read as enough', (tester) async {
    await pumpDevice(tester, report(disk: 8190));
    expect(find.text('7,9 GB, ne servono 8,0'), findsOneWidget);
  });

  testWidgets('low RAM and disk only shows the RAM block', (tester) async {
    await pumpDevice(tester, report(ram: 4000, disk: 6144));
    expect(find.text('Golly non può funzionare su questo dispositivo'), findsOneWidget);
    expect(find.textContaining('Libera almeno'), findsNothing);
    expectButtons();
  });

  testWidgets('a read error offers retry', (tester) async {
    await pumpDevice(tester, null, hasError: true);
    expect(find.text('Controllo non riuscito'), findsOneWidget);
    expectButtons(hasRetry: true);
    await tester.tap(find.text('Riprova'));
    expect(calls, ['recheck']);
  });

  testWidgets('while checking there are no buttons', (tester) async {
    await pumpDevice(tester, null);
    expect(find.text('Controllo del dispositivo…'), findsOneWidget);
    expectButtons();
  });

  testWidgets('unknown free disk is said and does not block', (tester) async {
    await pumpDevice(tester, report(disk: null));
    expect(find.text('Non rilevato, ne servono 8,0 GB'), findsOneWidget);
    expectButtons(hasDownload: true);
  });

  testWidgets('no disk row when the model is already installed', (tester) async {
    await pumpDevice(tester, report(ram: 4000, requiredDisk: 0));
    expect(find.text('Memoria'), findsOneWidget);
    expect(find.text('Spazio libero'), findsNothing);
  });

  for (final (size, textScale) in onboardingWindows) {
    testWidgets('fits $size at text scale $textScale', (tester) async {
      setWindow(tester, size, textScale: textScale);
      await pumpDevice(tester, report());
      expect(tester.takeException(), isNull);
      await expectReachable(tester, find.text('Scarica il modello'));
    });
  }
}
