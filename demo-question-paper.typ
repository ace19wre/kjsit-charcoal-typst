#import "kjsit/question-paper.typ": *

#show: question-paper.with(
  academic-year: "2025-26",
  exam-session: "Nov - Dec",
  scheme: "III",
  exam-type: "Regular",
  year: "S.Y.",
  semester: "III",
  course-code: "XYZ301",
  course-name: [Data Structures],
  date: "01/12/2025",
  duration: "2.5 Hours",
  max-marks: 60,
  instructions: (
    "All questions are compulsory.",
    "Draw neat diagrams wherever applicable.",
    "Assume suitable data, if necessary.",
  ),
)

#section(number: 1, total: 3, attempt: 2, max: 10)
#q(co: "CO1", bt: "U")[Explain the difference between a stack and a queue, with one use of each.]
#q(co: "CO1", bt: "U")[What is a circular queue? Why is it preferred over a linear queue?]
#q(co: "CO2", bt: "Ap")[Convert the infix expression $(A + B) times C - D slash E$ to postfix, showing the stack at each step.]

#section(number: 2, total: 3, attempt: 2, max: 10)
#q(co: "CO2", bt: "U")[Write an algorithm to reverse a singly linked list in place.]
#q(co: "CO3", bt: "Ap")[Insert the keys 50, 30, 70, 20, 40, 60 and 80 into an empty binary search tree and draw the result.]
#q(co: "CO3", bt: "An")[Compare the time complexity of searching in an array, a linked list and a balanced binary search tree.]

#section(number: 3, total: 3, attempt: 2, max: 20)
#q(co: "CO4", bt: "Ap")[
  Find the shortest paths from vertex $A$ in the graph below using Dijkstra's algorithm.

  #align(center, table(
    columns: 4,
    align: center,
    [*Edge*], [*Weight*], [*Edge*], [*Weight*],
    [$A B$], [4], [$B D$], [5],
    [$A C$], [2], [$C D$], [8],
    [$B C$], [1], [$D E$], [3],
  ))
]
#q(co: "CO4", bt: "U")[Explain heap sort and sort the array 12, 3, 9, 15, 7, 1 using it.]
#q(co: "CO5", bt: "An")[What is hashing? Explain linear probing and chaining, and compare them.]
