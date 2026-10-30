// KJSIT "Charcoal" theme.
//
// A dark variation in the spirit of touying-au-community: Pantone Dark Gray
// canvas, white text, red used sparingly as The Edge and accents. Good for
// auditoriums and projectors that wash out light slides. Pass the brand's
// reverse (white) logo as `logo-light`; otherwise `logo` goes on a white patch.

#import "@preview/touying:0.8.0": *
#import "../brand.typ": *

#let canvas = dark-gray
#let soft = paper.darken(30%)

// Deck progress line, after Crimson: Vitality Red over a faint white track.
#let _progress(height: 4pt) = components.progress-bar(
  height: height,
  vitality-red,
  paper.transparentize(86%),
)

// The title, agenda and end slides follow touying-au-community: one large,
// faint device on a quiet canvas, text on the left.

// "KJSIT" drawn in outline, as background art.
#let _outline-name(size, ..edges) = text(
  font: heading-font,
  size: size,
  ..edges,
  fill: rgb(0, 0, 0, 0),
  stroke: 1.2pt + paper.transparentize(84%),
)[KJSIT]

// The slide number in a red block at the bottom-right corner. Place it from
// a footer, not the background: the background is laid out before the slide
// counter steps, so it would show the previous slide's number.
// The deck date as "31 October 2026", or none without `config-info(date)`.
#let _date(self) = {
  let date = self.info.at("date", default: none)
  if type(date) == datetime { date.display("[day padding:none] [month repr:long] [year]") } else { date }
}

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

  // Edge-style title row: a red tick, the title, the section name on the right.
  let header(self) = {
    // The progress line, in the header for the same reason as `_page-block`.
    place(top, block(width: 100%, _progress()))
    set std.align(bottom)
    pad(x: 52pt, bottom: 18pt, grid(
      columns: (auto, 1fr, auto),
      column-gutter: 12pt,
      align: horizon,
      edge-tick(height: 26pt, width: 5pt, fill: vitality-red),
      text(font: heading-font, size: 28pt, fill: paper, utils.call-or-display(
        self,
        self.store.title,
      )),
      text(size: 10pt, fill: soft, tracking: .08em, upper(
        utils.display-current-heading(level: 1, numbered: false),
      )),
    ))
  }
  let footer(self) = {
    set std.align(horizon)
    set text(size: 10pt, fill: soft)
    // Right padding clears the page-number block.
    pad(left: 52pt, right: 84pt, bottom: 12pt, grid(
      columns: (auto, 1fr),
      column-gutter: 14pt,
      align: horizon,
      seal-light-on-dark(self, height: 24pt, size: 10pt),
      {
        short-title-of(self)
        // With `show-date: true`, the deck date follows the title.
        if self.store.show-date and _date(self) != none {
          h(8pt)
          text(fill: vitality-red, sym.bar.v)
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
/// A faint seal sits at the right when `config-info` has
/// `cover-seal: image(..)` (the demo uses `assets/favicon-ghost.svg`).
#let title-slide(config: (:), extra: none, ..args) = touying-slide-wrapper(
  self => {
    let seal = self.info.at("cover-seal", default: none)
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
            place(right + horizon, dx: -48pt, {
              set image(height: 440pt)
              seal
            })
          }
          place(bottom + left, rect(width: 22pt, height: 72pt, fill: power-red))
          place(bottom + left, edge-bar(length: 150pt, thickness: 10pt, tip: 24pt, tip-first: false))
        },
      ),
    )
    let info = self.info + args.named()
    let body = grid(
      rows: (auto, 1fr),
      // Identity top left, Trust mark top right.
      cover-logos(self, height: 42pt, dark: true),
      std.align(horizon, block(width: 64%, {
        text(font: heading-font, size: 40pt, fill: paper, info.title)
        if info.subtitle != none {
          v(8pt)
          text(size: 20pt, fill: soft, info.subtitle)
        }
        v(24pt)
        edge-bar(length: 56pt, thickness: 5pt, tip: 40%)
        v(24pt)
        set text(size: 15pt, fill: paper)
        authors-of(info).join([ #h(.4em)·#h(.4em) ])
        set text(size: 12pt, fill: soft)
        linebreak()
        (
          info.at("department", default: none),
          if info.date != none { utils.display-info-date(self) },
          extra,
        )
          .filter(x => x != none)
          .join([ #h(.4em)·#h(.4em) ])
      })),
    )
    touying-slide(self: self, body)
  },
)

// Section slide title sizes to try, largest first. Below the last one the
// title may overflow rather than become unreadable.
#let _title-sizes = (44pt, 40pt, 36pt, 32pt, 28pt, 24pt, 20pt)

#let _section-head(eyebrow, title, size, line, hyphenate: false) = {
  text(size: 14pt, fill: vitality-red, tracking: .14em, upper(eyebrow))
  v(10pt)
  text(font: heading-font, size: size, fill: paper, hyphenate: hyphenate, title)
  v(20pt)
  line
}

// The eyebrow, title and progress line at the largest title size that fits
// the available space, centred vertically in it.
#let _fit-head(level) = context {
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
          _section-head(eyebrow, title, size, block(height: 4pt), hyphenate: hyphenate),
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
      _section-head(eyebrow, title, size, _progress(), hyphenate: hyphenate),
    ))
  })
}

