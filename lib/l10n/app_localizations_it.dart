// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Golly';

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

  @override
  String get conversationsTitle => 'Conversazioni';

  @override
  String get noConversations =>
      'Nessuna conversazione. Iniziane una da Nuova chat.';

  @override
  String get rename => 'Rinomina';

  @override
  String get delete => 'Elimina';

  @override
  String get cancel => 'Annulla';

  @override
  String get save => 'Salva';

  @override
  String get titleLabel => 'Titolo';

  @override
  String get deleteConfirmTitle => 'Eliminare la conversazione?';

  @override
  String get deleteConfirmBody => 'Messaggi e immagini verranno cancellati.';

  @override
  String get modelWakingTitle => 'Golly si sta svegliando…';

  @override
  String get modelWakingBody => 'Ancora un momento e potrai scrivergli.';

  @override
  String get modelLoadFailed =>
      'Golly non riesce a svegliarsi. Riprova, o chiedi aiuto a un adulto.';

  @override
  String get cpuBanner =>
      'La GPU non è disponibile: il modello usa la CPU e le risposte saranno più lente.';

  @override
  String get messageHint => 'Scrivi un messaggio…';

  @override
  String get send => 'Invia';

  @override
  String get stop => 'Interrompi';

  @override
  String get generationFailed => 'La risposta si è interrotta per un errore.';

  @override
  String get diagModel => 'Modello';

  @override
  String get diagBackend => 'Backend';

  @override
  String get diagTimeToFirstToken => 'Tempo alla prima parola';

  @override
  String get diagSpeed => 'Velocità ultima risposta';

  @override
  String get diagNotLoaded => 'Modello non caricato';

  @override
  String diagSeconds(String value) {
    return '$value s';
  }

  @override
  String diagTokensPerSecond(String value) {
    return '$value token/s';
  }

  @override
  String get setupFailedUnexpected =>
      'Qualcosa è andato storto durante la preparazione.';

  @override
  String get leaveGenerationTitle => 'Vuoi uscire dalla chat?';

  @override
  String get leaveGenerationBody =>
      'Il bot sta ancora scrivendo. Se esci adesso la risposta si fermerà qui e terremo solo la parte già scritta.';

  @override
  String get leaveGenerationStay => 'Resta';

  @override
  String get leaveGenerationLeave => 'Esci comunque';

  @override
  String get newChatGreeting => 'Di cosa vuoi parlare?';

  @override
  String get selectConversation => 'Seleziona una conversazione';

  @override
  String get navNewChat => 'Nuova chat';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get newChatFailed =>
      'Non è stato possibile iniziare la chat. Riprova.';
}
