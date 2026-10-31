// KJSIT "Charcoal" theme, in dark (default) and light variants.
//
// Dark: Pantone Dark Gray canvas, white text, red used for The Edge and
// accents; good for auditoriums and projectors that wash out light slides.
// Light: white canvas, Dark Gray text, Power Red accents; good for printing
// and bright rooms. Pass the brand's reverse (white) logo as `logo-light` for
// dark backgrounds and the colour logo as `logo` for light ones.

#import "@preview/touying:0.8.0": *
#import "../brand.typ": *

// Colours per variant. Every colour below comes from here, so both variants
// share one set of layouts.
#let _palettes = (
  dark: (
    canvas: dark-gray,
    ink: paper,
    soft: paper.darken(30%),
    accent: vitality-red,
    // The unfilled part of the progress line.
    track: paper.transparentize(86%),
    // Outlined "KJSIT" and section numbers.
    outline: paper.transparentize(84%),
    mosaic: paper.transparentize(86%),
    // Agenda sections other than the current one.
    faded: paper.transparentize(62%),
  ),
  light: (
    canvas: paper,
    ink: dark-gray,
    soft: cool-gray,
    // Vitality Red is too harsh as text on white; it stays on Edge tips.
    accent: power-red,
    // Stronger than a straight inversion of dark: light greys wash out on
    // bright screens and projectors.
    track: dark-gray.transparentize(78%),
    outline: dark-gray.transparentize(50%),
    mosaic: dark-gray.transparentize(84%),
    faded: dark-gray.transparentize(45%),
  ),
)

#let _pal(self) = _palettes.at(self.store.variant)
#let _is-dark(self) = self.store.variant == "dark"

// Deck progress line, after Touying's University theme: the accent over a
// faint track.
#let _progress(pal, height: 4pt) = components.progress-bar(
  height: height,
  pal.accent,
  pal.track,
)

// The title, agenda and end slides follow touying-au-community: one large,
// faint device on a quiet canvas, text on the left.

// "KJSIT" drawn in outline, as background art.
#let _outline-name(pal, size, ..edges) = text(
  font: heading-font,
  size: size,
  ..edges,
  fill: rgb(0, 0, 0, 0),
  stroke: 1.2pt + pal.outline,
)[KJSIT]

// The seal for footers: white on dark, colour on light.
#let _footer-seal(self, height) = if _is-dark(self) {
  seal-light-on-dark(self, height: height, size: 10pt)
} else if self.info.at("seal", default: none) != none {
  seal-of(self, height: height)
} else {
  set image(height: height)
  logo-dark-on-light(self, size: 10pt)
}

// The deck date as "31 October 2026", or none without `config-info(date)`.
#let _date(self) = {
  let date = self.info.at("date", default: none)
  if type(date) == datetime { date.display("[day padding:none] [month repr:long] [year]") } else { date }
}

// The slide number in a red block at the bottom-right corner. Place it from
// a footer, not the background: the background is laid out before the slide
// counter steps, so it would show the previous slide's number.
#let _page-block = place(bottom + right, block(
  width: 58pt,
  height: 36pt,
  fill: power-red,
  std.align(center + horizon, text(
    font: body-font,
    size: 11pt,
    fill: paper,
    weight: "medium",
    slide-count,
  )),
))

// The label for section `n` from the theme's `section-numbering`: a numbering
// pattern ("1.") or a function (`n => [1.#n]`), or none for no label.
#let _section-label(self, n) = {
  let f = self.store.section-numbering
  if f == none { none } else if type(f) == str { numbering(f, n) } else { f(n) }
}

// Content-slide title sizes to try, largest first: a long title shrinks to
// stay within two lines at the full size, so it can't push off the top.
#let _slide-title-sizes = (28pt, 24pt, 21pt, 18pt)

// What the top-right corner of a content slide shows for the current section:
// - a label on the section heading (`= Long name <sec:neural-networks>`)
//   gives a short name, after the number when numbering is on;
// - otherwise the number when numbering is on;
// - otherwise the full section name.
#let _section-corner(self) = context {
  let section = utils.current-heading(level: 1)
  if section == none { return }
  let number = _section-label(self, section-index())
  if section.has("label") {
    let short = utils.short-heading(self: self, section)
    if number != none [#number#h(.5em)·#h(.5em)#short] else { short }
  } else if number != none {
    number
  } else {
    section.body
  }
}

