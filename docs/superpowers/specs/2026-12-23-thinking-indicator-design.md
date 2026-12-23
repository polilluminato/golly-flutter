# Scintilla di attesa nella chat: design e piano

Data: 2026-12-23

## Perché

Tra l'invio e la prima parola della risposta la chat mostra un "…" fermo. Il bambino deve distrarsi e non sentire il tempo che passa, con un'esperienza il più possibile simile a Claude Code.

## Deciso dall'utente

- Una scintilla animata a sinistra e un verbo buffo che cambia a destra.
- Niente immagine di Golly.
- Niente fumetto: la riga sta direttamente sullo sfondo della chat.
- La scintilla è fatta di simboli di testo che si alternano.

## Approcci considerati

1. **Disegnata dal codice** (`CustomPainter`): pixel nitidi, ma più codice.
2. **Gif tra gli asset**: sostituibile senza codice, ma colori e velocità fissi.
3. **Simboli di testo (scelto dall'utente).** Il più aderente a Claude Code e il più breve. Si rinuncia al pixel style, e l'aspetto dei simboli dipende dai font del dispositivo.

## Design (proposte da approvare)

- **Quando:** appare all'invio e lascia il posto alla bolla normale alla prima parola. Sparisce anche con stop o errore. Spazi e a capo iniziali non contano come prima parola, e una risposta di soli spazi non viene salvata: se il modello finisce così da solo, la chat mostra l'errore. Lo stop vale anche mentre la chat si sta aprendo.
- **Scintilla:** `·` `✢` `✶` `✻` `✶` `✢`, circa 430 ms per simbolo (rallentato due volte dopo le prove sul telefono), in uno spazio di larghezza fissa perché il verbo non balli. A ogni pulsazione, insieme al verbo, cambia colore: turchese, azzurro, giallo, arancio, come nella bozza. Il simbolo `✳` di Claude Code è escluso perché su alcuni dispositivi diventa un'emoji.
- **Verbi:** il primo è casuale, poi ne arriva uno diverso ogni 2,6 secondi. Rimuginando, Frullando idee, Acchiappando parole, Arzigogolando, Mescolando pensieri, Spremendo le meningi, Scarabocchiando, Almanaccando. Stanno nel file ARB.
- **Animazioni ridotte:** simbolo e verbo restano fermi.
- **Lettore di schermo:** legge solo "Golly sta pensando", non ogni verbo.

## Non obiettivi

Contatore dei secondi o dei token, ragionamento del modello, altre schermate, pacchetti nuovi.

## Piano

1. **Testi** in `lib/l10n/app_it.arb`: `thinkingVerbs` (un'unica stringa, verbi separati da `|`) e `thinkingLabel`. Poi `flutter gen-l10n`.
2. **Test** in `test/chat/thinking_indicator_test.dart`, scritti prima del widget: il simbolo cambia, il verbo cambia dopo 2,6 s, tutto fermo con le animazioni ridotte, etichetta per il lettore di schermo. In `test/chat/chat_screen_test.dart`: la riga c'è finché il testo è vuoto, senza `MessageBubble`, e sparisce alla prima parola.
3. **Widget** `lib/chat/widgets/thinking_indicator.dart`: un solo `AnimationController` da 2,6 s. La sua posizione sceglie simbolo e colore, a fine giro si passa a un altro verbo e si riparte. Stessa gestione di `disableAnimationsOf` di `GollyMascot`.
4. **Chat** in `_MessageList` (`lib/chat/chat_screen.dart`): `ThinkingIndicator` al posto della bolla con "…" quando `streamingText` è vuoto o di soli spazi.
5. **Verifica:** `flutter analyze`, tutti i test, poi una prova su un dispositivo Android vero per controllare che i simboli si vedano bene.
