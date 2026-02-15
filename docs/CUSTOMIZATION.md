# Customization Guide

This guide explains how to adapt the template for journal submission, working paper circulation, and coauthor collaboration.

## 1. Metadata and title page

Edit these fields in `main.tex`:

- `\papertitle`
- `\paperdate`
- `\papernote`
- `\author{...}`

For blind review, replace the author block with anonymized text (for example, `Author details omitted for review`).

## 2. Section ordering

`main.tex` controls section inclusion via `\input{...}`.

To add/remove/reorder sections:

1. Create or rename files under `sections/`.
2. Update the `\input{...}` list in `main.tex`.
3. Keep numeric prefixes (`01_`, `02_`, etc.) for stable ordering.

## 3. Bibliography style

Default style is `plainnat`.

To switch styles:

- Replace `\bibliographystyle{plainnat}` with another style (for example `apalike`, `chicago`, or journal-specific `.bst`).
- Keep `natbib` citation commands in text (`\citet`, `\citep`).

## 4. Tables from statistical software

Recommended pattern:

- Put machine-generated tabular output in `tables/*_body.tex`.
- Wrap each body with a human-maintained table shell in `tables/*.tex` for caption, notes, label, and formatting consistency.

This keeps generated files isolated from manuscript formatting decisions.

## 5. Figures

Store figure files in `figures/`.

Replace the placeholder box in `sections/10_tables_figures.tex` with:

```latex
\includegraphics[width=0.9\textwidth]{figures/your_figure_filename}
```

Use vector (`.pdf`) for line charts when possible.

## 6. Journal profile toggles

For stricter journal formatting, create alternate entrypoints, such as:

- `main_working_paper.tex`
- `main_submission.tex`

Both can reuse the same section files and bibliography while changing only class/package settings.

## 7. Collaboration hygiene

- Do not commit `.aux`, `.log`, `.bbl`, or build artifacts (already covered by `.gitignore`).
- Keep comments concise and practical.
- Preserve labels to avoid breaking references during edits.
