// KJSIT "Navigator" theme.
//
// Modelled on Touying's Stargazer theme: a Dark Gray navigation strip listing
// every section, a Power Red title band with a Vitality Red tip, an outline
// slide at each new section and titled `tblock`s. Suits long talks where the
// audience needs to know where they are.

#import "@preview/touying:0.8.0": *
#import "../brand.typ": *

#let _tblock(self: none, title: none, it) = block(
  width: 100%,
  breakable: false,
  radius: 4pt,
  clip: true,
  stroke: .6pt + power-red.lighten(60%),
  grid(
    columns: 100%,
    block(
      width: 100%,
      fill: power-red,
      inset: (x: .6em, y: .4em),
      spacing: 0pt,
      text(fill: paper, weight: "medium", title),
    ),
    block(width: 100%, fill: red-tint, inset: (x: .6em, y: .55em), spacing: 0pt, it),
  ),
)

/// A titled block: `#tblock(title: [Theorem])[...]`.
#let tblock(title: none, it) = touying-fn-wrapper-raw(_tblock.with(title: title), it)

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
      config-page(header: none, footer: none, margin: (x: 60pt, y: 36pt)),
    )
    let info = self.info + args.named()
    let people = authors-of(info)
    let body = {
      place(top, cover-logos(self, height: 42pt))
      std.align(center + horizon, {
        v(36pt)
        block(
          width: 100%,
          fill: power-red,
          radius: 6pt,
          clip: true,
          stroke: (left: 10pt + vitality-red),
          inset: (x: 28pt, y: 22pt),
          {
            text(font: heading-font, size: 34pt, fill: paper, info.title)
            if info.subtitle != none {
              v(6pt)
              text(size: 18pt, fill: paper.darken(8%), info.subtitle)
            }
          },
        )
        v(20pt)
        set text(size: 16pt)
        grid(
          columns: (1fr,) * calc.min(people.len(), 3),
          column-gutter: 1em,
          ..people.map(p => text(fill: dark-gray, weight: "medium", p)),
        )
        v(10pt)
        set text(size: 13pt, fill: cool-gray)
        (info.at("department", default: none), info.institution)
          .filter(x => x != none)
          .join(linebreak())
        if info.date != none {
          linebreak()
          utils.display-info-date(self)
        }
        if extra != none {
          v(6pt)
          text(fill: power-red, extra)
        }
      })
    }
    touying-slide(self: self, body)
  },
)

/// Outline of all sections; the current one is full strength, the others
/// faded.
#let outline-slide(
  config: (:),
  title: utils.i18n-outline-title,
  numbered: true,
  level: none,
  ..args,
) = touying-slide-wrapper(self => {
  self.store.title = title
  touying-slide(
    self: self,
    config: config,
    invisible-heading(self.slide-level, utils.call-or-display(self, title))
      + std.align(horizon, components.adaptive-columns(text(
        size: 24pt,
        fill: power-red,
        components.custom-progressive-outline(
          level: level,
          alpha: self.store.alpha,
          indent: (0em, 1em),
          vspace: (.5em,),
          numbered: (numbered,),
          depth: 1,
          ..args.named(),
        ),
      ))),
  )
})

#let new-section-slide(
  config: (:),
  title: utils.i18n-outline-title,
  level: 1,
  numbered: true,
  ..args,
  body,
) = outline-slide(config: config, title: title, level: level, numbered: numbered, ..args, body)

#let focus-slide(config: (:), align: horizon + center, body) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(
        fill: dark-gray,
        margin: 60pt,
        header: none,
        footer: none,
        background: place(bottom + left, edge-bar(length: 100%, thickness: 10pt, tip: 20%)),
      ),
    )
    touying-slide(
      self: self,
      setting: it => std.align(align, text(font: heading-font, size: 40pt, fill: paper, it)),
      body,
    )
  },
)

