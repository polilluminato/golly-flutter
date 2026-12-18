# Pretest con Gemma 4 E4B: documento di progetto

Data: 18 dicembre 2026 · Stato: bozza da approvare
Documento di riferimento: `docs/2026-12-16-referti-offline-design.md` (di seguito "progetto referti").

## 1. Intento

Prima di affrontare MedGemma e i referti, si costruisce la **base vera dell'app Flutter** e si verifica che la catena tecnica funzioni su Windows, Linux e Android: controllo di compatibilità, download del modello, conversazioni con immagini e risposte in streaming.

Non è un prototipo da buttare: è lo scheletro su cui verrà costruito il progetto referti. Quando il pretest funziona, passare a un altro modello (MedGemma 2 E4B) deve richiedere solo un cambio di configurazione.

Lo usa **solo il team interno**, con conversazioni generiche e immagini qualsiasi: **nessun dato sanitario**.

## 2. Obiettivi, non-obiettivi, anti-obiettivi

**Obiettivi**
- App Flutter con una sola base di codice per Windows x64, Linux x64, Android.
- Modello Gemma 4 E4B scaricato al primo avvio, con controllo di integrità.
- Più conversazioni salvate, con testo e immagini allegate, risposte in streaming.
- Il modello è un parametro di configurazione: indirizzo, SHA-256, soglie e opzioni di esecuzione stanno fuori dal codice.

**Non-obiettivi (rimandati al progetto referti)**
- PDF e file di testo come allegati; trascrizione e correzione dei referti; estrazione dei valori e banner fuori range.
- Istruzioni di sistema anti-rassicurazione, avvertenza fissa, test con domande-trappola.
- Schermata di posizionamento e termini HAI-DEF.
- Cifratura (SQLCipher, AES-GCM, portachiavi), blocco screenshot, disattivazione backup, network security config.
  Senza dati da conservare, il database cifrato si introdurrà ripartendo da un database nuovo, senza migrazione.
- Riassunto dei messaggi vecchi quando il contesto si esaurisce (qui si troncano).
- Server interno: nel pretest si scarica direttamente da Hugging Face.
- iOS, macOS, web.

