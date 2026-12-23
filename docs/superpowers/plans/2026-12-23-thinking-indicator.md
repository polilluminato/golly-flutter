# Scintilla di attesa: piano di implementazione

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Obiettivo:** sostituire il "…" fermo della chat con una scintilla di testo animata e un verbo buffo che cambia, fino alla prima parola della risposta.

**Architettura:** un widget autonomo, `ThinkingIndicator`, con un solo `AnimationController`. `_MessageList` lo mostra al posto della bolla del modello finché non c'è testo visibile. View model e stato non cambiano.

**Stack tecnico:** Flutter, `package:material_ui`, ARB. Nessuna dipendenza nuova.

**Spec:** `docs/superpowers/specs/2026-12-23-thinking-indicator-design.md`

> **Cambiato dopo il piano:** la scintilla è stata rallentata a una pulsazione da 2,6 s per verbo e colore (6 fotogrammi, non 18), e il view model non salva più le risposte di soli spazi. Per i valori finali vale la spec.

## Vincoli globali

- Niente immagine di Golly, niente fumetto: la riga sta sullo sfondo della chat.
- Testi solo in `lib/l10n/app_it.arb`, poi `flutter gen-l10n`.
- Import UI da `package:material_ui/material_ui.dart`. Costruttori `const`, niente `dynamic`, funzioni sotto le 20 istruzioni.
- Con `MediaQuery.disableAnimationsOf(context)` simbolo e verbo restano fermi.
- Nei test niente `pumpAndSettle` con la scintilla a schermo: l'animazione non finisce mai.
- Nessun `Co-Authored-By` né altra attribuzione IA nei commit.
- Prima di ogni commit: `flutter analyze` senza problemi e `flutter test` verde.

## Casi da non dimenticare

- Il modello emette prima solo spazi o un a capo: la scintilla resta, non compare una bolla vuota (Task 2).
- Schermo stretto con testo ingrandito: il verbo va a capo, senza overflow (Task 1).
- Le animazioni ridotte vengono attivate durante l'attesa: la scintilla si ferma (Task 1).
- Il verbo successivo non è mai uguale a quello appena mostrato (Task 1).
- Generazione finita senza testo (stop o errore): la scintilla sparisce (Task 2).

---

### Task 1: widget `ThinkingIndicator`

**File:**
- Modifica: `lib/l10n/app_it.arb` (e i file generati da `flutter gen-l10n`)
- Crea: `lib/chat/widgets/thinking_indicator.dart`
- Test: `test/chat/thinking_indicator_test.dart`

**Interfacce:**
- Produce: `const ThinkingIndicator({super.key})`, `StatefulWidget`. Contiene esattamente due `Text`: prima il simbolo, poi il verbo seguito da `…`.

- [ ] **Step 1: crea il branch e committa spec e piano**

```bash
git switch -c feat/thinking-indicator
git add docs/superpowers/specs/2026-12-23-thinking-indicator-design.md docs/superpowers/plans/2026-12-23-thinking-indicator.md
git commit -m "docs: design and plan for the thinking indicator"
```

- [ ] **Step 2: aggiungi i testi, poi esegui `flutter gen-l10n`**

```json
"thinkingLabel": "Golly sta pensando",
"thinkingVerbs": "Rimuginando|Frullando idee|Acchiappando parole|Arzigogolando|Mescolando pensieri|Spremendo le meningi|Scarabocchiando|Almanaccando",
"@thinkingVerbs": { "description": "Verbi separati da |" }
```

- [ ] **Step 3: scrivi i test che falliscono**

```dart
List<String> texts(WidgetTester tester) => tester
    .widgetList<Text>(find.descendant(of: find.byType(ThinkingIndicator), matching: find.byType(Text)))
    .map((t) => t.data!)
    .toList();

const reduced = MediaQuery(data: MediaQueryData(disableAnimations: true), child: ThinkingIndicator());

testWidgets('the glyph pulses', (tester) async {
  await pumpApp(tester, const ThinkingIndicator());
  expect(texts(tester).first, '·');
  await tester.pump(const Duration(milliseconds: 500));
  expect(texts(tester).first, '✻');
});

testWidgets('every round shows a different verb', (tester) async {
  await pumpApp(tester, const ThinkingIndicator());
  for (var i = 0; i < 20; i++) {
    final before = texts(tester).last;
    await tester.pump(const Duration(milliseconds: 2700));
    await tester.pump();
    expect(texts(tester).last, isNot(before));
    expect(texts(tester).last, endsWith('…'));
  }
});

testWidgets('turning animations off mid-wait freezes glyph and verb', (tester) async {
  await pumpApp(tester, const MediaQuery(data: MediaQueryData(), child: ThinkingIndicator()));
  expect(tester.hasRunningAnimations, isTrue);
  await pumpApp(tester, reduced);
  await tester.pump();
  expect(tester.hasRunningAnimations, isFalse);
  final frozen = texts(tester);
  expect(frozen.first, '✻');
  await tester.pump(const Duration(seconds: 6));
  expect(texts(tester), frozen);
});

testWidgets('a screen reader hears one label, not the verbs', (tester) async {
  final handle = tester.ensureSemantics();
  await pumpApp(tester, const ThinkingIndicator());
  expect(find.bySemanticsLabel('Golly sta pensando'), findsOneWidget);
  expect(find.bySemanticsLabel(RegExp('…')), findsNothing);
  handle.dispose();
});

testWidgets('large text on a narrow screen does not overflow', (tester) async {
  setWindow(tester, const Size(200, 640), textScale: 2);
  await pumpApp(tester, const Scaffold(body: ThinkingIndicator()));
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 2700));
    expect(tester.takeException(), isNull);
  }
});
```

