// KJSIT "Lecture" theme.
//
// A quiet, print-friendly variation for course lectures and handouts: thin
// Power Red rule on top, course code and unit in the header, lots of white.
// Pair it with `config-common(handout: true)` to print notes.

#import "@preview/touying:0.8.0": *
#import "../brand.typ": *

// The thin Power Red rule across the top of every slide.
#let _rule = place(top, block(width: 100%, height: 4pt, fill: power-red))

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
    block(width: 100%, height: 4pt, fill: power-red, spacing: 0pt)
    pad(x: 48pt, top: 10pt, {
      set text(size: 10pt, fill: cool-gray, tracking: .06em)
      grid(
        columns: (1fr, auto),
        align: horizon,
        {
          if self.info.at("seal", default: none) != none {
            box(baseline: 30%, seal-of(self, height: 16pt))
            h(8pt)
          }
          upper({
            let course = self.info.at("course", default: none)
            if course != none {
              text(fill: power-red, weight: "medium", course)
              h(10pt)
            }
            utils.display-current-heading(level: 1, numbered: false)
          })
        },
        slide-count,
      )
      v(18pt)
      set text(tracking: 0pt)
      text(font: heading-font, size: 26pt, fill: dark-gray, utils.call-or-display(
        self,
        self.store.title,
      ))
    })
  }
  let footer(self) = {
    set std.align(bottom)
    set text(size: 9pt, fill: cool-gray)
    pad(x: 48pt, bottom: 14pt, {
      line(length: 100%, stroke: .5pt + cool-gray.lighten(60%))
      v(4pt)
      grid(
        columns: (1fr, auto),
        (self.info.institution, self.info.at("department", default: none))
          .filter(x => x != none)
          .join([ · ]),
        short-title-of(self),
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
      config-page(
        margin: (x: 64pt, top: 48pt, bottom: 40pt),
        header: none,
        background: _rule,
        footer: none,
      ),
    )
    let info = self.info + args.named()
    let row(key, value) = if value != none and value != () {
      (text(fill: cool-gray, upper(key)), value)
    } else { () }
    let body = grid(
      rows: (auto, 1fr, auto),
      cover-logos(self, height: 40pt),
      std.align(horizon, {
        let course = info.at("course", default: none)
        if course != none {
          text(size: 15pt, fill: power-red, weight: "medium", tracking: .08em, upper(course))
          v(6pt)
        }
        text(font: heading-font, size: 40pt, fill: dark-gray, info.title)
        if info.subtitle != none {
          v(6pt)
          text(size: 20pt, fill: cool-gray, info.subtitle)
        }
      }),
      {
        set text(size: 13pt)
        grid(
          columns: (auto, 1fr),
          column-gutter: 18pt,
          row-gutter: 7pt,
          ..row(info.at("author-label", default: [Faculty]), authors-of(info).join([, ])),
          ..row([Department], info.at("department", default: none)),
          ..row([Date], if info.date != none { utils.display-info-date(self) }),
          ..row([Notes], extra),
        )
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
        margin: (x: 64pt, y: 48pt),
        header: none,
        background: _rule,
        footer: none,
      ),
    )
    let content = std.align(horizon, grid(
      columns: (auto, 1fr),
      column-gutter: 32pt,
      align: horizon,
      text(font: heading-font, size: 96pt, fill: power-red, section-number()),
      {
        set text(size: 14pt, fill: cool-gray, tracking: .1em)
        upper(self.info.at("unit-label", default: [Unit]))
        v(4pt)
        set text(tracking: 0pt)
        text(font: heading-font, size: 36pt, fill: dark-gray, utils.display-current-heading(
          level: level,
          numbered: numbered,
          style: auto,
        ))
      },
    ))
    touying-slide(self: self, content + body)
  },
)

#let focus-slide(config: (:), body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config,
    config-common(freeze-slide-counter: true),
    config-page(
      margin: 80pt,
      header: none,
        background: _rule,
      footer: none,
    ),
  )
  touying-slide(
    self: self,
    setting: it => std.align(center + horizon, text(
      font: heading-font,
      size: 36pt,
      fill: power-red,
      it,
    )),
    body,
  )
})

#let ending-slide(config: (:), title: [Thank you], body) = focus-slide(config: config, {
  invisible-heading(1, title)
  title
  if body != [] and body != none {
    v(8pt)
    text(font: body-font, size: 16pt, fill: cool-gray, body)
  }
})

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

/// KJSIT Lecture theme.
///
/// Extra `config-info` keys it reads: `course` (e.g. `[CSC 601 · Compiler
/// Design]`), `department`, `unit-label` (default `[Unit]`), `author-label`
/// (default `[Faculty]`).
#let lecture-theme(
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
      margin: (top: 112pt, bottom: 48pt, x: 48pt),
    ),
    config-common(
      slide-fn: slide,
      notes-fn: notes,
      new-section-slide-fn: new-section-slide,
    ),
    config-methods(
      init: (self: none, body) => brand-init(self: self, size: 20pt, body),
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
