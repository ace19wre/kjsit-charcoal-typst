// Shared body for the report demos: the red and blue demos render the same
// chapters, so the two colours can be compared side by side. The text is
// sample text.

= Introduction

Crop diseases cut harvests every season, and the first sign is usually on the
leaves. A farmer who can photograph a leaf and get an answer in the field can
treat a crop days earlier than one who waits for an expert visit.

This report describes a small image classifier for leaf diseases, trained on a
public collection of labelled leaf photographs @hughes2015open, and how it was
evaluated.

== Aim

To build and evaluate a model that names the disease, if any, in a photograph of
a single leaf.

== Scope

The work covers three crops and twelve classes, including healthy leaves. Field
deployment on a phone is left for later work.

= Method

== Data

Images were resized to 224 × 224 pixels and split 70/15/15 into training,
validation and test sets, keeping every plant's photographs in one set only.

#figure(
  table(
    columns: (1fr, auto, auto, auto),
    align: (left, right, right, right),
    table.header[*Crop*][*Classes*][*Images*][*Healthy share*],
    [Tomato], [5], [9,120], [18%],
    [Potato], [3], [2,152], [35%],
    [Apple], [4], [3,171], [52%],
  ),
  caption: [The three crops in the data set.],
)

== Model

A small convolutional network was fine-tuned from weights trained on general
photographs, as in earlier work on this data @mohanty2016using. The loss is the
usual cross-entropy,

$ L = - sum_(c=1)^C y_c log hat(y)_c , $

where $y_c$ is 1 for the true class and $hat(y)_c$ is the predicted probability.

```python
def accuracy(predictions, labels):
    """Share of predictions that match the labels."""
    correct = sum(p == y for p, y in zip(predictions, labels))
    return correct / len(labels)
```

= Results

#let bars = ((94, [Tomato]), (91, [Potato]), (97, [Apple]))
#figure(
  grid(
    columns: (auto, 1fr, auto),
    row-gutter: .6em,
    column-gutter: .8em,
    align: horizon,
    ..bars.map(((v, name)) => (
      name,
      box(width: v * 1%, height: .9em, fill: luma(110)),
      [#v%],
    )).flatten(),
  ),
  caption: [Test accuracy for each crop.],
)

The model is weakest on potato leaves, where early and late blight look alike in
low light.

= Conclusion

A fine-tuned network names leaf diseases well enough to be useful in the field.
The next step is testing it on photographs taken by farmers rather than in a
studio.

#bibliography("demo-report.bib")
