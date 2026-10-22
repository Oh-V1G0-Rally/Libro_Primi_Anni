# I miei primi 25 anni — progetto LaTeX A5

Scheletro modulare per un'autobiografia in formato A5, pensato per pdfLaTeX,
MiKTeX e Visual Studio Code con l'estensione LaTeX Workshop.

## Da dove cominciare

1. Apri `config/metadati.tex` e sostituisci autore, sottotitolo, luogo, anno ed email.
2. Compila `main.tex`, che deve rimanere il documento radice.
3. Sostituisci gradualmente i testi blu `[Da personalizzare: ...]` nei file sotto
   `capitoli/`. Sono segnaposto editoriali, non eventi reali.
4. Usa `note/cronologia.md` per controllare date e fonti e
   `note/scheda-capitolo.md` prima di scrivere ogni capitolo.

## Dove mettere cosa

```text
main.tex                  documento radice, intenzionalmente minimo
struttura-libro.tex       ordine di parti, capitoli e pagine di servizio
config/                   metadati, pacchetti, stile e comandi
frontmatter/              copertina, frontespizio, copyright, dedica, nota
capitoli/                 un file .tex per ciascun capitolo
backmatter/               ringraziamenti e nota biografica
assets/                   immagini pronte per la stampa
note/                     ricerca e progettazione, escluse dal PDF
build/                    file compilati, creati automaticamente
```

Per aggiungere un capitolo, crea per esempio `capitoli/11-nuovo-capitolo.tex`:

```tex
\chapter{Titolo del capitolo}

Testo del capitolo...
```

Poi aggiungi una sola riga nel punto corretto di `struttura-libro.tex`:

```tex
\input{capitoli/11-nuovo-capitolo}
```

## Compilazione con MiKTeX e VS Code

- Installa MiKTeX e, nelle sue impostazioni, abilita l'installazione automatica
  dei pacchetti mancanti (`Always install missing packages on-the-fly`).
- Aggiorna i pacchetti da MiKTeX Console.
- Installa in VS Code l'estensione consigliata **LaTeX Workshop**.
- Apri l'intera cartella del progetto, poi apri `main.tex` e salva. La ricetta
  inclusa esegue `latexmk -pdf` e scrive il risultato in `build/main.pdf`.
- In alternativa, dal terminale nella cartella del progetto:

```powershell
latexmk -pdf -interaction=nonstopmode -outdir=build main.tex
```

Se MiKTeX non fornisce `latexmk`, installa il pacchetto `latexmk` dalla MiKTeX
Console oppure esegui due volte:

```powershell
pdflatex -output-directory=build main.tex
pdflatex -output-directory=build main.tex
```

## Scelte tipografiche

- Formato pagina A5 (148 × 210 mm), fronte-retro, capitoli su pagina destra.
- Margine interno maggiore per la rilegatura.
- Numeri romani nelle pagine preliminari e arabi nel corpo del libro.
- Testatine differenziate su pagine pari/dispari, controllo di vedove e orfane,
  microtipografia e metadati PDF.
- Copertina dimostrativa a piena pagina. Per una pubblicazione reale, la
  copertina completa deve includere quarta, dorso e abbondanza secondo le misure
  fornite dallo stampatore dopo aver fissato carta e numero definitivo di pagine.

## Percorso verso un prodotto vendibile

La buona impaginazione non sostituisce il lavoro editoriale. Prima di pubblicare:

1. completa la cronologia e una prima stesura senza rifinire ogni frase;
2. fai una revisione strutturale (ordine, ritmo, scene, ripetizioni);
3. fai verificare privacy, diritti e passaggi potenzialmente lesivi;
4. affida il testo a editing e correzione di bozze professionali;
5. esporta il PDF con font incorporati e immagini a risoluzione adeguata;
6. prepara la copertina sulle specifiche esatte dello stampatore;
7. controlla una copia fisica di prova prima della distribuzione.

La bozza inclusa serve a testare gabbia, gerarchie e flusso del volume. Le pagine
bianche prima di parti e capitoli sono intenzionali in un libro `openright`.

L'illustrazione inclusa misura 1054 × 1492 px ed è adatta alla bozza. Per la
tiratura definitiva richiedi allo stampatore la risoluzione minima e sostituiscila
con il master finale (normalmente si mira a 300 ppi alla dimensione di stampa).

Per controllare che tutti gli `\input` e la copertina esistano, puoi eseguire:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/verifica-progetto.ps1
```
