# Onboarding iniziale: piano di implementazione

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Obiettivo:** un onboarding in tre passi rivolto al genitore (presentazione e condizioni, controllo del dispositivo, download e verifica) e un'attesa amichevole nella chat mentre il modello si carica.

**Architettura:** `/setup` resta l'unica pagina. `SetupViewModel` diventa una macchina a stati che si ferma dove serve un tocco dell'utente; `SetupScreen` traduce ogni stato in uno di tre widget di passo, che ricevono solo dati e callback. Un widget `GollyMascot` fornisce le animazioni a onboarding e chat.

**Stack tecnico:** Flutter 3.50, `package:material_ui`, Riverpod 3 codegen, Freezed, GoRouter, SharedPreferences. Nessuna dipendenza nuova.

**Spec:** `docs/superpowers/specs/2026-12-21-onboarding-design.md`

## Vincoli globali

- Il download non parte mai senza un tocco dell'utente.
- Testi solo in `lib/l10n/app_it.arb`, poi `flutter gen-l10n`. I testi elencati nei task sono definitivi.
- Non modificare a mano `*.g.dart` e `*.freezed.dart`: `dart run build_runner build --delete-conflicting-outputs`.
- Import UI da `package:material_ui/material_ui.dart`. Costruttori `const`, niente `dynamic`, booleani con prefisso verbale, funzioni sotto le 20 istruzioni.
- Due pannelli quando `isWideLayout(context)` è vero (≥ 600dp), altrimenti colonna unica.
- Con `MediaQuery.disableAnimationsOf(context)` Golly resta fermo.
- Nessun `Co-Authored-By` né altra attribuzione IA nei commit.
- Prima di ogni commit: `flutter analyze` senza problemi e `flutter test` verde (oggi 98 test).
- Nei test di schermate con animazioni infinite usare `settle` di `test/helpers/pump_app.dart`, non `pumpAndSettle`.

## Punti da controllare in revisione

1. **Doppio tocco su "Scarica il modello"** → un solo download. Task 6.
2. **Caratteri ingranditi al 200% o telefono in orizzontale** → nessun overflow, il bottone resta raggiungibile. Task 4 e 5.
3. **Spazio esaurito mentre il download falliva** → "Riprova" rilegge lo spazio e mostra il passo 2, non un altro errore di connessione. Task 6.
4. **RAM e spazio entrambi insufficienti** → solo il blocco per la RAM, senza "Ricontrolla": liberare spazio non servirebbe. Task 5.
5. **Tasto indietro durante il download** → non torna al passo 1 e non annulla nulla. Task 6.

## File

| File | Responsabilità |
|---|---|
| `lib/app/golly_mascot.dart` (nuovo) | Immagine e animazioni di Golly |
| `lib/chat/widgets/model_wait.dart` (nuovo) | Attesa ed errore di caricamento del modello |
| `lib/setup/compatibility.dart` | `DeviceReport`: valori disponibili, richiesti ed esito |
| `lib/setup/format_gb.dart` (nuovo) | Formattazione dei GB |
| `lib/setup/widgets/setup_layout.dart` (nuovo) | Colonna unica o due pannelli, avanzamento |
| `lib/setup/widgets/{welcome,device,install}_step.dart` (nuovi) | Contenuto dei tre passi |
| `lib/setup/setup_view_model.dart` | Macchina a stati |
| `lib/setup/setup_screen.dart` | Da stato a passo, tasto indietro, navigazione |

---

### Task 1: Golly animato e attesa nella chat

**Files:**
- Create: `lib/app/golly_mascot.dart`, `lib/chat/widgets/model_wait.dart`
- Modify: `lib/chat/new_chat_screen.dart`, `lib/chat/chat_screen.dart`, `lib/l10n/app_it.arb`
- Test: `test/app/golly_mascot_test.dart`, `test/chat/new_chat_screen_test.dart`, `test/chat/chat_screen_test.dart`

**Interfaces:**
- Produces: `enum GollyMotion { still, float, scan, breathe }`; `GollyMascot({required double height, GollyMotion motion = GollyMotion.still})`; `GollyWaking()`; `ModelLoadFailed({required String message})`.

