# KJSIT Touying themes

Six presentation themes for K J Somaiya Institute of Technology, built on
[Touying 0.8.0](https://typst.app/universe/package/touying/) (needs Typst 0.15+).
All six share one brand module, so colours, type and components stay consistent.
The source of every slide in the demo decks is the same; only the theme import changes.

| Theme | Look | Good for | Modelled on |
|---|---|---|---|
| `edge` | White canvas framed by "The Edge" red bars, red panel on the cover | Project reviews, formal talks | Somaiya Brand Centre |
| `crimson` | Progress bar, red titles, three-colour footer band | Lectures, long decks | Touying University |
| `navigator` | Dark section-navigation strip, red title band, outline at every section | Long talks, seminars | Touying Stargazer |
| `gradient` | Power Red to Vitality Red sweeps on cover, outline and section slides | Events, showcases | buaa-unofficial-gradient |
| `charcoal` | Dark Gray canvas, white text, sparing red | Auditoriums, washed-out projectors | touying-au-community |
| `lecture` | Thin red rule, course code in the header, lots of white | Course slides, printed handouts | (minimal) |

Previews: `previews/sheet-<theme>.png` (all slides on one sheet) and `previews/<theme>.pdf`.

## Quick start

Copy the `kjsit/` folder next to your `.typ` file, then:

```typst
#import "kjsit/lib.typ": *
#import kjsit.edge: *        // or crimson, navigator, gradient, charcoal, lecture

#show: edge-theme.with(      // crimson-theme, navigator-theme, ...
  config-info(
    title: [Plant Disease Detection from Leaf Images],
    subtitle: [Final year project review],
    author: ("Student One", "Student Two"),   // strings, not [content]
    department: [Department of Computer Engineering],
    date: datetime.today(),
    logo: image("assets/kjsit-print.svg"),     // see "Logos" below
    trust-logo: image("assets/Trust.svg"),
    seal: image("assets/favicon.svg"),
  ),
)

#title-slide(extra: [Guide: Prof. A. B. Name])

= Introduction        // section: gets a section slide
== Why this matters   // slide title
- Point one
#pause
- Point two

#focus-slide[Questions?]
#ending-slide[Contact: name\@somaiya.edu]
```

Compile with `typst compile deck.typ` or `typst watch deck.typ`.

Every theme provides `title-slide`, `slide`, `new-section-slide` (automatic on `=`),
`focus-slide` and `ending-slide`. Extras: `crimson` has `matrix-slide`;
`navigator` has `outline-slide` and `tblock(title: [..])[..]`; `gradient` has
`outline-slide`.

### Theme-specific info keys

- `lecture`: `course: [CSC 601 · Compiler Design]`, `unit-label: [Module]`
  (default `[Unit]`), `author-label: [Presented by]` (default `[Faculty]`).
- All themes read `department`, `institution` (defaults to the institute name)
  and `short-title` (for footers).

### Handy options

```typst
#show: crimson-theme.with(progress-bar: false, config-info(..))
#show: navigator-theme.with(alpha: 30%, config-info(..))
#show: edge-theme.with(aspect-ratio: "4-3", config-info(..))
#show: lecture-theme.with(config-common(handout: true), config-info(..))  // print notes
```

## Logos

The official artwork is in `assets/`. The themes only place it; they never
recolour or redraw it. Pass it through `config-info`. Every slot is optional:

| Key | File | Where it appears |
|---|---|---|
| `logo` | `kjsit-print.svg` (Somaiya Vidyavihar + KJSIT lockup) | Cover slides top-left; footers or headers of content slides |
| `trust-logo` | `Trust.svg` (Somaiya Trust) | Cover slides top-right |
| `seal` | `favicon.svg` (seal only) | `lecture` header, where the full logo would be too small to read |
| `seal-light` | `favicon-white.svg` (white seal) | `charcoal` footer: the full logo is unreadable at footer size |
| `logo-light` | `kjsit-print-white.svg` (the brand's all-white "reverse identity") | Dark backgrounds (`charcoal`, `navigator`'s top strip) |

`kjsit-print-white.svg` and `favicon-white.svg` are copies of the originals with
every fill set to white. That matches the reverse identity the
[Brand Centre](https://brand.somaiya.edu.in/en/design-centre) shows on black and
on Power Red. Without `logo-light`, dark backgrounds show `logo` on a white
patch. Without `logo`, the themes print a plain text label, "K J Somaiya /
Institute of Technology", instead.

The themes follow the brand placement rules: identity top-left or bottom-left,
always on white or solid colour, never on the gradient.

## Brand components (all themes)

From `kjsit/brand.typ`, available after `#import "kjsit/lib.typ": *`:

- Colours: `power-red`, `vitality-red`, `cool-gray`, `dark-gray`, plus tints
  `red-tint`, `gray-tint`.
- `chart-colors`: the secondary palette in order. The brand allows it **only**
  for graphs and infographics.
- `callout(title: [Note])[..]`: a boxed note that adapts to dark themes.
- `edge-bar(length: 40%, thickness: 6pt, tip: 20%)`, `edge-pill()`, `edge-tick()`:
  The Edge pieces, for your own layouts.
- Fonts: `heading-font` (Marcellus), `body-font` (Fira Sans). Both are free on
  Google Fonts; install them or Typst falls back to Libertinus Serif / Segoe UI.

## Layout

```
kjsit/
  lib.typ            entry point (re-exports Touying + brand + themes)
  brand.typ          palette, fonts, Edge pieces, shared styling
  themes/            one file per theme
demo-<theme>.typ     demo deck per theme
demo-content.typ     the shared demo slides
previews/            rendered demos
```
