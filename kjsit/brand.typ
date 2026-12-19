// KJSIT brand primitives used by the Charcoal theme.
//
// Colours, fonts and "The Edge" graphic device follow the Somaiya Brand Centre
// (https://brand.somaiya.edu.in/en/design-centre). Keep the official logo
// artwork untouched: the theme only ever places it, never redraws it.

#import "@preview/touying:0.8.0": *

// ---------------------------------------------------------------------------
// Palette
// ---------------------------------------------------------------------------

// Primary palette: use these for everything except charts.
#let power-red = rgb("#B7202E")
#let vitality-red = rgb("#ED1C24")
#let cool-gray = rgb("#58595B")
#let dark-gray = rgb("#231F20")
#let paper = rgb("#FFFFFF")

// Quiet tints derived from the primary palette, for panels and table stripes.
#let red-tint = power-red.lighten(92%)
#let gray-tint = cool-gray.lighten(90%)

// Secondary palette: the brand reserves these for graphs and infographics.
#let orange = rgb("#F58220")
#let light-brown = rgb("#A25723")
#let yellow = rgb("#FFCB05")
#let dark-brown = rgb("#603312")
#let ayurvihar-green = rgb("#00973D")
#let trust-blue = rgb("#004A9C")
#let link-blue = rgb("#006699")
#let deep-blue = rgb("#004466")

/// Ordered series colours for charts (CeTZ, lilaq, ...).
#let chart-colors = (
  power-red,
  trust-blue,
  orange,
  ayurvihar-green,
  yellow,
  light-brown,
  link-blue,
  dark-brown,
)

/// Series colours for each variant, in order: only colours that stand out on
/// that canvas (WCAG contrast of at least 3:1), with red kept out of the first
/// three so that it doesn't single out a series by accident.
/// On Dark Gray: Vitality Red replaces Power Red, which is too dark there.
#let chart-colors-dark = (orange, ayurvihar-green, yellow, vitality-red, light-brown)
/// On white.
#let chart-colors-light = (trust-blue, light-brown, ayurvihar-green, power-red, link-blue, dark-brown)

// ---------------------------------------------------------------------------
// Type
// ---------------------------------------------------------------------------

// Marcellus for headings (single weight: never bold it), Fira Sans for body.
// Marcellus has only old-style figures, and its 1 and 0 look like I and O, so
// "L11" reads "LII". Digits come from Fira Sans (lining figures); the letters
// stay Marcellus.
#let heading-font = ((name: "Fira Sans", covers: regex("[0-9]")), "Marcellus", "Libertinus Serif")
#let body-font = ("Fira Sans", "Segoe UI", "Libertinus Serif")
#let mono-font = ("DejaVu Sans Mono",)

// ---------------------------------------------------------------------------
// The Edge
// ---------------------------------------------------------------------------

/// A bar of The Edge: Power Red with a short Vitality Red tip.
///
/// - length (length, relative): along the bar.
/// - thickness (length): across the bar.
/// - dir (direction): `ltr` for horizontal, `ttb` for vertical.
/// - tip (length, relative): length of the Vitality Red tip; `0pt` for none.
/// - tip-first (bool): tip at the left/top end instead of the right/bottom.
#let edge-bar(
  length: 100%,
  thickness: 10pt,
  dir: ltr,
  tip: 18%,
  tip-first: true,
) = {
  let tracks = (tip, 1fr)
  let fills = (vitality-red, power-red)
  if not tip-first {
    tracks = tracks.rev()
    fills = fills.rev()
  }
  let cells = fills.map(f => rect(width: 100%, height: 100%, fill: f, stroke: none))
  if dir == ltr {
    block(width: length, height: thickness, spacing: 0pt, grid(
      columns: tracks,
      rows: 100%,
      ..cells,
    ))
  } else {
    block(width: thickness, height: length, spacing: 0pt, grid(
      columns: 100%,
      rows: tracks,
      ..cells,
    ))
  }
}

/// A small Edge marker placed before headings, like the Brand Centre's own
/// section titles.
#let edge-tick(height: 1em, width: .22em, fill: power-red) = box(
  width: width,
  height: height,
  fill: fill,
  baseline: 15%,
)

// ---------------------------------------------------------------------------
// Identity
// ---------------------------------------------------------------------------

