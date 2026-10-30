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

#let _watermark(body, size: 220pt) = text(
  font: heading-font,
  size: size,
  fill: rgb(0, 0, 0, 0),
  stroke: 1pt + paper.transparentize(90%),
  body,
)

// Title and ending slides: the full "KJSIT" in outline in the bottom-right
// corner, and
// The Edge along the bottom left.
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

  let header(self) = {
    set std.align(bottom)
    pad(x: 52pt, bottom: 16pt, {
      text(font: heading-font, size: 28pt, fill: paper, utils.call-or-display(
        self,
        self.store.title,
      ))
      v(8pt, weak: true)
      edge-bar(length: 64pt, thickness: 4pt, tip: 30%)
    })
  }
  let footer(self) = {
    set std.align(horizon)
    set text(size: 10pt, fill: soft)
    pad(x: 52pt, bottom: 6pt, grid(
      columns: (auto, 1fr, auto),
      column-gutter: 14pt,
      align: horizon,
      seal-light-on-dark(self, height: 24pt, size: 10pt),
      {
        short-title-of(self)
        h(8pt)
        text(fill: vitality-red, sym.bar.v)
        h(8pt)
        utils.display-current-heading(level: 1, numbered: false)
      },
      text(fill: paper, weight: "medium", slide-count),
    ))
  }
  let self = utils.merge-dicts(self, config-page(header: header, footer: footer))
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

#let new-section-slide(config: (:), level: 1, numbered: false, body) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-page(
        margin: (x: 60pt, y: 44pt),
        header: none,
        footer: none,
        background: place(right + horizon, dx: 20pt, _watermark(section-number())),
      ),
    )
    let content = std.align(horizon, {
      text(size: 14pt, fill: vitality-red, tracking: .14em, upper[Section #section-number()])
      v(10pt)
      text(font: heading-font, size: 44pt, fill: paper, utils.display-current-heading(
        level: level,
        numbered: numbered,
        style: auto,
      ))
      v(16pt)
      edge-bar(length: 120pt, thickness: 5pt, tip: 30%)
      body
    })
    touying-slide(self: self, content)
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
