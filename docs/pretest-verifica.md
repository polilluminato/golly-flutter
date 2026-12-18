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
- Il modello resta nella cartella dati dell'app (`~/.local/share/com.flutterlocalai.flutter_local_ai/` su Linux, `%LOCALAPPDATA%` su Windows).
- Con contesto 8.192 la libreria usa `float32` sulla GPU: sulle GPU integrate può mancare memoria e l'app passa alla CPU (banner).

## Risultati

| Dispositivo | RAM | Backend | Tempo alla prima parola | token/s | Testo ok | Immagine ok | Banner CPU | Note |
|---|---|---|---|---|---|---|---|---|
| Linux, Intel i5 Kaby Lake-R + UHD 620 (18/12/2026, integration test) | 16 GB | CPU (GPU fallita: memoria insufficiente per float32) | 11,1 s testo · 21,8 s con immagine | 5,9 | Sì (risposta corretta in italiano) | Sì (descrive il logo) | Non visto: solo test senza interfaccia | Download + SHA-256 ok, test completo in 3 min 45 s |
| | | | | | | | | |
