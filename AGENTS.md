# AGENTS.md

Notes for AI coding agents working on this repository. Read `README.md` first
for what each template does and how documents use it.

## What this is

Typst templates for K J Somaiya Institute of Technology (KJSIT), all needing
Typst 0.15+: the Charcoal slide theme with its teaching slides, an A4 manual, a
red-or-blue report and a question paper. Charcoal is built on Touying 0.8.0
and comes in a dark variant (the default) and a light one. Colours, type, and "The Edge" graphic
device follow the Somaiya Brand Centre
(https://brand.somaiya.edu.in/en/design-centre). It serves two kinds of deck:
project reviews (`demo-charcoal*.typ`) and course lectures (`demo-lecture.typ`,
with the teaching slides in `demo-teaching.typ`).

## Where things are

- `kjsit/brand.typ`: brand primitives with no layout. It holds the palette, the
  fonts, `edge-bar` and `edge-tick`, the logo helpers, `brand-init` (text,
  list, table, and code styling for both variants), `callout`, the figure
  helpers `fig-colors`, `note` and `boxed` (they read the variant from the
  `_dark` state that `brand-init` sets), and info helpers such as `is-blank`,
  `authors-of`, `section-index` and `slide-count`.
- `kjsit/themes/charcoal.typ`: the theme.
  - **Colours:** `_palettes` holds one entry per variant, and every colour in
    the theme comes from there via `_pal(self)`. Red Edge pieces use the brand
    constants directly and look the same in both variants.
  - **Slides:** `slide`, `title-slide`, `agenda-slide`, `new-section-slide`,
    `focus-slide`, `ending-slide`.
  - **Options:** `charcoal-theme(...)` stores them via `config-store`:
    `variant`, `show-date` and `section-numbering`.
- `kjsit/themes/teaching.typ`: teaching slides for lectures (objectives,
  warm-up, concept check, worked example, case, myth vs reality, activity and
  its material, exit ticket, reading). Nothing in a lecture assumes printing:
  activity material goes on a `materials-slide` (`whatsapp-text` reads it
  from the same text file as an optional chat message, keeping each list
  number as written). Content slides are built on Charcoal's `slide` and take colours
  from `_pal(self)`; the activity and exit-ticket slides are red like
  `focus-slide`. Reveals use Touying's callback style
  (`self => { let (uncover, ..) = utils.methods(self); .. }`), since
  `uncover` and friends can't be called from inside a helper function.
- `kjsit/manual.typ`: the A4 document template (`manual`) and its helpers
  (`at-a-glance`, `say`, `aside`, `cut-page`). Light only. It builds on
  `brand-init`, so lists, tables and callouts match the slides. Documents
  import it directly, `#import "kjsit/manual.typ": *`; it isn't part of
  `lib.typ`, which is for decks.
- `kjsit/report.typ`: the A4 report (`report`), red or blue via `variant`
  (`_report-variants` holds each colour and its tinted seal). Adapted from
  bean-upm 0.1.0 (MIT); keep its licence notice at the top of the file. It uses
  only `power-red`, `deep-blue` and `is-blank` from `brand.typ`, and keeps
  Libertinus Serif as its text face.
- `kjsit/question-paper.typ`: the college-format question paper
  (`question-paper`, `section`, `q`). `section` and `q` only record the paper
  in a state; the template hides the body and lays out the tables from that
  state, stacked with no gaps. Times New Roman with Libertinus Serif as the
  fallback, since Times can't be shipped.
- `kjsit/lib.typ` and `kjsit/themes/kjsit.typ`: the import path that decks use,
  `#import "kjsit/lib.typ": *` then `#import kjsit.charcoal: *`. Keep it
  working.
- `assets/`: logos. See "Brand rules" before touching them.
- `previews/`: generated, so never edit by hand. Rebuild with
  `python tools/build-previews.py`.

## Commands

```bash
typst compile demo-charcoal.typ out.pdf          # compile a demo
typst compile demo-charcoal.typ "out-{p}.png" --ppi 90  # one PNG per page
python tools/build-previews.py                   # rebuild previews/
```

Pillow is needed for the preview script. Run commands from the repository root.

## Brand rules

- **Palette:** the primary palette is Power Red `#B7202E`, Vitality Red
  `#ED1C24`, Cool Gray, and Dark Gray. The secondary palette (`chart-colors`) is
  for charts and infographics only.
- **Type:** Marcellus for headings, never bold; it has one weight. Fira Sans for
  body text, and for the digits in headings: `heading-font` maps 0–9 to Fira Sans
  with `covers`, because Marcellus's old-style 1 and 0 read as I and O.
- **Logos are never redrawn or recoloured.** The only derived files are:
  - the all-white copies (`*-white.svg`): the brand's "reverse identity",
    approved on black and on Power Red
  - the faint seals (`favicon-ghost*.svg`): a deliberate choice by the owner;
    the README flags that they need approval
  - the tinted seals (`seal-tint-red.svg`, `seal-tint-blue.svg`): the report's
    cover watermarks, made by the owner; the README flags them too
- **The pill** in the Brand Centre's Edge examples marks where the institute
  logo goes. Put the logo there; never draw the pill.
- **Placement:** the identity goes top-left on the title slide, on a solid
  colour.

## How changes are made here

The owner reviews designs visually and decides between options. For the
report and question paper, the demos and previews play the part of the
slide demos below. Follow this
workflow:

1. **Mock up first.** For any visual change, build options in a scratch copy
   (outside the repo), render them, and send the PDFs or images. Change the
   real theme only after the owner picks.
2. **Look at full-size renders.** Small contact sheets hide faint and
   overlapping elements. Check every affected slide, in both variants.
3. **Prove what didn't change.** New options must be optional, with defaults
   that leave existing decks unchanged. After a change, render the demos and
   compare them page by page with the committed previews (for example, by
   rasterising both PDFs with PyMuPDF). Say exactly which pages changed and why.
4. **Stress-test layouts** with extreme content: very long section names and
   slide titles, ten or more sections, 4:3 (`aspect-ratio: "4-3"`), blank and
   missing info fields.
5. **Commit only when the owner says so**, with a message that explains the
   change. Rebuild `previews/` before committing.

## Design invariants

- **Nothing overlaps.** Give text and graphics their own grid cells, rather
  than `place`-ing them over each other, and shrink text to fit rather than let
  it overflow. Existing examples: section titles (`_fit-head`), agenda sizes,
  slide titles (`_slide-title-sizes`).
- **The whole "KJSIT" is always visible,** never cropped to "KJ" or "IT".
- **Size against the page, not fixed 16:9 points,** where proportions matter
  (for example, the title seal scales with `page.width`).
- **Light-variant faint elements must stay visible** on washed-out screens
  and projectors. Keep outlines and seals noticeably darker than a straight
  inversion of the dark variant.
- **Blank info fields disappear completely,** including their labels and "·"
  separators. Use `is-blank` for any new optional field.

## Typst and Touying pitfalls hit in this repository

- **Page `background` is laid out before Touying steps the slide counter.**
  Anything that reads the counter (page numbers, progress) must go in the
  header or footer, or it shows the previous slide's value.
- **Touying 0.8 headers and footers span the full page width,** so pad them
  yourself.
- **`utils.markup-text([])` returns `none`,** not `""`; `is-blank` handles this.
- **Don't name a parameter `heading`:** it hides the `heading` element, and
  `query(heading.where(..))` breaks.
- **Define helpers above their first use;** Typst `#let` is not hoisted.
- **To resize an image a deck passes in,** use `set image(height: ..)` around
  it. Rebuilding it with `image(path)` resolves the path relative to the theme
  file, not the deck.
- **Big numerals:** use `bottom-edge: "descender"` so the tails of 3, 4, 5, 7,
  and 9 don't touch what's below.
- **Touying copies `author` into the PDF metadata** and fails on blank
  content, which is why `charcoal-theme` cleans `config-info` first.
- **Decks without a `date` get the build time as their PDF date.** The
  preview script pins it with `--creation-timestamp`, so rebuilds are
  reproducible.

## Figures: search before you build

Typst and LaTeX both have mature visualisation packages. Before implementing
any visual element from primitives (`rect`, `line`, `place`, a bare `cetz`
canvas), whether in the theme or in a deck, search for a package that already
does it:

1. **Typst Universe** (https://typst.app/universe), searched by what the figure
   is, not only by name.
2. **A web search.** Many Typst packages are self-hosted on GitHub, Codeberg, or
   personal sites, and are installed as `@local/<name>:<version>`.
3. **CTAN** (https://ctan.org) for LaTeX packages, used through the README's
   LaTeX-to-SVG route.

Don't rely on memory for package names, versions, or APIs: confirm them on the
package's page or README before using them. Tell the owner what you found and
why you chose it, or why nothing fit. Draw from primitives only as a last
resort.

## Figure colours

Figures in decks take their colours from `fig-colors()` (`kjsit/brand.typ`) inside
`context`, never from hard-coded hex values, so one figure works in both variants.
Use `accent` for the single element that matters; primary colours first, and a
`chart-colors-*` suite only when several equal groups must be told apart. Charts
drop gridlines and minor ticks (README, "Readable charts on a projector").

## LaTeX figures

The README's LaTeX-to-SVG recipe was tested with TinyTeX (TeX Live 2026) and
dvisvgm 3.6. If you change it, test it again: render a circuit and a
pgfplots colour bar, and embed both in the dark and light variants.

## Course material: map the syllabus

When you build lecture decks and an instructor's manual for a course with this
theme, the manual carries a **Syllabus coverage** chapter, right after its front
matter:

- **One row per syllabus item.** Split each syllabus topic (1.1, 1.2, ...) at
  its commas and keep the syllabus's order and wording exactly, even where it
  is awkward ("components architecture"). Don't merge, reword or reorder items.
- **Arrange it module, then topic, then item.** A heading per module, with its
  CO and hours; a heading per topic, with its textbook chapters and sections;
  then a table per topic with three columns: *Syllabus item* · *Where* (the
  lecture and its slide titles, joined by " · ") · *How* (the teaching devices:
  case hook, worked example, concept check, the activity by name, myth,
  diagram).
- **Name slides by title, never by number.** Slide numbers differ between the
  presenting and printed PDFs. Check every title against the built decks, for
  example by extracting each page's first line with PyMuPDF.
- **Mark supporting rows.** Material that isn't a syllabus item but supports
  one (a module recap, a definition the items depend on) goes in its own row,
  in italics.
- **Say what's missing.** State that every item is covered, or list the ones
  that aren't and why. Check that each topic's lectures add up to the hours
  the syllabus gives it.
- **Keep it current.** When a slide is renamed, added or cut, update its row
  in the same change.
