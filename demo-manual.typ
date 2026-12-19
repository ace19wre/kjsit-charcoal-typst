// Manual demo: an A4 instructor's manual in the KJSIT brand, with each
// helper from `kjsit/manual.typ` used once.

#import "kjsit/manual.typ": *

#show: manual.with(
  eyebrow: [B.Tech. · Final Year · Sem VII · AIDLC7041],
  title: [Business Intelligence],
  subtitle: [Instructor's manual],
  description: [Module 1: Introduction to Decision Support Systems and Business Intelligence],
  author: "Prof. A. B. Name",
  designation: [Student],
  institution: [K. J. Somaiya Institute of Technology, Sion, Mumbai-22],
  logo: image("assets/kjsit-print.svg"),
  trust-logo: image("assets/Trust.svg"),
)

= L1 · What BI is: from data to knowledge

#at-a-glance(
  ([Syllabus], [1.1: BI concepts; data, information and knowledge; data for BI]),
  ([Outcome], [CO1]),
  ([Sources], [Vercellis (2009) §1.1–1.2]),
  ([Before class], [The activity's material is on the slide after its red slide. Nothing to print]),
)

== The plan

#table(
  columns: (17mm, 1fr, 30mm),
  table.header[Minutes][Slides][Device],
  [0–4], [Monday, 9:04 am · What would you need to answer her?], [Case hook, think-pair],
  [4–6], [By the end of this lecture], [Objectives],
  [27–31], [Why not just trust the manager?], [Concept check],
  [45–52], [Sort the cards], [Activity (pairs)],
  [57–60], [Before you leave], [Exit ticket],
)

== Talking points

=== 0–4 · The hook
Read the founder's message aloud, then give a minute to list what they'd need to
answer it. Take four or five answers before revealing the table.

#say[Six sources, six formats, and none of them was built to answer this question.]

=== 27–31 · Concept check
Run it as peer instruction: vote, discuss with someone who voted differently, vote
again. Answer *C*.

== Exit ticket

"In one sentence: what turns information into knowledge?" (2 marks)

#aside(title: [Model answer])[
  Information becomes knowledge when a decision maker uses it, together with their
  experience of the domain, to make a decision and act on it.
]

#cut-page([A], [L1 · Data, information or knowledge?], (
  text(font: mono-font)[T-0412 · Thane · 08:12 \ vada pav · ₹30 · UPI],
  [Member M-58213, Andheri, joined 2023],
  [Pune cafés sold 18% more chai in July than in June],
  [Rain doubles pakora orders, so stock extra besan when heavy rain is forecast],
), rows: 2)