**Anti-obiettivi: il pretest fallisce se…**
- …il passaggio a MedGemma richiede di riscrivere codice oltre alla configurazione (e all'eventuale `modelType`).
- …si aggiunge un qualunque SDK di analytics, crash reporting o telemetria: resta vietato anche ora.
- …l'app gira sulla CPU senza che l'utente lo sappia.

## 3. Vincoli

- **Modello:** `litert-community/gemma-4-E4B-it-litert-lm`, file generico `gemma-4-E4B-it.litertlm` (~3,5 GB), licenza Apache 2.0, non ad accesso riservato.
  - **Non usare** `gemma-4-E4B-it-gpu.litertlm`: non contiene il lettore di immagini.
  - L'URL punta a un commit fisso (`/resolve/<commit>/gemma-4-E4B-it.litertlm`) perché lo SHA-256 resti valido.
- **Motore:** `flutter_edge_ai` ^2.9.3 + `flutter_edge_ai_litertlm` ^1.24.1 (documentazione: https://flutteredge.ai/docs/litertlm). `ModelType.gemma4`, `ModelFileType.litertlm` esplicito (il default è `.task`).
- **Piattaforme:** Windows x64, Linux x64, Android minSdk 30 (da confermare con i requisiti del pacchetto).
- **Convenzioni del repository (CLAUDE.md):** Riverpod con codegen, Freezed, GoRouter, Drift, `Env` da `--dart-define-from-file`, tutte le stringhe in ARB, nessuna stringa nel codice.
- **Riferimenti di prestazioni (scheda del modello, contesto 2.048):** Android S26 Ultra GPU 22 token/s, ~0,7 GB; Windows LunarLake GPU 25 token/s, ~7,1 GB (CPU ~9,4 GB); Linux RTX 4090 91 token/s.

## 4. Approcci considerati

- **A. Tutto con `flutter_edge_ai` (SCELTO).** Download (`installModel().fromNetwork()`), gestione modelli, scelta GPU/CPU e chat dalla libreria; noi aggiungiamo solo la verifica SHA-256.
  Pro: meno codice; è la strada del progetto referti (§7). Contro: la ripresa del download dipende da libreria e server (da Hugging Face un'interruzione riparte da zero).
- **B. Download nostro + inferenza con `flutter_edge_ai` (`fromFile`).** Controllo completo su ripresa, hash e indirizzi; ma servizio in primo piano Android e codice di download a nostro carico. Resta l'alternativa se col server interno A non basta: tocca solo il modulo di download.
- **C. Solo `litertlm_dart`, a basso livello.** Scartato: si riscrive gestione modelli, streaming e ripiego CPU.

Il committente ha scelto A.

## 5. Funzionamento

### 5.1 Configurazione
Un file JSON per ambiente passato con `--dart-define-from-file`, letto dalla classe `Env`. Contiene almeno:
- `MODEL_URL`, `MODEL_SHA256`, `MODEL_FILE_NAME`;
- `MIN_RAM_MB_ANDROID` (11000), `MIN_RAM_MB_DESKTOP` (15000), `MIN_FREE_DISK_MB` (8192: il modello più le cache che LiteRT-LM crea al primo caricamento, misurati ~5,6 GB per E4B su Linux). *(Scelta del progettista: il sistema riporta meno della RAM nominale, ~11,2 GB su un telefono da 12 GB e ~15,3 GB su un PC da 16 GB, quindi le soglie sono in MB con margine. Il controllo dello spazio vale solo se il modello non è ancora installato.)*
- `MAX_TOKENS` (8192), `MAX_IMAGES_PER_CHAT` (default 4: la libreria riserva una sola immagine per conversazione se non si imposta `maxNumImages`), `ACTIVATION_FLOAT32` (vedi §5.4).

### 5.2 Primo avvio
1. **Controllo di compatibilità:** RAM totale e spazio libero rispetto alle soglie. Se fallisce: schermata di incompatibilità con il motivo (quanta RAM/spazio c'è e quanto serve). Non si scarica nulla.
2. **Download** con barra di avanzamento. Su Android con servizio in primo piano e notifica (`foreground: true`), altrimenti il sistema lo interrompe dopo 9 minuti.
3. **Verifica SHA-256** del file installato (percorso da `FlutterEdgeAi.getModelPath`), calcolata in un isolate con avanzamento. Se non corrisponde: il modello viene disinstallato e si mostra l'errore con un pulsante "Riprova".
4. Agli avvii successivi, se il modello è installato e verificato, si va direttamente alle conversazioni. L'esito della verifica si memorizza per non ricalcolare l'hash a ogni avvio.

### 5.3 Conversazioni
- Elenco con creazione, apertura, titolo modificabile, eliminazione.
- Messaggi di testo con zero o più immagini (JPG/PNG da file; su Android anche dalla fotocamera). Le immagini vengono copiate nella cartella dati dell'app e cancellate con la conversazione.
- Risposte in streaming, con possibilità di interrompere la generazione.
- Messaggi e riferimenti alle immagini salvati con Drift (non cifrato).
- **Riapertura di una conversazione** *(scelta del progettista)*: la sessione del modello non sopravvive al riavvio; si apre una nuova sessione e le si ripassa la cronologia (testo e immagini) dal database.
- **Istruzioni di sistema** *(scelta del progettista)*: una sola frase generica, "Rispondi in italiano, in modo chiaro." Le regole del progetto referti arrivano dopo.
- **Contesto:** al modello vanno cronologia e immagini della conversazione. Quando ci si avvicina a `MAX_TOKENS`, la libreria elimina da sé dal contesto (non dal database) i messaggi più vecchi: nessun conteggio dei token nell'app.

### 5.4 Esecuzione del modello
- Backend preferito GPU, ripiego su CPU automatico della libreria. Dopo il caricamento si legge `model.activeBackend`: se è CPU, un banner avvisa che le risposte saranno più lente.
- `supportImage: true` al caricamento e all'apertura della chat.
- `activationDataType`: Gemma 4 su GPU a mezza precisione può copiare male le cifre oltre ~2.000 token. Con contesto oltre 2.048 token la libreria usa già `float32` sulla GPU (da `flutter_edge_ai_litertlm` 1.22.2). Nel pretest resta un'opzione per forzarlo (`FORCE_FLOAT32`).
- Una schermata (o sezione) **Diagnostica** mostra: backend attivo, tempo alla prima parola e token/s dell'ultima risposta, nome del modello. Serve a confrontare dispositivi e modelli.

### 5.5 Rete e privacy
- Nessun SDK di analytics, crash reporting o telemetria.
- L'unica connessione a runtime è il download del modello.

## 6. Criteri di riuscita
- L'app si avvia, scarica, verifica e carica Gemma 4 E4B su Windows x64, Linux x64 e un Android da 12 GB.
- Su tutte e tre: una conversazione con testo e una con immagine producono risposte sensate in italiano, in streaming.
- Il banner CPU compare quando la GPU non è disponibile.
- Cambiando solo il file di configurazione verso Gemma 4 E2B, l'app funziona senza modifiche al codice (prova della sostituibilità).
- Test: unità per verifica SHA-256, controllo di compatibilità e troncamento del contesto; widget test sulle schermate principali.

## 7. Altre scelte del progettista
- Interfaccia solo in italiano (un solo file ARB `app_it.arb`), come il progetto referti.
- La cartella non è ancora un repository git: va inizializzato all'avvio del lavoro.

## 8. Lasciato al costruttore
Struttura delle cartelle, design grafico, libreria per leggere RAM e spazio libero, schema delle tabelle Drift, selettore di immagini, conteggio dei token per il troncamento (anche stimato), formato della schermata Diagnostica.
