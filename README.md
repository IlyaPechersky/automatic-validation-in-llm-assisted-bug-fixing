# Automatic Validation in LLM-Assisted Bug Fixing

Master's thesis working materials on externally enforced validation for tool-using language-model agents repairing repository-level issues.

## Chapter submission

The current submission contains Chapter 1 (Introduction), Chapter 2 (Literature Review), and cited references. It establishes a proposed study; no repair experiments or empirical findings are reported.

- [Chapters 1 and 2, combined PDF](releases/chapters-1-2-2026-12-09.pdf)
- [Chapter 1: Introduction](releases/chapter-1-introduction-2026-12-09.pdf)
- [Chapter 2: Literature Review](releases/chapter-2-literature-review-2026-12-09.pdf)

## Sources and study design

- `thesis/chapters/` — English chapter sources in Typst.
- `thesis/refs.bib` — 32 cited publications and preprints, with primary links or DOIs.
- `docs/preliminary-study-design.md` — acceptance policies, information boundary, reproduction-test rules, resource accounting and planned analysis.
- `docs/review/literature-matrix-corrected.csv` — all 35 entries from the literature matrix, with primary sources and verification notes.
- `docs/review/source-audit.md` — bibliographic corrections, source-use boundaries and version policy.
- `docs/review/submission-check.md` — build and document checks for this submission.

The review is a focused narrative synthesis, not an exhaustive systematic review. Source-identity verification is distinguished from peer-review status and from validation of every claim in an entire paper.

## Build

Run from the repository root with Typst (checked with 0.15.1) and Times New Roman installed:

```bash
typst compile --root . thesis/main.typ releases/chapters-1-2-2026-12-09.pdf
typst compile --root . --input chapter=1 thesis/main.typ releases/chapter-1-introduction-2026-12-09.pdf
typst compile --root . --input chapter=2 thesis/main.typ releases/chapter-2-literature-review-2026-12-09.pdf
```

The default entry point includes both chapters. An individual Chapter 2 build retains its chapter number. Each output includes the references cited in that output.

## Layout

`lib.typ`, `typst.toml`, `example/` and `thumbnail.png` derive from the [Innopolis University Typst thesis template](https://typst.app/universe/package/modern-innopolis-thesis/). The shared template supports configurable paragraph spacing, conditional figure/table lists and unnumbered reference headings. Unrelated example material is not included in the chapter submission.
