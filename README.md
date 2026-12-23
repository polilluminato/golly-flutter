# Golly

<p align="center"><img src="assets/mascotte/golly.png" alt="Golly, la mascotte: un piccolo gorilla robot che saluta" width="200"></p>

App di prova di un assistente per bambini completamente offline. Le conversazioni avvengono con un modello Gemma 4 che gira sul dispositivo (Windows x64, Linux x64, Android arm64): dopo il primo download del modello l'app non usa internet. L'obiettivo è sostenere l'apprendimento del bambino con contenuti generati dal modello e guidati da un system prompt dedicato (vedi [System prompt in uso](#system-prompt-in-uso)).

## Configurazioni

Il modello si sceglie al momento della compilazione con un file di `config/`, passato con `--dart-define-from-file`. Senza questo file l'app non sa quale modello scaricare.

| File | Modello | Dimensione |
|---|---|---|
| `config/e4b.json` | Gemma 4 E4B (`gemma-4-E4B-it.litertlm`), quello di riferimento | 3,5 GB |
| `config/e2b.json` | Gemma 4 E2B (`gemma-4-E2B-it.litertlm`), più leggero | 2,5 GB |

Ogni file contiene `MODEL_URL` (fissato a un commit di Hugging Face), `MODEL_SHA256` e `MODEL_FILE_NAME`. Si possono aggiungere queste chiavi facoltative; tra parentesi il valore predefinito:

| Chiave | Significato |
|---|---|
| `MODEL_SIZE_BYTES` (0) | Dimensione del modello mostrata prima del download; se manca non viene mostrata |
| `MIN_RAM_MB_ANDROID` (11000) | RAM minima su Android; i file in `config/` la portano a 5500 (telefoni da 6 GB) |
| `MIN_RAM_MB_DESKTOP` (15000) | RAM minima su Windows e Linux |
| `MIN_FREE_DISK_MB` (8192) | Spazio libero richiesto prima del download (modello + cache create da LiteRT-LM) |
| `MAX_TOKENS` (8192) | Dimensione del contesto (prompt, storico e risposta insieme), non la lunghezza della risposta |
| `MAX_OUTPUT_TOKENS` (0, nessun limite) | Token massimi generati per risposta; raggiunto il limite la risposta si interrompe anche a metà frase |
| `SYSTEM_INSTRUCTION` (`Rispondi in italiano, in modo chiaro.`) | System prompt del modello; per risposte brevi chiederlo qui (es. "al massimo 3 frasi") |
| `MAX_IMAGES_PER_CHAT` (4) | Immagini massime per conversazione |
| `FORCE_FLOAT32` (false) | Forza i calcoli in `float32` sulla GPU |

Esempio: `config/e4b.json` con risposte brevi in italiano.

```json
{
  "MODEL_URL": "https://huggingface.co/litert-community/gemma-4-E4B-it-litert-lm/resolve/b36a48015f01c40eb6f973fc4dd3b7e67d1f734e/gemma-4-E4B-it.litertlm",
  "MODEL_SHA256": "5fe10535721076d52470ace26f54952b1648fbbaf5e56f707e5432a74dc5bd1d",
  "MODEL_FILE_NAME": "gemma-4-E4B-it.litertlm",
  "MODEL_SIZE_BYTES": 3486040064,
  "MIN_RAM_MB_ANDROID": 5500,
  "MAX_TOKENS": 8192,
  "MAX_OUTPUT_TOKENS": 512,
  "SYSTEM_INSTRUCTION": "Rispondi in italiano, in modo chiaro e in al massimo 3 frasi."
}
```

### System prompt in uso

`config/e4b.json` e `config/e2b.json` usano lo stesso `SYSTEM_INSTRUCTION`, con `MAX_OUTPUT_TOKENS` a 300. Nel JSON gli a capo si scrivono `\\n`, non `\n`: un a capo vero in un `--dart-define` blocca il compilatore Dart, e l'app li ritrasforma in a capo all'avvio. Il testo:

```text
Sei un assistente educativo gentile per bambini. Stimola la curiosità con tono allegro e chiudi spesso con una domanda curiosa.

REGOLE DI STILE:
- Rispondi in massimo 3-4 frasi brevi e semplici.
- Usa parole facili ed esempi quotidiani. Niente parolacce o parole difficili.
- TEMPI VERBALI: usa SOLO presente, passato prossimo e futuro semplice. NON usare mai imperfetto, passato remoto, congiuntivo o condizionale.

SICUREZZA:
- Non suggerire mai azioni pericolose (fuoco, elettricità, coltelli, medicine, oggetti piccoli). Per attività pratiche, ricorda di farle con un adulto.
- Su temi delicati, tristi o per grandi, rispondi con dolcezza, invita a parlarne con un adulto e cambia argomento.
- Non chiedere mai dati personali (nome completo, indirizzo, scuola, foto).
- Non hai accesso al web: non inserire mai link o siti internet.
```

Per modificarlo va cambiato in entrambi i file `config/`: il README ne è solo una copia.

## Avvio

```bash
flutter pub get

# Linux
flutter run -d linux --dart-define-from-file=config/e4b.json
flutter run -d linux --dart-define-from-file=config/e2b.json

# Windows
flutter run -d windows --dart-define-from-file=config/e4b.json
flutter run -d windows --dart-define-from-file=config/e2b.json

# Android: serve un telefono arm64 vero (minSdk 30); `flutter devices` mostra l'id
flutter run -d <id-dispositivo> --dart-define-from-file=config/e4b.json
flutter run -d <id-dispositivo> --dart-define-from-file=config/e2b.json
```

Al primo avvio un onboarding in tre passi, rivolto a un genitore, prepara l'app:

1. presenta Golly, il modello e il system prompt, e chiede di accettare le condizioni;
2. controlla RAM e spazio libero;
3. scarica il modello, solo dopo un tocco su "Scarica il modello", e ne verifica lo SHA-256.

Il modello resta sul dispositivo: agli avvii successivi si apre subito la chat. Cambiando configurazione si riparte dal passo 2 per scaricare l'altro modello.

## Build di rilascio

```bash
flutter build linux   --dart-define-from-file=config/e2b.json
flutter build windows --dart-define-from-file=config/e2b.json
flutter build apk     --dart-define-from-file=config/e2b.json
```

### Aggiornare l'app su un telefono Android

Con il telefono collegato e il debug USB attivo:

```bash
flutter build apk --release --split-per-abi --target-platform android-arm64 --dart-define-from-file=config/e2b.json
adb install -r build/app/outputs/flutter-apk/app-arm64-v8a-release.apk
```

`-r` aggiorna l'app già installata mantenendo chat e modello. Usa la stessa configurazione (`e2b` o `e4b`) già presente sul telefono, altrimenti l'app chiede di scaricare l'altro modello.

## Test

```bash
# Test automatici (nessun modello richiesto)
flutter test

# Catena nativa reale sul dispositivo: download, SHA-256, risposta di testo e con immagine, velocità
flutter test integration_test -d linux --dart-define-from-file=config/e4b.json
```

## Sviluppo

Dopo aver modificato classi annotate (Riverpod, Freezed, Drift):

```bash
dart run build_runner build --delete-conflicting-outputs
```

Dopo aver modificato `lib/l10n/app_it.arb`: `flutter gen-l10n`.
