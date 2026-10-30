// KJSIT "Edge" theme.
//
// The most literal reading of the Somaiya brand: a white canvas framed by
// The Edge, the Power Red bars with a Vitality Red tip. Marcellus titles,
// Fira Sans body, identity at the top or bottom left.

#import "@preview/touying:0.8.0": *
#import "../brand.typ": *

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
    pad(bottom: 16pt, x: 52pt, grid(
      columns: (auto, 1fr, auto),
      column-gutter: 10pt,
      align: horizon,
      edge-tick(height: 26pt, width: 5pt),
      text(font: heading-font, size: 28pt, fill: dark-gray, utils.call-or-display(
        self,
        self.store.title,
      )),
      text(size: 10pt, fill: cool-gray, tracking: .06em, upper(
        utils.display-current-heading(level: 1, numbered: false),
      )),
    ))
  }
  let footer(self) = {
    set std.align(horizon)
    pad(bottom: 12pt, left: 52pt, right: 80pt, grid(
      columns: (auto, 1fr),
      column-gutter: 14pt,
      align: horizon,
      {
        set image(height: 30pt)
        logo-dark-on-light(self, size: 12pt)
      },
      text(size: 10pt, fill: cool-gray, short-title-of(self)),
    ))
  }
  let background = {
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

// Shared full-bleed layout for the title and ending slides.
#let _cover(self, info, main, extra) = grid(
  columns: (1fr, 29%),
  rows: 100%,
  pad(left: 52pt, right: 36pt, top: 36pt, bottom: 34pt, grid(
    rows: (auto, 1fr, auto),
    cover-logos(self, height: 44pt),
    std.align(horizon, main),
    {
      set text(size: 15pt)
      let people = authors-of(info)
      if people.len() > 0 {
        text(fill: dark-gray, weight: "medium", people.join([ #h(.4em)·#h(.4em) ]))
        linebreak()
      }
      set text(size: 13pt, fill: cool-gray)
      (info.at("department", default: none), info.institution)
        .filter(x => x != none)
        .join(linebreak())
      if info.date != none {
        linebreak()
        utils.display-info-date(self)
      }
    },
  )),
  block(width: 100%, height: 100%, fill: power-red, {
    place(top + left, rect(width: 9pt, height: 32%, fill: vitality-red))
    place(bottom + left, pad(28pt, text(size: 13pt, fill: paper, extra)))
  }),
)

#let title-slide(config: (:), extra: none, ..args) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(margin: 0pt, header: none, footer: none, background: none),
    )
    let info = self.info + args.named()
    let main = {
      edge-pill(width: 46pt, height: 13pt)
      v(18pt)
      text(font: heading-font, size: 40pt, fill: dark-gray, info.title)
      if info.subtitle != none {
        v(10pt)
        text(size: 20pt, fill: cool-gray, info.subtitle)
      }
    }
    touying-slide(self: self, _cover(self, info, main, extra))
  },
)

#let ending-slide(config: (:), title: [Thank you], extra: none, body) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(margin: 0pt, header: none, footer: none, background: none),
    )
    let main = {
      invisible-heading(self.slide-level, title)
      edge-pill(width: 46pt, height: 13pt)
      v(18pt)
      text(font: heading-font, size: 48pt, fill: dark-gray, title)
      v(10pt)
      text(size: 18pt, fill: cool-gray, body)
    }
    touying-slide(self: self, _cover(self, self.info, main, extra))
  },
)

#let new-section-slide(config: (:), level: 1, numbered: false, body) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-page(margin: 0pt, header: none, footer: none, background: none),
    )
    let content = grid(
      columns: (34%, 1fr),
      rows: 100%,
      block(width: 100%, height: 100%, fill: power-red, {
        place(top + right, rect(width: 9pt, height: 40%, fill: vitality-red))
        place(bottom + left, pad(left: 40pt, bottom: 26pt, text(
          font: heading-font,
          size: 120pt,
          fill: paper,
          section-number(),
        )))
      }),
      pad(x: 48pt, std.align(horizon, {
        text(size: 13pt, fill: cool-gray, tracking: .1em, upper[Section #context [#section-index() of #section-total()]])
        v(10pt)
        text(font: heading-font, size: 40pt, fill: dark-gray, utils.display-current-heading(
          level: level,
          numbered: numbered,
          style: auto,
        ))
        v(18pt)
        edge-bar(length: 40%, thickness: 5pt, tip: 20%)
        body
      })),
    )
    touying-slide(self: self, content)
  },
)

#let focus-slide(config: (:), align: horizon + left, body) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(
        fill: power-red,
        margin: (x: 64pt, y: 48pt),
        header: none,
        footer: none,
        background: place(left, rect(width: 14pt, height: 100%, fill: vitality-red)),
      ),
    )
    touying-slide(
      self: self,
      setting: it => std.align(align, text(
        font: heading-font,
        size: 40pt,
        fill: paper,
        it,
      )),
      body,
    )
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

/// KJSIT Edge theme.
///
/// ```typst
/// #show: edge-theme.with(config-info(title: [..], author: [..]))
/// ```
///
/// - align (alignment): body alignment on content slides.
/// - title (content, function): slide title; defaults to the current heading.
#let edge-theme(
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
      margin: (top: 84pt, bottom: 50pt, x: 52pt),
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
