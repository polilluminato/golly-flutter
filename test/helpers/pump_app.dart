import 'package:golly/app/localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Pumps [child] with Italian localizations and the given provider overrides.
Future<void> pumpApp(WidgetTester tester, Widget child, {List<Override> overrides = const []}) {
  return tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        locale: appLocale,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: const [appLocale],
        home: child,
      ),
    ),
  );
}

/// Like pumpAndSettle for screens with an endless spinner: lets route animations finish.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Window sizes and text scales every onboarding step must fit in without overflow.
const List<(Size, double)> onboardingWindows = [
  (Size(400, 800), 1),
  (Size(1000, 800), 1),
  (Size(700, 360), 1),
  (Size(360, 640), 2),
  (Size(568, 320), 2),
  (Size(700, 360), 2),
];

/// Scrolls to [finder] if needed and checks it can be tapped.
Future<void> expectReachable(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
  expect(finder.hitTestable(), findsOneWidget);
}

/// Resizes the test window; restored at the end of the test.
void setWindow(WidgetTester tester, Size size, {double textScale = 1}) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}
