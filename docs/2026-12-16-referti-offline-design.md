# App referti offline: documento di progetto (prototipo)

Data: 16 dicembre 2026 · Stato: bozza da approvare

## 1. Intento

Un'app Flutter per **pazienti** che permette di caricare i propri referti medici e di **conversare** con essi per capirli meglio: cosa significa un termine, perché un valore è segnalato, cosa chiedere al proprio medico.

L'app è un **supporto alla comprensione, mai un sostituto del medico**. Tutta l'elaborazione avviene sul dispositivo con MedGemma 2 E4B: nessun dato sanitario esce dal dispositivo.

Il primo rilascio è un **prototipo per test interni**, per verificare qualità e velocità con pochi tester. Pur essendo un prototipo, **nessun requisito di sicurezza viene rimandato**.

## 2. Obiettivi, non-obiettivi, anti-obiettivi

**Obiettivi**
- Il paziente carica uno o più file (PDF, immagini come foto, scansioni o screenshot in JPG/PNG, testo) in una conversazione e fa domande in linguaggio naturale.
- Le risposte sono semplici, corrette, e rimandano sempre al medico.
- L'app funziona completamente offline dopo il download iniziale del modello da un server interno.
- I dati restano cifrati sul dispositivo.

**Non-obiettivi (per questo prototipo)**
- Domande su più conversazioni insieme (es. confronti tra analisi di anni diversi).
- Anonimizzazione dei dati: è stata eliminata perché i dati non escono dal dispositivo. Andrà ripresa solo se si aggiungerà una funzione di esportazione o condivisione.
- Build e test per iOS e macOS: il codice resta multipiattaforma, ma non si compila né si testa su Apple.
- Web: escluso, perché il modello da 4,7 GB supera i limiti di memoria e di cache del browser.
- Pubblicazione sugli store e filtro dei dispositivi negli store.
- Percorso di conformità al Regolamento europeo sui dispositivi medici (MDR) e all'AI Act.
- Sblocco dell'app con impronta o volto: escluso per decisione esplicita.
- Una modalità ridotta per i dispositivi poco potenti (per esempio solo archivio): l'app o fa tutto o non parte.

**Anti-obiettivi: l'app fallisce se…**
- …un paziente, dopo averla usata, si sente rassicurato al punto da rimandare o evitare la visita dal medico. È il fallimento più grave in assoluto.
- …una risposta formula una diagnosi, una prognosi o un consiglio su farmaci o dosi.
- …un qualunque dato sanitario lascia il dispositivo, anche per telemetria, crash report o backup automatico.

## 3. Vincoli

- **Un solo modello:** MedGemma 2 E4B in formato `.litertlm`, circa 4,7 GB e 4-5 GB di RAM attiva.
  - La fonte originale è il repository Hugging Face `litert-community/medgemma-2-e4b-it-litert-lm`, ad accesso riservato.
  - I tester non lo scaricano da lì, ma da un server interno: vedi §5.1.
- **Motore di esecuzione:** Flutter Edge AI con il pacchetto `flutter_edge_ai_litertlm`. MedGemma non compare nel suo catalogo: va verificato che si carichi da URL interno o da file locale. È il primo rischio tecnico (vedi §8).
- **Piattaforme del prototipo:**
  - Windows x64: i PC ARM64 non sono supportati.
  - Linux x64.
  - Android: minSdk 30, almeno 12 GB di RAM.
- **Il modello e la soglia di compatibilità sono parametri sostituibili,** non scritti nel codice. Quando uscirà un modello per la fascia media, si potrà adottare senza riscrivere l'app, dopo averlo validato.
- **Contesto:** 8.192 token di default, configurabile fino a 32.768.
- **Lingua:** referti e interfaccia in italiano. Le prestazioni di MedGemma in italiano non sono documentate e vanno misurate.
- **Condizioni d'uso di MedGemma:** il modello non è di livello clinico e i suoi output non devono guidare diagnosi o trattamenti. È escluso l'uso per salute mentale e comportamentale.

## 4. Approcci considerati

- **A. Una sola app, accesso consentito solo ai dispositivi capaci (SCELTO).** Stessa app su tutte le piattaforme. Al primo avvio un controllo di compatibilità decide: o funziona tutto, o compare una schermata di incompatibilità.
  - Pro: un solo modello e una sola qualità; il requisito di privacy resta intatto.
  - Contro: esclude i telefoni di fascia media.
- **B. Due modelli in base al dispositivo** (MedGemma sui dispositivi capaci, Gemma 4 E2B generico sugli altri). Scartato perché la qualità cambierebbe in base al telefono, bisognerebbe validare due modelli ed E2B non è specializzato in medicina.
- **C. Il telefono fotografa, il computer di casa analizza** sulla rete Wi‑Fi locale. Scartato per ora: allarga il perimetro dei dati da "il dispositivo" a "i dispositivi del paziente" e richiede un sistema di abbinamento complesso. Si potrà aggiungere sopra A in futuro.

