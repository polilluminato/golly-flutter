# Pretest Gemma 4 E4B — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Base dell'app Flutter (Windows x64, Linux x64, Android) che controlla la compatibilità, scarica e verifica Gemma 4 E4B, e offre conversazioni salvate con testo, immagini e risposte in streaming.

**Architecture:** Tre aree: `setup` (compatibilità + download + SHA-256), `chat` (Drift + file immagini + UI), `llm` (wrapper sottile su `flutter_edge_ai`). Tutto ciò che dipende dal modello sta in `Env` (`--dart-define-from-file`). Il wrapper `LlmService` e `ModelInstaller` sono interfacce sottili per poter sostituire la libreria nativa con un fake nei test.

**Tech Stack:** Flutter stable (Dart 3.14), `flutter_edge_ai` ^2.9.3 + `flutter_edge_ai_litertlm` ^1.24.1, Riverpod codegen, Freezed, GoRouter, Drift (`drift_flutter`), `device_info_plus` ^13.3.0, `crypto`, `shared_preferences`, `path_provider`, `file_selector` (desktop), `image_picker` (Android), `win32` (spazio disco Windows), `flutter_localizations`/`intl`.

**Spec:** `docs/superpowers/specs/2026-12-18-pretest-gemma4-design.md`

## Global Constraints

- Piattaforme: Windows x64, Linux x64, Android minSdk 30. Niente iOS/macOS/web (`flutter create --platforms=android,linux,windows`).
- Modello: file generico `gemma-4-E4B-it.litertlm` (mai `-gpu.litertlm`: niente lettore immagini), URL con commit fisso `/resolve/<commit>/…`.
- `installModel(modelType: ModelType.gemma4, fileType: ModelFileType.litertlm)`: `fileType` sempre esplicito.
- `supportImage: true` sia su `getActiveModel` sia su `openChat`.
- Nessun SDK di analytics, crash reporting o telemetria.
- Tutte le stringhe UI in `lib/l10n/app_it.arb`, solo italiano; nessuna stringa nel codice.
- Riverpod `@riverpod` codegen; modelli e stati UI `@freezed`; `*.g.dart`/`*.freezed.dart` mai modificati a mano, committati.
- No `dynamic`; booleani con prefisso verbale; funzioni < 20 istruzioni.
- Commit: **nessun** trailer `Co-Authored-By` né attribuzione AI (CLAUDE.md del progetto).
- Istruzione di sistema: `Rispondi in italiano, in modo chiaro.`

## Review Focus

1. **Download interrotto o app chiusa durante download/verifica** → al riavvio si riparte; il flag "verificato" non deve mai esistere senza un hash corrispondente. Test in Task 3.
2. **Spazio disco sotto soglia dopo aver già scaricato il modello** → l'app deve partire comunque (il controllo disco vale solo se il modello non è installato). Test in Task 2.
3. **Caricamento del modello fallito** (memoria, backend) → schermata d'errore con "Riprova", non crash. Test in Task 5.
4. **Invio durante una generazione / eliminazione della conversazione mentre genera** → input disabilitato; l'eliminazione ferma prima la generazione. Test in Task 6.
5. **File immagine mancante alla riapertura di una conversazione** → il messaggio viene ripassato al modello senza quell'immagine, nessun crash. Test in Task 4.

---

### Task 1: Scaffold del progetto, configurazione, l10n, router

**Files:**
- Create (via `flutter create`): progetto in root, `pubspec.yaml`, `android/`, `linux/`, `windows/`
- Create: `lib/main.dart`, `lib/app/app.dart`, `lib/app/env.dart`, `lib/routing/app_router.dart`, `lib/l10n/app_it.arb`, `l10n.yaml`, `config/e4b.json`, `config/e2b.json`, `.gitignore` (aggiunte), `test/app/env_test.dart`
- Modify: `android/app/build.gradle(.kts)` (minSdk 30), `android/app/src/main/AndroidManifest.xml`

**Interfaces:**
- Produces: `class Env` con costanti statiche `modelUrl`, `modelSha256`, `modelFileName` (String), `minRamMbAndroid` (int, default 11000), `minRamMbDesktop` (int, default 15000), `minFreeDiskMb` (int, default 6144), `maxTokens` (int, default 8192), `maxImagesPerChat` (int, default 4), `isFloat32Forced` (bool, default false), `systemInstruction` (String costante, non configurabile). Route: `/setup`, `/conversations`, `/conversations/:id`, `/diagnostics`.

