#import "../lib.typ": *

#let selected-chapter = sys.inputs.at("chapter", default: "all")
#assert(("all", "1", "2").contains(selected-chapter), message: "chapter must be all, 1 or 2")

#set document(
  title: "Automatic Validation in LLM-Assisted Bug Fixing — " + if selected-chapter == "all" { "Chapters 1 and 2" } else { "Chapter " + selected-chapter },
  description: "Introduction and Literature Review. Research framing and proposed study; no empirical results are claimed.",
)

#show: thesis.with(
  abstract: [
    Repository-level repair agents must decide when a candidate patch is supported by enough evidence to submit. This work examines externally enforced development-time validation as an acceptance policy for a fixed tool-using language-model agent. The proposed study compares voluntary checking, a mandatory regression gate, and a gate augmented with an issue-specific reproduction test under common resource ceilings. It distinguishes the reliability of accepted patches from acceptance rate and delivered repair yield, and includes the cost of constructing tests, running checks and revising candidates. Withheld benchmark evaluation remains unavailable until each run has terminated. The literature review relates this design to repair overfitting, test oracles, repository benchmarks, structured repair workflows, generated tests, runtime feedback and learned verifiers. It identifies a bounded empirical question about the trade-off between acceptance evidence and resource use, rather than treating test-based validation as a new repair mechanism. These chapters establish the research rationale and a prospective evaluation design; they do not report experimental findings.
  ],
  font-family: "Times New Roman",
  font-size: 12pt,
  par-leading: 0.65em,
  par-spacing: 0.75em,
  chap-title-size: 24pt,
  h1-size: 28pt,
  h2-size: 17pt,
  h3-size: 14pt,
)

#set text(lang: "en")

#if selected-chapter in ("all", "1") [
  = Introduction <introduction>

  #include "chapters/introduction.typ"
]

#if selected-chapter in ("all", "2") [
  #if selected-chapter == "2" { counter(heading).update(1) }
  = Literature Review <literature-review>

  #include "chapters/literature_review.typ"
]

#pagebreak()
#heading(level: 1, numbering: none)[References]
#block[
  #set par(leading: 0.7em, spacing: 0.8em, first-line-indent: 0pt)
  #bibliography(title: none, "refs.bib", style: "ieee")
]