#let slide(
  title: auto,
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  align: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  if align != auto { self.store.align = align }
  if title != auto { self.store.title = title }
  let pal = _pal(self)

  // Edge-style title row: a red tick, the title, the section name on the right.
  let header(self) = {
    // The progress line, in the header for the same reason as `_page-block`.
    place(top, block(width: 100%, _progress(pal)))
    set std.align(bottom)
    pad(x: 52pt, bottom: 18pt, grid(
      columns: (auto, 1fr, auto),
      column-gutter: 12pt,
      align: horizon,
      edge-tick(height: 26pt, width: 5pt, fill: pal.accent),
      layout(region => {
        let title = utils.call-or-display(self, self.store.title)
        let at(size) = text(font: heading-font, size: size, fill: pal.ink, title)
        // Two lines at the full size is the most the header has room for.
        let limit = measure(block(
          width: region.width,
          text(font: heading-font, size: 28pt)[x #linebreak() x],
        )).height
        let size = _slide-title-sizes.find(size => (
          measure(block(width: region.width, at(size))).height <= limit
        ))
        at(if size == none { _slide-title-sizes.last() } else { size })
      }),
      text(size: 10pt, fill: pal.soft, tracking: .08em, upper(_section-corner(self))),
    ))
  }
  let footer(self) = {
    set std.align(horizon)
    set text(size: 10pt, fill: pal.soft)
    // Right padding clears the page-number block.
    pad(left: 52pt, right: 84pt, bottom: 12pt, grid(
      columns: (auto, 1fr),
      column-gutter: 14pt,
      align: horizon,
      _footer-seal(self, 24pt),
      {
        short-title-of(self)
        // With `show-date: true`, the deck date follows the title.
        if self.store.show-date and _date(self) != none {
          h(8pt)
          text(fill: pal.accent, sym.bar.v)
          h(8pt)
          _date(self)
        }
      },
    ))
    _page-block
  }
  // The Edge along the bottom.
  let background = place(bottom + left, edge-bar(length: 100%, thickness: 6pt, tip: 9%))
  let self = utils.merge-dicts(self, config-page(
    header: header,
    footer: footer,
    background: background,
  ))
  let new-setting = body => {
    show: std.align.with(self.store.align)
    show: setting
    body
  }
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: new-setting,
    composer: composer,
    ..bodies,
  )
})

