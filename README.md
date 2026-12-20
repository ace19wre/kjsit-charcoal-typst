# KJSIT Typst templates

Typst templates for K J Somaiya Institute of Technology (KJSIT). All need Typst
0.15+. Colours, type and the Edge graphic device follow the
[Somaiya Brand Centre](https://brand.somaiya.edu.in/en/design-centre).

| Template | File | For | Preview |
|---|---|---|---|
| **Charcoal** slide theme, dark and light | `kjsit/lib.typ` | Project reviews and lectures (Touying) | `previews/charcoal.pdf`, `charcoal-light.pdf`, `lecture.pdf` |
| Teaching slides | `kjsit/themes/teaching.typ` | Objectives, warm-ups, concept checks, activities, exit tickets | `previews/teaching.pdf` |
| A4 manual | `kjsit/manual.typ` | Instructor's manuals, lab handouts, course notes | `previews/manual.pdf` |
| Report, red or blue | `kjsit/report.typ` | Mini-project reports, case studies, project write-ups | `previews/report.pdf`, `report-blue.pdf` |
| Question paper | `kjsit/question-paper.typ` | Term tests and end-semester papers in the college's format | `previews/question-paper.pdf` |

Copy the `kjsit/` and `assets/` folders next to your `.typ` file and import the
one you need. The sections below take each in turn, starting with the slide
theme.

This repository was called `kjsit-charcoal-typst` while it held only the slide
theme; GitHub redirects the old address.

## Charcoal, the slide theme

A presentation theme built on
[Touying 0.8.0](https://typst.app/universe/package/touying/).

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
review), `previews/lecture.pdf` (a course lecture), `previews/teaching.pdf`
(the teaching slides), and a `previews/sheet-*.png` for each (all slides on one
sheet).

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

### Teaching slides

`kjsit.teaching` adds a slide for each recurring moment of a lecture, so
students can tell at a glance what is being asked of them:

```typst
#import "kjsit/lib.typ": *
#import kjsit.charcoal: *
#import kjsit.teaching: *

#show: charcoal-theme.with(config-info(case: [Kettle & Kulhad], ..))
```

| Slide | What it holds |
|---|---|
| `objectives-slide(outcome: [CO1], ..items)` | "You will be able to:" and numbered objectives, tagged with the course outcome |
| `warm-up-slide(..(question, answer))` | Retrieval questions; the answers appear on the next click |
| `check-slide(question, options: (..), answer: 1, why: [..])` | A vote-discuss-vote question; the next click marks the answer and shows why |
| `worked-slide(intro: [..], aside: [..], ..steps)` | Steps that appear one per click, with an optional figure beside them |
| `case-slide(scene, facts: ((figure, label), ..))` | A beat of the running case, named from `config-info(case: ..)` |
| `myth-slide(myth, reality)` | A common belief; the correction on the next click |
| `activity-slide(mode: [Pairs], time: [6 min], task, produce)` | A full red "Your turn" slide: the task, who works with whom, what they'll have by the end |
| `materials-slide(body)` | The activity's material, straight after the red slide, so a shared deck is complete; text shrinks to fit |
| `exit-slide(question, muddy: [..], marks: 2)` | A full red exit ticket: the muddiest point and one exam-style question |
| `reading-slide(..(source, where, what))` | What to read before the next lecture: book, sections and pages |

`whatsapp-text(read("message.txt"))` turns a chat message into slide content:
`*bold*` and `_italic_` carry over and "1." lines become a numbered list, so the
message file is the single source if the material is also sent to a chat group.

Content slides keep the usual frame and carry a red tab naming their kind.
The activity and exit-ticket slides are red in both variants, like
`focus-slide`, and like it they don't count towards the slide numbers.
Reveals collapse to their final state with `config-common(handout: true)`,
which is what a printout wants. The `case` name is optional; when it's blank
the case tab shows only "CASE". See `demo-teaching.typ`.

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

### One source, three PDFs

A course usually needs a deck to project (dark, every reveal on its own page), a
softcopy to submit or share (dark, one page per slide) and a printout (light, one
page per slide). Read both switches from the command line, so one file gives all
three:

```typst
#let variant = sys.inputs.at("variant", default: "dark")
#let handout = sys.inputs.at("handout", default: "false") == "true"

#show: charcoal-theme.with(variant: variant, config-common(handout: handout), config-info(..))
```

```bash
typst compile deck.typ deck-present.pdf
typst compile deck.typ deck-softcopy.pdf --input handout=true
typst compile deck.typ deck-print.pdf --input handout=true --input variant=light
```

Pass every logo slot in `config-info` (see "Logos") so the light build picks up
the right artwork. For a course, keep one file per module that `#include`s one
file per lecture, plus a small shared file with the imports, `config-info` and
the two switches.

## Manuals and handouts (A4)

`kjsit/manual.typ` sets A4 documents in the same brand: instructor's manuals, lab
handouts, course notes. It is light only, since these get printed.

```typst
#import "kjsit/manual.typ": *

#show: manual.with(
  eyebrow: [B.Tech. · Final Year · Sem VII · AIDLC7041],
  title: [Business Intelligence],
  subtitle: [Instructor's manual],
  author: "Name",
  designation: [Student],
  institution: [K. J. Somaiya Institute of Technology, Sion, Mumbai-22],
  logo: image("assets/kjsit-print.svg"),
  trust-logo: image("assets/Trust.svg"),
)
```

The template adds a cover with the identity top-left, a running header and the
Edge in the footer. Each `=` heading starts a new page under an Edge bar, and each
`==` heading gets the red tick. Every cover field is optional, and a blank one
disappears together with its "·". Pass logos as `image(..)` from the document, so
their paths resolve next to it.

| Helper | What it is for |
|---|---|
| `at-a-glance((key, value), ..)` | Key-value rows with red keys, e.g. a lecture's syllabus, outcome and sources |
| `say[..]` | A line to read out close to word for word, in italics with a rule |
| `aside(title: [..])[..]` | A boxed note, using `callout` |
| `cut-page(name, title, cards, rows: 4)` | A full page of cut-out cards or slips, two across, with dashed cut lines |

See `demo-manual.typ`; its preview is `previews/manual.pdf`.

## Reports, red or blue (A4)

`kjsit/report.typ` sets project reports and case studies with a colour bar and
the Somaiya seal on the cover. It comes in two colours: **red** (Power Red, the
default) and **blue** (the brand's deep blue).

```typst
#import "kjsit/report.typ": *

#show: report.with(
  title: [Plant Disease Detection from Leaf Images],
  author: "Student One",                 // or an array of names
  supervisor: "Prof. A. B. Name",        // left out when blank
  date: datetime.today(),
  report-type: [Machine Learning · Mini Project Report],
  repository: "https://github.com/..",   // optional link to the code
  abstract: [..], keywords: [..],        // optional, as is acknowledgements
  variant: "blue",                       // "red" (default) or "blue"
)

= Introduction
...
#bibliography("references.bib")          // optional; styled by the template
```

The template makes:

- a front cover: the colour bar, the seal as a tinted watermark, four heading
  lines (university, institute, report type, degree), the title, and who wrote
  and supervised it;
- a details page with the institute's address, the code link and the licence
  (CC BY-NC-SA 4.0 by default; pass `license: (name: .., link: .., logo: ..)`
  for another, or `none`);
- the optional acknowledgements and abstract, the contents, and lists of figures
  and tables when the report has any;
- numbered chapters, each starting a page under a large title, with a running
  header in the report's colour;
- a back cover in the report's colour over black, with the white logo.

Other options: `color` (any accent instead of red or blue), `logo` and
`watermark` (your own; `watermark: none` drops it), `university`, `institute`,
`degree`, `address`, `location`, `outline-depth`, `list-of-figures` /
`list-of-tables` (`auto`, `true` or `false`) and `bibliography-style` (IEEE by
default). The body text is Typst's Libertinus Serif, so it builds anywhere.

See `demo-report.typ` (red) and `demo-report-blue.typ` (blue), which share
`demo-report-content.typ`; their previews are `previews/report.pdf` and
`previews/report-blue.pdf`.

The report is adapted from [bean-upm](https://typst.app/universe/package/bean-upm)
0.1.0, the Universidad Politécnica de Madrid report template by
Tikitikitikidesuka, released under the MIT License. The licence notice is at
the top of `kjsit/report.typ`.

## Question papers

`kjsit/question-paper.typ` sets a question paper in the college's format: the
institute heading and an exam-details box on every page, the instructions, and
one table per question with its sub-questions, marks, course outcome (CO) and
Bloom's taxonomy level (BT).

```typst
#import "kjsit/question-paper.typ": *

#show: question-paper.with(
  academic-year: "2025-26", exam-session: "May - June",
  year: "T.Y.", semester: "VI", scheme: "III", exam-type: "Regular",
  course-code: "AIC601", course-name: [Artificial Neural Network],
  date: "18/05/2026", duration: "2.5 Hours", max-marks: 60,
  instructions: ("All questions are compulsory.", "Assume suitable data, if necessary."),
)

#section(number: 1, total: 3, attempt: 2, max: 10)
#q(co: "CO2", bt: "U")[Why is learning important in an ANN?]
#q(co: "CO3", bt: "U")[State the testing algorithm for the perceptron.]
#q(co: "CO4", bt: "U")[Explain the topologies used in a self-organising map.]

#section(number: 2, total: 3, attempt: 2, max: 10, break-before: true)
...
```

`section` starts the next question: "Solve any `attempt` questions out of
`total`", worth `max` marks in all, split evenly. `break-before: true` moves the
whole question to a new page. `q` adds a sub-question (a), b), ...) to the last
section; it can hold maths, tables, figures or code. The institute name and
affiliation default to KJSIT's. The paper is set in Times New Roman, as the
college's papers are; where that font isn't installed, Typst's built-in
Libertinus Serif takes over.

See `demo-question-paper.typ`; its preview is `previews/question-paper.pdf`.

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

The report uses three more files. `seal-tint-red.svg` and `seal-tint-blue.svg`
are the seal in one pale tint each (`#e38686` and `#b7dadd`), the watermark
behind the report's title. Like the faint seals, they alter the logo, so get
them approved before using them in an official document. `cc-by-nc-sa.svg` is
the Creative Commons licence badge.

## Brand components

From `kjsit/brand.typ`, available after `#import "kjsit/lib.typ": *`:

- Colours: `power-red`, `vitality-red`, `cool-gray`, `dark-gray`, plus tints
  `red-tint`, `gray-tint` (see "Colours" below).
- `chart-colors-dark`, `chart-colors-light`: series colours for each variant;
  `chart-colors`: the full secondary palette in order. The brand allows these
  **only** for graphs and infographics (see "Colours" below).
- `callout(title: [Note])[..]`: a boxed note.
- `fig-colors()`, `note[..]` and `boxed[..]`: colours and small pieces for your
  own figures, matched to the variant (see "Figure colours from the theme" below).
- `edge-bar(length: 40%, thickness: 6pt, tip: 20%)` and `edge-tick()`: The Edge
  pieces, for your own layouts.
- Fonts: `heading-font` (Marcellus), `body-font` (Fira Sans). Both are free on
  Google Fonts; install them or Typst falls back to Libertinus Serif / Segoe UI.
  `heading-font` takes its digits from Fira Sans: Marcellus has only old-style
  figures, whose 1 and 0 look like I and O ("L11" reads "LII").

### Colours

**Primary colours.** These carry the brand on every slide.

| Colour | In code | Hex | Role in the theme |
|---|---|---|---|
| Power Red | `power-red` | `#B7202E` | The Edge; the accent in the light variant; the end slide's band |
| Vitality Red | `vitality-red` | `#ED1C24` | The Edge's bright tip; the accent in the dark variant |
| Cool Gray | `cool-gray` | `#58595B` | Secondary text and lines in the light variant |
| Dark Gray | `dark-gray` | `#231F20` | The dark canvas; body text in the light variant |

Two tints are derived from them for light fills: `red-tint` (Power Red, 92% lighter)
and `gray-tint` (Cool Gray, 90% lighter).

**Secondary colours.** The brand allows these only for plots, charts, infographics and
similar visuals, never for slide chrome, text or backgrounds, and only when a visual
doesn't read clearly in the primary colours (see "Choosing colours" below). `chart-colors` holds them
in this order for chart series, starting with Power Red:

| # | Colour | In code | Hex | Contrast on Dark Gray | Contrast on white |
|---|---|---|---|---|---|
| 1 | Power Red | `power-red` | `#B7202E` | 2.5 | 6.4 |
| 2 | Trust Blue | `trust-blue` | `#004A9C` | 1.9 | 8.5 |
| 3 | Orange | `orange` | `#F58220` | 6.3 | 2.6 |
| 4 | Ayurvihar Green | `ayurvihar-green` | `#00973D` | 4.3 | 3.8 |
| 5 | Yellow | `yellow` | `#FFCB05` | 10.7 | 1.5 |
| 6 | Light Brown | `light-brown` | `#A25723` | 3.0 | 5.4 |
| 7 | Link Blue | `link-blue` | `#006699` | 2.6 | 6.2 |
| 8 | Dark Brown | `dark-brown` | `#603312` | 1.5 | 10.6 |

Contrast is the WCAG ratio against each canvas; graphical marks need about 3 to stand
out. No single order suits both variants, so each variant has its own suite: only the
colours that pass on its canvas, with red kept out of the first three so that it
doesn't single out a series by accident.

**Dark variant: `chart-colors-dark`** (on Dark Gray)

| # | Colour | Hex | Contrast |
|---|---|---|---|
| 1 | Orange | `#F58220` | 6.3 |
| 2 | Ayurvihar Green | `#00973D` | 4.3 |
| 3 | Yellow | `#FFCB05` | 10.7 |
| 4 | Vitality Red | `#ED1C24` | 3.7 |
| 5 | Light Brown | `#A25723` | 3.0 |

Vitality Red, a primary colour, stands in for Power Red, which is too dark here
(2.5). Trust Blue, Link Blue and Dark Brown are left out: they nearly vanish on Dark
Gray.

**Light variant: `chart-colors-light`** (on white)

| # | Colour | Hex | Contrast |
|---|---|---|---|
| 1 | Trust Blue | `#004A9C` | 8.5 |
| 2 | Light Brown | `#A25723` | 5.4 |
| 3 | Ayurvihar Green | `#00973D` | 3.8 |
| 4 | Power Red | `#B7202E` | 6.4 |
| 5 | Link Blue | `#006699` | 6.2 |
| 6 | Dark Brown | `#603312` | 10.6 |

Yellow and Orange are left out: they wash out on white.

Use the suite that matches the deck's variant. Beyond five series on dark or six on
white, label the series directly or split the chart; more colours won't stay
distinguishable. `chart-colors` keeps the full secondary palette in its original order,
for when a figure must use the same colour for a group in both variants.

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
3. **Unordered categories** (departments, models, groups): first try the
   primary colours: the canvas's text colour and grey for the series, and the
   variant's red for the one that matters. Only if the chart needs more
   distinct groups than that, use the suite for the deck's variant,
   `chart-colors-dark` or `chart-colors-light`, in order (see "Colours" above).
   The Brand Centre reserves the secondary colours for graphs and infographics.
4. **Diagrams** (flowcharts, architecture, state machines): keep shapes and
   lines neutral, using the slide's text and grey colours, and use Power Red
   for the one element that matters. A diagram rarely needs a palette.

Whatever you choose:

- **Primary colours first.** If a chart reads clearly in the primary colours
  (text colour, grey and one red), don't add secondary colours. One series with
  one highlight never needs them; reach for a suite only when several groups
  must be told apart and matter equally.
- **Red means something.** In charts it reads as bad, alert or "this one".
  Both variant suites keep red fourth for that reason; `chart-colors` starts
  with Power Red, so if you use it for comparisons where no series should look
  worse, start later in the list.
- **Don't rely on colour alone.** Red vs green fails for about 1 in 12 men.
  Add labels, markers or line styles.
- **Check both variants.** Make backgrounds transparent, and check that
  text, gridlines and pale colours are readable on the Dark Gray canvas and on
  white. Pale yellows vanish on white; dark blues vanish on Dark Gray.
- **Stay consistent across the deck.** If a group is blue on one slide, keep
  it blue everywhere.

The colours are available after `#import "kjsit/lib.typ": *`: `chart-colors-dark`,
`chart-colors-light`, `chart-colors`, `power-red`, `vitality-red`, `cool-gray`, `dark-gray`, `paper`, and the
individual secondary colours (`orange`, `trust-blue`, `ayurvihar-green`, ...).
Pass them into each package's own colour options.

### Figure colours from the theme

`fig-colors()` returns the colours a figure needs for the deck's variant, so one
figure works in dark and light. Call it inside `context`:

```typst
#let fig-flow = context {
  let c = fig-colors()
  diagram(
    node-stroke: .8pt + c.line,
    edge-stroke: 1pt + c.soft,
    node((0, 0), [Tills]),
    node((1, 0), [*Warehouse*], stroke: 1.5pt + c.accent),
    edge((0, 0), (1, 0), "-|>"),
  )
}
```

| Key | Dark | Light | Use it for |
|---|---|---|---|
| `ink` | white | Dark Gray | Text and the main marks |
| `soft` | light grey | Cool Gray | Axes, secondary marks, notes |
| `accent` | Vitality Red | Power Red | The one element that matters |
| `line` | faint white | faint Dark Gray | Hairlines and box outlines |
| `fill` | faint white | pale grey | A quiet panel behind something |

Two small helpers use them:

- `note[..]`: a source line or aside under a figure, smaller and in `soft`.
- `boxed[..]`, `boxed(accent: true)[..]`: a hairline box for a key sentence
  beside a figure; the red one is for the single point to take away.

### Readable charts on a projector

Gridlines in the dark variant are as bright as the data, and minor ticks blur
into dotted edges at slide size. For lilaq charts, turn both off once per deck;
a chart that needs a grid can still pass its own `grid:`:

```typst
#import "@preview/lilaq:0.6.0" as lq

#let chart-readability(body) = {
  show: lq.set-grid(stroke: none, stroke-sub: none)
  show: lq.set-tick(shorten-sub: 100%)
  body
}
#show: chart-readability
```

Also draw the frame only on two sides, and let the slide show through:
`show: lq.set-diagram(fill: none, xaxis: (mirror: false), yaxis: (mirror: false))`.
Fix contrast, clutter and labels before polish, and keep tick numbers in the
maths font.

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
  manual.typ               A4 documents: manuals, handouts, notes
  report.typ               A4 reports, red or blue
  question-paper.typ       question papers in the college's format
  themes/kjsit.typ         theme index, imported as `kjsit.charcoal`
  themes/charcoal.typ      the theme
  themes/teaching.typ      teaching slides for lectures, imported as `kjsit.teaching`
assets/                    official logos, plus their white and faint copies
demo-charcoal.typ          project-review demo, dark
demo-charcoal-light.typ    project-review demo, light
demo-content.typ           slides shared by the two project-review demos
demo-lecture.typ           lecture demo
demo-manual.typ            A4 manual demo
demo-teaching.typ          teaching slides demo
demo-report.typ            report demo, red
demo-report-blue.typ       report demo, blue
demo-report-content.typ    chapters shared by the two report demos
demo-report.bib            the report demos' references
demo-question-paper.typ    question-paper demo
previews/                  rendered demos: one PDF and one contact sheet each
tools/build-previews.py    rebuilds previews/
AGENTS.md                  notes for AI coding agents working on the templates
LICENSE, NOTICE            Apache 2.0, and what it does not cover
```

The demos sit at the top level because Typst only reads files under the
compiled file's folder unless you pass `--root`.

### Rebuilding the previews

After changing a template or a demo, run:

```bash
python tools/build-previews.py
```

It needs the `typst` CLI (0.15+) and Pillow (`pip install pillow`). Rebuilding
unchanged sources gives byte-identical files, so `git status` shows exactly
which previews a change affected.

## Licence

Apache License 2.0: see [`LICENSE`](LICENSE). [`NOTICE`](NOTICE) credits the
report's origin (bean-upm, MIT) and the slide layouts it follows, and notes that
the fonts and the institute's logos are not covered by this licence.