/// Plain typeset fallback used until the official logo file is supplied.
/// It is only the institute's name in the brand typeface, not logo art.
#let wordmark(fill: dark-gray, accent: power-red, size: 1em) = {
  set text(font: heading-font, fill: fill, size: size, weight: "regular")
  set par(leading: .25em, spacing: 0pt)
  box(grid(
    columns: 2,
    column-gutter: .35em,
    align: horizon,
    box(width: .14em, height: 1.9em, fill: accent),
    {
      text(1.05em)[K J Somaiya]
      linebreak()
      text(.56em, tracking: .08em, upper[Institute of Technology])
    },
  ))
}

/// The logo for light backgrounds: `info.logo`, else the wordmark.
#let logo-dark-on-light(self, size: 1em) = {
  if self.info.at("logo", default: none) != none {
    self.info.logo
  } else {
    wordmark(size: size)
  }
}

/// The logo for dark or red backgrounds, in order of preference:
/// `info.logo-light` (the brand's reverse identity); `info.logo` on a white
/// patch, which the brand allows on any background; a white wordmark.
///
/// - inset (length): white space around the logo on the patch.
#let logo-light-on-dark(self, size: 1em, inset: 4pt) = {
  if self.info.at("logo-light", default: none) != none {
    self.info.logo-light
  } else if self.info.at("logo", default: none) != none {
    box(fill: paper, inset: inset, self.info.logo)
  } else {
    wordmark(size: size, fill: paper, accent: paper)
  }
}

/// Top row of a cover slide: the KJSIT logo on the left and, when
/// `info.trust-logo` is given, the Somaiya Trust mark on the right.
///
/// - height (length): logo height.
/// - dark (bool): the row sits on a dark background.
#let cover-logos(self, height: 40pt, dark: false) = {
  set image(height: height)
  grid(
    columns: (auto, 1fr, auto),
    align: horizon,
    if dark {
      logo-light-on-dark(self, size: height * .38, inset: height * .2)
    } else {
      logo-dark-on-light(self, size: height * .38)
    },
    [],
    {
      set image(height: height * .9)
      self.info.at("trust-logo", default: none)
    },
  )
}

/// The seal alone (`info.seal`), for spots too small for the full logo.
#let seal-of(self, height: 16pt) = {
  set image(height: height)
  self.info.at("seal", default: none)
}

/// The seal for dark backgrounds: `info.seal-light`, else the full logo
/// treatment of `logo-light-on-dark`.
#let seal-light-on-dark(self, height: 16pt, size: 1em) = {
  set image(height: height)
  if self.info.at("seal-light", default: none) != none {
    self.info.seal-light
  } else {
    logo-light-on-dark(self, size: size)
  }
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

/// Normalise `info.author` / `info.authors` into an array.
/// Whether an info value is missing or blank: `none`, `""`, `[]` or spaces.
#let is-blank(x) = {
  if x == none { return true }
  let s = if type(x) == str { x } else { utils.markup-text(x) }
  s == none or s.trim() == ""
}

/// Normalise `info.author` / `info.authors` into an array, dropping blank
/// names.
#let authors-of(info) = {
  let a = info.at("authors", default: info.at("author", default: none))
  let list = if a == none { () } else if type(a) == array { a } else { (a,) }
  list.filter(x => not is-blank(x))
}

/// Short title for footers.
#let short-title-of(self) = if self.info.short-title == auto {
  self.info.title
} else {
  self.info.short-title
}

/// The 1-based index of the current section, counted from outlined level-1
/// headings so it works whether or not headings are numbered.
#let section-index() = {
  let here-page = here().page()
  query(heading.where(level: 1, outlined: true))
    .filter(h => h.location().page() <= here-page)
    .len()
}

/// Number of outlined sections in the deck.
#let section-total() = query(heading.where(level: 1, outlined: true)).len()

/// `01`, `02`, ... for the current section.
#let section-number(digits: 2) = context {
  let n = str(section-index())
  "0" * calc.max(0, digits - n.len()) + n
}

/// "7 / 24" slide counter.
#let slide-count = context (
  utils.slide-counter.display() + " / " + utils.last-slide-number
)

/// Hide a heading so `display-current-heading` still finds slide titles on
/// slides that draw their own title.
#let invisible-heading(level, body) = place(hide(heading(
  level: level,
  body,
  bookmarked: false,
  outlined: false,
  numbering: none,
)))

// Set by `brand-init` so shared components can adapt to a dark canvas.
#let _dark = state("kjsit-dark", false)