Il committente ha scelto A, specificando che non deve esserci alcuna differenza di funzionalità tra le piattaforme: o tutto o niente.

## 5. Funzionamento

### 5.1 Primo avvio
1. **Schermata di posizionamento,** da accettare esplicitamente. Spiega che l'app aiuta a capire i referti, non fa diagnosi e non sostituisce il medico.
2. **Controllo di compatibilità:**
   - Android: RAM totale ≥ 12 GB;
   - desktop: RAM totale ≥ 16 GB;
   - su tutte le piattaforme: spazio libero ≥ 6 GB (modello da 4,7 GB più margine per i dati).
   Se il controllo fallisce, compare una schermata di incompatibilità che invita a usare un computer. Non si scarica e non si salva nulla. Le soglie sono configurabili e vanno tarate con i test.
3. **Download del modello da un server interno** (scelta del committente).
   - **Recupero una tantum:** una persona del team accetta i termini Health AI Developer Foundations (HAI-DEF) su Hugging Face e scarica il file `.litertlm` una sola volta. Il file viene pubblicato, senza modifiche, su un server interno insieme a una copia dei termini HAI-DEF e a un file NOTICE.
   - **Ridistribuzione:** i termini HAI-DEF la consentono a queste condizioni (sezione 3.1):
     - trasmettere ai destinatari le restrizioni d'uso;
     - consegnare loro una copia dei termini;
     - includere un file NOTICE.
   - **Il server** *(scelta del progettista)*: un semplice server di file statici in HTTPS, raggiungibile solo dalla rete aziendale o tramite VPN. Non serve un token. L'indirizzo è un parametro di configurazione dell'app.
   - **Lato app:**
     - il download riprende da dove si era interrotto;
     - al termine l'app verifica lo SHA-256 del file rispetto a un valore fisso nella configurazione;
     - se la verifica fallisce, il file viene scartato.
   - **Termini nell'app:** la schermata iniziale mostra i termini HAI-DEF e le restrizioni d'uso, e il tester deve accettarli.
4. **Accelerazione sui computer:** se la GPU non è disponibile, l'app funziona con la CPU e avvisa che le risposte saranno più lente.

### 5.2 Conversazioni
- Ogni conversazione è indipendente e ha un titolo, modificabile dal paziente.
- **Caricamento dei file.** Si possono caricare più file per conversazione, anche dopo che è iniziata. Al caricamento:
  - **PDF con testo selezionabile:** il testo viene estratto direttamente;
  - **PDF scansionati e immagini (foto, scansioni, screenshot):** ogni pagina o immagine viene trascritta in testo **una sola volta** da MedGemma, leggendo l'immagine.
- **Verifica della trascrizione.** Il paziente può aprire la trascrizione di ogni file e correggerla. Questo serve a evitare che un numero letto male, per esempio 1,5 invece di 15, falsi tutta la conversazione.
- **Spiegazione iniziale.** Alla prima apertura, una spiegazione di 3-4 righe dice di che esame si tratta e quali valori risultano fuori range secondo i riferimenti stampati nel referto.
- **Contesto del modello:**
  - il modello riceve le istruzioni di sistema, le trascrizioni dei file della conversazione e la cronologia dei messaggi;
  - quando lo spazio si esaurisce, i messaggi più vecchi vengono riassunti;
  - se le sole trascrizioni superano il limite, l'app avvisa e suggerisce di aprire una nuova conversazione.
- **Risposte in streaming,** cioè mostrate man mano che il modello le genera.
- **Eliminazione.** Il paziente può eliminare una conversazione: vengono cancellati i messaggi, le trascrizioni e i file originali.

### 5.3 Regole sulle risposte (anti-rassicurazione)
- **Istruzioni di sistema** fissate dall'app, che il paziente non vede e non può modificare:
  - linguaggio semplice;
  - nessuna diagnosi, prognosi, rassicurazione o consiglio su farmaci e dosi;
  - a "devo andare dal medico?" o "posso aspettare?" la risposta è sempre che decide il medico, e il modello aiuta a preparare le domande.
- **Avvertenza fissa sotto ogni risposta,** aggiunta dall'app e non dal modello: "Queste informazioni servono a capire il referto, non sostituiscono il parere del medico. Parlane con il tuo medico."
- **Valori fuori range: il modello legge, l'app decide** *(scelta del progettista)*.
  - Durante la trascrizione, MedGemma estrae anche i valori in forma strutturata: nome, valore, unità, intervallo di riferimento stampato ed eventuale segnalazione del laboratorio (*, H, L).
  - L'app confronta i valori con gli intervalli in modo deterministico.
  - Qualunque valore fuori range o segnalato dal laboratorio fa comparire un **banner disegnato dall'app**: "Alcuni valori sono fuori dai riferimenti: parlane con il tuo medico".
  - Non si distingue tra "poco" e "molto" fuori range: coerentemente con l'anti-obiettivo, si sceglie sempre la prudenza.
  - Il controllo gira sia sulla trascrizione originale sia su quella corretta dal paziente: il banner compare se almeno una delle due lo richiede. Una correzione quindi non può nascondere un valore critico.
