# Verifica del pretest sui dispositivi

Criteri: §6 di `docs/superpowers/specs/2026-12-18-pretest-gemma4-design.md`.

## Avvio

```bash
# App (E4B)
flutter run -d linux   --dart-define-from-file=config/e4b.json
flutter run -d windows --dart-define-from-file=config/e4b.json
flutter run -d <id-android> --dart-define-from-file=config/e4b.json   # solo arm64, niente emulatore

# Prova di sostituibilità: stesso codice, altro modello
flutter run -d <device> --dart-define-from-file=config/e2b.json

# Catena nativa senza interfaccia (download, SHA-256, testo, immagine, metriche)
flutter test integration_test -d <device> --dart-define-from-file=config/e4b.json
```

Note:
- Android: la libreria nativa esiste solo per arm64, quindi serve un telefono vero (almeno 12 GB, Android 11+).
- Android: il download in primo piano ha un limite interno di 9 minuti. Per 3,5 GB servono circa 52 Mbit/s; su reti più lente il download fallisce e, da Hugging Face, riparte da zero.
- Il banner CPU si vede su una macchina senza GPU utilizzabile; il backend attivo è in Diagnostica.
- Il modello resta in `%LOCALAPPDATA%\flutter_gemma\` (Windows), `~/.local/share/com.flutterlocalai.flutter_local_ai/flutter_gemma/` (Linux).

## Risultati

| Dispositivo | RAM | Backend | Tempo alla prima parola | token/s | Testo ok | Immagine ok | Banner CPU | Note |
|---|---|---|---|---|---|---|---|---|
| | | | | | | | | |
