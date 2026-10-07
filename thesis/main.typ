#import "../lib.typ": *

#show: thesis.with(
  abstract: [This thesis investigates whether externally enforced validation improves the reliability of tool-using language-model agents in repository-level bug fixing.],
  font-family: "Liberation Serif",
  font-size: 12pt,
)

= Introduction <introduction>

#include "chapters/introduction.typ"

= Literature Review <literature-review>

#include "chapters/literature_review.typ"

#bibliography(
  title: "References",
  "refs.bib",
)
