# flutter_local_ai

Pretest dell'app referti offline: conversazioni con un modello Gemma 4 che gira sul dispositivo (Windows x64, Linux x64, Android arm64).

- Progetto: `docs/2026-12-16-referti-offline-design.md`
- Pretest: `docs/superpowers/specs/2026-12-18-pretest-gemma4-design.md`
- Verifica sui dispositivi: `docs/pretest-verifica.md`

## Configurazioni

Il modello si sceglie al momento della compilazione con un file di `config/`, passato con `--dart-define-from-file`. Senza questo file l'app non sa quale modello scaricare.

| File | Modello | Dimensione |
|---|---|---|
| `config/e4b.json` | Gemma 4 E4B (`gemma-4-E4B-it.litertlm`), quello di riferimento per il pretest | 3,5 GB |
| `config/e2b.json` | Gemma 4 E2B (`gemma-4-E2B-it.litertlm`), più leggero, per la prova di sostituibilità | 2,5 GB |

Ogni file contiene `MODEL_URL` (fissato a un commit di Hugging Face), `MODEL_SHA256` e `MODEL_FILE_NAME`. Si possono aggiungere queste chiavi facoltative; tra parentesi il valore predefinito:

| Chiave | Significato |
|---|---|
| `MIN_RAM_MB_ANDROID` (11000) | RAM minima su Android; i file in `config/` la portano a 5500 (telefoni da 6 GB) |
| `MIN_RAM_MB_DESKTOP` (15000) | RAM minima su Windows e Linux |
| `MIN_FREE_DISK_MB` (8192) | Spazio libero richiesto prima del download (modello + cache create da LiteRT-LM) |
| `MAX_TOKENS` (8192) | Dimensione del contesto |
| `MAX_IMAGES_PER_CHAT` (4) | Immagini massime per conversazione |
| `FORCE_FLOAT32` (false) | Forza i calcoli in `float32` sulla GPU |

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

Al primo avvio l'app controlla RAM e spazio libero, scarica il modello e ne verifica lo SHA-256. Il modello resta sul dispositivo: agli avvii successivi parte subito. Cambiando configurazione viene scaricato l'altro modello.

## Build di rilascio

```bash
flutter build linux   --dart-define-from-file=config/e4b.json
flutter build windows --dart-define-from-file=config/e4b.json
flutter build apk     --dart-define-from-file=config/e4b.json
```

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
