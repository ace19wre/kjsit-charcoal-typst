// A KJSIT question paper (term test or end-semester), in the college's format:
// the institute heading and an exam-details box on every page, the
// instructions, then one table per question with its sub-questions, marks, CO
// and Bloom's taxonomy level.
//
//   #import "kjsit/question-paper.typ": *
//   #show: question-paper.with(
//     course-code: "AIC601",
//     course-name: [Artificial Neural Network],
//     date: "18/05/2026",
//     instructions: ("All questions are compulsory.", "Assume suitable data, if necessary."),
//   )
//   #section(number: 1, total: 3, attempt: 2, max: 10)
//   #q(co: "CO2", bt: "U")[Why is learning important in an ANN?]
//
// `section` starts question N: "Solve any `attempt` out of `total`", worth
// `max` marks in all (split evenly). `break-before: true` moves the whole
// question to a new page. `q` adds a sub-question to the last section.
// Questions may hold anything: maths, figures, tables, code.

/// Paper typeface: the college's Times New Roman. Where it isn't installed
/// (it may not be shared), Typst's built-in Libertinus Serif takes over.
#let paper-font = ("Times New Roman", "Libertinus Serif")

#let _exam-data = state("kjsit-exam-data", ())

/// Start question `number`: answer any `attempt` of `total`, `max` marks in all.
#let section(number: 1, total: 3, attempt: 2, max: 10, break-before: false) = {
  _exam-data.update(curr => {
    curr.push((
      num: number, total: total, attempt: attempt, max: max,
      questions: (), break-before: break-before,
    ))
    curr
  })
}

/// A sub-question of the last section, with its course outcome and Bloom's level.
#let q(co: "", bt: "", body) = {
  _exam-data.update(curr => {
    assert(curr.len() > 0, message: "add a #section(..) before the first #q(..)")
    let last = curr.pop()
    last.questions.push((co: co, bt: bt, body: body))
    curr.push(last)
    curr
  })
}

/// The question paper.
///
/// - institute-name, affiliation (content): the two heading lines.
/// - academic-year, exam-session, program, department, scheme, exam-type,
///   year, semester, course-code, course-name, date, duration (str, content):
///   the exam-details box.
/// - max-marks (int): shown in the box.
/// - instructions (array): numbered in a box above the first question.
#let question-paper(
  institute-name: [K. J. Somaiya Institute of Technology, Sion, Mumbai - 22],
  affiliation: [(Autonomous College Affiliated to University of Mumbai)],
  academic-year: "2025-26",
  exam-session: "May - June",
  program: "B.Tech.",
  department: "AI&DS",
  scheme: "III",
  exam-type: "Regular",
  year: "T.Y.",
  semester: "VI",
  course-code: "XYZ123",
  course-name: [Course Name],
  date: "DD/MM/YYYY",
  duration: "2.5 Hours",
  max-marks: 60,
  instructions: (),
  body,
) = {
  set document(title: [#course-code #course-name, #exam-session #academic-year])
  set text(font: paper-font, size: 10pt)
  set par(justify: true)
  set math.mat(delim: "[")

  let heading-box = {
    align(center)[
      #text(weight: "bold", size: 12pt)[#institute-name] \
      #text(weight: "bold", size: 12pt)[#affiliation]
    ]
    rect(width: 100%, stroke: 0.5pt, inset: 5pt)[
      #set text(size: 9pt)
      #grid(
        columns: (1fr, 1fr, 1fr),
        inset: 2.5pt,
        align: center,
        grid.cell(colspan: 3)[#exam-session, #academic-year],
        grid.cell(colspan: 3)[Program: #program #department, Scheme: #scheme],
        grid.cell(colspan: 3)[#exam-type Examination: #year Semester: #semester],
        grid.cell(colspan: 3)[Course Code: #course-code Course Name: #course-name],
        align(left)[Date of Exam: *#date*], [Duration: *#duration*], align(right)[Max. Marks: *#max-marks*],
      )
    ]
  }

  set page(
    paper: "a4",
    margin: (x: 1.5cm, top: 6cm, bottom: 1.5cm),
    header: heading-box,
    header-ascent: 1em,
    footer: context align(center)[*Page #counter(page).display() of #counter(page).final().first()*],
  )

  // The body only records sections and questions; nothing in it is printed.
  hide(body)

  context {
    let sections = _exam-data.final()
    let letters = "abcdefghijklmnopqrstuvwxyz".clusters().map(l => l + ")")

    if instructions.len() > 0 {
      rect(width: 100%, stroke: 0.5pt, inset: 8pt)[
        #set align(left)
        *Instructions:* \
        #for (i, inst) in instructions.enumerate() [(#(i + 1)) #inst \ ]
      ]
    }

    // Questions are stacked with no gaps between their tables, so the paper
    // reads as one continuous grid; `break-before` starts a new page.
    let out = ()
    let run = ()
    for (idx, sec) in sections.enumerate() {
      if sec.break-before and run.len() > 0 {
        out.push(stack(spacing: 0pt, ..run))
        run = ()
        out.push(pagebreak())
      } else if sec.break-before {
        out.push(pagebreak())
      }
      let each = calc.round(sec.max / sec.attempt, digits: 0)
      run.push(table(
        columns: (40pt, 1fr, 40pt, 35pt, 35pt),
        align: (center + horizon, left + horizon, center + horizon, center + horizon, center + horizon),
        stroke: 0.5pt,
        ..if idx == 0 {
          ([*Q. No.*], align(center + horizon)[*Question*], [*Max. Marks*], [*CO*], [*BT level*])
        },
        [*Q. #sec.num*],
        [*Solve any #sec.attempt questions out of #sec.total: (#each marks each)*],
        table.cell(rowspan: sec.questions.len() + 1, align: center + horizon)[#sec.max],
        [], [],
        ..for (i, item) in sec.questions.enumerate() {
          ([#letters.at(i)], item.body, [#item.co], [#item.bt])
        },
      ))
    }
    if run.len() > 0 { out.push(stack(spacing: 0pt, ..run)) }

    out.push(v(2em))
    out.push(align(center)[
      #box(baseline: -0.3em, line(length: 3cm, stroke: (dash: "dashed")))
      $crossmark$*END OF EXAMINATION PAPER*$crossmark$
      #box(baseline: -0.3em, line(length: 3cm, stroke: (dash: "dashed")))
    ])
    for item in out { item }
  }
}