#let ending-slide(config: (:), title: [Thank you], body) = touying-slide-wrapper(
  self => {
    self.store.title = none
    let setting(body) = {
      set std.align(center + horizon)
      invisible-heading(self.slide-level, title)
      block(
        fill: power-red,
        radius: 6pt,
        inset: (x: 48pt, y: 16pt),
        text(font: heading-font, size: 36pt, fill: paper, title),
      )
      v(12pt)
      text(size: 18pt, fill: cool-gray, body)
    }
    touying-slide(self: self, config: config, setting: setting, body)
  },
)

#let notes(self: none, ..args) = touying-notes(
  self: self,
  header: self => pad(x: 32pt, y: 16pt, text(
    fill: paper,
    utils.display-current-heading(depth: self.slide-level),
  )),
  header-fill: dark-gray,
  fill: paper,
  ..args,
)

/// KJSIT Navigator theme.
///
/// - alpha (ratio): opacity of the non-current sections on outline slides.
/// - progress-bar (bool): show a progress bar under the footer.
/// - footer-columns, footer-a .. footer-d: the four footer cells.
#let navigator-theme(
  aspect-ratio: "16-9",
  align: horizon,
  alpha: 25%,
  progress-bar: true,
  title: self => utils.display-current-heading(depth: self.slide-level),
  footer-columns: (22%, 18%, 1fr, 64pt),
  footer-a: self => authors-short(self.info),
  footer-b: self => utils.display-info-date(self),
  footer-c: self => short-title-of(self),
  footer-d: slide-count,
  ..args,
  body,
) = {
  let header(self) = {
    set std.align(top)
    grid(
      rows: (auto, auto),
      components.simple-navigation(
        self: self,
        primary: paper,
        secondary: paper.darken(45%),
        background: dark-gray,
        logo: {
          set image(height: 16pt)
          logo-light-on-dark(self, size: 8pt, inset: 3pt)
        },
      ),
      if self.store.title != none {
        block(width: 100%, height: 36pt, fill: power-red, spacing: 0pt, grid(
          columns: (8pt, 1fr),
          rect(width: 100%, height: 100%, fill: vitality-red, stroke: none),
          pad(left: 24pt, std.align(horizon, text(
            font: heading-font,
            size: 24pt,
            fill: paper,
            utils.call-or-display(self, self.store.title),
          ))),
        ))
      },
    )
  }
  let footer(self) = {
    set text(size: 10pt, fill: paper)
    set std.align(bottom)
    let cell(fill, it) = rect(
      width: 100%,
      height: 100%,
      inset: (x: 10pt),
      fill: fill,
      stroke: none,
      std.align(horizon, it),
    )
    grid(
      columns: self.store.footer-columns,
      rows: (20pt, auto),
      cell(dark-gray, utils.call-or-display(self, self.store.footer-a)),
      cell(dark-gray, utils.call-or-display(self, self.store.footer-b)),
      cell(power-red, utils.call-or-display(self, self.store.footer-c)),
      cell(power-red, std.align(right, utils.call-or-display(self, self.store.footer-d))),
      grid.cell(colspan: 4, if self.store.progress-bar {
        components.progress-bar(height: 3pt, vitality-red, gray-tint)
      }),
    )
  }

  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      header: header,
      footer: footer,
      header-ascent: 0pt,
      footer-descent: 0pt,
      margin: (top: 84pt, bottom: 40pt, x: 44pt),
    ),
    config-common(
      slide-fn: slide,
      notes-fn: notes,
      new-section-slide-fn: new-section-slide,
    ),
    config-methods(
      init: (self: none, body) => brand-init(self: self, size: 20pt, body),
      alert: utils.alert-with-primary-color,
      tblock: _tblock,
    ),
    config-colors(
      primary: power-red,
      primary-dark: dark-gray,
      secondary: paper,
      tertiary: power-red,
      neutral-lightest: paper,
      neutral-darkest: dark-gray,
    ),
    config-info(institution: [K J Somaiya Institute of Technology]),
    config-store(
      align: align,
      alpha: alpha,
      title: title,
      progress-bar: progress-bar,
      footer-columns: footer-columns,
      footer-a: footer-a,
      footer-b: footer-b,
      footer-c: footer-c,
      footer-d: footer-d,
    ),
    ..args,
  )
  body
}
