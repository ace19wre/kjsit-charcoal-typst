// Teaching slides demo: one of each, from a Business Intelligence lecture.
// Compile with `--input variant=light` for the light variant and
// `--input handout=true` to collapse the reveals for printing.

#import "kjsit/lib.typ": *
#import kjsit.charcoal: *
#import kjsit.teaching: *

#show: charcoal-theme.with(
  variant: sys.inputs.at("variant", default: "dark"),
  section-numbering: n => [L#n],
  config-common(handout: sys.inputs.at("handout", default: "false") == "true"),
  config-info(
    programme: [B.Tech. · Final Year · Sem VII],
    course: [Business Intelligence],
    course-code: [AIDLC7041],
    module: [Module 1],
    title: [Introduction to Decision Support Systems and Business Intelligence],
    author: "Prof. A. B. Name",
    designation: [Student],
    institution: [K. J. Somaiya Institute of Technology, Sion, Mumbai-22],
    short-title: [AIDLC7041 · Module 1],
    case: [Kettle & Kulhad],
    logo: image("assets/kjsit-print.svg"),
    logo-light: image("assets/kjsit-print-white.svg"),
    trust-logo: image("assets/Trust.svg"),
    seal: image("assets/favicon.svg"),
    seal-light: image("assets/favicon-white.svg"),
    cover-seal: image("assets/favicon-ghost.svg"),
    cover-seal-dark: image("assets/favicon-ghost-dark.svg"),
  ),
)

#title-slide()

= What BI is: from data to knowledge <sec:data-to-knowledge>

#case-slide(
  title: [Monday, 9:04 am],
  facts: (
    ([40], [cafés across Mumbai and Pune]),
    ([2.1 lakh], [loyalty-app members]),
    ([1.2 cr], [bills last year]),
  ),
)[
  The founder's WhatsApp to the analytics team: *"Thane is down 12% in March. Why? I need it by Friday."*
]

#objectives-slide(
  outcome: [CO1],
  [Define business intelligence and say what it's for],
  [Tell data, information and knowledge apart in a real example],
  [Name the internal and external data a BI system draws on],
)

#warm-up-slide(
  title: [What do you remember from L1?],
  ([What does BI turn data into?], [information and knowledge for decisions]),
  ([Give one *external* data source for a café chain.], [monsoon forecasts, festival calendar, a rival's prices]),
  ([Two words: what must BI decisions be?], [effective and timely]),
)

#check-slide(
  title: [Data, information or knowledge?],
  [_"Average bill at the Thane café fell from ₹155 to ₹146."_],
  options: ([Data], [Information], [Knowledge], [None of these]),
  answer: 1,
  why: [*B. Information:* bills (data) were summarised into a figure that means something.

    *Not knowledge:* that needs the _why_ and what to do. "The new mall food court took our lunch crowd, so a thali combo will win it back" is knowledge.],
)

#activity-slide(title: [Sort the statements], mode: [Pairs], time: [6 min])[
  Eight Kettle & Kulhad statements are on the next slide. Mark each one *D* (data), *I* (information) or *K* (knowledge) in your notebook.
][
  A letter for each of the eight, and the one you argued about.
]

// The material, from the same text as an optional chat message; a deck would
// usually `read()` it from the message's file.
#materials-slide(title: [Sort the statements])[
  #whatsapp-text("*BI · L1 · Sort the statements*
With your partner, mark each one D (data), I (information) or K (knowledge).

1. T-0412 · Thane · 08:12 · vada pav · ₹30 · UPI
2. Member M-58213, Andheri, joined 2023
3. Cold-coffee sales rise by about 6% for every 1 °C above 30 °C
4. Pune cafés sold 18% more chai in July than in June

Be ready to defend the one you argued about.")
]

#worked-slide(
  title: [One vada pav, till to dashboard],
  intro: [8:12 am, the Thane café sells a vada pav for ₹30, paid by UPI.],
  aside: block(width: 100%, inset: 12pt, stroke: .8pt + cool-gray)[
    #set text(size: 15pt)
    Figure: the BI architecture, with the current layer lit up as each step appears.
  ],
  [The *till* records a row: café, time, item, price, UPI reference, member ID.],
  [Overnight *ETL* checks it, fixes the café code, loads it.],
  [The *warehouse* adds it to daily sales by café and item.],
  [A *data mart* for operations keeps the last 13 months.],
  [The area manager's *dashboard* shows Thane's morning trade.],
)

#myth-slide(
  [If the data is anonymised, there's no ethical problem.],
  [Anonymised data can often be re-identified by joining it with other data, and _using_ it can still be unfair or manipulative. Ethics covers how data is used, not only who it names.],
)

#exit-slide[
  In one sentence: what turns information into knowledge?
]

#reading-slide(
  ([Vercellis (2009)], [§1.1–1.2, pp. 3–7], [What BI is for; data, information and knowledge]),
  ([Grossmann & Rinderle-Ma (2015)], [§1.1, pp. 1–3], [How the definition of BI changed; its four features]),
)

#ending-slide[Questions?]
