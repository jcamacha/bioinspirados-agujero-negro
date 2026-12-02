# Can a black hole find structure?

Slides for the final presentation of **Algoritmos Bioinspirados** (ESCOM-IPN, group 5BM1).

We applied Hatamlou's black hole algorithm to two real catalogues — exoplanets and stars — and
compared it against a genetic algorithm, particle swarm optimisation and k-means.

**Live:** https://jcamacha.github.io/bioinspirados-agujero-negro/

## One file, two languages

`index.html` carries all 30 slides in Spanish and English. Spanish is the base text of the HTML;
every translatable element keeps its English version in `data-en`, and the button in the bottom bar
flips between the two. The choice is remembered in `localStorage`.

- Opens in English by default. For Spanish: `?lang=es`.
- Direct link to one slide: `#d12`.

## Controls

| Key | Action |
|---|---|
| → / Space / PageDown | next slide |
| ← / PageUp | previous slide |
| Home / End | first / last |
| F | fullscreen |
| L | switch language |
| wheel / swipe | also advances |

The deck opens with the algorithm as a general optimiser, crosses to clustering on slide 6, and only
then shows the data. Slides 5 and 11 run the algorithm live (Run / One step / Reset). Slide 12 has the
horizon slider, slide 14 switches between raw, logarithm and standardised, slides 15 and 18 replay
the clustering on each catalogue, and slide 22 compares the curves of the four methods.

## It does not start without internet

Three.js and the typefaces come from a CDN. On a connected machine there is no problem, but in a room
with no network the engine never starts and you only see the text over a black background. To present
without dependencies, inline `three.module.js` and the fonts into the file.