Testi: togliere `modelLoading`; `modelLoadFailed` perde il segnaposto.

| Chiave | Testo |
|---|---|
| `modelWakingTitle` | Golly si sta svegliando… |
| `modelWakingBody` | Ancora un momento e potrai scrivergli. |
| `modelLoadFailed` | Golly non riesce a svegliarsi. Riprova, o chiedi aiuto a un adulto. |

- [ ] **Step 1: Scrivere i test di `GollyMascot`**

```dart
testWidgets('moves by default motion', (tester) async {
  await pumpApp(tester, const GollyMascot(height: 100, motion: GollyMotion.float));
  await tester.pump();
  expect(tester.hasRunningAnimations, isTrue);
});
for (final motion in GollyMotion.values) {
  testWidgets('$motion stays still when animations are disabled', (tester) async {
    await pumpApp(tester, MediaQuery(
      data: const MediaQueryData(disableAnimations: true),
      child: GollyMascot(height: 100, motion: motion),
    ));
    await tester.pumpAndSettle();
    expect(tester.hasRunningAnimations, isFalse);
    expect(find.image(const AssetImage('assets/mascotte/golly.png')), findsOneWidget);
  });
}
```

- [ ] **Step 2: Scrivere i test delle chat**

In `new_chat_screen_test.dart`, sostituire `send disabled while model not ready` con:

```dart
testWidgets('while loading, Golly wakes up and the field is disabled', (tester) async {
  await pumpNewChat(tester, llm: const LlmState.loading());
  expect(find.text('Golly si sta svegliando…'), findsOneWidget);
  expect(find.text('Di cosa vuoi parlare?'), findsNothing);
  expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);
  expect(sendAction(tester), isNull);
});
testWidgets('load failure offers retry', (tester) async {
  await pumpNewChat(tester, llm: const LlmState.failed('oom'));
  expect(find.widgetWithText(FilledButton, 'Riprova'), findsOneWidget);
  expect(find.text('oom'), findsOneWidget);
  expect(find.byType(TextField), findsNothing);
});
```

In `chat_screen_test.dart`: con `LlmState.loading()` si vede `Golly si sta svegliando…`; al test `model load failure offers retry` aggiungere `expect(find.text('oom'), findsOneWidget)`.

- [ ] **Step 3: Verificare che falliscano**

Run: `flutter test test/app/golly_mascot_test.dart test/chat/new_chat_screen_test.dart test/chat/chat_screen_test.dart`
Expected: FAIL, `golly_mascot.dart` non esiste.

- [ ] **Step 4: Implementare `GollyMascot`**

Un solo `AnimationController` in ripetizione, avviato e fermato in `didChangeDependencies` e `didUpdateWidget`. `float`: traslazione verticale 0 → -8dp, 1,2 s con ritorno. `breathe`: scala 1 → 1,04, 1,4 s con ritorno. `scan`: `ShaderMask` con `BlendMode.srcATop` e una fascia verticale di `colorScheme.primary` semitrasparente che scorre dall'alto in basso in 1,8 s. Immagine con `excludeFromSemantics: true`.

- [ ] **Step 5: Implementare `model_wait.dart` e usarlo nelle due schermate**

`GollyWaking`: `GollyMascot(height: 160, motion: breathe)`, titolo `headlineMedium`, testo. `ModelLoadFailed` (`ConsumerWidget`): `modelLoadFailed`, dettaglio `message` in `bodySmall`, `FilledButton` che chiama `llmViewModelProvider.notifier.retry()`.
In `NewChatScreen`, `loading` mostra `GollyWaking` al posto di mascotte e saluto, con il `TextField` disattivato ma montato; `failed` mostra solo `ModelLoadFailed`. In `ChatScreen` i due widget sostituiscono i contenuti di `LlmLoading` e `LlmFailed`. Tutto deve poter scorrere se lo spazio è poco.

- [ ] **Step 6: Eseguire `flutter gen-l10n`, `flutter analyze`, `flutter test`**

Expected: nessun problema, tutti i test verdi.

- [ ] **Step 7: Commit**

