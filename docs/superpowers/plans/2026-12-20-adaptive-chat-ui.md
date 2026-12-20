# UI adattiva di messaggistica: piano di implementazione

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Obiettivo:** tre sezioni (Nuova chat, Conversazioni, Impostazioni) dentro un guscio adattivo: `NavigationBar` sotto i 600dp, `NavigationRail` dai 600dp in su. Ogni conversazione ha un avatar generato dal suo uuid e su desktop c'è la vista lista + chat.

**Architettura:** `StatefulShellRoute.indexedStack` di GoRouter con un ramo per sezione. Un widget `AppShell` sceglie barra o rail con `LayoutBuilder`. La conversazione aperta (`/conversations/:id`) diventa una pagina a schermo intero su mobile e lista + chat su desktop. Un provider globale `activeGeneration` blocca il cambio di chat mentre una risposta viene generata.

**Stack tecnico:** Flutter, `package:material_ui`, Riverpod 3 codegen, Freezed, GoRouter 18, Drift, `uuid`, `flutter_boring_avatars` ^2.2.0.

**Spec:** `docs/superpowers/specs/2026-12-20-adaptive-chat-ui-design.md`

## Vincoli globali

- Soglia di larghezza: `600` dp. Sotto: `NavigationBar` in basso. Uguale o sopra: `NavigationRail` a sinistra.
- Solo widget standard di Flutter. Nessun pacchetto di layout adattivo.
- Nessuna stringa nel codice: ogni testo va in `lib/l10n/app_it.arb`, poi si lancia `flutter gen-l10n`.
- Non modificare a mano `*.g.dart` e `*.freezed.dart`. Dopo modifiche alle classi annotate: `dart run build_runner build --delete-conflicting-outputs`.
- Gli import UI usano `package:material_ui/material_ui.dart`, non `flutter/material.dart`.
- Provider nuovi con `@riverpod`/`@Riverpod`, widget con costruttori `const`, niente `dynamic`, booleani con prefisso verbale.
- Nessun `Co-Authored-By` né altra attribuzione IA nei commit.
- Avatar: `SizedBox.square(dimension: N, child: BoringAvatar(name: uuid, shape: OvalBorder()))`.
- Prima di ogni commit: `flutter analyze` senza problemi nuovi.

## Punti da controllare in revisione

1. **Database esistente con conversazioni** → dopo l'aggiornamento ogni riga ha un uuid v4 diverso e titoli e messaggi restano intatti. Coperto dal Task 1, `migration_test`.
2. **Generazione che fallisce o viene interrotta** → `activeGeneration` torna `null`, altrimenti l'app resta bloccata per sempre. Coperto dal Task 2: test su errore dello stream e su stop.
3. **Primo messaggio fatto solo di spazi o molto lungo e su più righe** → l'invio è disattivato se il testo è vuoto dopo il trim. Il titolo è su una riga e lungo al massimo 40 caratteri più `…`. Coperto dal Task 4.
4. **Finestra ridimensionata oltre i 600dp con una chat aperta** → il layout passa tra pagina singola e vista divisa senza perdere la chat selezionata. Coperto dal Task 6, test del guscio a 599 e 600.
5. **Tasto indietro di sistema su mobile durante la generazione** → compare il dialog. "Resta" non chiude nulla. "Esci comunque" ferma la generazione e chiude la chat. Coperto dal Task 3.

---

### Task 1: uuid della conversazione (tabella, migrazione, repository, modelli)

**File:**
- Modifica: `lib/data/database/tables/conversations.dart`, `lib/data/database/app_database.dart`, `lib/chat/chat_repository.dart`, `lib/chat/chat_models.dart`, `lib/chat/conversation_view_model.dart` (solo `build` e lo stato), `pubspec.yaml`
- Test: `test/data/migration_test.dart`, `test/chat/chat_repository_test.dart`

**Interfacce:**
- Produce:
  - `ConversationSummary.uuid` (`String`, required).
  - `ConversationState.uuid` (`String`, required).
  - `ChatRepository.createConversation(String title) → Future<int>`: firma invariata, l'uuid lo genera il repository con `const Uuid().v4()`.
  - `ChatRepository.conversation(int id) → Future<ConversationSummary?>`: sostituisce `conversationTitle`.

