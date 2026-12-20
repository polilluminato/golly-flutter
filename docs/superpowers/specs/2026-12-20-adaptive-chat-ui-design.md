# UI adattiva di messaggistica: design

Data: 2026-12-20

## Perché

L'app deve avere l'aspetto di una normale app di messaggistica con bot IA, sul modello di Grok bot, open.bot e Claude Duet. La stessa UI deve adattarsi a mobile e desktop, come nel wireframe: NavigationBar in basso su mobile, NavigationRail a lato su desktop, vista lista + dettaglio su desktop. Va costruita con i widget standard di Flutter e senza componenti custom se non indispensabili.

## Obiettivi

- Tre sezioni: **Nuova chat** (nel wireframe "Singola"), **Conversazioni** ("Lista") e **Impostazioni**.
- Larghezza < 600dp, misurata con `LayoutBuilder` sul guscio: `NavigationBar` in basso. Larghezza ≥ 600dp: `NavigationRail` a sinistra.
- Nuova chat: mascotte al centro, saluto grande, un box con il campo di testo per il primo messaggio e il tasto invio. La composizione si ispira alla home di Lovable, ma senza decorazioni.
- Conversazioni: elenco in cui ogni conversazione mostra un avatar generato da un proprio uuid v4.
- Mobile: la chat aperta occupa tutto lo schermo, con tasto indietro e senza barra di navigazione. Indietro torna alla lista.
- Desktop: lista a sinistra e chat a destra. Senza una chat selezionata, a destra c'è un messaggio "Seleziona una conversazione".
- Il primo invio da Nuova chat crea la conversazione e la apre nella sezione Conversazioni, su entrambi i layout (frecce del wireframe).

## Non obiettivi

- Personaggi o bot diversi per conversazione: niente nome, carattere o prompt di sistema propri. L'avatar è solo un segno visivo.
- Allegati e fotocamera nella schermata Nuova chat: per ora la Card ha solo testo e invio. Anche nella chat aperta il `Composer` diventa solo testo: tolti i pulsanti allega e fotocamera e l'anteprima delle immagini in attesa. I messaggi già salvati con immagini continuano a mostrarle, e la logica immagini nel view model e nel repository resta com'è.
- Gradiente o decorazioni di sfondo (fiocchi, badge, selettore "Build", microfono): si usa lo sfondo normale del tema.
- Un'immagine definitiva per la mascotte: non esiste ancora un asset.
- Ricerca, impostazioni nuove oltre alla diagnostica esistente, pacchetti di layout adattivo.

## Anti-obiettivi

- Widget custom dove ne basta uno standard (`Scaffold`, `NavigationBar`, `NavigationRail`, `Card`, `TextField`, `IconButton.filled`, `ListTile`).
- Perdere le conversazioni esistenti con la migrazione, o lasciarne qualcuna senza uuid.
- Una risposta in generazione interrotta solo perché la chat è stata aperta dalla schermata Nuova chat.

## Vincoli

- Stack attuale: Riverpod codegen, Freezed, GoRouter (`lib/routing/app_router.dart`), Drift (`schemaVersion` oggi 1), `package:material_ui` al posto di `flutter/material`, stringhe solo da ARB (`lib/l10n/app_it.arb`).
- Dipendenza nuova: `flutter_boring_avatars` ^2.2.0 (Dart 3.14+, dipende solo dal layer widgets/painting). `uuid` è già presente.
- `BoringAvatar` non ha un parametro di dimensione: va messo in un `SizedBox`. Uso: `BoringAvatar(name: uuid, shape: OvalBorder())`.
- Non modificare a mano i file generati. Dopo le modifiche: `dart run build_runner build --delete-conflicting-outputs`.

## Approcci considerati

