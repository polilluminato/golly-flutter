// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Referti AI';

  @override
  String get placeholder => 'In costruzione';

  @override
  String get setupChecking => 'Controllo del dispositivo…';

  @override
  String setupDownloading(int percent) {
    return 'Download del modello: $percent%';
  }

  @override
  String setupVerifying(int percent) {
    return 'Verifica del file: $percent%';
  }

  @override
  String get setupIncompatibleTitle => 'Dispositivo non compatibile';

  @override
  String get setupIncompatibleHint =>
      'Questa app richiede più risorse di quelle disponibili. Prova da un computer più potente.';

  @override
  String issueRam(String actual, String required) {
    return 'RAM: $actual GB, ne servono almeno $required GB';
  }

  @override
  String issueDisk(String actual, String required) {
    return 'Spazio libero: $actual GB, ne servono almeno $required GB';
  }

  @override
  String get setupFailedDownload =>
      'Download non riuscito. Controlla la connessione e riprova.';

  @override
  String get setupFailedHash =>
      'Il file scaricato è danneggiato ed è stato eliminato.';

  @override
  String get retry => 'Riprova';
}
