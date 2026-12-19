// Teaching slides for the Charcoal theme: the recurring moments of a lecture
// (objectives, warm-up, concept check, activity and its material, worked
// example, case, myth vs reality, exit ticket, reading), each with its own
// look so students can tell at a glance what is being asked of them.
//
//   #import "kjsit/lib.typ": *
//   #import kjsit.charcoal: *
//   #import kjsit.teaching: *
//
// Content slides keep the Charcoal frame and mark their kind with a red tab.
// The two "your turn" moments (activity and exit ticket) are full red
// slides, like `focus-slide`, so the switch from listening to working is
// unmistakable. Reveals use Touying's callback style, so they collapse to
// the final state in handout mode.

#import "@preview/touying:0.8.0": *
#import "../brand.typ": *
#import "charcoal.typ": slide, _pal, _is-dark

// Hairlines for panels: stronger on light so they survive washed-out
// projectors and printing.
#let _line(self) = _pal(self).ink.transparentize(if _is-dark(self) { 72% } else { 62% })

// The red tab that names the kind of slide, like the page-number block.
#let _tab(kind, time: none) = box(fill: power-red, inset: (x: 10pt, y: 6pt), {
  text(size: 12pt, tracking: .12em, weight: "medium", fill: paper, upper(kind))
  if time != none { text(size: 12pt, fill: paper.transparentize(25%))[#h(.8em)#time] }
})

// A small tracked label above a panel's content.
#let _eyebrow(body, fill: auto) = {
  let style = (size: 12pt, tracking: .12em, weight: "medium")
  if fill != auto { style.fill = fill }
  text(..style, upper(body))
}

// A hairline panel; `accent` marks the one that answers or matters.
#let _panel(self, body, accent: false, inset: (x: 14pt, y: 11pt)) = block(
  width: 100%,
  inset: inset,
  stroke: if accent { 1.5pt + _pal(self).accent } else { .8pt + _line(self) },
  body,
)

// A square number or letter marker. Its baseline is the glyph's own, so it
// lines up with the text beside it.
#let _marker(self, label, filled: true) = {
  let pal = _pal(self)
  box(
    width: 1.5em,
    inset: (y: .3em),
    fill: if filled { power-red } else { none },
    stroke: if filled { none } else { 1pt + pal.accent },
    std.align(center, text(
      size: .8em,
      weight: "medium",
      top-edge: "cap-height",
      bottom-edge: "baseline",
      fill: if filled { paper } else { pal.accent },
      label,
    )),
  )
}

// One marker and its text, as a single-item list so the text hangs.
#let _row(marker, body, below: 12pt) = block(
  below: below,
  enum(numbering: _ => marker, body-indent: .6em, number-align: start, body),
)

/// What the lecture sets out to do. `outcome` tags the course outcome.
///
/// `#objectives-slide(outcome: [CO1], [Define ...], [Tell ...])`
#let objectives-slide(title: [By the end of this lecture], outcome: none, ..items) = slide(
  title: title,
  self => {
    _tab([Objectives], time: outcome)
    v(14pt, weak: true)
    set text(size: 22pt)
    block(below: 16pt)[You will be able to:]
    for (i, it) in items.pos().enumerate() {
      _row(_marker(self, str(i + 1)), it, below: 16pt)
    }
  },
)

/// Retrieval practice at the start of a lecture: questions first, answers
/// on the next click. Each item is `(question, answer)`.
#let warm-up-slide(title: [Warm-up], time: [4 min], ..items) = slide(
  title: title,
  repeat: 2,
  self => {
    let (uncover, ..) = utils.methods(self)
    let pal = _pal(self)
    _tab([Warm-up · from memory, no notes], time: time)
    v(14pt, weak: true)
    set text(size: 19pt)
    for (i, (q, a)) in items.pos().enumerate() {
      _row(
        _marker(self, str(i + 1)),
        [#q \ #uncover("2-", text(fill: pal.soft, size: 17pt)[#sym.arrow.r #a])],
        below: 14pt,
      )
    }
  },
)

/// A peer-instruction question: vote, discuss, vote again; then the answer
/// with why the others are wrong. `answer` is the index of the right option.
#let check-slide(title: [Concept check], question, options: (), answer: 0, why: none) = slide(
  title: title,
  repeat: 2,
  self => {
    let (alternatives, ..) = utils.methods(self)
    let pal = _pal(self)
    _tab([Concept check], time: [vote · discuss · vote again])
    v(14pt, weak: true)
    set text(size: 19pt)
    grid(
      columns: (1.35fr, 1fr),
      column-gutter: 22pt,
      {
        block(below: 14pt, text(size: 21pt, question))
        for (i, option) in options.enumerate() {
          let letter = "ABCD".at(i)
          let right = i == answer
          alternatives(
            _row(_marker(self, letter, filled: false), option, below: 10pt),
            text(fill: if right { pal.ink } else { pal.faded }, _row(
              _marker(self, letter, filled: right),
              if right { strong(option) } else { option },
              below: 10pt,
            )),
          )
        }
      },
      alternatives(
        _panel(self, inset: (x: 14pt, y: 13pt))[
          #set text(size: 17pt)
          *1.* Vote on your own: 1–4 fingers for A–D. \
          *2.* Convince your neighbour. \
          *3.* Vote again.
        ],
        _panel(self, accent: true, inset: (x: 14pt, y: 13pt), text(size: 16pt, why)),
      ),
    )
  },
)