- [ ] **Step 1:** `git init` nella root; `flutter create --project-name flutter_local_ai --org com.flutterlocalai --platforms=android,linux,windows .` (non sovrascrive `docs/` né `CLAUDE.md`). Aggiungi le dipendenze del Tech Stack più `build_runner`, `riverpod_generator`, `freezed`, `json_serializable`, `drift_dev`, `custom_lint`, `riverpod_lint` come dev.
- [ ] **Step 2:** Android: `minSdk = 30`; nel manifest `INTERNET`, `POST_NOTIFICATIONS`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_DATA_SYNC` e quanto richiede la pagina "platform setup" di `flutter_edge_ai` per il download in primo piano (verifica con Context7 `/denisovav/flutter_edge_ai`, query "Android platform setup foreground download manifest").
- [ ] **Step 3:** Ricava commit e SHA-256 del modello:
  `curl -s 'https://huggingface.co/api/models/litert-community/gemma-4-E4B-it-litert-lm?blobs=true'` → campo `sha` (commit) e `siblings[].lfs.sha256` per `gemma-4-E4B-it.litertlm`. Scrivi `config/e4b.json` con `MODEL_URL=https://huggingface.co/litert-community/gemma-4-E4B-it-litert-lm/resolve/<sha>/gemma-4-E4B-it.litertlm`, `MODEL_SHA256`, `MODEL_FILE_NAME`. Stesso procedimento per `config/e2b.json` (`gemma-4-E2B-it.litertlm`).
- [ ] **Step 4: Test che fallisce** `test/app/env_test.dart`:
  ```dart
  test('defaults apply when no define is given', () {
    expect(Env.minRamMbAndroid, 11000);
    expect(Env.minRamMbDesktop, 15000);
    expect(Env.minFreeDiskMb, 6144);
    expect(Env.maxTokens, 8192);
    expect(Env.maxImagesPerChat, 4);
    expect(Env.isFloat32Forced, isFalse);
  });
  ```
  Run: `flutter test test/app/env_test.dart` → FAIL (Env non esiste).
- [ ] **Step 5:** Implementa `Env` con `String.fromEnvironment`/`int.fromEnvironment`/`bool.fromEnvironment` (chiavi `MODEL_URL`, `MODEL_SHA256`, `MODEL_FILE_NAME`, `MIN_RAM_MB_ANDROID`, `MIN_RAM_MB_DESKTOP`, `MIN_FREE_DISK_MB`, `MAX_TOKENS`, `MAX_IMAGES_PER_CHAT`, `FORCE_FLOAT32`). Commento sulle soglie RAM: un telefono da 12 GB riporta ~11,2 GB, un PC da 16 GB ~15,3 GB in `/proc/meminfo`.
- [ ] **Step 6:** `main.dart`: `WidgetsFlutterBinding.ensureInitialized()`, `await FlutterEdgeAi.initialize(inferenceEngines: const [LiteRtLmEngine()])`, `runApp(ProviderScope(child: App()))`. `App` = `MaterialApp.router` con `AppLocalizations`, locale `it`. Router con le 4 route su schermate segnaposto; `initialLocation: '/setup'`. l10n: `l10n.yaml` con `arb-dir: lib/l10n`, `template-arb-file: app_it.arb`.
- [ ] **Step 7:** Run: `flutter test` → PASS; `flutter analyze` → nessun problema; `flutter build linux --dart-define-from-file=config/e4b.json` → build ok.
- [ ] **Step 8:** Commit `chore: scaffold app, env config, l10n, router`.

---

### Task 2: Controllo di compatibilità

**Files:**
- Create: `lib/setup/device_capabilities.dart`, `lib/setup/compatibility.dart`, `test/setup/compatibility_test.dart`, `test/setup/device_capabilities_test.dart`

**Interfaces:**
- Produces:
  - `@freezed class DeviceCapabilities { int totalRamMb; int? freeDiskMb; }`
  - `Future<DeviceCapabilities> readDeviceCapabilities(String modelDirPath)` — Android: `AndroidDeviceInfo.physicalRamSize`, `freeDiskSize ~/ 2^20`; Windows: `WindowsDeviceInfo.systemMemoryInMegabytes`, disco con `GetDiskFreeSpaceExW` (`win32`); Linux: `/proc/meminfo` + `df -B1 --output=avail <path>` (`Process.run`). `freeDiskMb` null se non leggibile.
  - `int parseMemTotalMb(String procMeminfo)`, `int? parseDfAvailMb(String dfOutput)` — funzioni pure.
  - `@freezed sealed class CompatibilityResult { compatible(); incompatible(List<CompatibilityIssue> issues); }`
  - `@freezed class CompatibilityIssue { ram({int actualMb, int requiredMb}); disk({int actualMb, int requiredMb}); }`
  - `CompatibilityResult checkCompatibility({required DeviceCapabilities caps, required bool isAndroid, required bool isModelInstalled})` — soglie da `Env`.

