import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'localization.dart';
import '../routing/app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: ThemeData(colorSchemeSeed: Colors.teal, brightness: Brightness.dark),
      locale: appLocale,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: const [appLocale],
      routerConfig: appRouter,
    );
  }
}