```bash
git add lib test && git commit -m "feat: show Golly waking up while the model loads"
```

---

### Task 2: Dati esclusi dal backup Android

**Files:**
- Create: `android/app/src/main/res/xml/data_extraction_rules.xml`
- Modify: `android/app/src/main/AndroidManifest.xml`

`allowBackup="false"` spegne il backup cloud, ma da Android 12 alcuni produttori continuano a trasferire i dati tra dispositivi: per questo servono anche le regole ([documentazione](https://developer.android.com/identity/data/autobackup)).

- [ ] **Step 1: Creare le regole**

`<data-extraction-rules>` con due sezioni, `<cloud-backup>` e `<device-transfer>`. In ognuna un `<exclude domain="…" path="."/>` per ciascun dominio: `root`, `file`, `database`, `sharedpref`, `external`, `device_root`, `device_file`, `device_database`, `device_sharedpref`.

- [ ] **Step 2: Aggiungere a `<application>`**

```xml
android:allowBackup="false"
android:dataExtractionRules="@xml/data_extraction_rules"
```

- [ ] **Step 3: Verificare che la build accetti manifest e regole**

Run: `flutter build apk --debug --dart-define-from-file=config/e2b.json`
Expected: `Built build/app/outputs/flutter-apk/app-debug.apk`.

- [ ] **Step 4: Commit**

```bash
git add android && git commit -m "feat: keep chats out of Android backups and device transfers"
```

---

### Task 3: Rapporto sul dispositivo e dimensione del modello

**Files:**
- Create: `lib/setup/format_gb.dart`
- Modify: `lib/setup/compatibility.dart`, `lib/app/env.dart`, `config/e2b.json`, `config/e4b.json`
- Test: `test/setup/compatibility_test.dart`, `test/setup/format_gb_test.dart`, `test/app/env_test.dart`

**Interfaces:**
- Produces:
  - `DeviceReport` (Freezed): `{required int totalRamMb, required int requiredRamMb, required int? freeDiskMb, required int requiredDiskMb}` con getter `hasEnoughRam`, `hasEnoughDisk`, `canRun`
  - `DeviceReport reportDevice({required DeviceCapabilities caps, required bool isAndroid, required bool isModelInstalled})`
  - `Env.modelSizeBytes` (`int`, chiave `MODEL_SIZE_BYTES`, predefinito 0)
  - `String formatGb(int mb)` (MB / 1024) e `String formatFileSizeGb(int bytes)` (byte / 10⁹), una cifra decimale, formato italiano

`requiredDiskMb` è 0 quando il modello è già installato. `CompatibilityResult` e `checkCompatibility` restano fino al Task 6.

- [ ] **Step 1: Scrivere i test**

```dart
DeviceReport report({int ram = 16000, int? disk = 50000, bool isInstalled = false, bool isAndroid = false}) =>
    reportDevice(
      caps: DeviceCapabilities(totalRamMb: ram, freeDiskMb: disk),
      isAndroid: isAndroid,
      isModelInstalled: isInstalled,
    );

test('exact thresholds are enough', () => expect(report(ram: 15000, disk: 8192).canRun, isTrue));
test('one MB below the RAM threshold is not', () => expect(report(ram: 14999).hasEnoughRam, isFalse));
test('Android has its own RAM threshold', () => expect(report(ram: 11000, isAndroid: true).canRun, isTrue));
test('one MB below the disk threshold is not', () => expect(report(disk: 8191).hasEnoughDisk, isFalse));
test('unknown free disk does not block', () => expect(report(disk: null).canRun, isTrue));
test('an installed model needs no free disk', () {
  expect(report(disk: 0, isInstalled: true).canRun, isTrue);
  expect(report(disk: 0, isInstalled: true).requiredDiskMb, 0);
});

test('RAM and disk in GB', () => expect(formatGb(7800), '7,6'));
test('file size in decimal GB', () {
  expect(formatFileSizeGb(2481831936), '2,5');
  expect(formatFileSizeGb(3486040064), '3,5');
});
```

In `env_test.dart`: `expect(Env.modelSizeBytes, 0);`

- [ ] **Step 2: Verificare che falliscano**

Run: `flutter test test/setup/compatibility_test.dart test/setup/format_gb_test.dart test/app/env_test.dart`
Expected: FAIL, `reportDevice` non definito.

- [ ] **Step 3: Implementare le interfacce e aggiungere `MODEL_SIZE_BYTES`**

`2481831936` in `e2b.json`, `3486040064` in `e4b.json`. Eseguire build_runner.

- [ ] **Step 4: Rieseguire i test dello Step 2**

Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib test config && git commit -m "feat: device report with available and required resources"
```

---

### Task 4: Layout dell'onboarding e passo 1

**Files:**
- Create: `lib/setup/widgets/setup_layout.dart`, `lib/setup/widgets/welcome_step.dart`
- Modify: `lib/l10n/app_it.arb`
- Test: `test/setup/welcome_step_test.dart`

**Interfaces:**
- Consumes: `GollyMascot`, `GollyMotion`, `formatFileSizeGb`, `Env.modelSizeBytes`, `Env.systemInstruction`, `isWideLayout`.
- Produces:
  - `SetupLayout({required int step, required String title, required List<Widget> children, Widget? action, GollyMotion motion = GollyMotion.still})`, `step` da 1 a 3, `Scaffold` compreso
  - `WelcomeStep({required bool isConsentGiven, required VoidCallback onAccepted})`

| Chiave | Testo |
|---|---|
| `setupStepOf` | Passo {step} di 3 |
| `setupStepWelcome` | Conosci Golly |
| `setupStepDevice` | Controllo del dispositivo |
| `setupStepInstall` | Download del modello |
| `setupStepDone` | {name}, completato |
| `welcomeTitle` | Golly aiuta tuo figlio a imparare |
| `welcomeBody` | È un assistente per bambini che funziona sul tuo dispositivo. Dopo il download non usa internet e le chat restano qui. |
| `modelInfoTitle` | Il modello IA |
| `modelInfoBody` | Golly usa Gemma 4, un modello di intelligenza artificiale di Google. Viene scaricato una volta da Hugging Face e poi funziona solo su questo dispositivo. Può sbagliare: controlla le risposte importanti. |
| `modelInfoFile` | File: {name} |
| `modelInfoSize` | Dimensione: {size} GB |
| `instructionsTitle` | Le istruzioni date a Golly |
| `instructionsBody` | Golly le riceve all'inizio di ogni chat. Sono queste, parola per parola: |
| `consentLabel` | Sono un adulto. So che Golly può sbagliare e resterò vicino a chi lo usa. |
| `next` | Avanti |
| `close` | Chiudi |

- [ ] **Step 1: Scrivere i test**

Impostare la finestra con `tester.view.physicalSize` e `devicePixelRatio = 1`, ripristinandola con `addTearDown(tester.view.reset)`.

```dart
VoidCallback? next(WidgetTester t) => t.widget<FilledButton>(find.widgetWithText(FilledButton, 'Avanti')).onPressed;

testWidgets('Avanti follows the checkbox', (tester) async {
  var accepted = 0;
  await pumpApp(tester, WelcomeStep(isConsentGiven: false, onAccepted: () => accepted++));
  expect(next(tester), isNull);
  await tester.tap(find.textContaining('Sono un adulto'));
  await tester.pump();
  await tester.tap(find.text('Avanti'));
  expect(accepted, 1);
  await tester.tap(find.textContaining('Sono un adulto'));
  await tester.pump();
  expect(next(tester), isNull);
});
testWidgets('consent already given starts ticked', (tester) async {
  await pumpApp(tester, WelcomeStep(isConsentGiven: true, onAccepted: () {}));
  expect(next(tester), isNotNull);
});
testWidgets('the sheet shows the real instructions', (tester) async {
  await pumpApp(tester, WelcomeStep(isConsentGiven: false, onAccepted: () {}));
  await tester.tap(find.text('Le istruzioni date a Golly'));
  await tester.pumpAndSettle();
  expect(find.text(Env.systemInstruction), findsOneWidget);
  await tester.tap(find.text('Chiudi'));
  await tester.pumpAndSettle();
  expect(find.text(Env.systemInstruction), findsNothing);
});
testWidgets('without MODEL_SIZE_BYTES the model sheet shows no size', (tester) async {
  await pumpApp(tester, WelcomeStep(isConsentGiven: false, onAccepted: () {}));
  await tester.tap(find.text('Il modello IA'));
  await tester.pumpAndSettle();
  expect(find.textContaining('Dimensione'), findsNothing);
});
```

Layout, per le finestre `400x800`, `1000x800`, `700x360` e `360x640` con `TextScaler.linear(2)`: `expect(tester.takeException(), isNull)` e `Avanti` visibile. Inoltre a 400 si vede `Passo 1 di 3` e non `Controllo del dispositivo`; a 1000 il contrario. In entrambi c'è un solo `GollyMascot`.

- [ ] **Step 2: Verificare che falliscano**

Run: `flutter test test/setup/welcome_step_test.dart`
Expected: FAIL, `WelcomeStep` non definito.

- [ ] **Step 3: Implementare `SetupLayout`**

Stretto: avanzamento (testo e tre segmenti, segmenti esclusi dalla semantica), poi area scorrevole con Golly (96dp; 150dp se `motion` non è `still`), titolo `headlineSmall` e `children`; `action` fissa in basso a tutta larghezza.
Largo: pannello sinistro `min(360, 38%)` su `surfaceContainer`, scorrevole, con Golly (150dp) e i tre passi per nome: spunta e `setupStepDone` per quelli completati, numero, grassetto e `Semantics(selected: true)` per quello attuale. A destra titolo e `children` scorrevoli, larghezza massima 640dp, `action` in basso a destra.

- [ ] **Step 4: Implementare `WelcomeStep`**

`action` contiene `CheckboxListTile` (spunta a sinistra) e `FilledButton`. Le due voci sono `ListTile` in `Card` con freccia. Le modali usano `showModalBottomSheet` con `isScrollControlled`, `useSafeArea` e `showDragHandle`; testo scorrevole e "Chiudi" sempre visibile.

- [ ] **Step 5: Eseguire `flutter gen-l10n` e i test dello Step 2**

Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add lib test && git commit -m "feat: onboarding layout and welcome step"
```

---

### Task 5: Passi 2 e 3

**Files:**
- Create: `lib/setup/widgets/device_step.dart`, `lib/setup/widgets/install_step.dart`, `lib/setup/widgets/check_row.dart`
- Modify: `lib/l10n/app_it.arb`
- Test: `test/setup/device_step_test.dart`, `test/setup/install_step_test.dart`

**Interfaces:**
- Consumes: `SetupLayout`, `DeviceReport`, `formatGb`, `formatFileSizeGb`.
- Produces:
  - `CheckRow({required String label, required bool isDone, String? detail, double? progress, String? error, VoidCallback? onRetry})`
  - `DeviceStep({required DeviceReport? report, required bool hasError, required VoidCallback onDownload, required VoidCallback onRecheck})`; `report` nullo e `hasError` falso = controllo in corso
  - `InstallStep({required double downloadFraction, required double? verifyFraction, String? downloadError, String? verifyError, required VoidCallback onRetry, required VoidCallback onFinish})`; `verifyFraction` nullo = in attesa; 1 = finito

| Chiave | Testo |
|---|---|
| `deviceChecking` | Controllo del dispositivo… |
| `deviceOkTitle` | Questo dispositivo va bene |
| `deviceBlockedTitle` | Golly non può funzionare su questo dispositivo |
| `deviceBlockedBody` | Serve più memoria di quella disponibile. Prova su un dispositivo più potente. |
| `deviceDiskTitle` | Serve più spazio |
| `deviceDiskBody` | Libera almeno {missing} GB, poi ricontrolla. |
| `deviceRam` | Memoria |
| `deviceDisk` | Spazio libero |
| `deviceValue` | {actual} GB, ne servono {required} |
| `deviceDiskUnknown` | Non rilevato, ne servono {required} GB |
| `deviceErrorTitle` | Controllo non riuscito |
| `deviceErrorBody` | Non è stato possibile leggere le caratteristiche del dispositivo. |
| `downloadHint` | Ora serve scaricare il modello. Meglio usare il Wi-Fi. |
| `downloadHintSize` | Ora serve scaricare il modello, circa {size} GB. Meglio usare il Wi-Fi. |
| `downloadStart` | Scarica il modello |
| `recheck` | Ricontrolla |
| `installTitle` | Golly sta arrivando |
| `installVerifyingTitle` | Controllo che sia tutto a posto |
| `installDoneTitle` | Golly è pronto |
| `installDownload` | Download del modello |
| `installVerify` | Verifica del file |
| `installPercent` | {percent}% |
| `installWaiting` | In attesa |
| `startChatting` | Inizia a chattare |

- [ ] **Step 1: Scrivere i test di `DeviceStep`**

Ogni caso controlla titolo e bottoni:

| Caso | Titolo | `Scarica il modello` | `Ricontrolla` | `Riprova` |
|---|---|---|---|---|
| tutto bene | `Questo dispositivo va bene` | sì | no | no |
| RAM bassa | `Golly non può funzionare su questo dispositivo` | no | no | no |
| solo spazio basso (6144 su 8192) | `Serve più spazio`, con `Libera almeno 2,0 GB` | no | sì | no |
| RAM e spazio bassi | come RAM bassa | no | no | no |
| `hasError` | `Controllo non riuscito` | no | no | sì |
| in corso | `Controllo del dispositivo…` | no | no | no |

Inoltre: `7,6 GB, ne servono 5,4` per RAM 7800 su 5500; con spazio nullo `Non rilevato, ne servono 8,0 GB` e download possibile; con `requiredDiskMb` 0 la riga dello spazio non c'è; i bottoni chiamano la propria callback.

- [ ] **Step 2: Scrivere i test di `InstallStep`**

- Download al 64%: `64%` e `In attesa` visibili, `Inizia a chattare` disattivato, `GollyMascot.motion == GollyMotion.float`.
- Verifica a 0,3 con download 1: `30%`, una sola riga completata, `motion == GollyMotion.scan`, bottone disattivato.
- Entrambi a 1: titolo `Golly è pronto`, `motion == still`, il bottone chiama `onFinish`.
- `downloadError: 'x'`: `x` e `Riprova` dentro la riga del download (`find.descendant` su `CheckRow`), `motion == still`, il tocco chiama `onRetry`. Lo stesso per `verifyError` sulla seconda riga.
- Per entrambi i passi, nessun overflow nelle quattro finestre del Task 4.

- [ ] **Step 3: Verificare che falliscano**

Run: `flutter test test/setup/device_step_test.dart test/setup/install_step_test.dart`
Expected: FAIL, widget non definiti.

- [ ] **Step 4: Implementare i tre widget**

`CheckRow`: `Card` con indicatore non toccabile, che cambia con `AnimatedSwitcher` (durata zero ad animazioni ridotte), e `Semantics(checked: isDone)`. Barra solo se `progress` non è nullo e la riga non è completa. L'errore è in `Semantics(liveRegion: true)`. Nel `DeviceStep` una risorsa insufficiente ha un'icona di errore, non solo un colore: usare `error` con il testo di `deviceValue`.

- [ ] **Step 5: Eseguire `flutter gen-l10n` e i test dello Step 3**

Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add lib test && git commit -m "feat: device check and install steps"
```

---

### Task 6: Macchina a stati e schermata

**Files:**
- Modify: `lib/setup/setup_view_model.dart`, `lib/setup/setup_screen.dart`, `lib/setup/compatibility.dart`, `lib/l10n/app_it.arb`
- Test: `test/setup/setup_view_model_test.dart`, `test/setup/setup_screen_test.dart`, `test/setup/compatibility_test.dart`

**Interfaces:**
- Consumes: `reportDevice`, `WelcomeStep`, `DeviceStep`, `InstallStep`.
- Produces: `const String consentKey = 'onboarding_consent'` e

```dart
enum SetupFailure { deviceCheck, download, hashMismatch, unexpected }

sealed class SetupState {
  starting()                              // SetupStarting: indicatore neutro
  welcome({required bool isConsentGiven}) // SetupWelcome: passo 1
  checkingDevice()                        // SetupCheckingDevice: passo 2
  deviceChecked(DeviceReport report)      // SetupDeviceChecked: passo 2
  downloading(int percent)                // SetupDownloading: passo 3
  verifying(double fraction)              // SetupVerifying: passo 3
  failed(SetupFailure reason)             // SetupFailed: passo 2 se deviceCheck, altrimenti 3
  installed()                             // SetupInstalled: passo 3, aspetta il bottone
  ready()                                 // SetupReady: vai alla chat
}

// SetupViewModel
Future<void> acceptConsent();
void goBackToWelcome();
Future<void> recheckDevice();
Future<void> startDownload();
Future<void> retry();
void finish();
```

Tutti i percorsi passano da qui (l'ordine dei controlli è la decisione):

```dart
Future<void> _continue({bool isDownloadConfirmed = false}) async {
  var failure = SetupFailure.deviceCheck;
  try {
    final isInstalled = await _installer.isInstalled(Env.modelFileName);
    final caps = await ref.refresh(deviceCapabilitiesProvider.future);
    final report = reportDevice(caps: caps, isAndroid: Platform.isAndroid, isModelInstalled: isInstalled);
    failure = SetupFailure.unexpected;
    if (!report.canRun || (!isInstalled && !isDownloadConfirmed)) {
      state = SetupState.deviceChecked(report);
      return;
    }
    if (isInstalled && await _isVerified()) return await _activate(const SetupState.ready());
    if (!isInstalled && !await _download()) return;
    await _verify(); // success: _activate(const SetupState.installed())
  } on Object {
    state = SetupState.failed(failure);
  }
}
```

- Avvio: senza consenso `welcome(isConsentGiven: false)`; con il consenso `_continue()` restando in `starting`. Un errore nella lettura del consenso porta a `failed(deviceCheck)`.
- `acceptConsent`: salva il consenso, `checkingDevice`, `_continue()`. `recheckDevice`: `checkingDevice`, `_continue()`.
- `startDownload`: solo da `deviceChecked` con `canRun`; passa subito a `downloading(0)`, poi `_continue(isDownloadConfirmed: true)`.
- `retry`: solo da `failed`. `deviceCheck` → `checkingDevice` e di nuovo l'avvio; `download` e `hashMismatch` → `downloading(0)`; `unexpected` → `verifying(0)`; gli ultimi tre continuano con `_continue(isDownloadConfirmed: true)`.
- `goBackToWelcome`: solo da `deviceChecked` o `failed(deviceCheck)`, verso `welcome(isConsentGiven: true)`. `finish`: solo da `installed`.
- `_download` intercetta `Object`, così ogni errore del download finisce sulla sua riga.

- [ ] **Step 1: Riscrivere i test del view model**

Estendere `makeContainer` perché le capacità si possano cambiare tra una lettura e l'altra e `settle` perché aspetti uno stato indicato. Conservare i casi di oggi (hash errato, errore di rete, file illeggibile, lettura delle capacità fallita), adattati, e coprire:

| Test | Attese |
|---|---|
| primo avvio | `welcome(isConsentGiven: false)`, `installCalls == 0` |
| consenso, modello assente | `deviceChecked`, consenso salvato, `installCalls == 0` |
| riapertura con consenso, modello assente | `deviceChecked`, senza passare da `checkingDevice` |
| `startDownload` | termina in `installed`, hash salvato; `finish()` → `ready` |
| `startDownload` chiamato due volte di seguito | `installCalls == 1` |
| consenso assente, modello verificato, `acceptConsent` | `ready`, `installCalls == 0`, `hashCalls == 0` |
| consenso, modello non verificato | `installed`, `hashCalls == 1`, `installCalls == 0` |
| consenso, modello verificato | `ready`, `activateCalls == 1` |
| RAM 4000 con modello installato | `deviceChecked` con `hasEnoughRam` falso |
| spazio 1000, poi 50000 e `recheckDevice` | `canRun` da falso a vero |
| errore di rete, poi `retry` | `installed`, `installCalls == 2` |
| errore di rete, spazio sceso a 1000, `retry` | `deviceChecked` con `hasEnoughDisk` falso, `installCalls == 1` |
| hash errato, poi corretto e `retry` | `installed`, `installCalls == 2` |
| `goBackToWelcome` da `deviceChecked` | `welcome(isConsentGiven: true)` |
| `goBackToWelcome` da `downloading` | stato invariato |

- [ ] **Step 2: Riscrivere i test di `SetupScreen`**

Con `FixedSetup` che registra le chiamate:
- ogni stato mostra il proprio passo; `starting` e `ready` mostrano un `CircularProgressIndicator` e nessun `SetupLayout`;
- `failed(download)` mostra l'errore sulla prima riga, `failed(hashMismatch)` e `failed(unexpected)` sulla seconda; con `hashMismatch` nessuna riga è completata, con `unexpected` la prima lo è;
- `await tester.binding.handlePopRoute()` in `deviceChecked` chiama `goBackToWelcome`; in `downloading` non chiama nulla.

Un test del percorso completo con il view model vero, `FakeInstaller` di `setup_view_model_test.dart`, `appRoutes` e `llmViewModelProvider` sostituito da `FixedLlm`: spunta, `Avanti`, `Scarica il modello`, `Inizia a chattare` → `router.state.uri.path == Routes.newChat`.

- [ ] **Step 3: Verificare che falliscano**

Run: `flutter test test/setup`
Expected: FAIL, `consentKey` e i nuovi stati non esistono.

- [ ] **Step 4: Implementare il view model ed eseguire build_runner**

- [ ] **Step 5: Implementare `SetupScreen`**

`switch` esaustivo sugli stati. `PopScope` blocca indietro solo in `checkingDevice`, `deviceChecked` e `failed(deviceCheck)` e chiama `goBackToWelcome`. Alla transizione a `SetupReady`: `context.go(Routes.newChat)`.

- [ ] **Step 6: Togliere il codice superato**

`CompatibilityIssue`, `CompatibilityResult`, `checkCompatibility` con i loro test; testi `setupChecking`, `setupDownloading`, `setupVerifying`, `setupIncompatibleTitle`, `setupIncompatibleHint`, `issueRam`, `issueDisk`. Restano `setupFailedDownload`, `setupFailedHash` e `setupFailedUnexpected`. Eseguire build_runner e `flutter gen-l10n`.

- [ ] **Step 7: Eseguire `flutter analyze` e `flutter test`**

Expected: nessun problema, tutti i test verdi.

- [ ] **Step 8: Commit**

```bash
git add lib test && git commit -m "feat: guided onboarding with consent, device check and download"
```

---

### Task 7: README e prova reale

**Files:**
- Modify: `README.md`

- [ ] **Step 1: Aggiornare il README**

Riga `MODEL_SIZE_BYTES` (0) nella tabella: "Dimensione del modello mostrata prima del download; se manca non viene mostrata". Aggiungere la chiave all'esempio E4B. Riscrivere il paragrafo "Al primo avvio…": onboarding in tre passi, consenso, download avviato dall'utente; agli avvii successivi si va alla chat.

- [ ] **Step 2: Provare su Linux**

Non cancellare né spostare i dati reali dell'app. Usare una cartella dati separata e vuota:

```bash
XDG_DATA_HOME=$(mktemp -d) flutter run -d linux --dart-define-from-file=config/e2b.json
```

Prima di proseguire, controllare che l'app parta dal passo 1: se non succede la cartella non è isolata, quindi fermarsi. Il download è di 2,5 GB: chiedere prima all'utente. Verificare: tre passi, le due animazioni, entrambe le modali, finestra sotto e sopra 600dp, "Golly si sta svegliando…", secondo avvio diretto alla chat.

- [ ] **Step 3: Provare su Android**

Stesso percorso su un telefono arm64, con in più il tasto indietro al passo 2 e l'app in secondo piano durante il download. Se non c'è un telefono collegato, dichiarare la prova come non eseguita.

- [ ] **Step 4: Commit**

```bash
git add README.md && git commit -m "docs: describe the onboarding and MODEL_SIZE_BYTES"
```
