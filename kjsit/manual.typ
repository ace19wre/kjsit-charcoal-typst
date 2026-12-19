// A4 documents in the KJSIT brand: instructor's manuals, lab handouts,
// course notes. Light only, since these are printed.
//
//   #import "kjsit/manual.typ": *
//   #show: manual.with(
//     title: [Business Intelligence],
//     subtitle: [Instructor's manual],
//     author: "Name", logo: image("assets/kjsit-print.svg"), ..
//   )
//
// Level-1 headings start a new page with an Edge bar; level-2 headings get
// the red tick. Helpers for teaching documents: `say` (lines to read out),
// `at-a-glance` (key-value rows), `aside` (a callout) and `cut-page` (a
// page of cut-out cards or slips).

#import "brand.typ": *

/// The document template: a cover, then running headers and the Edge in the
/// footer. Every cover field is optional and disappears when blank, label
/// and all.
///
/// - eyebrow (content): small line above the title, e.g. the programme.
/// - title, subtitle (content): the subtitle sits under the title in red.
/// - description (content): a line or two under the subtitle.
/// - author (str): also written into the PDF metadata.
/// - designation, institution (content): follow the author.
/// - header (content): the running header; defaults to title · subtitle.
/// - logo, trust-logo (content): pass `image(..)` from the document, so the
///   path resolves next to it, not next to this file.
/// - size (length): body text size.
#let manual(
  eyebrow: none,
  title: none,
  subtitle: none,
  description: none,
  author: none,
  designation: none,
  institution: none,
  header: auto,
  logo: none,
  trust-logo: none,
  size: 10.5pt,
  body,
) = {
  let present(x) = x != none and not is-blank(x)
  let running = if header != auto { header } else {
    (title, subtitle).filter(present).join([ · ])
  }
  let meta = (:)
  if present(title) { meta.title = title }
  if present(author) { meta.author = author }
  set document(..meta)
  set page(
    paper: "a4",
    margin: (x: 22mm, top: 24mm, bottom: 22mm),
    header: context if counter(page).get().first() > 1 and running != none {
      set text(size: 8.5pt, fill: cool-gray)
      grid(columns: (1fr, auto), running, counter(page).display())
      v(-6pt)
      line(length: 100%, stroke: .4pt + gray-tint.darken(20%))
    },
    footer: place(bottom + left, dy: -10mm, edge-bar(length: 30%, thickness: 3pt, tip: 20%)),
  )
  show: brand-init.with(size: size)
  set par(justify: true, leading: .6em, spacing: .9em)
  show table: set text(size: .95em)
  show table: set par(justify: false)
  // Long headings wrap rather than hyphenate.
  show heading: set text(hyphenate: false)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(below: 14pt, {
      edge-bar(length: 34mm, thickness: 5pt, tip: 22%)
      v(10pt)
      text(size: 24pt, it.body)
    })
  }
  show heading.where(level: 2): it => block(above: 18pt, below: 9pt, {
    edge-tick(height: .9em, width: .2em, fill: power-red)
    h(.45em)
    text(size: 15pt, it.body)
  })
  show heading.where(level: 3): set text(size: 11.5pt, fill: power-red, font: body-font, weight: "medium")
  show heading.where(level: 3): set block(above: 13pt, below: 7pt)

  // The cover: logos on top, the title block at the left, the Edge along the
  // bottom. The identity sits top-left on white, as on the title slide.
  page(header: none, footer: none, margin: 0pt, {
    set text(hyphenate: false)
    set par(justify: false)
    if logo != none { place(top + left, dx: 22mm, dy: 22mm, { set image(height: 16mm); logo }) }
    if trust-logo != none { place(top + right, dx: -22mm, dy: 22mm, { set image(height: 14mm); trust-logo }) }
    place(left + horizon, dx: 22mm, dy: -10mm, block(width: 150mm, {
      if present(eyebrow) {
        text(size: 10pt, tracking: .12em, fill: cool-gray, upper(eyebrow))
        v(6pt)
      }
      if present(title) { text(font: heading-font, size: 34pt, fill: dark-gray, title) }
      if present(subtitle) {
        v(2pt)
        text(font: heading-font, size: 20pt, fill: power-red, subtitle)
      }
      if present(description) {
        v(4pt)
        text(size: 13pt, description)
      }
      v(12pt)
      edge-bar(length: 40mm, thickness: 5pt, tip: 22%)
      let who = (
        if present(author) { strong(author) },
        if present(designation) { designation },
      ).filter(x => x != none)
      if who.len() > 0 or present(institution) {
        v(12pt)
        set text(size: 11pt)
        who.join[ · ]
        if who.len() > 0 and present(institution) { linebreak() }
        if present(institution) { institution }
      }
    }))
    place(bottom + left, edge-bar(length: 100%, thickness: 10pt, tip: 12%))
  })
  body
}

/// A boxed note: tips, model answers, things to check.
#let aside(title: none, body) = callout(title: title, body)

/// A line worth saying close to word for word.
#let say(body) = block(
  inset: (left: 10pt, y: 3pt),
  stroke: (left: 1.5pt + cool-gray.lighten(40%)),
  text(style: "italic", body),
)

/// Key-value rows, keys in red: `#at-a-glance(([Outcome], [CO1]), ..)`.
/// No header row, so the first row isn't styled as one.
#let at-a-glance(key-width: 34mm, ..rows) = {
  show table.cell.where(y: 0): set text(weight: "regular", fill: dark-gray)
  table(
    columns: (key-width, 1fr),
    stroke: (x, y) => (bottom: .5pt + cool-gray.lighten(60%)),
    fill: none,
    ..rows.pos().map(((k, v)) => (text(weight: "medium", fill: power-red, k), v)).flatten(),
  )
}

/// A whole page of cut-out cards, two across, with dashed cut lines and the
/// handout's name above. Each card repeats `title` in small capitals.
#let cut-page(name, title, cards, rows: 4, size: 15pt) = page(header: none, footer: none, margin: 12mm, {
  set par(justify: false)
  text(size: 9pt, fill: cool-gray)[Handout #name · #title]
  v(4pt)
  block(height: 1fr, grid(
    columns: (1fr, 1fr),
    rows: (1fr,) * rows,
    stroke: (paint: cool-gray, thickness: .6pt, dash: "dashed"),
    ..cards.map(body => pad(14pt, {
      set align(left + horizon)
      text(size: 8pt, tracking: .1em, fill: cool-gray, upper(title))
      v(6pt)
      text(size: size, body)
    })),
  ))
})
