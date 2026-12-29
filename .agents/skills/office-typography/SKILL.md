---
name: office-typography
description: "Apply and review current Microsoft Office-style typography for Pandoc-to-Typst worksheets. Use for Office font, hierarchy, paragraph rhythm, tables, callouts, headers, and print-readability decisions; do not use for Swiss-modern, LaTeX-minimal, or learning-style design."
---

# Office Typography

Use this skill when the worksheet style should feel familiar to current Microsoft Office/Word documents while remaining suitable for printed A4 worksheets.

## Foundation

- The current Microsoft Office default font is Aptos. Treat Aptos as the Office baseline; do not silently replace it with Calibri.
- The worksheet may deliberately adapt Office defaults for classroom readability. The current project baseline is 12pt body text, `1.15em` leading, and 16pt paragraph spacing.
- Keep the implementation source of truth in `worksheets/templates/styles/office.typst`. Do not create a second runtime typography registry.
- Keep typography decisions separate from grid geometry and component behavior.

Reference the official [Office theme documentation](https://support.microsoft.com/en-gb/office/foundations-experiences/new-office-theme) when a current Office default is in question. Microsoft’s [Word heading-style guidance](https://support.microsoft.com/en-au/word/add-a-heading-in-a-word-document) is the model for reusable Normal and Heading styles.

## Project hierarchy

The current Office worksheet hierarchy is:

- body: Aptos, 12pt, `1.15em` leading;
- `h1`: 16pt bold;
- `h2`: 14pt bold;
- `h3`: 13pt regular;
- `h4`: 12pt bold;
- `h5`: 11pt italic;
- exercise heading: a separate worksheet component, not a Markdown heading level;
- lists, tables, callouts, headers, footers, and answer lines derive their typography from the Office style.

Prefer clear hierarchy through size, weight, and spacing. Do not add decorative type treatments just to make levels look different.

## Tables and accessibility

- Use a real header row when the first row names columns.
- Use simple tables with no unnecessary merged or nested cells.
- Office tables may use banded rows; the band should be a subtle tint of the single accent color, not unrelated gray.
- Keep numeric columns aligned and use readable cell insets.

Follow Microsoft’s [Word accessibility guidance](https://support.microsoft.com/en-gb/accessibility/word/make-your-word-documents-accessible-to-people-with-disabilities?nochrome=true) for heading order, header rows, and simple table structure.

## Worksheet-specific constraints

- Preserve the semantic Markdown and Lua filter contract.
- Keep the 2×4 grid as a debug/alignment reference; do not force every paragraph or component into a grid cell.
- Keep full-width explanatory text, tables, boards, and callouts where the content needs the width.
- Keep callouts together across page breaks.
- Keep answer-line spacing consistent; the current Office baseline uses two body-leading intervals between rules.
- Use one restrained Office accent for headings, table headers, and rules. Semantic callout colors are an explicit exception.
- Prefer left-aligned text for worksheet prose.

## Validation

When changing Office typography:

1. Check that the requested font is visible in `typst fonts`.
2. Compile `worksheets/examples/typography.md` with `debug: true`.
3. Compile `worksheets/examples/functions.md` with `debug: true`.
4. Inspect body paragraphs, all heading levels, lists, tables, callouts, columns, and answer lines.
5. Compile once with `debug: false` before considering the change stable.

Make one visible typography change at a time. Do not introduce a spacing-token system unless repeated values have a clear, demonstrated consumer.
