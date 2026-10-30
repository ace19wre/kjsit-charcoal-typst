#import "kjsit/lib.typ": *
#import kjsit.charcoal: *

#show: charcoal-theme.with(
  variant: "light",
  config-info(
    title: [Plant Disease Detection from Leaf Images],
    subtitle: [Final year project review],
    author: ("Student One", "Student Two", "Student Three"),
    department: [Department of Computer Engineering],
    date: datetime(year: 2026, month: 10, day: 31),
    logo: image("assets/kjsit-print.svg"),
    logo-light: image("assets/kjsit-print-white.svg"),
    trust-logo: image("assets/Trust.svg"),
    seal: image("assets/favicon.svg"),
    seal-light: image("assets/favicon-white.svg"),
    cover-seal: image("assets/favicon-ghost.svg"),
    cover-seal-dark: image("assets/favicon-ghost-dark.svg"),
  ),
)

#title-slide(extra: [Guide: Prof. A. B. Name])

#agenda-slide()

#include "demo-content.typ"

#focus-slide[Questions so far?]

#ending-slide[Slides made with Typst + Touying]
