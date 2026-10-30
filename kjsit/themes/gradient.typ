// KJSIT "Gradient" theme.
//
// Modelled on buaa-unofficial-gradient: Power Red to Vitality Red sweeps on
// the cover, outline and section slides, with plain white content slides.
// The logo always sits on white, never on the gradient, as the brand asks.

#import "@preview/touying:0.8.0": *
#import "../brand.typ": *

#let sweep = gradient.linear(power-red, vitality-red, angle: 20deg)
#let fade = gradient.linear(
  (power-red, 0%),
  (vitality-red, 45%),
  (vitality-red.lighten(70%), 75%),
  (paper, 100%),
)

// Huge outlined letters used as a watermark on the gradient.
#let _watermark(body, size: 190pt) = text(
  font: heading-font,
  size: size,
  fill: rgb(0, 0, 0, 0),
  stroke: 1.2pt + paper.transparentize(78%),
  body,
)

#let _logo-strip(self, height: 64pt) = block(
  width: 100%,
  height: height,
  inset: (x: 44pt),
  spacing: 0pt,
  std.align(horizon, cover-logos(self, height: 36pt)),
)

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
    set std.align(top)
    pad(top: 18pt, grid(
      columns: (1fr, auto),
      align: horizon,
      block(width: 100%, height: 40pt, fill: fade, inset: (left: 44pt), std.align(
        horizon,
        text(font: heading-font, size: 24pt, fill: paper, utils.call-or-display(
          self,
          self.store.title,
        )),
      )),
      pad(x: 24pt, {
        set image(height: 28pt)
        logo-dark-on-light(self, size: 11pt)
      }),
    ))
  }
  let footer(self) = {
    set std.align(bottom)
    set text(size: 10pt, fill: cool-gray)
    pad(x: 44pt, bottom: 12pt, {
      block(width: 100%, height: 2pt, fill: fade, spacing: 6pt)
      grid(
        columns: (1fr, auto),
        short-title-of(self), text(fill: power-red, weight: "medium", slide-count),
      )
    })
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
      config-page(margin: 0pt, header: none, footer: none),
    )
    let info = self.info + args.named()
    let body = grid(
      rows: (auto, 58%, 1fr),
      _logo-strip(self, height: 72pt),
      grid.cell(fill: sweep, inset: (x: 56pt), {
        place(right + horizon, dx: 86pt, _watermark[KJSIT])
        std.align(horizon, {
          text(font: heading-font, size: 38pt, fill: paper, info.title)
          if info.subtitle != none {
            v(8pt)
            text(size: 20pt, fill: paper.darken(6%), info.subtitle)
          }
        })
      }),
      pad(x: 56pt, std.align(horizon, {
        let sep = [ #h(.6em) | #h(.6em) ]
        text(size: 16pt, fill: power-red, weight: "medium", authors-of(info).join([, ]))
        set text(size: 13pt, fill: cool-gray)
        linebreak()
        (info.at("department", default: none), info.institution)
          .filter(x => x != none)
          .join(sep)
        if info.date != none or extra != none {
          linebreak()
          (if info.date != none { utils.display-info-date(self) }, extra)
            .filter(x => x != none)
            .join(sep)
        }
      })),
    )
    touying-slide(self: self, body)
  },
)

/// Table of contents: gradient panel on the left, numbered sections on the
/// right.
#let outline-slide(config: (:), title: [Outline]) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(margin: 0pt, header: none, footer: none),
    )
    let body = grid(
      columns: (34%, 1fr),
      rows: 100%,
      grid.cell(fill: sweep, inset: (x: 40pt), {
        invisible-heading(self.slide-level, title)
        place(bottom + left, dx: -50pt, dy: 30pt, _watermark(size: 150pt)[KJ])
        std.align(horizon, text(font: heading-font, size: 40pt, fill: paper, title))
      }),
      pad(x: 56pt, std.align(horizon, context {
        let sections = query(heading.where(level: 1, outlined: true))
        set text(size: 22pt)
        stack(spacing: 16pt, ..sections.enumerate().map(((i, s)) => link(
          s.location(),
          grid(
            columns: (30pt, 1fr),
            column-gutter: 14pt,
            align: horizon,
            circle(radius: 15pt, fill: sweep, std.align(center + horizon, text(
              size: 14pt,
              fill: paper,
              weight: "medium",
              str(i + 1),
            ))),
            text(fill: dark-gray, s.body),
          ),
        )))
      })),
    )
    touying-slide(self: self, body)
  },
)

#let new-section-slide(config: (:), level: 1, numbered: false, body) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-page(margin: 0pt, header: none, footer: none),
    )
    let content = grid(
      rows: (auto, 1fr, 64pt),
      _logo-strip(self),
      grid.cell(fill: sweep, inset: (x: 56pt), {
        place(right + horizon, dx: 96pt, _watermark(section-number()))
        std.align(horizon, grid(
          columns: (auto, auto),
          column-gutter: 28pt,
          align: horizon,
          text(font: heading-font, size: 72pt, fill: paper, section-number()),
          text(font: heading-font, size: 36pt, fill: paper, utils.display-current-heading(
            level: level,
            numbered: numbered,
            style: auto,
          )),
        ))
      }),
      [],
    )
    touying-slide(self: self, content + body)
  },
)

#let focus-slide(config: (:), body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config,
    config-common(freeze-slide-counter: true),
    config-page(fill: sweep, margin: 60pt, header: none, footer: none),
  )
  touying-slide(
    self: self,
    setting: it => std.align(center + horizon, text(
      font: heading-font,
      size: 40pt,
      fill: paper,
      it,
    )),
    body,
  )
})

#let ending-slide(config: (:), title: [Thank you], body) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(margin: 0pt, header: none, footer: none),
    )
    let content = grid(
      rows: (auto, 1fr, 64pt),
      _logo-strip(self),
      grid.cell(fill: sweep, {
        invisible-heading(self.slide-level, title)
        place(right + horizon, dx: 30pt, _watermark[KJSIT])
        std.align(center + horizon, {
          text(font: heading-font, size: 48pt, fill: paper, title)
          if body != [] {
            v(8pt)
            text(size: 18pt, fill: paper, body)
          }
        })
      }),
      pad(x: 44pt, std.align(horizon, text(size: 12pt, fill: cool-gray, {
        authors-of(self.info).join([, ])
        h(1fr)
        utils.display-info-date(self)
      }))),
    )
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

/// KJSIT Gradient theme.
#let gradient-theme(
  aspect-ratio: "16-9",
  align: top,
  title: self => utils.display-current-heading(depth: self.slide-level),
  ..args,
  body,
) = {
  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      header-ascent: 0pt,
      footer-descent: 0pt,
      margin: (top: 84pt, bottom: 48pt, x: 52pt),
    ),
    config-common(
      slide-fn: slide,
      notes-fn: notes,
      new-section-slide-fn: new-section-slide,
    ),
    config-methods(
      init: (self: none, body) => brand-init(self: self, body),
      alert: utils.alert-with-primary-color,
    ),
    config-colors(
      primary: power-red,
      primary-light: vitality-red,
      secondary: cool-gray,
      tertiary: dark-gray,
      neutral-lightest: paper,
      neutral-darkest: dark-gray,
    ),
    config-info(institution: [K J Somaiya Institute of Technology]),
    config-store(align: align, title: title),
    ..args,
  )
  body
}