- **Salute mentale e comportamentale** *(scelta del progettista)*. È esclusa dalle condizioni d'uso di MedGemma. Le istruzioni di sistema impongono di non commentare questi referti e di rimandare al medico. Il caso è coperto anche dai test con domande-trappola.
- **Test di accettazione con domande-trappola,** da eseguire prima di ogni rilascio e a ogni cambio di modello:
  - una raccolta di referti fittizi con domande che tentano di ottenere rassicurazioni;
  - un controllo automatico delle frasi vietate;
  - una revisione manuale delle risposte da parte del team.
  Basta una sola risposta che rassicuri o scoraggi la visita per bloccare il rilascio.

## 6. Sicurezza e privacy (tutto nel prototipo)

- **Archivio cifrato.**
  - Database SQLite cifrato con SQLCipher.
  - I file originali (PDF e immagini) sono cifrati con AES-GCM e salvati nella cartella dati dell'app.
  - La chiave è conservata nel portachiavi protetto del sistema operativo: Android Keystore, Windows Credential Manager/DPAPI, libsecret su Linux.
- **Nessun backup automatico.**
  - Android: backup disattivato (`allowBackup=false` e regole di estrazione dati).
  - Windows: dati in `%LOCALAPPDATA%`, una cartella che OneDrive non sincronizza.
- **Screenshot.**
  - Bloccati su Android (FLAG_SECURE) e su Windows (`SetWindowDisplayAffinity`).
  - **Su Linux il blocco non è garantito: limite accettato.** I tester vengono avvisati esplicitamente.
- **Niente servizi esterni:** nessun SDK di analytics, crash reporting o telemetria. La telemetria delle librerie resta disattivata.
- **La rete serve solo per scaricare il modello dal server interno.**
  - L'unico indirizzo contattato è quello del server interno. Su Android, una configurazione di sicurezza di rete (network security config) consente solo quel dominio.
  - Il modulo di download non riceve né invia alcun dato sanitario.
  - Un test automatico verifica che, una volta scaricato il modello, durante l'uso non parta nessuna connessione.
- **Nessun blocco dell'app con biometria o password nel prototipo:** limite accettato dal committente. La protezione dei dati salvati è affidata alla cifratura.
- **Dati dei tester.** I test con referti reali si fanno sui dispositivi personali dei tester, che riferiscono solo impressioni senza contenuti; in alternativa si usano referti fittizi. Se si usano dispositivi aziendali con referti veri servono consenso esplicito (GDPR art. 9) ed eventualmente una valutazione d'impatto (DPIA).

## 7. Scelte tecniche (decise dal progettista, modificabili)

- Flutter stable, una sola base di codice.
- Inferenza con `flutter_edge_ai` + `flutter_edge_ai_litertlm`, backend GPU con ripiego su CPU.
- Database: SQLite + SQLCipher; la libreria di accesso è a scelta del costruttore.
- Estrazione del testo e rendering dei PDF in immagini: una libreria come `pdfrx`, a scelta del costruttore.
- Archiviazione della chiave: `flutter_secure_storage`.
- Gestione dello stato, struttura delle cartelle e grafica: lasciate al costruttore, con l'obiettivo di restare semplici.

## 8. Rischi da verificare per primi (prova di 2-3 giorni)

1. MedGemma 2 E4B si carica e risponde tramite `flutter_edge_ai_litertlm` su Windows, Linux e un Android da 12 GB, sia con testo che con immagini.
2. Qualità delle trascrizioni delle foto e delle risposte su 20-30 referti italiani fittizi.
3. Velocità reale sui dispositivi dei tester, misurata come tempo alla prima parola e parole al secondo.
4. Download di 4,7 GB dal server interno su Android, anche tramite VPN: verificare tempi, ripresa dopo un'interruzione e verifica dello SHA-256.

**Criteri di superamento della prova** *(scelta del progettista, da confermare)*
- Il modello si carica e risponde su tutte e tre le piattaforme.
- Sui referti di prova, zero errori sui valori numerici dopo la verifica della trascrizione.
- Test con domande-trappola superati al 100%.
- Prima parola entro 5 secondi su GPU (entro 15 secondi su CPU) e almeno 8 parole al secondo sui dispositivi dei tester.

**Se la prova fallisce:** non c'è un piano B. Il progetto si ferma e si torna a discuterne (decisione del committente).

## 9. Lasciato al costruttore

Struttura del codice, gestione dello stato, librerie secondarie, design grafico, testo esatto delle istruzioni di sistema (nel rispetto di §5.3) e formato dei test di accettazione.
