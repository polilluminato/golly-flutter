# Onboarding iniziale: design

Data: 2026-12-21

## Perché

Oggi al primo avvio l'app controlla il dispositivo e scarica 2,5-3,5 GB da sola, senza dire cosa fa e senza chiedere. L'onboarding spiega Golly, prepara l'app e fa capire quanto manca all'uso. Parla a un **genitore**: è un adulto che accetta le condizioni e avvia il download. Il bambino arriva a una chat pronta.

## Obiettivi

- Tre passi: presentazione e condizioni, controllo del dispositivo, download e verifica. Alla fine si apre Nuova chat.
- Indicatore di avanzamento sempre visibile nei tre passi.
- Layout per telefono e per desktop.
- Un'attesa amichevole nella chat, a ogni avvio, finché il modello si carica in memoria.

## Non obiettivi

- Account, PIN, verifica dell'età, versioni delle condizioni.
- Scelta del modello nell'app: resta decisa alla compilazione.
- Prova di velocità del dispositivo: il controllo resta su RAM e spazio libero. "Compatibile" non garantisce quindi risposte veloci.
- Riaprire l'onboarding dalle Impostazioni; pausa o annullamento del download.
- Nuove dipendenze (niente Lottie o Rive).

## Anti-obiettivi

- Un download che parte senza un tocco dell'utente.
- Un errore che lascia una barra ferma senza messaggio.
- Promesse al genitore che l'app non mantiene.
- Riscaricare il modello a chi lo ha già.

## Vincoli

- Riverpod codegen, Freezed, GoRouter, `package:material_ui`, tema scuro teal esistente. Testi della UI solo in `lib/l10n/app_it.arb`.
- Nessuna modifica a mano ai file generati.
- `isWideLayout` (600dp) è la soglia tra i due layout.

## Approcci considerati

1. **Un'unica schermata guidata dallo stato (scelto dall'utente).** `/setup` resta l'unica pagina e `SetupViewModel` decide il passo. Riusa la logica già testata e tiene fermo il pannello laterale. Costa la gestione a mano del tasto indietro tra passo 2 e passo 1.
2. **Una pagina per passo.** GoRouter gestisce indietro e transizioni, ma servono guardie contro i salti e uno stato del download che sopravviva al cambio pagina. Scartato.
3. **Onboarding separato dal setup attuale.** Lascia intatta la schermata di oggi, ma crea due interfacce per lo stesso download. Scartato.

## Flusso

| Situazione all'avvio | Cosa si vede |
|---|---|
| Consenso mai dato, modello assente | Passo 1 → 2 → 3 → bottone "Inizia a chattare" |
| Consenso mai dato, modello installato e verificato | Passo 1, poi direttamente la chat |
| Consenso dato, modello assente (app chiusa prima del download, o modello cambiato) | Passo 2 |
| Consenso dato, download già avviato dall'utente e interrotto dalla chiusura dell'app | Passo 3: il download prosegue (Android) o riparte (desktop); se ora manca lo spazio, passo 2 |
| Consenso dato, modello presente ma non verificato | Passo 3, con la spunta del download già accesa; parte la verifica |
| Consenso dato, modello verificato | Un breve indicatore neutro, poi la chat |

- Il consenso è un booleano in `SharedPreferences`, salvato quando si preme "Avanti".
- Il controllo del dispositivo gira a ogni avvio, come oggi. Se la RAM non basta si vede il passo 2 con il blocco, anche con il modello installato.
- "Inizia a chattare" compare alla fine del passo 3; negli altri casi il passaggio alla chat è automatico.
- Indietro di sistema: dal passo 2 si torna al passo 1, con la spunta attiva. Negli altri passi vale il comportamento normale del sistema.

## Schermate

Le bozze approvate mostrano telefono (colonna unica) e desktop (due pannelli).

**Telefono:** in alto "Passo N di 3" con tre segmenti, poi Golly, titolo, contenuto; bottone principale in basso. Il contenuto scorre se non ci sta, per esempio con caratteri ingranditi.

**Desktop:** a sinistra Golly e i tre passi per nome (Conosci Golly, Controllo del dispositivo, Download del modello), con la spunta su quelli completati. A destra titolo, contenuto e bottone in basso a destra. Golly non si ripete a destra.

### Passo 1: presentazione

- Titolo "Golly aiuta tuo figlio a imparare". Testo: assistente per bambini che funziona sul dispositivo; dopo il download non usa internet e le chat restano lì.
- Due voci aprono una modale dal basso, scorrevole e con "Chiudi":
  - **Il modello IA:** Gemma 4 di Google, nome del file, dimensione, scaricato da Hugging Face, eseguito sul dispositivo, può sbagliare.
  - **Le istruzioni date a Golly:** `Env.systemInstruction` integrale, mai una copia nei testi.