1. **`StatefulShellRoute.indexedStack` di GoRouter (scelto).** Un ramo per sezione e un guscio unico che sceglie barra o rail. Tasto indietro, URL e stato di ogni sezione sono gestiti da GoRouter. Costa una riscrittura del router. Scelto dall'utente perché è il più standard.
2. **Home unica con `IndexedStack` e stato nel provider.** Tocca meno il router, ma la navigazione andrebbe gestita a mano, compreso il tasto indietro su desktop. Scartato.
3. **`flutter_adaptive_scaffold`.** Va contro "solo widget standard" e il pacchetto non è più mantenuto. Scartato.

## Design

### Routing

`/setup` resta fuori dal guscio. Dentro `StatefulShellRoute.indexedStack` ci sono tre rami:

| Ramo | Percorso | Schermata |
|------|----------|-----------|
| Nuova chat | `/new` | `NewChatScreen` |
| Conversazioni | `/conversations` e figlio `:id` | lista, oppure lista + chat |
| Impostazioni | `/settings` | `SettingsScreen` |

- `Routes` guadagna `newChat` e `settings` e perde `diagnostics`. Dopo il setup si va a `Routes.newChat`, la prima schermata del wireframe mobile.
- Il guscio (`StatefulNavigationShell`) usa `LayoutBuilder`:
  - < 600dp: `Scaffold(body: shell, bottomNavigationBar: NavigationBar)`. La barra è nascosta quando la posizione corrente è una chat (`/conversations/:id`).
  - ≥ 600dp: `Row(NavigationRail, VerticalDivider, Expanded(shell))`.
  - Destinazioni: `edit_square`/`add_comment_outlined`, `chat_bubble_outline`, `settings_outlined` (icone indicative). Al tocco: `shell.goBranch(index)`.
- Ramo Conversazioni:
  - Su mobile, `/conversations/:id` è una pagina sopra la lista, nel navigatore del ramo. L'`AppBar` mostra da sola il tasto indietro e indietro torna alla lista.
  - Su desktop, `/conversations` e `/conversations/:id` mostrano entrambi lista (larghezza fissa ~360dp) + `VerticalDivider` + dettaglio (chat o segnaposto). Cambiare chat non deve far scorrere un'animazione di pagina sull'intera vista divisa. Nell'`AppBar` della chat non c'è il tasto indietro.
  - Dalla lista, il tocco su una conversazione porta a `/conversations/:id`.

### Nuova chat (`NewChatScreen`)

```
            ( mascotte )
       Di cosa vuoi parlare?          ← headlineMedium, centrato
 ┌──────────────────────────────────┐
 │ Scrivi un messaggio…             │ ← TextField multiriga, senza bordo
 │                             (↑)  │ ← IconButton.filled, freccia in su
 └──────────────────────────────────┘ ← Card arrotondata, larghezza max ~720dp
```

- Mascotte: per ora un `CircleAvatar` grande con `Icons.smart_toy_outlined`. Quando esisterà un asset, si sostituisce con `Image.asset`. Niente avatar boring qui.
- Il tasto invio è disattivato se il testo è vuoto o se il modello non è `LlmReady`.
- All'invio:
  1. `createConversation(title: <primo messaggio>, uuid: Uuid().v4())`.
  2. Navigazione a `/conversations/:id`.
  3. Il messaggio passa al `ConversationViewModel` di quella chat tramite `send`.
  4. Il campo si svuota, così tornando su Nuova chat la schermata è pulita.
- Titolo: il primo messaggio su una riga, senza spazi agli estremi, troncato a ~40 caratteri.
- Nessun allegato e nessuna fotocamera.

### Conversazioni

- `ListTile` con `leading: SizedBox.square(dimension: 40, child: BoringAvatar(name: uuid, shape: OvalBorder()))`, titolo e data come oggi. Il menu rinomina/elimina resta.
- Il FAB "Nuova" sparisce: la nuova chat si fa dalla prima sezione. Se non ci sono conversazioni, si mostra il testo "nessuna conversazione".
- L'icona diagnostica sparisce dall'`AppBar`.
- Su desktop la riga selezionata è evidenziata (`ListTile.selected`).

### Chat (`ChatScreen`)