/// Title slide, with the small L of Edge example 2 in the bottom-left corner.
/// A faint seal sits at the right when `config-info` has `cover-seal` (dark;
/// the demo uses `assets/favicon-ghost.svg`) or `cover-seal-dark` (light;
/// `assets/favicon-ghost-dark.svg`). `config-info(guide: [..])` adds
/// "Guide: .." to the details line; it is left out when missing or blank.
#let title-slide(config: (:), extra: none, ..args) = touying-slide-wrapper(
  self => {
    let pal = _pal(self)
    let seal = self.info.at(if _is-dark(self) { "cover-seal" } else { "cover-seal-dark" }, default: none)
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(
        margin: (x: 60pt, top: 48pt, bottom: 40pt),
        header: none,
        footer: none,
        background: {
          if seal != none {
            // Sized for 16:9 (440pt on an 841.89pt-wide page) and scaled with
            // the page width, so other aspect ratios keep the same proportions.
            place(right + horizon, dx: -48pt, context {
              set image(height: 440pt * (page.width / 841.89pt))
              seal
            })
          }
          place(bottom + left, rect(width: 22pt, height: 72pt, fill: power-red))
          place(bottom + left, edge-bar(length: 150pt, thickness: 10pt, tip: 24pt, tip-first: false))
        },
      ),
    )
    let info = self.info + args.named()
    // Optional fields; blank values count as missing.
    let field(key) = {
      let v = info.at(key, default: none)
      if is-blank(v) { none } else { v }
    }
    let sep = [ #h(.4em)·#h(.4em) ]
    let course = (field("course"), field("course-code")).filter(x => x != none)
    let body = grid(
      rows: (auto, 1fr),
      // Identity top left, Trust mark top right.
      cover-logos(self, height: 42pt, dark: _is-dark(self)),
      std.align(horizon, block(width: 64%, {
        // Lecture context above the title: programme, then course and code.
        if field("programme") != none or course.len() > 0 {
          block(spacing: 0pt, {
            set par(leading: .5em)
            if field("programme") != none {
              text(size: 13pt, fill: pal.soft, tracking: .1em, upper(field("programme")))
              if course.len() > 0 { linebreak() }
            }
            if course.len() > 0 { text(size: 18pt, fill: pal.soft, course.join(sep)) }
          })
          v(20pt)
        }
        if field("module") != none {
          block(spacing: 0pt, text(size: 14pt, fill: pal.accent, tracking: .14em, upper(field("module"))))
          v(8pt)
        }
        text(font: heading-font, size: 40pt, fill: pal.ink, info.title)
        if info.subtitle != none {
          v(8pt)
          text(size: 20pt, fill: pal.soft, info.subtitle)
        }
        v(24pt)
        edge-bar(length: 56pt, thickness: 5pt, tip: 40%)
        v(24pt)
        // Blank names are dropped, and with none left the line goes too.
        let people = authors-of(info)
        set text(size: 15pt, fill: pal.ink)
        people.join([ #h(.4em)·#h(.4em) ])
        // A designation follows the names: "Name · Asst. Professor".
        if field("designation") != none and people.len() > 0 {
          text(fill: pal.soft)[#sep#field("designation")]
        }
        set text(size: 12pt, fill: pal.soft)
        if people.len() > 0 { linebreak() }
        // A blank guide counts as missing.
        let guide = info.at("guide", default: none)
        (
          info.at("department", default: none),
          if info.date != none { utils.display-info-date(self) },
          if not is-blank(guide) [Guide: #guide],
          extra,
        )
          .filter(x => x != none)
          .join([ #h(.4em)·#h(.4em) ])
        // The institution gets its own line: with a location it is long.
        if field("institution") != none {
          linebreak()
          field("institution")
        }
      })),
    )
    touying-slide(self: self, body)
  },
)

// Section slide title sizes to try, largest first. Below the last one the
// title may overflow rather than become unreadable.
#let _title-sizes = (44pt, 40pt, 36pt, 32pt, 28pt, 24pt, 20pt)


#let _section-head(pal, eyebrow, title, size, line, hyphenate: false) = {
  text(size: 14pt, fill: pal.accent, tracking: .14em, upper(eyebrow))
  v(10pt)
  text(font: heading-font, size: size, fill: pal.ink, hyphenate: hyphenate, title)
  v(20pt)
  line
}

// The eyebrow, title and progress line at the largest title size that fits
// the available space, centred vertically in it.
#let _fit-head(pal, level) = context {
  let heading = utils.current-heading(level: level)
  let title = if heading == none { [] } else { heading.body }
  let eyebrow = [Section #section-index() of #section-total()]
  let words = utils.markup-text(title).split(regex("\s+")).filter(w => w != "")
  layout(region => {
    let widest(size) = calc.max(0pt, ..words.map(w => measure(text(
      font: heading-font,
      size: size,
      w,
    )).width))
    // A size fits when the whole block fits the height and, unless words may
    // be hyphenated, its longest word fits the width. A plain 4pt block stands
    // in for the line.
    let fits(size, hyphenate) = (
      (hyphenate or widest(size) <= region.width)
        and measure(block(
          width: region.width,
          _section-head(pal, eyebrow, title, size, block(height: 4pt), hyphenate: hyphenate),
        )).height <= region.height
    )
    // Prefer no hyphenation; fall back to it only when some word is too wide
    // at every size.
    let size = _title-sizes.find(size => fits(size, false))
    let hyphenate = size == none
    if hyphenate { size = _title-sizes.find(size => fits(size, true)) }
    if size == none { size = _title-sizes.last() }
    std.align(horizon, block(
      width: 100%,
      _section-head(pal, eyebrow, title, size, _progress(pal), hyphenate: hyphenate),
    ))
  })
}

// Section slides follow the Brand Centre's Edge example 3: a rail down the
// right edge with a step at the top. The outlined number sits in its own left
// column and the title, with the progress line, beside it, so the two never
// overlap.
#let new-section-slide(config: (:), level: 1, numbered: false, body) = touying-slide-wrapper(
  self => {
    let pal = _pal(self)
    self = utils.merge-dicts(
      self,
      config,
      config-page(margin: 0pt, header: none, footer: none, background: none),
    )
    let content = {
      place(right, rect(width: 18pt, height: 100%, fill: power-red))
      place(top + right, rect(width: 44pt, height: 24%, fill: power-red))
      place(top + right, dx: -34pt, rect(width: 10pt, height: 8%, fill: vitality-red))
      // The inset keeps everything clear of the rail and its step.
      block(width: 100%, height: 100%, inset: (left: 60pt, right: 96pt, y: 52pt), grid(
        columns: (auto, 1fr),
        rows: 100%,
        column-gutter: 36pt,
        align: horizon,
        // bottom-edge includes the descender: Marcellus draws the tails of
        // 3, 4, 5, 7 and 9 below the baseline.
        text(
          font: heading-font,
          size: 170pt,
          bottom-edge: "descender",
          fill: rgb(0, 0, 0, 0),
          stroke: 1pt + pal.outline,
          if self.store.section-numbering == none { section-number() } else {
            context _section-label(self, section-index())
          },
        ),
        _fit-head(pal, level),
      ))
    }
    touying-slide(self: self, content + body)
  },
)

// Red in both variants, with white text.
#let focus-slide(config: (:), body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config,
    config-common(freeze-slide-counter: true),
    config-page(
      fill: power-red,
      margin: 64pt,
      header: none,
      footer: none,
      background: place(bottom + left, rect(width: 100%, height: 10pt, fill: vitality-red)),
    ),
  )
  touying-slide(
    self: self,
    setting: it => std.align(left + horizon, text(font: heading-font, size: 40pt, fill: paper, it)),
    body,
  )
})

