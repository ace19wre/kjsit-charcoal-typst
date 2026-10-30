// Shared body for the demo decks: the dark and light demos render the same
// slides, so the two variants can be compared side by side.

#import "kjsit/brand.typ": *

= Introduction

== Why this template

- One source file, two KJSIT looks: set `variant` to switch dark and light
- Brand palette and type from the Somaiya Brand Centre
  - Power Red, Vitality Red, Cool Gray and Dark Gray
  - Marcellus headings, Fira Sans body
- Everything Touying offers still works: `#pause`, notes, handouts

== Step by step

Build the argument one point at a time.

#pause

1. State the problem clearly
2. Show what was tried before

#pause

3. Present your approach and *why* it works

== Two columns

#slide(composer: (1fr, 1fr))[
  === Left
  Text, figures or code on one side.

  #callout(title: [Note])[
    `callout` works in both variants.
  ]
][
  === Right
  $ f(x) = integral_0^x e^(-t^2) dif t $

  Inline maths like $O(n log n)$ uses New Computer Modern.
]

= Results

== A table

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (left, right, right, right),
    table.header[Model][Precision][Recall][F1],
    [Baseline], [0.71], [0.64], [0.67],
    [Ours (small)], [0.82], [0.78], [0.80],
    [Ours (large)], [*0.88*], [*0.85*], [*0.86*],
  ),
  caption: [Scores on the held-out test set.],
)

== Some code

```python
def accuracy(predictions, labels):
    """Share of predictions that match the labels."""
    correct = sum(p == y for p, y in zip(predictions, labels))
    return correct / len(labels)
```

Highlight what matters with #alert[alert], and keep code short.

== Chart colours

#let bars = ((40, [CE]), (32, [IT]), (24, [EXTC]), (18, [AI-DS]), (12, [MECH]))
#grid(
  columns: (auto, 1fr),
  row-gutter: .5em,
  column-gutter: .8em,
  align: horizon,
  ..bars.enumerate().map(((i, (v, name))) => (
    text(size: .8em, name),
    box(width: v * 2%, height: .9em, fill: chart-colors.at(i)),
  )).flatten(),
)

The secondary palette is reserved for charts; `chart-colors` gives it in order.