- [ ] **Step 1: Test che falliscono** (`compatibility_test.dart`):
  ```dart
  test('android under 11000 MB is incompatible for RAM', () {
    final r = checkCompatibility(caps: DeviceCapabilities(totalRamMb: 7800, freeDiskMb: 50000), isAndroid: true, isModelInstalled: false);
    expect(r, CompatibilityResult.incompatible([CompatibilityIssue.ram(actualMb: 7800, requiredMb: 11000)]));
  });
  test('desktop with 15360 MB and enough disk is compatible', () { /* totalRamMb 15360, freeDiskMb 7000, isAndroid false → compatible() */ });
  test('low disk is ignored when model is already installed', () { /* freeDiskMb 1000, isModelInstalled true → compatible() */ });
  test('low disk blocks first install', () { /* freeDiskMb 1000, isModelInstalled false → incompatible([disk(actualMb:1000, requiredMb:6144)]) */ });
  test('unknown free disk does not block', () { /* freeDiskMb null → compatible() */ });
  ```
  `device_capabilities_test.dart`: `parseMemTotalMb('MemTotal:       16012345 kB\nMemFree: ...')` == `15637`; `parseDfAvailMb('    Avail\n8589934592\n')` == `8192`; `parseDfAvailMb('garbage')` == `null`.
- [ ] **Step 2:** Run `flutter test test/setup` → FAIL.
- [ ] **Step 3:** Implementa i tipi Freezed, le funzioni pure e `readDeviceCapabilities`; `dart run build_runner build --delete-conflicting-outputs`.
- [ ] **Step 4:** Run `flutter test test/setup` → PASS.
- [ ] **Step 5:** Commit `feat: device compatibility check`.

---

### Task 3: Installazione e verifica del modello (+ schermata di setup)

**Files:**
- Create: `lib/setup/model_installer.dart`, `lib/setup/sha256_file.dart`, `lib/setup/setup_view_model.dart`, `lib/setup/setup_screen.dart`, `test/setup/sha256_file_test.dart`, `test/setup/setup_view_model_test.dart`
- Modify: `lib/l10n/app_it.arb`, `lib/routing/app_router.dart`