// The end-slide mosaic: rows of faint "KJSIT", every other row shifted half
// a tile, like bricks.
#let _mosaic(pal) = {
  let size = 30pt
  let word = text(
    font: heading-font,
    size: size,
    tracking: .06em,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    fill: pal.mosaic,
  )[KJSIT]
  let y = 14pt
  for row in range(7) {
    let shift = if calc.odd(row) { -size * 1.9 } else { 0pt }
    place(top + left, dx: shift - 8pt, dy: y, box(
      width: 100% + size * 4,
      repeat(gap: size * .7, word),
    ))
    y += size * 1.12 + 6pt
  }
}

/// End slide. Top half: the KJSIT mosaic, fading out towards the middle, with
/// the message centred there. Bottom half: a solid Power Red ribbon with the
/// white logo centred on it, in both variants.
#let ending-slide(config: (:), title: [Thank you], body) = touying-slide-wrapper(
  self => {
    let pal = _pal(self)
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(margin: 0pt, header: none, footer: none, background: none),
    )
    let top-half = block(width: 100%, height: 100%, clip: true, {
      _mosaic(pal)
      // The fade: the mosaic shows fully at both edges and not at all in the
      // middle, where the message sits.
      place(top + left, rect(
        width: 100%,
        height: 100%,
        stroke: none,
        fill: gradient.linear(
          (pal.canvas.transparentize(100%), 0%),
          (pal.canvas, 50%),
          (pal.canvas.transparentize(100%), 100%),
        ),
      ))
      place(center + horizon, block(width: 60%, {
        set std.align(center)
        invisible-heading(self.slide-level, title)
        text(font: heading-font, size: 40pt, fill: pal.ink, title)
        if body != [] and body != none {
          v(8pt)
          text(size: 14pt, fill: pal.soft, body)
        }
      }))
    })
    let bottom-half = block(width: 100%, height: 100%, {
      rect(width: 100%, height: 100%, stroke: none, fill: power-red)
      // The white (reverse) logo, which the brand allows on Power Red.
      place(center + horizon, {
        set image(height: 76pt)
        logo-light-on-dark(self, size: 24pt, inset: 10pt)
      })
    })
    let content = grid(rows: (50%, 50%), columns: 100%, top-half, bottom-half)
    touying-slide(self: self, content)
  },
)

// Agenda sizes to try, largest first, so long agendas still fit.
#let _agenda-sizes = (36pt, 32pt, 28pt, 24pt, 21pt, 18pt, 16pt)