// Section slides follow the Brand Centre's Edge example 3: a rail down the
// right edge with a step at the top. The outlined number sits in its own left
// column and the title, with Crimson's progress line, beside it, so the two
// never overlap.
#let new-section-slide(config: (:), level: 1, numbered: false, body) = touying-slide-wrapper(
  self => {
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
          stroke: 1pt + paper.transparentize(84%),
          section-number(),
        ),
        _fit-head(level),
      ))
    }
    touying-slide(self: self, content + body)
  },
)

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
#let _mosaic = {
  let size = 30pt
  let word = text(
    font: heading-font,
    size: size,
    tracking: .06em,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    fill: paper.transparentize(86%),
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
/// white logo centred on it.
#let ending-slide(config: (:), title: [Thank you], body) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(margin: 0pt, header: none, footer: none, background: none),
    )
    let top-half = block(width: 100%, height: 100%, clip: true, {
      _mosaic
      // The fade: the mosaic shows fully at both edges and not at all in the
      // middle, where the message sits.
      place(top + left, rect(
        width: 100%,
        height: 100%,
        stroke: none,
        fill: gradient.linear(
          (canvas.transparentize(100%), 0%),
          (canvas, 50%),
          (canvas.transparentize(100%), 100%),
        ),
      ))
      place(center + horizon, block(width: 60%, {
        set std.align(center)
        invisible-heading(self.slide-level, title)
        text(font: heading-font, size: 40pt, fill: paper, title)
        if body != [] and body != none {
          v(8pt)
          text(size: 14pt, fill: soft, body)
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
#let agenda-slide(config: (:), title: [Agenda]) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config,
    config-page(
      margin: (x: 60pt, top: 48pt, bottom: 64pt),
      header: none,
      footer: {
        pad(left: 60pt, right: 84pt, bottom: 12pt, std.align(
          horizon,
          seal-light-on-dark(self, height: 22pt, size: 10pt),
        ))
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
    let items(size) = block(width: 55%, stack(
      spacing: size * .55,
      ..sections
        .enumerate()
        .map(((i, s)) => block(par(leading: .3em, link(s.location(), text(
          font: heading-font,
          size: size,
          fill: if i + 1 == current { paper } else { paper.transparentize(62%) },
          s.body,
        ))))),
    ))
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
    invisible-heading(self.slide-level, title)
    place(top + right, _outline-name(130pt, bottom-edge: "descender"))
    grid(rows: 100%, columns: 100%, align: horizon, list)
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

/// KJSIT Charcoal theme (dark).
///
/// - show-date (bool): show the deck date after the title in the footer of
///   every content slide.
#let charcoal-theme(
  aspect-ratio: "16-9",
  align: top,
  title: self => utils.display-current-heading(depth: self.slide-level),
  show-date: false,
  ..args,
  body,
) = {
  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      fill: canvas,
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
      init: (self: none, body) => brand-init(self: self, dark: true, body),
      alert: (self: none, it) => text(fill: vitality-red, it),
    ),
    config-colors(
      primary: vitality-red,
      primary-dark: power-red,
      secondary: soft,
      tertiary: power-red,
      neutral-lightest: canvas,
      neutral-darkest: paper,
    ),
    config-info(institution: [K J Somaiya Institute of Technology]),
    config-store(align: align, title: title, show-date: show-date),
    ..args,
  )
  body
}