**Interfaces:**
- Consumes: `checkCompatibility`, `readDeviceCapabilities` (Task 2), `Env`.
- Produces:
  - `abstract interface class ModelInstaller { Future<bool> isInstalled(String fileName); Future<String> modelPath(String fileName); Future<void> install({required String url, required void Function(int percent) onProgress, required CancelToken cancelToken}); Future<void> uninstall(String fileName); }` + `class EdgeAiModelInstaller implements ModelInstaller` (usa `FlutterEdgeAi.installModel(modelType: ModelType.gemma4, fileType: ModelFileType.litertlm).fromNetwork(url, foreground: true).withProgress(...).withCancelToken(...).install()`, `FlutterEdgeAi.getModelPath`, `FlutterEdgeAi.uninstallModel`). Provider `modelInstallerProvider`.
  - `Future<String> sha256OfFile(String path, {void Function(double fraction)? onProgress})` — lettura a blocchi con `crypto` `sha256.startChunkedConversion`, eseguita con `Isolate.run`; progresso via `SendPort`/stream (scelta dell'implementatore).
  - Chiave `shared_preferences`: `verified_sha256` = hash verificato del file installato.
  - `@freezed sealed class SetupState { checking(); incompatible(List<CompatibilityIssue> issues); downloading(int percent); verifying(double fraction); failed(SetupFailure reason); ready(); }`, `enum SetupFailure { download, hashMismatch }`.
  - `@riverpod class SetupViewModel extends _$SetupViewModel` con `Future<void> retry()`.

- [ ] **Step 1: Test che falliscono**
  `sha256_file_test.dart`: file temporaneo con contenuto `abc` → `ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad`; file da 5 MB di zeri → uguale a `sha256.convert(bytes)`.
  `setup_view_model_test.dart` (fake `ModelInstaller`, `SharedPreferences.setMockInitialValues`, override di capabilities):
  ```dart
  test('installed and verified model goes straight to ready', ...);          // prefs verified_sha256 == Env.modelSha256, isInstalled true → ready(), install mai chiamato
  test('installed but never verified is re-hashed', ...);                     // isInstalled true, prefs vuote, hash corretto → verifying… → ready()
  test('hash mismatch uninstalls and fails', ...);                            // hash errato → uninstall chiamato, failed(hashMismatch), prefs senza verified_sha256
  test('download error fails without marking verified', ...);                 // install lancia → failed(download), verified_sha256 assente
  test('retry after failure restarts download', ...);                         // failed → retry() → downloading
  ```
  Per l'hash nei test, inietta la funzione di hash tramite provider (`sha256OfFileProvider`) e sostituiscila con un fake.
- [ ] **Step 2:** Run `flutter test test/setup` → FAIL.
- [ ] **Step 3:** Implementa `sha256OfFile`, `EdgeAiModelInstaller`, `SetupViewModel` (flusso: capabilities → compatibilità → [installato e `verified_sha256 == Env.modelSha256`? ready] → install → verifica → salva hash → ready). Il flag si scrive solo dopo un confronto riuscito.
- [ ] **Step 4:** `SetupScreen`: una vista per stato (barra con percentuale; per `incompatible` elenca RAM/disco attuali e richiesti in GB con un decimale; per `failed` messaggio + pulsante "Riprova"). Su `ready` → `context.go('/conversations')`. Stringhe nell'ARB.
- [ ] **Step 5:** Run `flutter test` → PASS; `flutter analyze` pulito.
- [ ] **Step 6:** Commit `feat: model download and SHA-256 verification`.

---

### Task 4: Database delle conversazioni e archivio immagini

**Files:**
- Create: `lib/data/database/app_database.dart`, `lib/data/database/tables/conversations.dart`, `lib/data/database/tables/messages.dart`, `lib/data/database/tables/message_images.dart`, `lib/data/providers/database_provider.dart`, `lib/chat/image_store.dart`, `lib/chat/chat_repository.dart`, `lib/chat/chat_models.dart`, `test/chat/chat_repository_test.dart`

**Interfaces:**
- Produces:
  - Tabelle: `Conversations(id int pk, title text, createdAt, updatedAt)`; `Messages(id, conversationId → Conversations ON DELETE CASCADE, role text 'user'|'model', body text, createdAt)`; `MessageImages(id, messageId → Messages ON DELETE CASCADE, path text, position int)`. `schemaVersion 1`, `PRAGMA foreign_keys = ON` in `beforeOpen`.
  - `@freezed class ChatMessage { int id; ChatRole role; String body; List<String> imagePaths; DateTime createdAt; }`, `enum ChatRole { user, model }`, `@freezed class ConversationSummary { int id; String title; DateTime updatedAt; }`.
  - `class ImageStore { ImageStore(Directory root); Future<String> save(XFile source); Future<void> deleteAll(List<String> paths); }` — copia in `<appSupport>/images/<uuid>.<ext>`.
  - `class ChatRepository` con: `Stream<List<ConversationSummary>> watchConversations()`, `Future<int> createConversation(String title)`, `Future<void> renameConversation(int id, String title)`, `Future<void> deleteConversation(int id)` (cancella anche i file immagine), `Stream<List<ChatMessage>> watchMessages(int conversationId)`, `Future<List<ChatMessage>> loadMessages(int conversationId)`, `Future<int> addMessage({required int conversationId, required ChatRole role, required String body, List<String> imagePaths = const []})`, `Future<void> updateMessageBody(int messageId, String body)`.
  - `Future<List<Message>> toEdgeAiHistory(List<ChatMessage> messages)` (in `chat_repository.dart` o file dedicato): `Message.withImages(...)` se ci sono immagini leggibili, altrimenti `Message.text(...)`; `isUser` da `role`; file mancanti saltati.
  - Provider `appDatabaseProvider`, `chatRepositoryProvider`, `imageStoreProvider`.

- [ ] **Step 1: Test che falliscono** (`NativeDatabase.memory()`, directory temporanea):
  ```dart
  test('deleting a conversation removes messages, image rows and image files', ...);
  test('watchConversations orders by updatedAt desc and addMessage bumps updatedAt', ...);
  test('renameConversation changes title', ...);
  test('toEdgeAiHistory skips missing image files and keeps the text', ...); // un path inesistente → Message senza immagini, testo intatto, nessuna eccezione
  test('toEdgeAiHistory maps roles to isUser', ...);
  ```
- [ ] **Step 2:** Run `flutter test test/chat` → FAIL.
- [ ] **Step 3:** Implementa tabelle, database (`driftDatabase(name: 'app')` da `drift_flutter`), `ImageStore`, `ChatRepository`, `toEdgeAiHistory`; build_runner.
- [ ] **Step 4:** Run `flutter test test/chat` → PASS.
- [ ] **Step 5:** Commit `feat: conversation storage and image store`.

---

### Task 5: Servizio del modello (caricamento, chat, streaming, metriche)

**Files:**
- Create: `lib/llm/llm_service.dart`, `lib/llm/generation_metrics.dart`, `lib/llm/llm_view_model.dart`, `test/llm/generation_metrics_test.dart`, `test/llm/llm_view_model_test.dart`

**Interfaces:**
- Consumes: `Env`, `Message` di `flutter_edge_ai`.
- Produces:
  - `abstract interface class LlmService { Future<LoadedModelInfo> load(); Future<LlmChat> openChat(List<Message> history); Future<void> close(); }`
  - `abstract interface class LlmChat { Stream<String> send({required String text, List<Uint8List> images = const []}); Future<void> stop(); Future<void> close(); }`
  - `@freezed class LoadedModelInfo { String modelFileName; bool isGpu; }`
  - `class EdgeAiLlmService implements LlmService`: `getActiveModel(maxTokens: Env.maxTokens, preferredBackend: PreferredBackend.gpu, supportImage: true, maxNumImages: Env.maxImagesPerChat, activationDataType: Env.isFloat32Forced ? ActivationDataType.float32 : null)` (verifica con Context7 il nome esatto del parametro immagini per conversazione); `isGpu` da `model.activeBackend`. `openChat(supportImage: true, systemInstruction: Env.systemInstruction)` poi `chat.clearHistory(replayHistory: history)` se `history` non è vuota. `send` emette i `TextResponse.token`; `stop` → `chat.stopGeneration()`. La libreria tronca da sé la cronologia vicino a `maxTokens`: nessun conteggio token nostro.
  - `@freezed class GenerationMetrics { Duration timeToFirstToken; int tokenCount; Duration total; double get tokensPerSecond; }` — `tokensPerSecond = tokenCount / (total - timeToFirstToken)` in secondi, 0 se il denominatore è ≤ 0. Un chunk = un token (approssimazione, commento `shortcut:`).
  - `class MetricsRecorder { void start(); void onToken(); GenerationMetrics finish(); }` con `Stopwatch`.
  - `@freezed sealed class LlmState { loading(); ready(LoadedModelInfo info, GenerationMetrics? lastMetrics); failed(String message); }`, `@Riverpod(keepAlive: true) class LlmViewModel` con `Future<void> retry()` e `void recordMetrics(GenerationMetrics m)`. Provider `llmServiceProvider`.

- [ ] **Step 1: Test che falliscono**
  `generation_metrics_test.dart`: TTFT 2 s, 100 token, totale 12 s → `tokensPerSecond == 10.0`; 0 token → `0.0`.
  `llm_view_model_test.dart` (fake `LlmService`): load ok con `isGpu: false` → `ready(info.isGpu == false)`; load che lancia → `failed(...)`; `retry()` dopo failure con fake che ora riesce → `ready`.
- [ ] **Step 2:** Run `flutter test test/llm` → FAIL.
- [ ] **Step 3:** Implementa metriche, view model, `EdgeAiLlmService`.
- [ ] **Step 4:** Run `flutter test test/llm` → PASS.
- [ ] **Step 5:** Commit `feat: llm service with streaming and metrics`.

---

### Task 6: Schermate conversazioni e chat

**Files:**
- Create: `lib/chat/conversations_screen.dart`, `lib/chat/conversation_view_model.dart`, `lib/chat/chat_screen.dart`, `lib/chat/widgets/message_bubble.dart`, `lib/chat/widgets/composer.dart`, `lib/chat/widgets/cpu_banner.dart`, `lib/chat/image_picking.dart`, `test/chat/conversation_view_model_test.dart`, `test/chat/chat_screen_test.dart`
- Modify: `lib/routing/app_router.dart`, `lib/l10n/app_it.arb`

**Interfaces:**
- Consumes: `ChatRepository`, `ImageStore`, `toEdgeAiHistory` (Task 4); `LlmService`, `LlmChat`, `MetricsRecorder`, `LlmViewModel` (Task 5).
- Produces:
  - `@freezed class ConversationState { List<ChatMessage> messages; String streamingText; bool isGenerating; List<String> pendingImagePaths; }`
  - `@riverpod class ConversationViewModel extends _$ConversationViewModel` (param `int conversationId`): `build` carica i messaggi, apre `LlmChat` con `toEdgeAiHistory`; `Future<void> send(String text)` (salva messaggio utente con immagini pendenti → stream → salva risposta modello a fine stream o a stop, con il testo prodotto fin lì → `recordMetrics`); `Future<void> stop()`; `Future<void> attachImage(XFile f)`; `void removePendingImage(String path)`; `Future<void> deleteConversation()` (se `isGenerating` chiama prima `stop()`); chiude la chat in `ref.onDispose`.
  - `Future<List<XFile>> pickImages({required bool fromCamera})` — desktop `file_selector` (jpg, png); Android `image_picker` (galleria multipla o fotocamera).

- [ ] **Step 1: Test che falliscono** (fake repository o DB in memoria + fake `LlmService` che emette token da uno `StreamController`):
  ```dart
  test('send persists user message then model reply', ...);
  test('stop keeps the partial reply and saves it', ...);
  test('send is ignored while generating', ...);                    // seconda send durante isGenerating → nessun nuovo messaggio, nessuna nuova chiamata a LlmChat.send
  test('delete during generation stops first', ...);                // fake registra stop() prima della delete
  test('reopening a conversation replays history into openChat', ...);
  ```
  `chat_screen_test.dart`: con `isGenerating` il pulsante invio è disabilitato e compare "Interrompi"; con `LlmState.ready(isGpu: false)` compare il banner CPU; con `isGpu: true` no.
- [ ] **Step 2:** Run `flutter test test/chat` → FAIL.
- [ ] **Step 3:** Implementa view model e UI: elenco con "Nuova" (titolo predefinito dall'ARB, es. "Nuova conversazione"), tocco per aprire, menu rinomina/elimina con conferma; chat con bolle, testo in streaming, anteprime delle immagini allegate (rimovibili), composer (allega da file; su Android anche fotocamera), banner CPU, icona verso `/diagnostics`. Se `LlmState.loading` mostra caricamento; se `failed` messaggio + "Riprova".
- [ ] **Step 4:** Run `flutter test` → PASS; `flutter analyze` pulito.
- [ ] **Step 5:** Commit `feat: conversations and chat UI with images and streaming`.

---

### Task 7: Diagnostica e verifica sui dispositivi

**Files:**
- Create: `lib/diagnostics/diagnostics_screen.dart`, `test/diagnostics/diagnostics_screen_test.dart`, `docs/pretest-verifica.md`
- Modify: `lib/l10n/app_it.arb`, `lib/routing/app_router.dart`

**Interfaces:**
- Consumes: `LlmViewModel` (`LoadedModelInfo`, `lastMetrics`), `Env.modelFileName`.

- [ ] **Step 1: Test che fallisce:** con `LlmState.ready(LoadedModelInfo('gemma-4-E4B-it.litertlm', isGpu: true), GenerationMetrics(TTFT 1500 ms, 120 token, totale 7500 ms))` la schermata mostra nome file, "GPU", "1,5 s" e "20,0 token/s" (formato numerico italiano); senza metriche mostra un trattino.
- [ ] **Step 2:** Run → FAIL. **Step 3:** Implementa. **Step 4:** Run `flutter test` → PASS.
- [ ] **Step 5:** Scrivi `docs/pretest-verifica.md`: comandi `flutter run -d linux|windows|<android> --dart-define-from-file=config/e4b.json` e tabella da compilare per dispositivo (RAM, backend, TTFT, token/s, esito testo, esito immagine, banner CPU visto sì/no).
- [ ] **Step 6: Verifica manuale** sulle tre piattaforme secondo i criteri di §6 della spec, inclusa la prova di sostituibilità con `config/e2b.json` senza modifiche al codice. Per vedere il banner CPU basta una macchina senza GPU compatibile o un emulatore Android. Registra i risultati nel file.
- [ ] **Step 7:** Commit `feat: diagnostics screen and device verification notes`.