/// Agenda: every section, the current one (or the first, before any section)
/// bright and the rest faded. "KJSIT" sits in the top-right corner, in the
/// 40% of the width the list never uses. The bottom bar and page block match
/// the content slides.
///
/// - header (content, none): a visible heading, such as "Module 1 – Content".
/// - duration (content, none): shown under the list, such as `[4 hours]`.
/// Sections are numbered when the theme has `section-numbering`.
#let agenda-slide(config: (:), title: [Agenda], header: none, duration: none) = touying-slide-wrapper(self => {
  let pal = _pal(self)
  self = utils.merge-dicts(
    self,
    config,
    config-page(
      margin: (x: 60pt, top: 48pt, bottom: 64pt),
      header: none,
      footer: {
        pad(left: 60pt, right: 84pt, bottom: 12pt, std.align(horizon, _footer-seal(self, 22pt)))
        _page-block
      },
      background: place(bottom + left, edge-bar(length: 100%, thickness: 6pt, tip: 9%)),
    ),
  )
  let list = context {
    let sections = query(heading.where(level: 1, outlined: true))
    let current = calc.max(section-index(), 1)
    // Lines within an item sit closer than the items themselves, so a wrapped
    // name still reads as one entry.
    let name(i, s, size) = block(par(leading: .3em, link(s.location(), text(
      font: heading-font,
      size: size,
      fill: if i + 1 == current { pal.ink } else { pal.faded },
      s.body,
    ))))
    let items(size) = block(width: 55%, {
      if self.store.section-numbering == none {
        stack(spacing: size * .55, ..sections.enumerate().map(((i, s)) => name(i, s, size)))
      } else {
        // Numbers in their own column, so wrapped names stay aligned.
        grid(
          columns: (auto, 1fr),
          align: top,
          column-gutter: size * .6,
          row-gutter: size * .55,
          ..sections
            .enumerate()
            .map(((i, s)) => (
              text(
                font: heading-font,
                size: size,
                fill: if i + 1 == current { pal.accent } else { pal.faded },
                _section-label(self, i + 1),
              ),
              name(i, s, size),
            ))
            .flatten(),
        )
      }
      if not is-blank(duration) {
        v(size * .9)
        text(size: 13pt, fill: pal.soft, tracking: .12em, upper[Duration#h(.5em)·#h(.5em)#duration])
      }
    })
    layout(region => {
      let size = _agenda-sizes.find(size => (
        measure(width: region.width, items(size)).height <= region.height
      ))
      if size == none { size = _agenda-sizes.last() }
      items(size)
    })
  }
  // The full-height grid row gives the list a bounded height to fit and
  // centre in.
  let content = {
    invisible-heading(self.slide-level, if header != none { header } else { title })
    place(top + right, _outline-name(pal, 130pt, bottom-edge: "descender"))
    if header == none {
      grid(rows: 100%, columns: 100%, align: horizon, list)
    } else {
      // The heading in the content-slide title style, the list below it.
      grid(
        rows: (auto, 1fr),
        columns: 100%,
        block(width: 55%, grid(
          columns: (auto, 1fr),
          column-gutter: 12pt,
          align: horizon,
          edge-tick(height: 26pt, width: 5pt, fill: pal.accent),
          text(font: heading-font, size: 28pt, fill: pal.ink, header),
        )),
        std.align(horizon, list),
      )
    }
  }
  touying-slide(self: self, content)
})

#let notes(self: none, ..args) = touying-notes(
  self: self,
  header: self => pad(x: 32pt, y: 16pt, text(
    fill: paper,
    utils.display-current-heading(depth: self.slide-level),
  )),
  header-fill: power-red,
  fill: paper,
  ..args,
)

/// KJSIT Charcoal theme.
///
/// - variant (str): "dark" (default) or "light".
/// - show-date (bool): show the deck date after the title in the footer of
///   every content slide.
#let charcoal-theme(
  aspect-ratio: "16-9",
  align: top,
  title: self => utils.display-current-heading(depth: self.slide-level),
  variant: "dark",
  show-date: false,
  section-numbering: none,
  ..args,
  body,
) = {
  assert(variant in _palettes, message: "variant must be \"dark\" or \"light\"")
  // Touying copies `author` into the PDF metadata and fails on blank content
  // such as `author: []`, so blank names are cleared from `config-info` first.
  let clean(cfg) = {
    if type(cfg) != dictionary or "info" not in cfg { return cfg }
    let info = cfg.info
    for key in ("author", "authors") {
      if key not in info { continue }
      let a = info.at(key)
      if type(a) == array {
        info.insert(key, a.filter(x => not is-blank(x)))
      } else if is-blank(a) {
        let _ = info.remove(key)
      }
    }
    cfg.info = info
    cfg
  }
  let pal = _palettes.at(variant)
  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      fill: pal.canvas,
      header-ascent: 0pt,
      footer-descent: 0pt,
      margin: (top: 92pt, bottom: 48pt, x: 52pt),
    ),
    config-common(
      slide-fn: slide,
      notes-fn: notes,
      new-section-slide-fn: new-section-slide,
    ),
    config-methods(
      init: (self: none, body) => brand-init(self: self, dark: variant == "dark", body),
      alert: (self: none, it) => text(fill: pal.accent, it),
    ),
    config-colors(
      primary: pal.accent,
      primary-dark: power-red,
      secondary: pal.soft,
      tertiary: power-red,
      neutral-lightest: pal.canvas,
      neutral-darkest: pal.ink,
    ),
    config-store(
      align: align,
      title: title,
      variant: variant,
      show-date: show-date,
      section-numbering: section-numbering,
    ),
    ..args.pos().map(clean),
    ..args.named(),
  )
  body
}
