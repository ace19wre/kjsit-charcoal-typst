#import "kjsit/report.typ": *

#show: report.with(
  variant: "blue",
  title: [Plant Disease Detection from Leaf Images],
  author: "Student One",
  supervisor: "Prof. A. B. Name",
  date: datetime(year: 2026, month: 10, day: 31),
  report-type: [Machine Learning · Mini Project Report],
  repository: "https://github.com/example/plant-disease-detection",
  abstract: [
    A small convolutional network, fine-tuned on a public collection of leaf
    photographs, names the disease in a single-leaf image with over 90%
    accuracy on held-out test images for all three crops studied.
  ],
  keywords: [image classification, transfer learning, plant disease],
)

#include "demo-report-content.typ"