/// Steps that appear one per click; `aside` holds a figure or a note.
#let worked-slide(title: [Worked example], intro: none, aside: none, ..steps) = slide(
  title: title,
  repeat: steps.pos().len(),
  self => {
    let (uncover, ..) = utils.methods(self)
    _tab([Worked example · step by step])
    v(14pt, weak: true)
    set text(size: 17pt)
    grid(
      columns: if aside == none { (1fr,) } else { (1.5fr, 1fr) },
      column-gutter: 22pt,
      {
        if intro != none { block(below: 12pt, intro) }
        for (i, step) in steps.pos().enumerate() {
          uncover(str(i + 1) + "-", _row(_marker(self, str(i + 1)), step, below: 9pt))
        }
      },
      ..if aside != none { (aside,) },
    )
  },
)

/// A beat of the running case. The case's name comes from
/// `config-info(case: [..])` unless `name` is given; it is set in the
/// heading face, never drawn as a logo. `facts` are `(figure, label)` pairs.
#let case-slide(title: auto, name: auto, scene, facts: ()) = slide(
  title: title,
  self => {
    let pal = _pal(self)
    let name = if name == auto { self.info.at("case", default: none) } else { name }
    box(fill: power-red, inset: (x: 10pt, y: 5pt), {
      text(size: 12pt, tracking: .12em, weight: "medium", fill: paper)[CASE]
      if not is-blank(name) {
        h(10pt)
        text(font: heading-font, size: 17pt, fill: paper, name)
      }
    })
    v(16pt, weak: true)
    text(size: 22pt, scene)
    if facts.len() > 0 {
      v(18pt)
      grid(
        columns: (1fr,) * facts.len(),
        column-gutter: 14pt,
        ..facts.map(((figure, label)) => _panel(self)[
          #text(font: heading-font, size: 30pt, fill: pal.accent, bottom-edge: "descender", figure) \
          #text(size: 14pt, fill: pal.soft, label)
        ]),
      )
    }
  },
)

