# Prompt della copertina

Generata con lo strumento integrato di generazione immagini (modalità built-in).

```text
Use case: illustration-story
Asset type: full-bleed front cover artwork for an A5 professional Italian autobiographical book
Primary request: a refined, symbolic image about the journey through the first twenty-five years of life, from childhood to adulthood
Scene/backdrop: a quiet path beginning in soft-focus childhood countryside at dawn and leading toward a luminous distant horizon; subtle visual transitions suggest childhood, adolescence, and early adulthood without literal labels
Subject: one small human silhouette seen from behind walking forward on the path, timeless and non-identifiable
Style/medium: premium editorial book-cover illustration, painterly realism with subtle paper grain, elegant and understated, suitable for a serious memoir
Composition/framing: vertical portrait composition; generous calm negative space in the upper third and lower area for LaTeX typography; central visual flow; no border
Lighting/mood: warm dawn light, reflective, hopeful, intimate, mature
Color palette: deep midnight blue and muted teal shadows transitioning to warm amber and ivory light
Constraints: artwork only; no words, no letters, no numbers, no typography, no logos, no watermark; visually clean enough for overlaid white title text; professional trade-publishing quality
Avoid: childish cartoon style, photo collage, obvious clocks, birthday candles, facial details, melodrama, clutter
```

Il titolo e l'autore sono sovrapposti da LaTeX nel file
`frontmatter/copertina.tex`, così restano nitidi e modificabili.

## Variante finale su fondo bianco

Il file finale `copertina-percorso-ridotta-v2.png` è stato ottenuto con lo strumento
integrato di generazione immagini (modalità built-in), preservando la scena
originale e modificando soltanto scala e posizione del sole:

```text
Use case: precise-object-edit
Asset type: front-cover illustration for an A5 autobiographical book; illustration only, no typography
Primary request: reduce the entire orange spiral sun together with all of its surrounding flame-shaped rays, and move that complete sun group slightly upward, creating a cleaner band of white negative space above the mountain/author area. After the first render, apply one additional targeted reduction of about 6% and move the group upward by about 2.5% of the canvas height.
Constraints: preserve the portrait canvas, white background, mountain, standing figure, rope, climbing figures, palette, lighting and handcrafted texture; keep the sun centered; no text, watermark, border or additional elements.
```
