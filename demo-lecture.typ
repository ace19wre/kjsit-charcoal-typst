#import "kjsit/lib.typ": *
#import kjsit.charcoal: *

#show: charcoal-theme.with(
  section-numbering: n => [1.#n],
  config-info(
    programme: [B.Tech. · Final Year · Sem VII],
    course: [Deep and Reinforcement Learning],
    course-code: [AIC702],
    module: [Module 1],
    title: [Foundation of Deep Learning],
    author: "Prof. A. B. Name",
    designation: [Asst. Professor],
    department: [Dept. of Artificial Intelligence and Data Science],
    institution: [K. J. Somaiya Institute of Technology, Sion, Mumbai-22],
    short-title: [AIC702 · Module 1],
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

#agenda-slide(header: [Module 1 – Content], duration: [4 hours])

= Introduction to Neural Networks; Shallow Neural Networks <sec:neural-networks>

== The artificial neuron

- Weighted sum of inputs plus a bias: $z = bold(w)^top bold(x) + b$
- An activation function adds non-linearity: $a = sigma(z)$
- A shallow network has one hidden layer between input and output

= Deep Neural Networks; Recurrent Neural Networks; Reinforcement Learning <sec:deep-and-recurrent-networks>

== Going deeper

- Many hidden layers learn features at increasing levels of abstraction
- Recurrent networks reuse weights across time steps for sequences
- Reinforcement learning: an agent learns from rewards, not labels

= Successful Application Examples; Fundamental Principles and Techniques of Deep Learning and Reinforcement Learning <sec:applications-and-principles>

== Where it works

#table(
  columns: (auto, 1fr),
  table.header[Area][Example],
  [Vision], [Image classification, object detection],
  [Language], [Translation, speech recognition],
  [Control], [Game playing, robotics],
)

#ending-slide[Questions: name\@somaiya.edu]
