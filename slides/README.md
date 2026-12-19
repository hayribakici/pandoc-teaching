# pandoc-slides

Create a standalone Reveal.js presentation from Markdown with Pandoc.

![Slides preview: formulas, two columns, and a board grid](examples/preview.png)

## Installation and usage

With Pandoc installed, run these commands from the repository root.
The installer copies the files in `slides/css/` directly into the root of
Pandoc's data directory. Lua filters go in `filters/`, and `slides.yaml` goes
in `defaults/`. The command goes in `~/.local/bin` by default.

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

## Columns and alignment

Choose `.columns-20`, `.columns-40`, `.columns-50`, `.columns-60` or `.columns-80`
for two columns. The number gives the first column's share of the available
width. Use `.columns-3` with three children for equal thirds. Wrap a block in
`.center` to center its text horizontally.

```markdown
:::: {.columns-40}
::: {.column}
**Question**
:::

::: {.column}
What does the slope tell us?
:::
::::
```

## Boards

Choose the **position** on the outer block and the **writing surface** on
the inner `.board`. A plain `.board` uses the original square grid.

![Ten board surfaces, including writing lines, graph grids and music staves](examples/boards.png)

```markdown
:::: {.board-right}
::: {.board-text}
Write the opening of a story without naming the setting.
:::

::: {.board .lined}
:::
::::
```

Place the board beside the instructions with `.board-right` or `.board-left`,
or below them with `.board-bottom`. For a full slide, use `.board-full`
and omit `.board-text`. Keep the outer block directly on the slide so
Reveal.js can size it to the remaining height.

| Surface | Example use |
| --- | --- |
| `.board` | Count squares to compare areas. |
| `.board .blank` | Sketch a plant cell or a map. |
| `.board .lined` | Write sentences or a translation. |
| `.board .lined-margin` | Put dates or key terms in the left margin. |
| `.board .dotted` | Align boxes in a flowchart. |
| `.board .millimeter` | Plot measurements with five subdivisions per square. |
| `.board .coordinates` | Plot functions on centered axes. |
| `.board .isometric` | Draw objects made from cubes. |
| `.board .polar` | Explore rotational symmetry with rays every 15°. |
| `.board .staff` | Write music on five-line staves. |

The side column defaults to 25%. Grid spacing defaults to 25px, writing lines
to 40px and staff lines to 16px. Adjust either setting on the outer block
with `style="--sidebar-width: 35%; --board-grid-size: 30px"`. The patterns
scale with the slide, so a millimeter grid has no fixed physical dimensions.

Run `pandoc-slides slides/examples/boards.md` to try
[one classroom activity per surface](examples/boards.md).

## Screen and print

Use `.screen-only` for a classroom prompt and `.print-only` for its paper
alternative. To preview the print layout, open the HTML file with
`?print-pdf` appended to its URL, before any slide number.

```markdown
::: {.screen-only}
Which point comes next?
:::

::: {.print-only}
Write the coordinates of two more points on the line.
:::
```

For more options, see [Pandoc's slide syntax](https://pandoc.org/MANUAL.html#structuring-the-slide-show).