- [ ] **Step 1: test di migrazione che fallisce.** Il test apre `AppDatabase(NativeDatabase.memory(setup: ...))`. La funzione `setup` crea lo schema v1 e due righe:

```dart
raw.execute('CREATE TABLE conversations (id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL)');
raw.execute("INSERT INTO conversations (title, created_at, updated_at) VALUES ('A', 0, 0), ('B', 0, 0)");
raw.execute('PRAGMA user_version = 1');
```

Test `existing conversations get distinct v4 uuids`:
- `select(conversations).get()` restituisce 2 righe con titoli `A` e `B`.
- Ogni `uuid` corrisponde a `RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$')`.
- I due uuid sono diversi.

- [ ] **Step 2: test del repository che fallisce.** Il test usa `AppDatabase(NativeDatabase.memory())` e `ImageStore(Directory.systemTemp.createTempSync())`. Test `createConversation assigns a v4 uuid exposed by watchConversations and conversation`:
- `(await repo.watchConversations().first).single.uuid` corrisponde alla stessa RegExp.
- `(await repo.conversation(id))!.uuid` è uguale all'uuid del passo precedente.
- Due conversazioni create di seguito hanno uuid diversi.

- [ ] **Step 3: lancia i test e verifica che falliscano.** Comando: `flutter test test/data test/chat/chat_repository_test.dart`. Risultato atteso: errori di compilazione su `uuid` / `conversation`.

