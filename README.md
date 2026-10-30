# KJSIT Touying theme: Charcoal

A presentation theme for K J Somaiya Institute of Technology, built on
[Touying 0.8.0](https://typst.app/universe/package/touying/) (needs Typst 0.15+).
Colours, type and the Edge graphic device follow the
[Somaiya Brand Centre](https://brand.somaiya.edu.in/en/design-centre).

Charcoal is a dark theme: a Dark Gray canvas, white text and red used for The
Edge. It works well in auditoriums and on projectors that wash out light slides.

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

Previews: `previews/charcoal.pdf` and `previews/sheet-charcoal.png` (all slides on
one sheet).

## Quick start

Copy the `kjsit/` and `assets/` folders next to your `.typ` file, then:

```typst
#import "kjsit/lib.typ": *
#import kjsit.charcoal: *

#show: charcoal-theme.with(
  config-info(
    title: [Plant Disease Detection from Leaf Images],
    subtitle: [Final year project review],
    author: ("Student One", "Student Two"),   // strings, not [content]
    department: [Department of Computer Engineering],
    date: datetime.today(),
    logo: image("assets/kjsit-print.svg"),     // see "Logos" below
    logo-light: image("assets/kjsit-print-white.svg"),
    trust-logo: image("assets/Trust.svg"),
    seal-light: image("assets/favicon-white.svg"),
    cover-seal: image("assets/favicon-ghost.svg"),
  ),
)

#title-slide(extra: [Guide: Prof. A. B. Name])
#agenda-slide()

= Introduction        // section: gets a section slide
== Why this matters   // slide title
- Point one
#pause
- Point two

#focus-slide[Questions?]
#ending-slide[Contact: name\@somaiya.edu]
```

Compile with `typst compile deck.typ` or `typst watch deck.typ`. The full demo is
`demo-charcoal.typ`; its slides live in `demo-content.typ`.

Slides: `title-slide`, `agenda-slide`, `slide`, `new-section-slide` (automatic on
`=`), `focus-slide` and `ending-slide`.

### Extra info keys

`department`, `institution` (defaults to the institute name) and `short-title`
(for the footer).

### Handy options

```typst
#show: charcoal-theme.with(show-date: true, config-info(..))  // date after the title in every content-slide footer
#show: charcoal-theme.with(aspect-ratio: "4-3", config-info(..))
#show: charcoal-theme.with(config-common(handout: true), config-info(..))  // one page per slide, for printing
```

## Logos

The official artwork is in `assets/`. The theme only places it; it never
recolours or redraws it. Pass it through `config-info`. Every slot is optional:

| Key | File | Where it appears |
|---|---|---|
| `logo-light` | `kjsit-print-white.svg` (the brand's all-white "reverse identity") | Title slide top-left, end slide |
| `logo` | `kjsit-print.svg` (Somaiya Vidyavihar + KJSIT lockup) | Used on a white patch when `logo-light` is missing |
| `trust-logo` | `Trust.svg` (Somaiya Trust) | Title slide top-right |
| `seal-light` | `favicon-white.svg` (white seal) | Footers: the full logo is unreadable at footer size |
| `cover-seal` | `favicon-ghost.svg` (white seal at 7% opacity) | Title slide, large at the right |
| `seal` | `favicon.svg` (seal only) | Not used by the theme; available as `seal-of(self)` for your own layouts |

`kjsit-print-white.svg` and `favicon-white.svg` are copies of the originals with
every fill set to white, which matches the reverse identity the Brand Centre
shows on black and on Power Red. Without `logo` or `logo-light`, the theme
prints a plain text label, "K J Somaiya / Institute of Technology", instead.

`favicon-ghost.svg` is the white seal made faint so it can sit behind the
title. The brand guidelines ask that the logo isn't altered or given effects,
so get it approved before using it in an official deck. Leave `cover-seal` out
and the title slide simply has no seal.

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
demo-charcoal.typ      demo deck
demo-content.typ       the demo slides
previews/              rendered demo
```
