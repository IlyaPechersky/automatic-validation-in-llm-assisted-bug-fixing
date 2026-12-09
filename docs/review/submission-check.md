# Chapter submission check — 9 December 2026

## Delivered content

Chapter 1 defines the problem, aim, objectives, three research questions, hypotheses, scope and expected contributions. Chapter 2 develops a thematic literature synthesis, compares the closest methods and states a bounded research gap. Approximately 5,000 source words cover both chapters; bibliography and front matter are additional.

The review uses 32 real publications or preprints. Primary records, author-hosted papers and DOIs were used to check identities and the claims cited. The separate corrected CSV retains all 35 supplied matrix entries, including relevant sources not cited in the chapter text. It replaces indirect or unrelated evidence links and records title/version corrections. The Google Sheet itself has not been edited; the CSV is ready to import.

## Substantive consistency

- Validation and generated-test patch selection are explicitly acknowledged in SWT-Bench and Agentless.
- “Independent” evaluation is defined as withheld from the repair process, without claiming complete semantic correctness or absence of training contamination.
- Online reproduction-test generation is separated from retrospective reference-patch qualification.
- The primary comparison estimates a policy effect; frozen-candidate checks are a separate filtering analysis.
- Reliability, acceptance rate and delivered yield have distinct denominators. Zero acceptance does not imply perfect reliability.
- Check generation, retries, command time and setup amortisation are included in resource accounting.
- Rejected or timed-out runs are not automatically false rejections; unknown evaluation outcomes remain explicit in the protocol.
- All experiments and implementation objectives are prospective. The illustrative numerical example is labelled hypothetical.

## Build and document checks

Compiled successfully with Typst 0.15.1 using the repository entry point and Times New Roman. No compilation warnings or missing citations were reported.

| Output | Pages | Contents verified |
| --- | ---: | --- |
| `releases/chapters-1-2-2026-12-09.pdf` | 18 | Chapters 1 and 2, workflow figure, comparison table, references |
| `releases/chapter-1-introduction-2026-12-09.pdf` | 8 | Chapter 1 and its references; no Chapter 2 |
| `releases/chapter-2-literature-review-2026-12-09.pdf` | 13 | Chapter 2 with correct numbering and its references; no Chapter 1 |

Used `pdfinfo` to inspect counts and metadata and `pdftotext -layout` to verify text and chapter selection. Checked for placeholder text, duplicate bibliography keys, missing source keys and text replacement characters. Parsed all 35 CSV rows. Inspected rasterised PDF pages containing the chapter opening, workflow figure, comparison table and references. Reference headings and running headers are unnumbered, and unused figure/table lists are omitted in individual outputs.

`git diff --check` passes. These are document checks, not repair-system experiments.

## Remaining study decisions

The eventual methodology must pin the agent/model versions, task manifest, numerical budgets and repetition count before final outcome analysis. The current material does not invent these completed decisions. No supervisor-specific formatting instructions were supplied; the English language and repository's Innopolis-based layout have been retained with readable paragraph spacing.
