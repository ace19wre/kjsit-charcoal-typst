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

| Slide   | Look                                                                                                                                                                                                    |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Title   | Logos on top, title on the left with a short Edge rule, a faint seal at the right, and the small Edge L in the bottom-left corner. Optional course and module lines for lectures                        |
| Agenda  | Every section, the current one bright; "KJSIT" in outline top-right; Edge bottom bar and page block. Optional heading, section numbers and duration                                                     |
| Section | Red rail and step down the right (Edge example 3), the outlined section number ("01", or "1.1" with numbering) on the left, and a title that shrinks to fit, with the progress line under it            |
| Content | Progress line along the top, red tick before the title (long titles shrink to stay within two lines), the section's short name or number top-right, Edge bottom bar with the page number in a red block |
| End     | Top half: a faint "KJSIT" mosaic that fades out towards the middle, with "Thank you" centred there. Bottom half: solid Power Red with the white logo centred                                            |

The title, agenda and end slides take their layout from
[touying-au-community](https://typst.app/universe/package/touying-au-community),
and the progress line from Touying's University theme.

Previews: `previews/charcoal.pdf` and `previews/charcoal-light.pdf` (a project
review), `previews/lecture.pdf` (a course lecture), and a `previews/sheet-*.png`
for each (all slides on one sheet).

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
are `demo-charcoal.typ` (dark) and `demo-charcoal-light.typ` (light), whose slides
live in `demo-content.typ`, and `demo-lecture.typ` (see "Lectures" below).
Passing every logo slot lets one file switch variants by changing `variant`
alone.

Slides: `title-slide`, `agenda-slide`, `slide`, `new-section-slide` (automatic on
`=`), `focus-slide` and `ending-slide`.

### Extra info keys

- `department`, and `short-title` (for the footer; defaults to `title`).
- `institution`: shown on its own line under the department, so it can include
  the location ("K. J. Somaiya Institute of Technology, Sion, Mumbai-22"). Left
  out when not set.
- `guide`: shown on the title slide as "Guide: …". When it's missing or blank
  (`[]`, `""`, spaces), the label disappears too, so a template can keep
  `guide: []`.
- `author`: one name or an array of names. Blank names (and their "·") are
  dropped, and when none are left the authors line disappears, so a template
  can keep `author: ("", "", "")` for students to fill in. Use strings for
  several names: Touying copies them into the PDF's metadata.
- `#title-slide(extra: [..])` appends any other text to the title slide's
  details line.

### Lectures

The same theme works for course lectures. Optional title-slide fields carry
the course context, and each disappears when missing or blank:

```typst
#show: charcoal-theme.with(
  section-numbering: n => [1.#n],          // sections become 1.1, 1.2, ...
  config-info(
    programme: [B.Tech. · Final Year · Sem VII],
    course: [Deep and Reinforcement Learning],
    course-code: [AIC702],
    module: [Module 1],
    title: [Foundation of Deep Learning],
    author: "Prof. A. B. Name",
    designation: [Asst. Professor],
    department: [Dept. of Artificial Intelligence and Data Science],
    institution: [K. J. Somaiya Institute of Technology, Sion, Mumbai-22],
    short-title: [AIC702 · Module 1],
    ..
  ),
)

#title-slide()
#agenda-slide(header: [Module 1 – Content], duration: [4 hours])
```

- **Title slide:** `programme`, then `course` · `course-code`, sit above the
  title; `module` sits just above it in red; `designation` follows the name.
- **`section-numbering`:** a function or a numbering pattern (`"1."`). It
  numbers the agenda's topics and replaces "01" with "1.1" on section slides.
- **`agenda-slide`:** `header` adds a visible heading in the content-slide title
  style, and `duration` adds a line under the list. Both are optional; without
  them the agenda looks as before.
- **Syllabus-length topics:** use one `=` section per syllabus item. Long names
  shrink to fit on section slides and wrap on the agenda. Give each one a short
  name for the corner of content slides (see "Section names" below).

See `demo-lecture.typ` for a full example.

### Section names on content slides

The top-right corner of a content slide shows where you are:

| Section heading | With `section-numbering` | Without |
|---|---|---|
| `= Introduction to Neural Networks; Shallow Neural Networks <sec:neural-networks>` | 1.1 · NEURAL NETWORKS | NEURAL NETWORKS |
| `= Introduction to Neural Networks; Shallow Neural Networks` (no label) | 1.1 | the full name |

The label after the heading gives the short name: the part after `sec:`, with
hyphens turned into spaces. Agenda and section slides still show the full name.
Use a label whenever a section name is long, or the full name will crowd the
slide title.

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

| Key               | File                                                               | Where it appears                                                                      |
|-------------------|--------------------------------------------------------------------|---------------------------------------------------------------------------------------|
| `logo`            | `kjsit-print.svg` (Somaiya Vidyavihar + KJSIT lockup)              | Light: title slide top-left. Dark: used on a white patch when `logo-light` is missing |
| `logo-light`      | `kjsit-print-white.svg` (the brand's all-white "reverse identity") | Dark: title slide top-left. Both: the end slide's red half                            |
| `trust-logo`      | `Trust.svg` (Somaiya Trust)                                        | Title slide top-right                                                                 |
| `seal`            | `favicon.svg` (seal only)                                          | Light: footers                                                                        |
| `seal-light`      | `favicon-white.svg` (white seal)                                   | Dark: footers                                                                         |
| `cover-seal`      | `favicon-ghost.svg` (white seal at 7% opacity)                     | Dark: title slide, large at the right                                                 |
| `cover-seal-dark` | `favicon-ghost-dark.svg` (black seal at 20% opacity)               | Light: title slide, large at the right                                                |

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

The identity sits top-left on the title slide and centred on the solid red half
of the end slide, always on a solid colour.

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

## Charts, diagrams and other visuals

The theme styles slides, not the figures on them. Plotting and diagram
packages from Typst Universe, such as [lilaq](https://typst.app/universe/package/lilaq),
[gribouille](https://typst.app/universe/package/gribouille),
[fletcher](https://typst.app/universe/package/fletcher) and
[cetz](https://typst.app/universe/package/cetz), each have their own way of
setting colours. A general rule in code can't restyle them all, and it shouldn't
try: the right colours depend on what the figure shows. Pick them per figure.

### Search for a package before drawing anything yourself

> [!WARNING]
> Typst and LaTeX both have mature packages for visuals: charts, diagrams,
> timelines, Gantt charts, circuits, molecules, trees, sequence diagrams and
> more. Building one by hand from Typst's basic shapes (`rect`, `line`,
> `place`, or a bare `cetz` canvas) takes longer, looks worse and is harder to
> maintain than using a package made for the job. This applies to people and
> to AI assistants alike; assistants in particular tend to hand-draw from
> primitives when a package already exists.

Before starting a figure, search in this order:

1. **[Typst Universe](https://typst.app/universe):** the official package
   index. Search by what you want to make ("timeline", "gantt", "circuit"),
   not only by package name.
2. **A web search** (for example, "typst timeline package"). Many Typst
   packages are only published on GitHub, Codeberg or personal sites. Install
   one as its README says, usually by placing it in Typst's local package
   folder and importing it as `@local/<name>:<version>`. Check its licence and
   when it was last updated.
3. **[CTAN](https://ctan.org):** the LaTeX package archive, for figures
   Typst has no good package for. Then use the LaTeX-to-SVG route below.

Draw a figure yourself only when none of these fit.

### Choosing colours

Ask what the colour *encodes*, then use the first rule that fits:

1. **A field convention exists: follow the convention.** Readers decode these
   without a legend, and changing them causes misreadings. For example:
   - diverging data around a midpoint (correlations, change, residuals):
     blue–white–red
   - elevation and terrain: green–brown–white
   - chemistry: CPK atom colours
   - circuits: standard wire and component colours
   - code diffs: green for added, red for removed

   The brand frames the figure (slide, title, captions); it doesn't override
   the meaning of the data.
2. **Ordered or continuous values** (heatmaps, densities, intensities): use an
   established perceptual colormap, such as viridis, cividis, magma, or a
   ColorBrewer sequential or diverging scale. These are evenly spaced to the eye
   and safe for colour-blind readers. Don't build a ramp from brand reds:
   it is neither, and it reads as "danger" or "error".
3. **Unordered categories** (departments, models, groups): use `chart-colors`,
   the brand's secondary palette, in order. The Brand Centre reserves these
   colours for graphs and infographics.
4. **Diagrams** (flowcharts, architecture, state machines): keep shapes and
   lines neutral, using the slide's text and grey colours, and use Power Red
   for the one element that matters. A diagram rarely needs a palette.

Whatever you choose:

- **Red means something.** In charts it reads as bad, alert or "this one".
  `chart-colors` starts with Power Red, so in comparisons where one series
  shouldn't look worse than the others, reorder the colours or start later
  in the list.
- **Don't rely on colour alone.** Red vs green fails for about 1 in 12 men.
  Add labels, markers or line styles.
- **Check both variants.** Make backgrounds transparent, and check that
  text, gridlines and pale colours are readable on the Dark Gray canvas and on
  white. Pale yellows vanish on white; dark blues vanish on Dark Gray.
- **Stay consistent across the deck.** If a group is blue on one slide, keep
  it blue everywhere.

The colours are available after `#import "kjsit/lib.typ": *`: `chart-colors`,
`power-red`, `vitality-red`, `cool-gray`, `dark-gray`, `paper`, and the
individual secondary colours (`orange`, `trust-blue`, `ayurvihar-green`, ...).
Pass them into each package's own colour options.

### When there's no Typst package: LaTeX to SVG

Some figures have mature LaTeX tools and no Typst equivalent (specialised
`pgfplots` plots, `circuitikz` circuits, `chemfig` molecules, `tikz-cd`
diagrams). Draw them in LaTeX, convert them to SVG and embed the SVG. This
recipe is tested with TeX Live 2026 and dvisvgm 3.6:

```latex
% figures/circuit.tex
\documentclass[dvisvgm,border=2pt]{standalone}
\usepackage{circuitikz}
\providecommand\ink{black}   % line and text colour; overridden for dark slides
\begin{document}
\color{\ink}
\begin{circuitikz} ... \end{circuitikz}
\end{document}
```

```bash
latex figures/circuit.tex
dvisvgm --no-fonts circuit.dvi -o figures/circuit.svg
```

```typst
#image("figures/circuit.svg", width: 70%)
```

- **`dvisvgm` class option:** required. Without it, TikZ and pgfplots write
  PostScript that dvisvgm can't fully convert. Gradients such as a pgfplots
  colour bar come out empty, without any error.
- **`standalone`:** crops the page to the drawing, so the SVG has no margins.
- **`--no-fonts`:** turns text into outlines, so the SVG looks the same without
  the LaTeX fonts installed. The figure's text will be in Computer Modern,
  which matches the theme's maths.

**For the dark variant**, black lines and text vanish on Dark Gray. Build a
second copy with white ink from the same source, and embed the one that matches
the deck:

```bash
latex -jobname=circuit-dark "\def\ink{white}\input{figures/circuit.tex}"
dvisvgm --no-fonts circuit-dark.dvi -o figures/circuit-dark.svg
```

`\color{\ink}` sets the default colour, so lines, labels and pgfplots axes all
follow it. Anything a package colours itself doesn't follow it. For example,
circuitikz fills open terminals white, so on white ink they show as solid dots.
Look at both copies, and set those colours explicitly where it matters.

**Colour:** the same rules as above apply.
- Define brand colours with `xcolor` (`\definecolor{powerred}{HTML}{B7202E}`)
  when a figure uses them.
- Use `pgfplots` colormaps (`colormap/viridis`) for continuous data. Data
  colours stay the same in both copies; only the ink changes.
- Leave the background transparent.

Keep the `.tex` sources next to the SVGs, so figures can be regenerated.

## Layout

```
kjsit/
  lib.typ                  entry point: re-exports Touying, brand.typ and the theme
  brand.typ                palette, fonts, Edge pieces, shared styling and helpers
  themes/kjsit.typ         theme index, imported as `kjsit.charcoal`
  themes/charcoal.typ      the theme
assets/                    official logos, plus their white and faint copies
demo-charcoal.typ          project-review demo, dark
demo-charcoal-light.typ    project-review demo, light
demo-content.typ           slides shared by the two project-review demos
demo-lecture.typ           lecture demo
previews/                  rendered demos: one PDF and one contact sheet each
tools/build-previews.py    rebuilds previews/
AGENTS.md                  notes for AI coding agents working on the theme
```

The demos sit at the top level because Typst only reads files under the
compiled file's folder unless you pass `--root`.

### Rebuilding the previews

After changing the theme or a demo, run:

```bash
python tools/build-previews.py
```

It needs the `typst` CLI (0.15+) and Pillow (`pip install pillow`). Rebuilding
unchanged sources gives byte-identical files, so `git status` shows exactly
which previews a change affected.