- Checkbox: "Sono un adulto. So che Golly può sbagliare e resterò vicino a chi lo usa." Tutta la riga è toccabile. "Avanti" è attivo solo con la spunta.

### Passo 2: controllo del dispositivo

- Due righe, Memoria e Spazio libero, con valore disponibile e richiesto. Se lo spazio non è leggibile la riga lo dice e non blocca, come oggi.
- **Tutto bene:** "Questo dispositivo va bene", dimensione del download, consiglio di usare il Wi-Fi, bottone "Scarica il modello".
- **RAM insufficiente:** messaggio che Golly non può funzionare su questo dispositivo. Nessun bottone per proseguire.
- **Solo spazio insufficiente:** quanto spazio serve e bottone "Ricontrolla", che rilegge davvero i valori (`deviceCapabilitiesProvider` va invalidato).
- **Errore di lettura:** messaggio generico e "Riprova".

### Passo 3: download e verifica

- Due righe con spunta, Download del modello e Verifica del file, ognuna con percentuale e barra. La seconda è in attesa finché la prima non finisce. Le spunte sono indicatori, non toccabili.
- Animazioni di Golly: durante il download fluttua; durante la verifica una linea di luce lo attraversa, come una scansione. Ogni spunta si accende con una breve transizione.
- "Inizia a chattare" è disattivato fino alla fine della verifica.
- Gli errori compaiono sulla riga interessata con "Riprova":
  - download: controllare la connessione. Il nuovo tentativo riparte senza ripassare dal passo 2, salvo che il controllo del dispositivo ora fallisca;
  - file danneggiato: viene eliminato come oggi, entrambe le spunte si spengono e "Riprova" riscarica;
  - errore imprevisto: messaggio generico.

### Attesa nella chat

- **Nuova chat**, mentre il modello si carica: Golly "respira", titolo "Golly si sta svegliando…", testo "Ancora un momento e potrai scrivergli.", campo disattivato. Quando è pronto tornano saluto e campo attivo.
- **Chat esistente:** la stessa attesa con Golly sostituisce la rotellina "Caricamento del modello…".
- **Caricamento fallito:** entrambe mostrano un messaggio semplice e "Riprova". Il dettaglio tecnico resta visibile in piccolo, perché oggi la chat esistente lo mostra e serve a diagnosticare.
- Questa parte parla al bambino.

## Dati e configurazione

- Nuova chiave `MODEL_SIZE_BYTES` in entrambi i file `config/`: 2481831936 (E2B) e 3486040064 (E4B), lette dal server di Hugging Face per i commit configurati. Mostrata in GB decimali (2,5 e 3,5). Se manca, la dimensione non viene mostrata.
- Il README va aggiornato: nuova chiave e descrizione del primo avvio.
- **Backup Android:** il manifest non lo disattiva, quindi il sistema potrebbe copiare le chat nel cloud e smentire "le chat restano qui". Va escluso ogni dato dell'app sia dal backup cloud sia dal trasferimento tra dispositivi (`allowBackup="false"` e regole di estrazione per Android 12+). Conseguenza: cambiando telefono le chat non si trasferiscono.

## Accessibilità

- Con le animazioni ridotte nel sistema (`MediaQuery.disableAnimationsOf`) Golly resta fermo; barre e testi danno le stesse informazioni.
- Golly è decorativo per i lettori di schermo. Avanzamento, righe e spunte hanno etichette leggibili; un errore viene annunciato.
- Il passo corrente non è indicato solo dal colore.

## Test

- View model: ogni riga della tabella del flusso; nessun download prima del tocco; "Ricontrolla" rilegge lo spazio; ogni errore e il relativo nuovo tentativo. I test esistenti vanno adattati al nuovo flusso, mantenendo ciò che verificano.
- Widget: "Avanti" segue la checkbox; la modale mostra le vere istruzioni; blocco per RAM senza bottone; bottone finale attivo solo a verifica finita; layout a 400dp e a 1000dp senza overflow; indietro dal passo 2.
- Chat: attesa, errore con "Riprova" e pronto, in entrambe le schermate.
- A mano su Linux e su un telefono Android: un primo avvio completo. I test automatici non coprono il download reale.

## Lasciato a chi costruisce

Forma esatta degli stati Freezed, divisione in widget, durate delle animazioni, testi minori coerenti con quelli sopra. `SetupState` deve distinguere "appena installato, aspetta il bottone" da "pronto, vai alla chat".
