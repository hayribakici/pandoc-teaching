# Concept: pandoc-exams

Generate student and solution PDFs from Pandoc Markdown using LaTeX’s `exam`
document class. This is a working design, not an implemented interface.

## Structure

| Component | Purpose |
| --- | --- |
| YAML header | Exam information: title, teacher, date, class, duration, permitted aids. |
| Markdown body | Prompts, subquestions, choices, solutions, images, tables, and mathematics. |
| LaTeX template | Page layout, student details, headers, footers, and grading table. |
| Lua filter | Translate exam conventions and validate structure and points. |

## Metadata

Reuse Pandoc fields and group exam-specific fields under `exam`:

```yaml
---
title: "Class test: Linear functions"
author: "Teacher name"
date: "2026-12-10"
lang: de-DE
exam:
  school: "Example School"
  subject: "Mathematics"
  class: "8b"
  duration: "45 minutes"
  aids: [Ruler, Calculator]
---
```

Omit missing optional fields. Generate blank student-name and achieved-score
fields; calculate available points from questions. Keep longer instructions in
the Markdown body.

## Question conventions

Use standard Pandoc syntax with project-specific classes and attributes.
The heading text is the prompt itself, rendered beside its number.
Normal Markdown content can follow it.

| Element | Markdown | Intended output |
| --- | --- | --- |
| Question | `# Prompt {.question points=3}` | **1.** Prompt, with points. |
| Subquestion | `## Prompt {.part points=2}` | **a)** Prompt, with points. |
| Section | Heading without an exam class | Ordinary section heading. |
| Multiple choice | `.question .multiple-choice` and task-list items | Square selection boxes. |
| Single choice | `.question .single-choice` and task-list items | Circular selection markers. |
| Answer option | `- [ ] Option` / `- [x] Correct option` | Unmarked for students; correct answers marked in solutions. |
| Solution | `::: {.solution}` … `:::` | Solution content for the containing question or part. |

```markdown
# Consider the function $f(x) = 2x + 3$. {.question}

## State the slope. {.part points=2}

::: {.solution}
The slope is 2.
:::

## Find the intersection with the y-axis. {.part points=3}

# What is $2 \times 3$? {.question .single-choice points=1}

- [ ] 5
- [x] 6
- [ ] 8
```

## Intended rules

| Concern | Rule |
| --- | --- |
| Numbering | Generate question and part numbers automatically. |
| Points | Sum scored parts; reject additional parent points to prevent double counting. |
| Choice types | Declare the type explicitly; a single-choice key needs exactly one correct answer. |
| Student output | Remove solutions and correct-answer markings before writing student LaTeX; verify the PDF too. |
| Ordinary lists | Keep normal Markdown list behavior. |
| Compatibility | Exam behavior requires our filter; plain Pandoc conversion does not conceal answers. |

Before release, check a representative exam for numbering, independently
calculated totals, invalid input, and answer exclusion. Visually inspect both
PDF versions for formulas, clipping, answer space, and page breaks.

## Open decisions

| Area | Still to decide |
| --- | --- |
| Metadata and layout | Required fields, localization, point placement, headers, and page breaks. |
| Hierarchy | Deeper subparts, section boundaries, and shared instructions. |
| Scoring | Missing/fractional/bonus points, partial credit, and incomplete answer keys. |
| Answer space | Blank, lined, or squared areas and their authoring syntax. |
| Output | Student/solution commands, filenames, and solution placement. |

References: [exam class](https://ctan.org/pkg/exam),
[Pandoc Markdown](https://pandoc.org/MANUAL.html#pandocs-markdown),
[Lua filters](https://pandoc.org/lua-filters.html).
