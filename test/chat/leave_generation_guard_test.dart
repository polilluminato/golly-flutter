import 'package:flutter_local_ai/app/localization.dart';
import 'package:flutter_local_ai/chat/widgets/leave_generation_guard.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late int leaveCount;

  Future<void> pumpGuarded(WidgetTester tester, {required bool isGenerating}) async {
    leaveCount = 0;
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(MaterialApp(
      navigatorKey: navigatorKey,
      locale: appLocale,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: const [appLocale],
      home: const Text('lista'),
    ));
    navigatorKey.currentState!.push(MaterialPageRoute<void>(
      builder: (_) => LeaveGenerationGuard(
        isGenerating: isGenerating,
        onConfirmedLeave: () async => leaveCount++,
        child: const Text('chat'),
      ),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('system back shows dialog, Stay keeps page', (tester) async {
    await pumpGuarded(tester, isGenerating: true);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Resta'), findsOneWidget);
    await tester.tap(find.text('Resta'));
    await tester.pumpAndSettle();
    expect(find.text('chat'), findsOneWidget);
    expect(leaveCount, 0);
  });

  testWidgets('Leave stops and pops', (tester) async {
    await pumpGuarded(tester, isGenerating: true);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Esci comunque'));
    await tester.pumpAndSettle();
    expect(leaveCount, 1);
    expect(find.text('chat'), findsNothing);
    expect(find.text('lista'), findsOneWidget);
  });

  testWidgets('not generating pops without dialog', (tester) async {
    await pumpGuarded(tester, isGenerating: false);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Resta'), findsNothing);
    expect(find.text('lista'), findsOneWidget);
  });
}
