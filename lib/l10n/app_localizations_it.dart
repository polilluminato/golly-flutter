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

  @override
  String setupStepOf(int step) {
    return 'Passo $step di 3';
  }

  @override
  String get setupStepWelcome => 'Conosci Golly';

  @override
  String get setupStepDevice => 'Controllo del dispositivo';

  @override
  String get setupStepInstall => 'Download del modello';

  @override
  String setupStepDone(String name) {
    return '$name, completato';
  }

  @override
  String get welcomeTitle => 'Golly aiuta tuo figlio a imparare';

  @override
  String get welcomeBody =>
      'È un assistente per bambini che funziona sul tuo dispositivo. Dopo il download non usa internet e le chat restano qui.';

  @override
  String get modelInfoTitle => 'Il modello IA';

  @override
  String get modelInfoBody =>
      'Golly usa Gemma 4, un modello di intelligenza artificiale di Google. Viene scaricato una volta da Hugging Face e poi funziona solo su questo dispositivo. Può sbagliare: controlla le risposte importanti.';

  @override
  String modelInfoFile(String name) {
    return 'File: $name';
  }

  @override
  String modelInfoSize(String size) {
    return 'Dimensione: $size GB';
  }

  @override
  String get instructionsTitle => 'Le istruzioni date a Golly';

  @override
  String get instructionsBody =>
      'Golly le riceve all\'inizio di ogni chat. Sono queste, parola per parola:';

  @override
  String get consentLabel =>
      'Sono un adulto. So che Golly può sbagliare e resterò vicino a chi lo usa.';

  @override
  String get next => 'Avanti';

  @override
  String get close => 'Chiudi';

  @override
  String get deviceChecking => 'Controllo del dispositivo…';

  @override
  String get deviceOkTitle => 'Questo dispositivo va bene';

  @override
  String get deviceBlockedTitle =>
      'Golly non può funzionare su questo dispositivo';

  @override
  String get deviceBlockedBody =>
      'Serve più memoria di quella disponibile. Prova su un dispositivo più potente.';

  @override
  String get deviceDiskTitle => 'Serve più spazio';

  @override
  String deviceDiskBody(String missing) {
    return 'Libera almeno $missing GB, poi ricontrolla.';
  }

  @override
  String get deviceRam => 'Memoria';

  @override
  String get deviceDisk => 'Spazio libero';

  @override
  String deviceValue(String actual, String required) {
    return '$actual GB, ne servono $required';
  }

  @override
  String deviceDiskUnknown(String required) {
    return 'Non rilevato, ne servono $required GB';
  }

  @override
  String get deviceErrorTitle => 'Controllo non riuscito';

  @override
  String get deviceErrorBody =>
      'Non è stato possibile leggere le caratteristiche del dispositivo.';

  @override
  String get downloadHint =>
      'Ora serve scaricare il modello. Meglio usare il Wi-Fi.';

  @override
  String downloadHintSize(String size) {
    return 'Ora serve scaricare il modello, circa $size GB. Meglio usare il Wi-Fi.';
  }

  @override
  String get downloadStart => 'Scarica il modello';

  @override
  String get recheck => 'Ricontrolla';

  @override
  String get installTitle => 'Golly sta arrivando';

  @override
  String get installVerifyingTitle => 'Controllo che sia tutto a posto';

  @override
  String get installDoneTitle => 'Golly è pronto';

  @override
  String get installDownload => 'Download del modello';

  @override
  String get installVerify => 'Verifica del file';

  @override
  String installPercent(int percent) {
    return '$percent%';
  }

  @override
  String get installWaiting => 'In attesa';

  @override
  String get startChatting => 'Inizia a chattare';

  @override
  String get hasError => '`Controllo non riuscito` | no | no | sì';
}
