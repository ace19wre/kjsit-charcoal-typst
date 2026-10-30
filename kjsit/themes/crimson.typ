// KJSIT "Crimson" theme.
//
// Modelled on Touying's University theme: a progress bar and title row on
// top, a three-cell footer band in Power Red, Dark Gray and Cool Gray. Dense
// and conventional, good for lectures and reviews with many slides.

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
    set std.align(top)
    grid(
      rows: (auto, auto),
      row-gutter: 12pt,
      if self.store.progress-bar {
        components.progress-bar(height: 4pt, power-red, gray-tint)
      },
      pad(x: 40pt, components.left-and-right(
        text(font: heading-font, size: 28pt, fill: power-red, utils.call-or-display(
          self,
          self.store.title,
        )),
        {
          set text(size: 11pt, fill: cool-gray)
          box(utils.display-current-heading(level: 1, numbered: false))
          h(10pt)
          box(baseline: 30%, {
            set image(height: 28pt)
            logo-dark-on-light(self, size: 10pt)
          })
        },
      )),
    )
  }
  let footer(self) = {
    set std.align(bottom)
    set text(size: 10pt, fill: paper)
    let cell(fill, it) = rect(
      width: 100%,
      height: 100%,
      inset: (x: 12pt),
      fill: fill,
      stroke: none,
      std.align(horizon, it),
    )
    grid(
      columns: self.store.footer-columns,
      rows: 22pt,
      cell(power-red, utils.call-or-display(self, self.store.footer-a)),
      cell(dark-gray, utils.call-or-display(self, self.store.footer-b)),
      cell(cool-gray, utils.call-or-display(self, self.store.footer-c)),
    )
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
      config-page(header: none, footer: none, margin: (x: 56pt, y: 36pt)),
    )
    let info = self.info + args.named()
    let people = authors-of(info)
    let body = {
      place(top, cover-logos(self, height: 44pt))
      std.align(center + horizon, {
        v(56pt)
        text(font: heading-font, size: 36pt, fill: power-red, info.title)
        if info.subtitle != none {
          v(6pt)
          text(size: 20pt, fill: cool-gray, info.subtitle)
        }
        v(16pt)
        std.align(center, edge-bar(length: 30%, thickness: 5pt, tip: 25%))
        v(20pt)
        set text(size: 16pt)
        grid(
          columns: (1fr,) * calc.min(people.len(), 3),
          column-gutter: 1em,
          row-gutter: .6em,
          ..people.map(p => text(fill: dark-gray, weight: "medium", p)),
        )
        v(12pt)
        set text(size: 13pt, fill: cool-gray)
        (info.at("department", default: none), info.institution)
          .filter(x => x != none)
          .join(linebreak())
        if info.date != none {
          linebreak()
          utils.display-info-date(self)
        }
        if extra != none {
          v(8pt)
          text(fill: power-red, extra)
        }
      })
    }
    touying-slide(self: self, body)
  },
)

#let new-section-slide(config: (:), level: 1, numbered: true, body) = touying-slide-wrapper(
  self => {
    let setting(body) = {
      set std.align(horizon)
      show: pad.with(x: 18%)
      text(size: 14pt, fill: cool-gray, tracking: .12em, upper[Section #section-number()])
      v(6pt)
      text(font: heading-font, size: 38pt, fill: power-red, utils.display-current-heading(
        level: level,
        numbered: numbered,
        style: auto,
      ))
      v(14pt)
      components.progress-bar(height: 4pt, power-red, gray-tint)
      body
    }
    touying-slide(self: self, config: config, setting: setting, body)
  },
)

#let focus-slide(config: (:), background-color: power-red, body) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
      config-common(freeze-slide-counter: true),
      config-page(margin: 60pt, fill: background-color, header: none, footer: none),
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
  },
)

#let ending-slide(config: (:), title: [Thank you], body) = focus-slide(config: config, {
  invisible-heading(1, title)
  title
  if body != [] and body != none {
    v(10pt)
    text(font: body-font, size: 18pt, body)
  }
})

/// Content blocks in a checkerboard, as in the University theme.
#let matrix-slide(config: (:), columns: none, rows: none, ..bodies) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config-common(freeze-slide-counter: true),
      config-page(margin: 0pt, header: none, footer: none),
    )
    self.colors.primary = power-red
    touying-slide(
      self: self,
      config: config,
      composer: components.checkerboard.with(columns: columns, rows: rows),
      ..bodies,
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

/// KJSIT Crimson theme.
///
/// - progress-bar (bool): show the progress bar above the title.
/// - footer-columns (array): widths of the three footer cells.
/// - footer-a, footer-b, footer-c (content, function): footer cell contents.
#let crimson-theme(
  aspect-ratio: "16-9",
  align: top,
  progress-bar: true,
  title: self => utils.display-current-heading(depth: self.slide-level),
  footer-columns: (25%, 1fr, 25%),
  footer-a: self => authors-short(self.info),
  footer-b: self => short-title-of(self),
  footer-c: self => {
    utils.display-info-date(self)
    h(1fr)
    slide-count
  },
  ..args,
  body,
) = {
  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      header-ascent: 0pt,
      footer-descent: 0pt,
      margin: (top: 76pt, bottom: 40pt, x: 40pt),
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
      secondary: dark-gray,
      tertiary: cool-gray,
      neutral-lightest: paper,
      neutral-darkest: dark-gray,
    ),
    config-info(institution: [K J Somaiya Institute of Technology]),
    config-store(
      align: align,
      progress-bar: progress-bar,
      title: title,
      footer-columns: footer-columns,
      footer-a: footer-a,
      footer-b: footer-b,
      footer-c: footer-c,
    ),
    ..args,
  )
  body
}
