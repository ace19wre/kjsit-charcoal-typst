# KJSIT Touying theme: Charcoal

A presentation theme for K J Somaiya Institute of Technology, built on
[Touying 0.8.0](https://typst.app/universe/package/touying/) (needs Typst 0.15+).
Colours, type and the Edge graphic device follow the
[Somaiya Brand Centre](https://brand.somaiya.edu.in/en/design-centre).

Charcoal comes in two variants that share every layout:

- **Dark** (default): a Dark Gray canvas, white text and red used for The Edge.
  Good for auditoriums and projectors that wash out light slides.
- **Light** (`variant: "light"`): a white canvas, Dark Gray text and Power Red
  accents. Good for printing and bright rooms.

The red pieces (Edge bars, page-number blocks, section rail, the red focus slide
and the end slide's red half) look the same in both.

| Slide | Look |
|---|---|
| Title | Logos on top, title on the left with a short Edge rule, a faint seal at the right, and the small Edge L in the bottom-left corner |
| Agenda | Every section, the current one bright; "KJSIT" in outline top-right; Edge bottom bar and page block |
| Section | Red rail and step down the right (Edge example 3), the outlined section number on the left, and a title that shrinks to fit, with the progress line under it |
| Content | Progress line along the top, red tick before the title, section name top-right, Edge bottom bar with the page number in a red block |
| End | Top half: a faint "KJSIT" mosaic that fades out towards the middle, with "Thank you" centred there. Bottom half: solid Power Red with the white logo centred |

The title, agenda and end slides take their layout from
[touying-au-community](https://typst.app/universe/package/touying-au-community),
and the progress line from Touying's University theme.

Previews: `previews/charcoal.pdf` and `previews/charcoal-light.pdf`, plus
`previews/sheet-charcoal.png` and `previews/sheet-charcoal-light.png` (all slides
on one sheet).

## Quick start

Copy the `kjsit/` and `assets/` folders next to your `.typ` file, then:

```typst
#import "kjsit/lib.typ": *
#import kjsit.charcoal: *

#show: charcoal-theme.with(
  config-info(
    title: [Plant Disease Detection from Leaf Images],
    subtitle: [Final year project review],
    author: ("Student One", "Student Two"),   // strings; blank names are dropped
    department: [Department of Computer Engineering],
    date: datetime.today(),
    guide: [Prof. A. B. Name],                 // optional; left out when blank
    logo: image("assets/kjsit-print.svg"),     // see "Logos" below
    logo-light: image("assets/kjsit-print-white.svg"),
    trust-logo: image("assets/Trust.svg"),
    seal-light: image("assets/favicon-white.svg"),
    seal: image("assets/favicon.svg"),
    cover-seal: image("assets/favicon-ghost.svg"),
    cover-seal-dark: image("assets/favicon-ghost-dark.svg"),
  ),
)

#title-slide()
#agenda-slide()

= Introduction        // section: gets a section slide
== Why this matters   // slide title
- Point one
#pause
- Point two

#focus-slide[Questions?]
#ending-slide[Contact: name\@somaiya.edu]
```

Compile with `typst compile deck.typ` or `typst watch deck.typ`. The full demos
are `demo-charcoal.typ` (dark) and `demo-charcoal-light.typ` (light); their slides
live in `demo-content.typ`. Passing every logo slot lets one file switch variants
by changing `variant` alone.

Slides: `title-slide`, `agenda-slide`, `slide`, `new-section-slide` (automatic on
`=`), `focus-slide` and `ending-slide`.

### Extra info keys

- `department`, `institution` (defaults to the institute name) and `short-title`
  (for the footer).
- `guide`: shown on the title slide as "Guide: …". When it's missing or blank
  (`[]`, `""`, spaces), the label disappears too, so a template can keep
  `guide: []`.
- `author`: one name or an array of names. Blank names (and their "·") are
  dropped, and when none are left the authors line disappears, so a template
  can keep `author: ("", "", "")` for students to fill in. Use strings for
  several names: Touying copies them into the PDF's metadata.
- `#title-slide(extra: [..])` appends any other text to the title slide's
  details line.

### Handy options

```typst
#show: charcoal-theme.with(variant: "light", config-info(..))  // the light variant
#show: charcoal-theme.with(show-date: true, config-info(..))  // date after the title in every content-slide footer
#show: charcoal-theme.with(aspect-ratio: "4-3", config-info(..))
#show: charcoal-theme.with(config-common(handout: true), config-info(..))  // one page per slide, for printing
```

## Logos

The official artwork is in `assets/`. The theme only places it; it never
recolours or redraws it. Pass it through `config-info`. Every slot is optional:

| Key | File | Where it appears |
|---|---|---|
| `logo` | `kjsit-print.svg` (Somaiya Vidyavihar + KJSIT lockup) | Light: title slide top-left. Dark: used on a white patch when `logo-light` is missing |
| `logo-light` | `kjsit-print-white.svg` (the brand's all-white "reverse identity") | Dark: title slide top-left. Both: the end slide's red half |
| `trust-logo` | `Trust.svg` (Somaiya Trust) | Title slide top-right |
| `seal` | `favicon.svg` (seal only) | Light: footers |
| `seal-light` | `favicon-white.svg` (white seal) | Dark: footers |
| `cover-seal` | `favicon-ghost.svg` (white seal at 7% opacity) | Dark: title slide, large at the right |
| `cover-seal-dark` | `favicon-ghost-dark.svg` (black seal at 20% opacity) | Light: title slide, large at the right |

The footers use the seal because the full logo is unreadable at footer size.

`kjsit-print-white.svg` and `favicon-white.svg` are copies of the originals with
every fill set to white, which matches the reverse identity the Brand Centre
shows on black and on Power Red. Without `logo` or `logo-light`, the theme
prints a plain text label, "K J Somaiya / Institute of Technology", instead.

`favicon-ghost.svg` and `favicon-ghost-dark.svg` are the white and black
(the brand's identity for white backgrounds) seals made faint, so they can sit
behind the title. The brand guidelines ask that the logo isn't altered or given
effects, so get them approved before using them in an official deck. Leave
`cover-seal` / `cover-seal-dark` out and the title slide simply has no seal.

The identity always sits top-left or bottom-left, on a solid colour.

## Brand components

From `kjsit/brand.typ`, available after `#import "kjsit/lib.typ": *`:

- Colours: `power-red`, `vitality-red`, `cool-gray`, `dark-gray`, plus tints
  `red-tint`, `gray-tint`.
- `chart-colors`: the secondary palette in order. The brand allows it **only**
  for graphs and infographics.
- `callout(title: [Note])[..]`: a boxed note.
- `edge-bar(length: 40%, thickness: 6pt, tip: 20%)` and `edge-tick()`: The Edge
  pieces, for your own layouts.
- Fonts: `heading-font` (Marcellus), `body-font` (Fira Sans). Both are free on
  Google Fonts; install them or Typst falls back to Libertinus Serif / Segoe UI.

## Layout

```
kjsit/
  lib.typ              entry point (re-exports Touying + brand + theme)
  brand.typ            palette, fonts, Edge pieces, shared styling
  themes/charcoal.typ  the theme
assets/                official logos and their white and faint copies
demo-charcoal.typ      demo deck, dark
demo-charcoal-light.typ  demo deck, light
demo-content.typ       the demo slides
previews/              rendered demos
```