- L'`AppBar` mostra l'avatar boring (piccolo) accanto al titolo. L'icona diagnostica sparisce, il tasto elimina resta.
- Dopo l'eliminazione si va a `/conversations`.
- Corpo e `MessageBubble` restano invariati. Il `Composer` diventa solo testo: campo e invio/stop.

### Generazione in corso: non si cambia chat

Deciso dall'utente, è un limite accettato per ora. Una sola chat alla volta può generare una risposta. Finché la generazione non finisce:

- Il tasto invio di Nuova chat è disattivato.
- Nella lista delle conversazioni il tocco sulle altre righe non apre nulla. Questo conta su desktop, dove lista e chat sono visibili insieme.
- Ci si può comunque spostare tra le sezioni: la chat in corso resta montata nel suo ramo e la generazione continua.

Serve un provider globale "sta generando" (`@riverpod`, bool), aggiornato da `ConversationViewModel`. Deve tornare a `false` in ogni caso: fine normale, errore, stop, eliminazione della chat e dispose del provider. Su mobile, durante la generazione, il tasto indietro (della `AppBar` e di sistema) è intercettato con `PopScope(canPop: !isGenerating)`. Al tentativo di uscita compare un `AlertDialog` dal tono amichevole che avvisa che uscendo la risposta in corso si fermerà, con le scelte "Resta" e "Esci comunque". Se l'utente conferma, la generazione si ferma, la risposta parziale viene salvata e la chat si chiude. Testi esatti nell'ARB, scelti dal builder.

### Impostazioni (`SettingsScreen`)

- È l'attuale `DiagnosticsScreen` (modello, backend, tempo al primo token, velocità) con titolo "Impostazioni". Il file e la classe vengono rinominati e la route `/diagnostics` viene rimossa.

### Dati

- `Conversations` guadagna la colonna `uuid` (testo, non nullo). Va esposta in `ConversationSummary` e in `ConversationState`.
- `ChatRepository.createConversation` riceve l'uuid, oppure lo genera lui: scelta del builder.
- Migrazione `schemaVersion` 1 → 2: aggiunge la colonna e assegna un uuid v4 diverso a ogni riga esistente.

### Stringhe (ARB)

Etichette di navigazione, saluto, segnaposto del campo, "Seleziona una conversazione" e titolo "Impostazioni". `newConversationTitle` e `newConversation` diventano inutili e vanno rimosse se non più usate.

## Lasciato al builder

- Come passare il primo messaggio alla chat senza perderlo. Vincolo: il provider della chat deve restare vivo mentre la risposta viene generata. `ConversationViewModel` è autoDispose e chiude la chat del motore in `onDispose`. Un modo possibile: navigare prima e chiamare `send` dopo, quando `ChatScreen` sta già osservando il provider.
- Come costruire la migrazione Drift, se via `customStatement` o via `Migrator`, purché ogni riga esistente riceva un uuid v4 unico.
- Il modo preciso per avere la vista divisa senza animazione su desktop, per esempio `pageBuilder` con `NoTransitionPage` quando la larghezza è ≥ 600.
- Larghezze esatte, spaziature e icone.
- Test: un widget test del guscio (barra a 599dp, rail a 600dp, barra nascosta in chat) e un controllo della migrazione (le righe esistenti ottengono uuid distinti).

## Scelte fatte

- Etichette "Nuova chat" / "Conversazioni" / "Impostazioni" al posto di "Singola" / "Lista".
- Soglia di 600dp.
- Contenuto di Impostazioni = diagnostica attuale, che smette di essere una pagina separata.
- Titolo della chat preso dal primo messaggio.
- Rimozione del FAB "Nuova" dalla lista.
- Mascotte segnaposto `Icons.smart_toy_outlined`.
- Dopo il setup si arriva su Nuova chat dove c'è la UI per il primo messaggio.
- Su mobile il tasto indietro durante la generazione viene bloccato ed esce un alert che avvisa che andando via dalla conversazione si interromperà la generazione del messaggio in corso. Metti però un messaggio più amichevole.
