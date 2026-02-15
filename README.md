# LaTeX Manuscript Template (Section-Separated)

A reusable manuscript template derived from the structure of `manuscript-claude`, but cleaned to be project-agnostic.

This repository is intentionally template-only: no empirical project files, data, figures, or manuscript content from prior projects are included.

## What this template gives you

- Section-by-section writing workflow (`sections/*.tex`)
- Centralized manuscript entrypoint (`main.tex`)
- Clean placeholders for tables, figures, bibliography, and appendix
- Extensive comments in source files for easier handoff and reuse
- Build support with either `latexmk` or `pdflatex` + `bibtex`

## Directory layout

```text
.
├── main.tex
├── references.bib
├── Makefile
├── .gitignore
├── docs/
│   └── CUSTOMIZATION.md
├── figures/
│   └── .gitkeep
├── sections/
│   ├── 00_abstract.tex
│   ├── 01_introduction.tex
│   ├── 02_literature.tex
│   ├── 03_institutional.tex
│   ├── 04_hypotheses.tex
│   ├── 05_data.tex
│   ├── 06_results.tex
│   ├── 07_robustness.tex
│   ├── 08_discussion.tex
│   ├── 09_conclusion.tex
│   ├── appendix.tex
│   └── 10_tables_figures.tex
└── tables/
    ├── Table1_main_results.tex
    └── Table1_main_results_body.tex
```

## Quick start

1. Clone this repository.
2. Open `main.tex` and edit metadata (title, author, date, note).
3. Replace placeholder text in `sections/*.tex`.
4. Add your bibliography entries to `references.bib`.
5. Build the PDF:
   - Preferred: `make pdf`
   - Alternate: `pdflatex main.tex && bibtex main && pdflatex main.tex && pdflatex main.tex`

## Build commands

```bash
make pdf      # Build manuscript PDF
make clean    # Remove intermediate files
make distclean # Remove intermediate files + PDF
```

If `latexmk` is unavailable, the Makefile automatically falls back to the standard `pdflatex/bibtex` sequence.

## Writing workflow recommendations

- Keep each major section in its own file under `sections/`.
- Keep generated regression table bodies in `tables/*_body.tex` and wrapper captions/notes in `tables/*.tex`.
- Keep figure assets under `figures/` and reference them from `sections/10_tables_figures.tex`.
- Use labels consistently (`sec:*`, `tab:*`, `fig:*`, `app:*`) for stable cross-referencing.

## Customization guide

See `docs/CUSTOMIZATION.md` for package, style, and submission-profile changes.

## License

MIT (see `LICENSE`).
