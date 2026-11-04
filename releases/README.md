# Compiled thesis snapshots

This directory stores versioned PDF snapshots of the thesis draft. A snapshot name follows the pattern `thesis-draft-YYYY-MM-DD.pdf`, using the date on which it was compiled.

To create a new snapshot from the repository root:

```bash
typst compile --root . thesis/main.typ releases/thesis-draft-YYYY-MM-DD.pdf
```

The `--root .` option permits the main Typst document to import the shared template file at the repository root. Before committing a snapshot, confirm that Typst completes without errors, inspect the page count with `pdfinfo`, and extract text with `pdftotext` to check that the expected chapters and references are present.

## Current snapshot

- `thesis-draft-2026-11-04.pdf` — Introduction and Literature Review draft.
