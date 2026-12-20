// A4 report in the KJSIT colours, red or blue: mini-project reports, case
// studies, project write-ups. Light only, since these are printed.
//
//   #import "kjsit/report.typ": *
//   #show: report.with(
//     title: [Genomic Mutation Profiling],
//     author: "Student One",
//     supervisor: "Prof. A. B. Name",
//     report-type: [Big Data Analytics · Mini Project Report],
//     variant: "blue",                  // "red" (default) or "blue"
//   )
//   = Introduction
//   ...
//   #bibliography("references.bib")     // optional; the template styles it
//
// The template makes the front cover, a details-and-licence page, the
// optional acknowledgements and abstract, the contents, the lists of figures
// and tables (only when there are any) and the back cover. Level-1 headings
// are numbered chapters, each on a new page.
//
// Adapted from bean-upm 0.1.0, the Universidad Politécnica de Madrid report
// template by Tikitikitikidesuka (https://github.com/Tikitikitikidesuka/typst-upm-report),
// which is released under the MIT License:
//
//   MIT License
//
//   Copyright (c) 2025 Tikitikitikidesuka
//
//   Permission is hereby granted, free of charge, to any person obtaining a copy
//   of this software and associated documentation files (the "Software"), to deal
//   in the Software without restriction, including without limitation the rights
//   to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//   copies of the Software, and to permit persons to whom the Software is
//   furnished to do so, subject to the following conditions:
//
//   The above copyright notice and this permission notice shall be included in all
//   copies or substantial portions of the Software.
//
//   THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//   IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//   FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//   AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//   LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//   OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
//   SOFTWARE.

#import "brand.typ": power-red, deep-blue, is-blank

/// The two report colours: Power Red and the brand's deep blue, each with the
/// tinted seal used as the cover watermark.
#let _report-variants = (
  red: (color: power-red, seal: "../assets/seal-tint-red.svg"),
  blue: (color: deep-blue, seal: "../assets/seal-tint-blue.svg"),
)

