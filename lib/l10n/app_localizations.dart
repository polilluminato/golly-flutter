import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('it')];

  /// No description provided for @appTitle.
  ///
  /// In it, this message translates to:
  /// **'Golly'**
  String get appTitle;

  /// No description provided for @setupChecking.
  ///
  /// In it, this message translates to:
  /// **'Controllo del dispositivo…'**
  String get setupChecking;

  /// No description provided for @setupDownloading.
  ///
  /// In it, this message translates to:
  /// **'Download del modello: {percent}%'**
  String setupDownloading(int percent);

  /// No description provided for @setupVerifying.
  ///
  /// In it, this message translates to:
  /// **'Verifica del file: {percent}%'**
  String setupVerifying(int percent);

  /// No description provided for @setupIncompatibleTitle.
  ///
  /// In it, this message translates to:
  /// **'Dispositivo non compatibile'**
  String get setupIncompatibleTitle;

  /// No description provided for @setupIncompatibleHint.
  ///
  /// In it, this message translates to:
  /// **'Questa app richiede più risorse di quelle disponibili. Prova da un computer più potente.'**
  String get setupIncompatibleHint;

  /// No description provided for @issueRam.
  ///
  /// In it, this message translates to:
  /// **'RAM: {actual} GB, ne servono almeno {required} GB'**
  String issueRam(String actual, String required);

  /// No description provided for @issueDisk.
  ///
  /// In it, this message translates to:
  /// **'Spazio libero: {actual} GB, ne servono almeno {required} GB'**
  String issueDisk(String actual, String required);

  /// No description provided for @setupFailedDownload.
  ///
  /// In it, this message translates to:
  /// **'Download non riuscito. Controlla la connessione e riprova.'**
  String get setupFailedDownload;

  /// No description provided for @setupFailedHash.
  ///
  /// In it, this message translates to:
  /// **'Il file scaricato è danneggiato ed è stato eliminato.'**
  String get setupFailedHash;

  /// No description provided for @retry.
  ///
  /// In it, this message translates to:
  /// **'Riprova'**
  String get retry;

  /// No description provided for @conversationsTitle.
  ///
  /// In it, this message translates to:
  /// **'Conversazioni'**
  String get conversationsTitle;

  /// No description provided for @noConversations.
  ///
  /// In it, this message translates to:
  /// **'Nessuna conversazione. Iniziane una da Nuova chat.'**
  String get noConversations;

  /// No description provided for @rename.
  ///
  /// In it, this message translates to:
  /// **'Rinomina'**
  String get rename;

  /// No description provided for @delete.
  ///
  /// In it, this message translates to:
  /// **'Elimina'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In it, this message translates to:
  /// **'Salva'**
  String get save;

  /// No description provided for @titleLabel.
  ///
  /// In it, this message translates to:
  /// **'Titolo'**
  String get titleLabel;

  /// No description provided for @deleteConfirmTitle.
  ///
  /// In it, this message translates to:
  /// **'Eliminare la conversazione?'**
  String get deleteConfirmTitle;

  /// No description provided for @deleteConfirmBody.
  ///
  /// In it, this message translates to:
  /// **'Messaggi e immagini verranno cancellati.'**
  String get deleteConfirmBody;

  /// No description provided for @modelWakingTitle.
  ///
  /// In it, this message translates to:
  /// **'Golly si sta svegliando…'**
  String get modelWakingTitle;

  /// No description provided for @modelWakingBody.
  ///
  /// In it, this message translates to:
  /// **'Ancora un momento e potrai scrivergli.'**
  String get modelWakingBody;

  /// No description provided for @modelLoadFailed.
  ///
  /// In it, this message translates to:
  /// **'Golly non riesce a svegliarsi. Riprova, o chiedi aiuto a un adulto.'**
  String get modelLoadFailed;

  /// No description provided for @cpuBanner.
  ///
  /// In it, this message translates to:
  /// **'La GPU non è disponibile: il modello usa la CPU e le risposte saranno più lente.'**
  String get cpuBanner;

  /// No description provided for @messageHint.
  ///
  /// In it, this message translates to:
  /// **'Scrivi un messaggio…'**
  String get messageHint;

  /// No description provided for @send.
  ///
  /// In it, this message translates to:
  /// **'Invia'**
  String get send;

  /// No description provided for @stop.
  ///
  /// In it, this message translates to:
  /// **'Interrompi'**
  String get stop;

  /// No description provided for @generationFailed.
  ///
  /// In it, this message translates to:
  /// **'La risposta si è interrotta per un errore.'**
  String get generationFailed;

  /// No description provided for @diagModel.
  ///
  /// In it, this message translates to:
  /// **'Modello'**
  String get diagModel;

  /// No description provided for @diagBackend.
  ///
  /// In it, this message translates to:
  /// **'Backend'**
  String get diagBackend;

  /// No description provided for @diagTimeToFirstToken.
  ///
  /// In it, this message translates to:
  /// **'Tempo alla prima parola'**
  String get diagTimeToFirstToken;

  /// No description provided for @diagSpeed.
  ///
  /// In it, this message translates to:
  /// **'Velocità ultima risposta'**
  String get diagSpeed;

  /// No description provided for @diagNotLoaded.
  ///
  /// In it, this message translates to:
  /// **'Modello non caricato'**
  String get diagNotLoaded;

  /// No description provided for @diagSeconds.
  ///
  /// In it, this message translates to:
  /// **'{value} s'**
  String diagSeconds(String value);

  /// No description provided for @diagTokensPerSecond.
  ///
  /// In it, this message translates to:
  /// **'{value} token/s'**
  String diagTokensPerSecond(String value);

  /// No description provided for @setupFailedUnexpected.
  ///
  /// In it, this message translates to:
  /// **'Qualcosa è andato storto durante la preparazione.'**
  String get setupFailedUnexpected;

  /// No description provided for @leaveGenerationTitle.
  ///
  /// In it, this message translates to:
  /// **'Vuoi uscire dalla chat?'**
  String get leaveGenerationTitle;

  /// No description provided for @leaveGenerationBody.
  ///
  /// In it, this message translates to:
  /// **'Il bot sta ancora scrivendo. Se esci adesso la risposta si fermerà qui e terremo solo la parte già scritta.'**
  String get leaveGenerationBody;

  /// No description provided for @leaveGenerationStay.
  ///
  /// In it, this message translates to:
  /// **'Resta'**
  String get leaveGenerationStay;

  /// No description provided for @leaveGenerationLeave.
  ///
  /// In it, this message translates to:
  /// **'Esci comunque'**
  String get leaveGenerationLeave;

  /// No description provided for @newChatGreeting.
  ///
  /// In it, this message translates to:
  /// **'Di cosa vuoi parlare?'**
  String get newChatGreeting;

  /// No description provided for @selectConversation.
  ///
  /// In it, this message translates to:
  /// **'Seleziona una conversazione'**
  String get selectConversation;

  /// No description provided for @navNewChat.
  ///
  /// In it, this message translates to:
  /// **'Nuova chat'**
  String get navNewChat;

  /// No description provided for @settingsTitle.
  ///
  /// In it, this message translates to:
  /// **'Impostazioni'**
  String get settingsTitle;

  /// No description provided for @newChatFailed.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile iniziare la chat. Riprova.'**
  String get newChatFailed;

  /// No description provided for @setupStepOf.
  ///
  /// In it, this message translates to:
  /// **'Passo {step} di 3'**
  String setupStepOf(int step);

  /// No description provided for @setupStepWelcome.
  ///
  /// In it, this message translates to:
  /// **'Conosci Golly'**
  String get setupStepWelcome;

  /// No description provided for @setupStepDevice.
  ///
  /// In it, this message translates to:
  /// **'Controllo del dispositivo'**
  String get setupStepDevice;

  /// No description provided for @setupStepInstall.
  ///
  /// In it, this message translates to:
  /// **'Download del modello'**
  String get setupStepInstall;

  /// No description provided for @setupStepDone.
  ///
  /// In it, this message translates to:
  /// **'{name}, completato'**
  String setupStepDone(String name);

  /// No description provided for @welcomeTitle.
  ///
  /// In it, this message translates to:
  /// **'Golly aiuta tuo figlio a imparare'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In it, this message translates to:
  /// **'È un assistente per bambini che funziona sul tuo dispositivo. Dopo il download non usa internet e le chat restano qui.'**
  String get welcomeBody;

  /// No description provided for @modelInfoTitle.
  ///
  /// In it, this message translates to:
  /// **'Il modello IA'**
  String get modelInfoTitle;

  /// No description provided for @modelInfoBody.
  ///
  /// In it, this message translates to:
  /// **'Golly usa Gemma 4, un modello di intelligenza artificiale di Google. Viene scaricato una volta da Hugging Face e poi funziona solo su questo dispositivo. Può sbagliare: controlla le risposte importanti.'**
  String get modelInfoBody;

  /// No description provided for @modelInfoFile.
  ///
  /// In it, this message translates to:
  /// **'File: {name}'**
  String modelInfoFile(String name);

  /// No description provided for @modelInfoSize.
  ///
  /// In it, this message translates to:
  /// **'Dimensione: {size} GB'**
  String modelInfoSize(String size);

  /// No description provided for @instructionsTitle.
  ///
  /// In it, this message translates to:
  /// **'Le istruzioni date a Golly'**
  String get instructionsTitle;

  /// No description provided for @instructionsBody.
  ///
  /// In it, this message translates to:
  /// **'Golly le riceve all\'inizio di ogni chat. Sono queste, parola per parola:'**
  String get instructionsBody;

  /// No description provided for @consentLabel.
  ///
  /// In it, this message translates to:
  /// **'Sono un adulto. So che Golly può sbagliare e resterò vicino a chi lo usa.'**
  String get consentLabel;

  /// No description provided for @next.
  ///
  /// In it, this message translates to:
  /// **'Avanti'**
  String get next;

  /// No description provided for @close.
  ///
  /// In it, this message translates to:
  /// **'Chiudi'**
  String get close;

  /// No description provided for @deviceChecking.
  ///
  /// In it, this message translates to:
  /// **'Controllo del dispositivo…'**
  String get deviceChecking;

  /// No description provided for @deviceOkTitle.
  ///
  /// In it, this message translates to:
  /// **'Questo dispositivo va bene'**
  String get deviceOkTitle;

  /// No description provided for @deviceBlockedTitle.
  ///
  /// In it, this message translates to:
  /// **'Golly non può funzionare su questo dispositivo'**
  String get deviceBlockedTitle;

  /// No description provided for @deviceBlockedBody.
  ///
  /// In it, this message translates to:
  /// **'Serve più memoria di quella disponibile. Prova su un dispositivo più potente.'**
  String get deviceBlockedBody;

  /// No description provided for @deviceDiskTitle.
  ///
  /// In it, this message translates to:
  /// **'Serve più spazio'**
  String get deviceDiskTitle;

  /// No description provided for @deviceDiskBody.
  ///
  /// In it, this message translates to:
  /// **'Libera almeno {missing} GB, poi ricontrolla.'**
  String deviceDiskBody(String missing);

  /// No description provided for @deviceRam.
  ///
  /// In it, this message translates to:
  /// **'Memoria'**
  String get deviceRam;

  /// No description provided for @deviceDisk.
  ///
  /// In it, this message translates to:
  /// **'Spazio libero'**
  String get deviceDisk;

  /// No description provided for @deviceValue.
  ///
  /// In it, this message translates to:
  /// **'{actual} GB, ne servono {required}'**
  String deviceValue(String actual, String required);

  /// No description provided for @deviceDiskUnknown.
  ///
  /// In it, this message translates to:
  /// **'Non rilevato, ne servono {required} GB'**
  String deviceDiskUnknown(String required);

  /// No description provided for @deviceErrorTitle.
  ///
  /// In it, this message translates to:
  /// **'Controllo non riuscito'**
  String get deviceErrorTitle;

  /// No description provided for @deviceErrorBody.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile leggere le caratteristiche del dispositivo.'**
  String get deviceErrorBody;

  /// No description provided for @downloadHint.
  ///
  /// In it, this message translates to:
  /// **'Ora serve scaricare il modello. Meglio usare il Wi-Fi.'**
  String get downloadHint;

  /// No description provided for @downloadHintSize.
  ///
  /// In it, this message translates to:
  /// **'Ora serve scaricare il modello, circa {size} GB. Meglio usare il Wi-Fi.'**
  String downloadHintSize(String size);

  /// No description provided for @downloadStart.
  ///
  /// In it, this message translates to:
  /// **'Scarica il modello'**
  String get downloadStart;

  /// No description provided for @recheck.
  ///
  /// In it, this message translates to:
  /// **'Ricontrolla'**
  String get recheck;

  /// No description provided for @installTitle.
  ///
  /// In it, this message translates to:
  /// **'Golly sta arrivando'**
  String get installTitle;

  /// No description provided for @installVerifyingTitle.
  ///
  /// In it, this message translates to:
  /// **'Controllo che sia tutto a posto'**
  String get installVerifyingTitle;

  /// No description provided for @installDoneTitle.
  ///
  /// In it, this message translates to:
  /// **'Golly è pronto'**
  String get installDoneTitle;

  /// No description provided for @installDownload.
  ///
  /// In it, this message translates to:
  /// **'Download del modello'**
  String get installDownload;

  /// No description provided for @installVerify.
  ///
  /// In it, this message translates to:
  /// **'Verifica del file'**
  String get installVerify;

  /// No description provided for @installPercent.
  ///
  /// In it, this message translates to:
  /// **'{percent}%'**
  String installPercent(int percent);

  /// No description provided for @installWaiting.
  ///
  /// In it, this message translates to:
  /// **'In attesa'**
  String get installWaiting;

  /// No description provided for @startChatting.
  ///
  /// In it, this message translates to:
  /// **'Inizia a chattare'**
  String get startChatting;

  /// No description provided for @hasError.
  ///
  /// In it, this message translates to:
  /// **'`Controllo non riuscito` | no | no | sì'**
  String get hasError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'it':
      return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