- [ ] **Step 4: verifica che falliscano**

Esegui: `flutter test test/chat/thinking_indicator_test.dart`
Atteso: errore di compilazione, `ThinkingIndicator` non esiste.

- [ ] **Step 5: implementa `ThinkingIndicator`**

- Controller da 2600 ms, un giro per verbo. A `AnimationStatus.completed` sceglie un altro verbo a caso, escluso quello attuale, e riparte con `forward(from: 0)`.
- Ogni giro contiene 18 fotogrammi, cioè tre pulsazioni di `['·', '✢', '✶', '✻', '✶', '✢']`. Il fotogramma è `(value * 18).floor()`, limitato a 17.
- Il colore cambia a ogni pulsazione e prosegue da un giro all'altro: `0xFF53DBC9`, `0xFF4CC9F0`, `0xFFFFD166`, `0xFFFF8C42`.
- Avvio e arresto in `didChangeDependencies`, che scatta anche quando cambia `disableAnimationsOf`. Deve ripartire solo se il controller è fermo. Da fermo il simbolo è `✻`.
- Layout: `Row` con il simbolo centrato in uno spazio largo `MediaQuery.textScalerOf(context).scale(24)`, distanza di 8 e il verbo in `Flexible`. Margine verticale 4 come `MessageBubble`, padding verticale 12. Simbolo a 20 px, verbo in `bodyMedium`.
- Tutto dentro `Semantics(label: l10n.thinkingLabel, liveRegion: true, excludeSemantics: true)`.

- [ ] **Step 6: verifica che passino**

Esegui: `flutter test test/chat/thinking_indicator_test.dart`
Atteso: 5 test verdi.

- [ ] **Step 7: committa**

```bash
flutter analyze && flutter test
git add lib/l10n lib/chat/widgets/thinking_indicator.dart test/chat/thinking_indicator_test.dart
git commit -m "feat: add the thinking indicator widget"
```

### Task 2: scintilla nella chat

**File:**
- Modifica: `lib/chat/chat_screen.dart`, `_MessageList` (righe 93-108)
- Test: `test/chat/chat_screen_test.dart`

**Interfacce:**
- Usa: `const ThinkingIndicator()` dal Task 1.

- [ ] **Step 1: scrivi i test che falliscono**

```dart
for (final text in ['', '\n ']) {
  testWidgets('before the first word (${text.length} blank chars) the spark replaces the bubble', (tester) async {
    await pumpChat(tester, conversation: idle.copyWith(isGenerating: true, streamingText: text), llm: ready(isGpu: true));
    expect(find.byType(ThinkingIndicator), findsOneWidget);
    expect(find.byType(MessageBubble), findsNothing);
  });
}

testWidgets('the first word replaces the spark with the bubble', (tester) async {
  await pumpChat(tester, conversation: idle.copyWith(isGenerating: true, streamingText: 'sto'), llm: ready(isGpu: true));
  expect(find.byType(ThinkingIndicator), findsNothing);
  expect(find.byType(MessageBubble), findsOneWidget);
});

testWidgets('a generation that ended without text leaves no spark', (tester) async {
  await pumpChat(tester, conversation: idle.copyWith(hasGenerationError: true), llm: ready(isGpu: true));
  expect(find.byType(ThinkingIndicator), findsNothing);
});
```

- [ ] **Step 2: verifica che falliscano**

Esegui: `flutter test test/chat/chat_screen_test.dart`
Atteso: falliscono i due test "before the first word". Gli altri due passano già e servono da protezione.

- [ ] **Step 3: modifica `_MessageList`**

Durante la generazione mostra `const ThinkingIndicator()` se `state.streamingText.trim().isEmpty`, altrimenti `MessageBubble` con `state.streamingText`. Il `'…'` sparisce.

- [ ] **Step 4: verifica e committa**

```bash
flutter analyze && flutter test
git add lib/chat/chat_screen.dart test/chat/chat_screen_test.dart
git commit -m "feat: show the thinking indicator until the first word"
```

- [ ] **Step 5: prova su un dispositivo Android vero**

Avvia l'app con la configurazione `--dart-define-from-file` abituale e invia un messaggio. Controlla che:
- i quattro simboli `·` `✢` `✶` `✻` si vedano, senza riquadri vuoti né emoji;
- il verbo non si sposti quando cambia il simbolo;
- l'animazione resti fluida mentre il modello calcola;
- il passaggio alla bolla sia pulito.

Se un simbolo manca nel font del dispositivo, fermati e riferiscilo: la scelta del sostituto spetta all'utente.