/// The report template. Every cover field is optional except the title.
///
/// - title (content): the report's title, large on the cover.
/// - author (str, content, array): one name or several.
/// - supervisor (str, content): the guide; left out when none or blank.
/// - date (datetime, content): shown as dd/mm/yyyy; none to leave it out.
/// - report-type, degree, university, institute (content): the four lines at
///   the top of the cover.
/// - address, location (content): the institute's address (details page) and
///   the city next to the date on the cover.
/// - repository (str): a URL to the code, shown on the details page.
/// - acknowledgements, abstract, keywords (content): optional front matter.
/// - license (dictionary, none): `(name:, link:, logo:)`; CC BY-NC-SA 4.0 by
///   default; none leaves the licence line out.
/// - variant (str): "red" or "blue".
/// - color (color): any other accent colour; auto follows `variant`.
/// - logo (content): the white logo on the back cover; auto uses KJSIT's.
/// - watermark (content): the faint seal on the front cover; auto uses the
///   variant's tinted seal; none leaves it out.
/// - outline-depth (int): heading levels in the contents.
/// - list-of-figures, list-of-tables (auto, bool): auto shows each list only
///   when the report has at least one figure or table.
/// - bibliography-style (str): the citation style for `#bibliography(..)`.
#let report(
  title: [Title of the report],
  author: "Author",
  supervisor: none,
  date: datetime.today(),
  report-type: [Mini Project Report],
  degree: [Artificial Intelligence & Data Science],
  university: [University of Mumbai],
  institute: [K J Somaiya Institute of Technology],
  address: [Somaiya Ayurvihar Complex, Near Everard Nagar, Eastern Express Highway, Sion (East), Mumbai 400 022, Maharashtra, India],
  location: [Mumbai],
  repository: none,
  acknowledgements: none,
  abstract: none,
  keywords: none,
  license: (
    name: "Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International",
    link: "https://creativecommons.org/licenses/by-nc-sa/4.0/",
    logo: image("../assets/cc-by-nc-sa.svg", width: 80pt),
  ),
  variant: "red",
  color: auto,
  logo: auto,
  watermark: auto,
  outline-depth: 2,
  list-of-figures: auto,
  list-of-tables: auto,
  bibliography-style: "ieee",
  body,
) = {
  assert(variant in _report-variants, message: "variant must be \"red\" or \"blue\"")
  let scheme = _report-variants.at(variant)
  let accent = if color == auto { scheme.color } else { color }
  let present(x) = x != none and not is-blank(x)
  let names = if type(author) == array { author.filter(present).map(a => [#a]).join([, ]) } else { author }
  let when = if type(date) == datetime { date.display("[day]/[month]/[year]") } else { date }
  let meta-author = if type(author) == str { author } else if (
    type(author) == array and author.all(a => type(a) == str)
  ) { author.filter(present) } else { () }

  set document(title: title, author: meta-author)
  set page(paper: "a4", margin: 2.5cm)
  set text(size: 12pt)

  // A chapter-style title: large, right-aligned, over a thin rule.
  let chapter-title(t) = block(above: 0pt, below: 25pt, {
    set text(size: 30pt, weight: "regular")
    align(right, t)
    v(-0.9em)
    line(length: 100%, stroke: 0.5pt)
    v(0.5em)
  })

  // --- Front cover: colour bar, faint seal, the title block. ---------------
  page(margin: 0cm, numbering: none, header: none)[
    #place(left + top, rect(width: 2cm, height: 100%, fill: accent))
    #let mark = if watermark == auto { image(scheme.seal, height: 60%) } else { watermark }
    #if mark != none { place(horizon + center, dx: 1cm, mark) }
    #pad(left: 3cm, right: 2cm, top: 3cm, bottom: 3cm, {
      set text(size: 12pt)
      set par(justify: false)
      for (i, l) in (university, institute, report-type, degree).enumerate() {
        if present(l) {
          if calc.odd(i) { text(weight: "bold", upper(l)) } else { upper(l) }
          linebreak()
        }
      }
      v(1fr)
      {
        set text(size: 34pt, weight: "bold")
        set par(leading: 0.5em)
        title
      }
      v(1fr)
      set text(size: 14pt, weight: "regular")
      if present(names) [*Written by:* #names \ ]
      if present(supervisor) [*Supervised by:* #supervisor \ ]
      ([#location], [#when]).filter(present).join([, ])
    })
  ]

  // --- Details and licence. ---------------------------------------------------
  page(header: none, numbering: none)[
    #v(1fr)
    #set par(justify: false, leading: 0.65em)
    #emph(title)
    #[
      #set par(spacing: 0.5em)
      #if present(names) [*Written by:* #names]

      #if present(supervisor) [*Supervised by:* #supervisor]

      #([#report-type], [#when]).filter(present).join([, ])
    ]

    #if present(institute) [*#institute*]

    #address
    #v(1.5em)
    #line(length: 100%, stroke: 0.5pt)
    #v(1em)
    #if repository != none [
      The implementation is available at #link(repository)[#text(fill: accent, repository)].
    ]
    #if license != none {
      grid(
        columns: (1fr, auto),
        column-gutter: 4em,
        align: (left, right),
        par(justify: true)[This work is licensed under #if license.at("link", default: none) != none {
            link(license.link, license.name)
          } else { license.name }.],
        {
          let l = license.at("logo", default: none)
          if l != none { if license.at("link", default: none) != none { link(license.link, l) } else { l } }
        },
      )
    }
    #v(5em)
  ]

  // --- Acknowledgements and abstract (optional). -----------------------------
  if acknowledgements != none {
    page(header: none, numbering: none)[
      #chapter-title[Acknowledgements]
      #set par(justify: true, leading: 0.65em)
      #acknowledgements
    ]
  }
  if abstract != none {
    page(header: none, numbering: none)[
      #chapter-title[Abstract]
      #set par(justify: true, leading: 0.65em)
      #abstract
      #if keywords != none [
        #v(1em)
        *Keywords:* #keywords
      ]
    ]
  }

  // --- Contents, and lists of figures and tables when there are any. --------
  page(header: none, numbering: none)[
    #show outline.entry.where(level: 1): it => {
      v(18pt, weak: true)
      text(fill: accent, strong(it))
    }
    #show outline.entry.where(level: 2): it => {
      v(12pt, weak: true)
      text(fill: accent, it)
    }
    #chapter-title[Contents]
    #set par(leading: 1.8em)
    #outline(title: none, depth: outline-depth, indent: auto)
  ]
  let figure-list(kind, name, wanted) = context {
    let n = query(figure.where(kind: kind)).len()
    if wanted == true or (wanted == auto and n > 0) {
      page(header: none, numbering: none)[
        #show outline.entry: it => {
          v(12pt, weak: true)
          text(fill: accent, it)
        }
        #chapter-title(name)
        #set par(leading: 1.8em)
        #outline(title: none, target: figure.where(kind: kind))
      ]
    }
  }
  figure-list(image, [List of Figures], list-of-figures)
  figure-list(table, [List of Tables], list-of-tables)

  // --- The body. ----------------------------------------------------------------
  // Running header in the accent colour, left out on pages that open a chapter.
  set page(header: context {
    let here-page = here().page()
    if query(heading.where(level: 1)).any(h => h.location().page() == here-page) { return }
    set text(fill: accent, size: 10pt)
    let before = query(heading.where(level: 1)).filter(h => h.location().page() <= here-page)
    grid(
      columns: (1fr, auto),
      align: (left, right),
      if before.len() > 0 { upper(before.last().body) }, counter(page).display(),
    )
    line(length: 100%, stroke: 0.5pt + accent)
  })
  counter(page).update(1)

  set par(leading: 0.65em, spacing: 1em, justify: true, first-line-indent: 1.5em)
  set heading(numbering: "1.1")
  set bibliography(title: [Bibliography], style: bibliography-style)
  show bibliography: set heading(numbering: none)

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    set text(size: 30pt, weight: "regular")
    block(above: 0pt, below: 25pt, spacing: 0pt, {
      set par(spacing: 0pt)
      if it.numbering != none {
        grid(
          columns: (auto, 1fr),
          column-gutter: 0.6em,
          align: (left, right),
          text(fill: accent)[#counter(heading).display().], it.body,
        )
      } else {
        align(right, it.body)
      }
      v(-0.9em)
      line(length: 100%, stroke: 0.5pt)
      v(0.5em)
    })
  }
  show heading.where(level: 2): it => {
    set text(size: 20pt, weight: "medium")
    block(above: 1.5em, below: 1em, sticky: true, {
      if it.numbering != none [#counter(heading).display(). ]
      h(0.6em)
      it.body
    })
  }
  show heading.where(level: 3): it => {
    set text(size: 16pt, weight: "medium")
    block(above: 1.2em, below: 0.8em, sticky: true, {
      if it.numbering != none [#counter(heading).display(). ]
      h(0.6em)
      it.body
    })
  }

  body

  // --- Back cover: accent above, black below, the white logo. ------------------
  page(margin: 0cm, numbering: none, header: none, fill: black)[
    #place(top + left, rect(width: 100%, height: 50%, fill: accent))
    #place(center + horizon, dy: -25%, if logo == auto {
      image("../assets/kjsit-print-white.svg", width: 50%)
    } else { logo })
  ]
}
