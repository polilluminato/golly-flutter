import 'package:flutter_local_ai/app/localization.dart';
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
