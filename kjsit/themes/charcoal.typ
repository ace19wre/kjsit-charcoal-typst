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

// Title and ending slides: the full "KJSIT" in outline in the bottom-right
// corner, and The Edge along the bottom left.
#let _cover-background = {
  place(right + bottom, dx: -12pt, dy: -56pt, text(
    font: heading-font,
    size: 200pt,
    fill: rgb(0, 0, 0, 0),
    stroke: 1.2pt + paper.transparentize(78%),
  )[KJSIT])
  place(left + bottom, edge-bar(length: 46%, thickness: 10pt, tip: 22%))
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

  // Edge-style title row: a red tick, the title, the section name on the right.
  let header(self) = {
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
      short-title-of(self),
    ))
  }
  // The progress line along the top; The Edge along the bottom, with the
  // slide number in a red block.
  let background = {
    place(top, block(width: 100%, _progress()))
    place(bottom + left, edge-bar(length: 100%, thickness: 6pt, tip: 9%))
    place(bottom + right, block(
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
  }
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

#let title-slide(config: (:), extra: none, ..args) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(
        margin: (x: 60pt, top: 40pt, bottom: 44pt),
        header: none,
        footer: none,
        background: _cover-background,
      ),
    )
    let info = self.info + args.named()
    let body = grid(
      rows: (auto, 1fr, auto),
      cover-logos(self, height: 42pt, dark: true),
      std.align(horizon, block(width: 78%, {
        text(font: heading-font, size: 40pt, fill: paper, info.title)
        if info.subtitle != none {
          v(10pt)
          text(size: 20pt, fill: soft, info.subtitle)
        }
      })),
      {
        set text(size: 15pt, fill: paper)
        authors-of(info).join([ #h(.4em)·#h(.4em) ])
        set text(size: 12pt, fill: soft)
        linebreak()
        (
          info.at("department", default: none),
          info.institution,
          if info.date != none { utils.display-info-date(self) },
          extra,
        )
          .filter(x => x != none)
          .join([ #h(.4em)·#h(.4em) ])
      },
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

#let ending-slide(config: (:), title: [Thank you], body) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(
        margin: (x: 60pt, y: 44pt),
        header: none,
        footer: none,
        background: _cover-background,
      ),
    )
    let content = std.align(horizon, {
      invisible-heading(self.slide-level, title)
      text(font: heading-font, size: 52pt, fill: paper, title)
      v(12pt)
      text(size: 18pt, fill: soft, body)
    })
    touying-slide(self: self, content)
  },
)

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
#let charcoal-theme(
  aspect-ratio: "16-9",
  align: top,
  title: self => utils.display-current-heading(depth: self.slide-level),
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
    config-store(align: align, title: title),
    ..args,
  )
  body
}