/// Typography and element styling shared by both variants.
///
/// - dark (bool): styles for a dark canvas.
#let brand-init(self: none, dark: false, size: 21pt, body) = {
  let ink = if dark { paper } else { dark-gray }
  let soft = if dark { paper.darken(25%) } else { cool-gray }
  let accent = if dark { vitality-red } else { power-red }

  _dark.update(dark)
  set text(font: body-font, size: size, fill: ink, lang: "en", region: "IN")
  set par(justify: false, leading: .62em)
  show heading: set text(font: heading-font, weight: "regular")
  show heading.where(level: 3): set text(fill: accent, size: 1.05em)
  show heading.where(level: 4): set text(fill: soft, size: 1em)
  show strong: set text(weight: "medium")

  set list(marker: (
    text(fill: accent, size: .62em, baseline: -.12em, sym.square.filled),
    text(fill: soft, sym.dash.en),
  ))
  set enum(numbering: n => text(fill: accent, weight: "medium", str(n) + "."))

  show link: it => if type(it.dest) == str {
    set text(fill: if dark { paper } else { link-blue })
    underline(offset: 2pt, it)
  } else { it }

  show raw: set text(font: mono-font)
  show raw.where(block: true): it => block(
    width: 100%,
    inset: (x: .8em, y: .6em),
    fill: if dark { paper.transparentize(92%) } else { gray-tint },
    stroke: (left: 3pt + accent),
    text(size: .78em, it),
  )

  set table(
    stroke: (x, y) => (
      bottom: if y == 0 { 1.5pt + accent } else { .5pt + soft.transparentize(60%) },
    ),
    fill: (_, y) => if y > 0 and calc.even(y) {
      if dark { paper.transparentize(94%) } else { gray-tint.lighten(40%) }
    },
    inset: (x: .6em, y: .45em),
  )
  show table.cell.where(y: 0): set text(weight: "medium", fill: accent)
  show table: set text(size: .82em)

  show figure.caption: set text(size: .7em, fill: soft)
  show footnote.entry: set text(size: .6em)
  show math.equation: set text(font: ("New Computer Modern Math",))

  body
}

/// A titled callout box in the brand colours:
/// `#callout(title: [Definition])[...]`. Colours adapt to the dark variant
/// unless given.
#let callout(
  title: none,
  fill: auto,
  accent: auto,
  ink: auto,
  body,
) = context {
  let dark = _dark.get()
  let fill = if fill != auto { fill } else if dark { paper.transparentize(92%) } else { red-tint }
  let accent = if accent != auto { accent } else if dark { vitality-red } else { power-red }
  let ink = if ink != auto { ink } else if dark { paper } else { dark-gray }
  block(
    width: 100%,
    breakable: false,
    stroke: (left: 4pt + accent),
    fill: fill,
    inset: (x: .8em, y: .65em),
    {
      if title != none {
        text(fill: accent, weight: "medium", title)
        v(.25em, weak: true)
      }
      text(fill: ink, size: .92em, body)
    },
  )
}

// ---- Figures -----------------------------------------------------------------
// Colours for your own figures (charts, diagrams, tables), read from the
// variant: neutral ink for shapes and text, one red for the element that
// matters. Call it inside `context`:
//
//   #let fig = context {
//     let c = fig-colors()
//     rect(stroke: .8pt + c.line, fill: c.fill)[#text(fill: c.accent)[this one]]
//   }
//
// Keys: `ink` (text and main marks), `soft` (secondary marks, axes, notes),
// `accent` (the one that matters), `line` (hairlines), `fill` (a faint panel).
#let fig-colors() = {
  let dark = _dark.get()
  (
    ink: if dark { paper } else { dark-gray },
    soft: if dark { paper.darken(28%) } else { cool-gray },
    accent: if dark { vitality-red } else { power-red },
    line: if dark { paper.transparentize(55%) } else { dark-gray.transparentize(45%) },
    fill: if dark { paper.transparentize(93%) } else { gray-tint.lighten(30%) },
  )
}

/// A source line or aside under a figure, smaller and quieter than the body:
/// `#note[Vercellis (2009), §12.2.]`
#let note(body) = context block(above: 10pt, text(size: .82em, fill: fig-colors().soft, body))

/// A hairline box for a key sentence beside a figure; `accent: true` draws it
/// in red, for the one point to take away.
#let boxed(body, accent: false) = context {
  let c = fig-colors()
  block(width: 100%, inset: 12pt, stroke: if accent { 1.5pt + c.accent } else { .8pt + c.line }, body)
}