/// A common belief, then the correction on the next click.
#let myth-slide(title: [Myth or reality?], myth, reality) = slide(
  title: title,
  repeat: 2,
  self => {
    let (uncover, ..) = utils.methods(self)
    _tab([Myth vs reality])
    v(14pt, weak: true)
    set text(size: 19pt)
    grid(
      columns: (1fr, 1fr),
      column-gutter: 22pt,
      _panel(self)[#_eyebrow[You might hear] \ #v(4pt) #text(size: 22pt, myth)],
      uncover("2-", _panel(self, accent: true)[#_eyebrow[In fact] \ #v(4pt) #reality]),
    )
  },
)

// Heading sizes for the red slides, largest first.
#let _your-turn-title-sizes = (34pt, 29pt, 25pt, 22pt)

// A full red slide for the moments when students work: a white tab, a big
// heading, then the body in white. Like `focus-slide`, it doesn't count
// towards the slide numbers.
#let _your-turn-slide(config: (:), kind, time, title, body) = touying-slide-wrapper(self => {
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
  touying-slide(self: self, {
    set text(font: body-font, size: 20pt, fill: paper)
    // Touying renders strong as an alert in the accent colour, which
    // vanishes on red.
    show strong: it => text(fill: paper, weight: "bold", it.body)
    box(fill: paper, inset: (x: 10pt, y: 6pt), {
      text(size: 12pt, tracking: .12em, weight: "medium", fill: power-red, upper(kind))
      if time != none { text(size: 12pt, fill: power-red)[#h(.8em)#time] }
    })
    v(10pt)
    // Long headings shrink to stay within two lines, as slide titles do.
    layout(region => {
      let at(size) = text(font: heading-font, size: size, title)
      let limit = measure(block(width: region.width, text(font: heading-font, size: 34pt)[x #linebreak() x])).height
      let size = _your-turn-title-sizes.find(size => measure(block(width: region.width, at(size))).height <= limit)
      at(if size == none { _your-turn-title-sizes.last() } else { size })
    })
    v(6pt)
    body
  })
})

// Two boxes on a red slide: an outlined one, then a filled one that holds
// what matters most.
#let _red-pair(first-label, first, second-label, second, columns: (1fr, 2fr)) = grid(
  columns: columns,
  column-gutter: 14pt,
  block(width: 100%, inset: 12pt, stroke: 1pt + paper.transparentize(40%))[
    #_eyebrow(fill: paper, first-label) \ #first
  ],
  block(width: 100%, inset: 12pt, fill: paper.transparentize(85%))[
    #_eyebrow(fill: paper, second-label) \ #second
  ],
)

/// Students work: the task, who works with whom, and what they'll have by the end.
#let activity-slide(title: [Your turn], mode: [Pairs], time: [6 min], task, produce) = _your-turn-slide(
  [Your turn],
  time,
  title,
  {
    task
    v(14pt)
    _red-pair([Who], mode, [By the end], produce)
  },
)

/// The last three minutes: the muddiest point and one exam-style question.
#let exit-slide(
  title: [Before you leave],
  muddy: [What is still unclear after today?],
  marks: 2,
  time: [3 min],
  question,
) = _your-turn-slide(
  [Exit ticket],
  time,
  title,
  {
    set text(size: 19pt)
    v(4pt)
    _red-pair([Muddiest point], muddy, [Exam-style · #marks marks], question, columns: (1fr, 1fr))
  },
)

// Text sizes to try for activity material, largest first: long material
// shrinks to stay on one slide.
#let _materials-sizes = (21pt, 19pt, 17pt, 15pt, 13pt)

/// The material an activity needs (statements to sort, a case to discuss),
/// on its own slide straight after the red "Your turn" slide. Decks that
/// travel without the message that carried the material still work. Text
/// shrinks to fit. `channel` adds an optional note to the tab.
#let materials-slide(title: [Activity material], channel: none, body) = slide(
  title: title,
  self => layout(region => {
    let at(size) = block(width: region.width, {
      _tab([Activity material], time: channel)
      v(14pt, weak: true)
      set text(size: size)
      set enum(spacing: .55em)
      set par(spacing: .7em)
      body
    })
    // A little headroom, so the last line never crowds the footer.
    let size = _materials-sizes.find(size => measure(at(size)).height <= region.height - 14pt)
    at(if size == none { _materials-sizes.last() } else { size })
  }),
)

/// Turns a chat message's text into content for `materials-slide`, so the
/// message file is the single source. WhatsApp's `*bold*` and `_italic_`
/// carry over; "1." lines become a numbered list and "-" lines a bulleted
/// one; Typst's other markup characters are escaped. The first line, the
/// message's title, is dropped unless `skip-title: false`.
#let whatsapp-text(source, skip-title: true) = {
  let lines = source.replace("\r", "").split("\n")
  if skip-title and lines.len() > 0 { lines = lines.slice(1) }
  let safe(line) = {
    let s = line
    for ch in ("\\", "#", "$", "@", "<", ">", "`", "=", "~", "/") { s = s.replace(ch, "\\" + ch) }
    eval(s, mode: "markup")
  }
  let out = ()
  let numbered = ()
  let bulleted = ()
  for line in lines.map(l => l.trim()) {
    let n = line.match(regex("^(\d+)\.\s+(.*)$"))
    let b = line.match(regex("^[-•]\s+(.*)$"))
    if n == none and numbered.len() > 0 { out.push(enum(..numbered)); numbered = () }
    if b == none and bulleted.len() > 0 { out.push(list(..bulleted)); bulleted = () }
    // Keep the number as written, so a list that resumes after a paragraph
    // goes on from 5, not back to 1.
    if n != none { numbered.push(enum.item(int(n.captures.at(0)), safe(n.captures.at(1)))) }
    else if b != none { bulleted.push(safe(b.captures.at(0))) }
    else if line != "" { out.push(block(below: .7em, safe(line))) }
  }
  if numbered.len() > 0 { out.push(enum(..numbered)) }
  if bulleted.len() > 0 { out.push(list(..bulleted)) }
  out.join()
}

/// What to read before the next lecture, as `(source, where, what)` rows:
/// `([Vercellis (2009)], [§1.1–1.2, pp. 3–7], [what BI is])`.
#let reading-slide(title: [Read before the next lecture], ..items) = slide(
  title: title,
  self => {
    let pal = _pal(self)
    _tab([Reading])
    v(16pt, weak: true)
    for (source, where, what) in items.pos() {
      block(below: 18pt, {
        text(font: heading-font, size: 22pt, bottom-edge: "descender", source)
        h(.7em)
        text(size: 18pt, weight: "medium", fill: pal.accent, where)
        linebreak()
        text(size: 16pt, fill: pal.soft, what)
      })
    }
  },
)
