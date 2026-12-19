# pandoc-slides

Create a standalone Reveal.js presentation from Markdown with Pandoc.

![Slides preview: formulas, two columns, and a board grid](examples/preview.png)

## Installation and usage

With Pandoc installed, run these commands from the repository root.

```sh
./slides/install.sh
pandoc-slides slides/examples/example.md
```

Open [example.html](examples/example.html) in a browser.

## Writing slides

The title and optional subtitle create a title slide. Use a horizontal rule
between slides and `##` for their headings. Pandoc converts TeX formulas to
MathML so the browser can display them without loading a math script.

Write image paths relative to your Markdown file. For example, if
`lesson.md` and `graph.png` are in the same folder, use `![Graph](graph.png)`.
`pandoc-slides` looks there first, then in the directory where you ran it.
It always loads the installed slide defaults.

```markdown
---
title: Linear functions
subtitle: Slope and y-intercept
---

## Introduction

A linear function has the form $f(x) = mx + b$.

---

## Practice

Draw the graph of $f(x) = 2x + 1$.
```

The [presentation settings](slides.yaml) use a 1280 × 720 canvas with slide
numbers. Navigation arrows and the progress bar are hidden. Values under
`variables` take precedence over a lesson's YAML header. After editing the
project's slide resources, rerun `./slides/install.sh` to update the installed copies.

For more options, see [Pandoc's slide syntax](https://pandoc.org/MANUAL.html#structuring-the-slide-show).