- [ ] **Step 4: implementa.**
  - In `pubspec.yaml` aggiungi `flutter_boring_avatars: ^2.2.0` (servirà dal Task 3 in poi) e lancia `flutter pub get`.
  - Nella tabella aggiungi `TextColumn get uuid => text()();`.
  - `schemaVersion => 2`. `MigrationStrategy` riceve `onCreate: (m) => m.createAll()` e un `onUpgrade` che, se `from < 2`, esegue `ALTER TABLE conversations ADD COLUMN uuid TEXT NOT NULL DEFAULT ''` e poi aggiorna ogni id esistente con un `const Uuid().v4()` diverso. Mantieni il `beforeOpen` esistente.
  - Nel repository, `createConversation` inserisce l'uuid. `watchConversations` lo mappa. `conversation(id)` sostituisce `conversationTitle`.
  - Nel view model, `build` usa `conversation(id)` e riempie `title` e `uuid` (stringa vuota se la riga non c'è).
  - Lancia `dart run build_runner build --delete-conflicting-outputs`.

- [ ] **Step 5: lancia i test e verifica che passino.** Comando: `flutter test test/data test/chat/chat_repository_test.dart`. Risultato atteso: tutti PASS. Poi `flutter analyze`.

- [ ] **Step 6: commit.** `git commit -m "feat: per-conversation uuid with v2 migration"`

---

### Task 2: provider `activeGeneration`

**File:**
- Crea: `lib/chat/active_generation.dart`
- Modifica: `lib/chat/conversation_view_model.dart`
- Test: `test/chat/active_generation_test.dart`

**Interfacce:**
- Usa: `ChatRepository` del Task 1, `LlmService` / `LlmChat` (`lib/llm/llm_service.dart`).
- Produce:
  - `@Riverpod(keepAlive: true) class ActiveGeneration`, con `int? build() => null`, `void start(int conversationId)` e `void finish(int conversationId)`. `finish` azzera solo se l'id corrisponde.
  - Il provider generato si chiama `activeGenerationProvider` e vale `int?`: l'id della chat che sta generando, oppure `null`. È un `int?` e non un `bool` per lasciare toccabile la riga della chat in corso. Scelta del pianificatore, coerente con lo spec.

- [ ] **Step 1: test che falliscono.** Il test usa un `ProviderContainer` con override di:
- `chatRepositoryProvider`: repository vero su `NativeDatabase.memory()`;
- `llmServiceProvider`: un `FakeLlmService` il cui `openChat` restituisce un `FakeLlmChat`. In `FakeLlmChat`, `send` restituisce lo stream di uno `StreamController<String>` controllato dal test e `stop()` chiude il controller.

Il test tiene vivo il provider con `container.listen(conversationViewModelProvider(id), (_, _) {})`. Casi:
- `active while generating, null after completion`: dopo `send('ciao')` (senza await) e un `pump` degli eventi, `activeGenerationProvider == id`. Dopo `controller.add('ok'); controller.close();` e l'await di `send`, il valore è `null`.
- `null after stream error`: `controller.addError(Exception())` → dopo l'await il valore è `null`.
- `null after stop`: `notifier.stop()` → dopo l'await il valore è `null`.
- `null after dispose mid-generation`: chiudi la subscription e fai `container.pump()` → il valore è `null`.

- [ ] **Step 2: lancia il test e verifica che fallisca.** Comando: `flutter test test/chat/active_generation_test.dart`. Risultato atteso: errore di compilazione, `activeGenerationProvider` non è definito.

- [ ] **Step 3: implementa.**
  - In `build`, `ConversationViewModel` legge `ref.read(activeGenerationProvider.notifier)` in un campo `late`, come già fa per `_repo` e `_llm`.
  - In `send` chiama `start(conversationId)` subito dopo aver segnato `isGenerating: true`. Il resto del corpo va in `try/finally`, con `finish(conversationId)` nel `finally`.
  - Chiama `finish` anche in `_closeChat`, che gira al dispose.
  - Lancia build_runner.

- [ ] **Step 4: lancia il test e verifica che passi.** Stesso comando, risultato atteso PASS. Poi `flutter analyze`.

- [ ] **Step 5: commit.** `git commit -m "feat: track the conversation that is generating"`

---

### Task 3: chat, composer solo testo e conferma di uscita

**File:**
- Crea: `lib/chat/widgets/leave_generation_guard.dart`
- Modifica: `lib/chat/chat_screen.dart`, `lib/chat/widgets/composer.dart`, `lib/l10n/app_it.arb`
- Elimina: `lib/chat/image_picking.dart`. Diventa inutile, ma la dipendenza `image_picker` resta nel pubspec.
- Test: `test/chat/leave_generation_guard_test.dart`

**Interfacce:**
- Usa: `ConversationState.uuid` (Task 1).
- Produce:
  - `LeaveGenerationGuard({required bool isGenerating, required Future<void> Function() onConfirmedLeave, required Widget child})`, costruito su `PopScope(canPop: !isGenerating)`.
  - `ChatScreen({required int conversationId, bool isEmbedded = false})`. Con `isEmbedded: true` (vista divisa su desktop) l'`AppBar` ha `automaticallyImplyLeading: false` e la guardia di uscita non c'è.

- [ ] **Step 1: chiavi ARB.** Aggiungi:
  - `leaveGenerationTitle`: "Vuoi uscire dalla chat?"
  - `leaveGenerationBody`: "Il bot sta ancora scrivendo. Se esci adesso la risposta si fermerà qui e terremo solo la parte già scritta."
  - `leaveGenerationStay`: "Resta"
  - `leaveGenerationLeave`: "Esci comunque"

  Rimuovi `attachImage`, `takePhoto` e `removeImage`. Lancia `flutter gen-l10n`.

- [ ] **Step 2: test che fallisce.** Il test monta `MaterialApp` con un `Navigator` e una seconda pagina che contiene `LeaveGenerationGuard(isGenerating: true, ...)`. Casi:
  - `system back shows dialog, Stay keeps page`: dopo `tester.binding.handlePopRoute()` si trova `find.text('Resta')`. Il tap su Resta lascia la pagina e non chiama `onConfirmedLeave`.
  - `Leave stops and pops`: il tap su "Esci comunque" chiama `onConfirmedLeave` una volta e la pagina viene chiusa.
  - `not generating pops without dialog`: con `isGenerating: false` il back chiude la pagina e nessun dialog compare.

- [ ] **Step 3: lancia il test e verifica che fallisca.** Comando: `flutter test test/chat/leave_generation_guard_test.dart`. Risultato atteso: errore di compilazione.

- [ ] **Step 4: implementa.**
  - La guardia, in `onPopInvokedWithResult` quando `didPop` è false, mostra un `AlertDialog` con le quattro stringhe. Se l'utente conferma: `await onConfirmedLeave()`, poi `Navigator.pop`.
  - In `ChatScreen` (`onConfirmedLeave` = `notifier.stop()`):
    - l'`AppBar.title` è una `Row` con l'avatar da 32 e il titolo;
    - l'icona diagnostica sparisce;
    - eliminare porta a `Routes.conversations`;
    - il parametro `isEmbedded` funziona come descritto sopra.
  - Nel `Composer` restano solo `TextField` e invio/stop: via allega, fotocamera, `_PendingImages` e l'import `image_picking`.

- [ ] **Step 5: lancia i test e verifica che passino.** Comando: `flutter test`. Risultato atteso: tutti PASS. Poi `flutter analyze`.

- [ ] **Step 6: commit.** `git commit -m "feat: text-only composer, chat avatar, confirm leaving during generation"`

---

### Task 4: schermata Nuova chat

**File:**
- Crea: `lib/chat/new_chat_screen.dart`, `lib/chat/conversation_title.dart`
- Modifica: `lib/l10n/app_it.arb`
- Test: `test/chat/conversation_title_test.dart`, `test/chat/new_chat_screen_test.dart`

**Interfacce:**
- Usa: `createConversation` (Task 1), `activeGenerationProvider` (Task 2), `llmViewModelProvider` (`LlmReady`), `Routes.conversation(int)` (esiste già).
- Produce:
  - `String titleFromFirstMessage(String text)`;
  - `NewChatScreen()` (`ConsumerStatefulWidget`).

- [ ] **Step 1: test del titolo che falliscono.**
  - `'  ciao  '` → `'ciao'`.
  - `'riga uno\n  riga   due'` → `'riga uno riga due'`.
  - `'a' * 41` → `'a' * 40 + '…'`.
  - `'a' * 40` → `'a' * 40`.

- [ ] **Step 2: test del widget che falliscono.** Il test usa `ProviderScope` con override di `llmViewModelProvider` e `activeGenerationProvider`, e i delegate di localizzazione. Il tasto da controllare è quello con tooltip `l10n.send`, nel test `find.byTooltip('Invia')`. Casi:
  - `send disabled when text is blank`: modello pronto, testo `'   '` → `onPressed == null`.
  - `send disabled while model not ready`: con lo stato `LlmLoading` → disattivato anche con testo.
  - `send disabled while another chat generates`: `activeGeneration = 7` → disattivato.
  - `shows mascot and greeting`: si trovano `Icons.smart_toy_outlined` e il saluto.

- [ ] **Step 3: lancia i test e verifica che falliscano.** Comando: `flutter test test/chat/conversation_title_test.dart test/chat/new_chat_screen_test.dart`. Risultato atteso: errore di compilazione.

- [ ] **Step 4: chiavi ARB.** Aggiungi `newChatGreeting`: "Di cosa vuoi parlare?" e lancia `flutter gen-l10n`.

- [ ] **Step 5: implementa.**
  - Layout come nello schizzo dello spec: centrato, `ConstrainedBox(maxWidth: 720)`, `CircleAvatar` (raggio 40) con `Icons.smart_toy_outlined`, saluto in `headlineMedium`. Sotto, una `Card` con un `TextField` senza bordo (`minLines: 3`, `maxLines: 8`, hint `messageHint`) e un `IconButton.filled(Icons.arrow_upward)` allineato a destra.
  - Sequenza di invio:
    1. `id = await repo.createConversation(titleFromFirstMessage(text))`;
    2. `sub = ref.listenManual(conversationViewModelProvider(id), (_, _) {})`;
    3. `await ref.read(conversationViewModelProvider(id).future)`;
    4. svuota il campo;
    5. `context.go(Routes.conversation(id))`;
    6. `await notifier.send(text)`;
    7. `sub.close()` in un `finally`.
  - La subscription tiene vivo il view model durante il cambio di ramo. Funziona perché la schermata resta montata nell'`IndexedStack`. Su mobile, "Esci comunque" chiama già `stop()` in modo esplicito (Task 3).

- [ ] **Step 6: lancia i test e verifica che passino.** Stesso comando, risultato atteso PASS. Poi `flutter analyze`.

- [ ] **Step 7: commit.** `git commit -m "feat: new chat screen with first message"`

---

### Task 5: lista delle conversazioni e vista divisa su desktop

**File:**
- Modifica: `lib/chat/conversations_screen.dart`, `lib/l10n/app_it.arb`
- Test: `test/chat/conversations_screen_test.dart`

**Interfacce:**
- Usa: `ConversationSummary.uuid` (Task 1), `activeGenerationProvider` (Task 2), `ChatScreen(isEmbedded:)` (Task 3).
- Produce: `ConversationsScreen({int? selectedId})`.
  - Larghezza ≥ 600: `Row(SizedBox(width: 360, child: list), VerticalDivider(width: 1), Expanded(dettaglio))`. Il dettaglio è `ChatScreen(key: ValueKey(selectedId), conversationId: selectedId, isEmbedded: true)`, oppure `Center(Text(l10n.selectConversation))` se non c'è selezione.
  - Larghezza < 600: solo la lista. La chat a schermo intero la monta il router (Task 6).

- [ ] **Step 1: test che falliscono.** Il test usa `ProviderScope` con override di `conversationsProvider` (due righe, id 1 e 2) e di `activeGenerationProvider`. Casi:
  - `wide without selection shows placeholder`: superficie 1000×800 → si trova `selectConversation`.
  - `narrow shows only list`: superficie 400×800 → `selectConversation` assente, 2 `ListTile`.
  - `rows show boring avatar`: si trovano 2 `BoringAvatar`.
  - `other rows disabled while generating`: con `activeGeneration = 1`, il `ListTile` della riga 2 ha `onTap == null` e quello della riga 1 no.
  - `selected row highlighted`: con `selectedId: 2` su superficie larga, il `ListTile` della riga 2 ha `selected == true`. Per questo caso fai anche override di `conversationViewModelProvider` o di `llmViewModelProvider` con `LlmLoading`, così il pannello della chat non tocca il motore.

- [ ] **Step 2: lancia il test e verifica che fallisca.** Comando: `flutter test test/chat/conversations_screen_test.dart`. Risultato atteso: FAIL.

- [ ] **Step 3: chiavi ARB.**
  - Aggiungi `selectConversation`: "Seleziona una conversazione".
  - Cambia `noConversations` in "Nessuna conversazione. Iniziane una da Nuova chat."
  - Rimuovi `newConversation` e `newConversationTitle`.
  - Lancia `flutter gen-l10n`.

- [ ] **Step 4: implementa.**
  - Via il FAB, `_create` e l'icona diagnostica.
  - `ListTile` con `leading` = avatar da 40 e `selected: c.id == selectedId`. Il tap porta a `context.go(Routes.conversation(id))`, ma è `null` se `activeGeneration != null && activeGeneration != c.id`.
  - Larghezza decisa con `LayoutBuilder` e soglia 600.

- [ ] **Step 5: lancia i test e verifica che passino.** Comando: `flutter test`. Risultato atteso: tutti PASS. Poi `flutter analyze`.

- [ ] **Step 6: commit.** `git commit -m "feat: conversation list with avatars and desktop split view"`

---

### Task 6: guscio adattivo, router e Impostazioni

**File:**
- Crea: `lib/app/app_shell.dart`
- Sposta: `lib/diagnostics/diagnostics_screen.dart` → `lib/settings/settings_screen.dart` (`SettingsScreen`)
- Modifica: `lib/routing/app_router.dart`, `lib/setup/setup_screen.dart`, `lib/l10n/app_it.arb`
- Test: `test/app/app_shell_test.dart`

**Interfacce:**
- Usa: `NewChatScreen` (Task 4), `ConversationsScreen({int? selectedId})` (Task 5), `ChatScreen` (Task 3).
- Produce:
  - `Routes.newChat = '/new'`, `Routes.settings = '/settings'`, mentre `Routes.diagnostics` viene rimosso.
  - `bool isChatLocation(String path)`: vero solo per `/conversations/<id>`.
  - `AppShell({required StatefulNavigationShell shell, required bool isNavigationHidden})`.
  - `ConversationRoute({required int conversationId})`.

- [ ] **Step 1: test che falliscono.**
  - `isChatLocation`: `'/conversations/3'` → vero; `'/conversations'`, `'/new'` e `'/settings'` → falso.
  - Widget test con un `GoRouter` di prova: tre rami con `Text` segnaposto, più il figlio `/conversations/:id`, e `AppShell` costruito come nel router reale. Casi:
    - `599 wide shows NavigationBar`: superficie 599×800 → si trova `NavigationBar` e non si trova `NavigationRail`;
    - `600 wide shows NavigationRail`: il contrario;
    - `bar hidden on chat location`: a 400 di larghezza, dopo `router.go('/conversations/1')` non si trova `NavigationBar`;
    - `tapping destination switches branch`: il tap sulla seconda destinazione mostra il segnaposto del ramo 2.
    - `resize keeps open chat`: con `ConversationRoute` reale, ma `ChatScreen` e `ConversationsScreen` sostituiti tramite override dei provider (`llmViewModelProvider` con stato `LlmLoading`). Su `/conversations/1` a 400 si trova un `ChatScreen` e non `ConversationsScreen`. Portando la superficie a 1000 si trova `ConversationsScreen` con `selectedId == 1`.

- [ ] **Step 2: lancia il test e verifica che fallisca.** Comando: `flutter test test/app/app_shell_test.dart`. Risultato atteso: errore di compilazione.

- [ ] **Step 3: chiavi ARB.**
  - Aggiungi `navNewChat`: "Nuova chat" e `settingsTitle`: "Impostazioni". Per l'etichetta delle conversazioni riusa `conversationsTitle`.
  - Rimuovi `diagnostics`.
  - Lancia `flutter gen-l10n`.

- [ ] **Step 4: implementa.**
  - `AppShell`:
    - `LayoutBuilder`. Sotto 600: `Scaffold(body: shell, bottomNavigationBar: isNavigationHidden ? null : NavigationBar(...))`. Da 600 in su: `Scaffold(body: Row([NavigationRail(labelType: NavigationRailLabelType.all, ...), VerticalDivider(width: 1), Expanded(child: shell)]))`.
    - Destinazioni: `Icons.add_comment_outlined`, `Icons.chat_bubble_outline` e `Icons.settings_outlined`, con le varianti piene come `selectedIcon`.
    - Selezione: `shell.currentIndex`. Al tocco: `shell.goBranch(i, initialLocation: i == shell.currentIndex)`.
  - Router:
    - `/setup` resta fuori. Sotto c'è `StatefulShellRoute.indexedStack(builder: (context, state, shell) => AppShell(shell: shell, isNavigationHidden: isChatLocation(state.uri.path)))` con i rami `/new`, `/conversations` (figlio `:id`) e `/settings`.
    - Il figlio `:id` costruisce `ConversationRoute(conversationId: id)`, definito in `app_shell.dart`. Il widget usa `LayoutBuilder`: da 600 in su mostra `ConversationsScreen(selectedId: id)`, sotto mostra `ChatScreen(conversationId: id)`. Così un ridimensionamento cambia layout senza perdere la chat.
    - Il tipo di pagina è solo una questione estetica: `pageBuilder` restituisce `NoTransitionPage` se `MediaQuery.sizeOf(context).width >= 600` al momento della navigazione, altrimenti `MaterialPage`.
    - Il setup porta a `Routes.newChat`.
  - Rinomina la diagnostica in `SettingsScreen`: il titolo diventa `settingsTitle` e il resto non cambia.

- [ ] **Step 5: lancia i test e verifica che passino.** Comando: `flutter test`. Risultato atteso: tutti PASS. Poi `flutter analyze`: nessun problema.

- [ ] **Step 6: verifica manuale su Linux desktop.** Lancia l'app con il comando del README. Controlla:
  - la finestra stretta (< 600) mostra la barra, quella larga il rail;
  - il primo messaggio da Nuova chat apre la chat nella sezione Conversazioni;
  - durante la generazione le altre righe non si aprono e l'invio da Nuova chat è disattivato;
  - le conversazioni create prima della migrazione hanno un avatar.

- [ ] **Step 7: commit.** `git commit -m "feat: adaptive shell with navigation bar/rail and settings tab"`
