# pandoc-slides

Create a standalone Reveal.js presentation from Markdown with Pandoc.

![Slides preview: formulas, two columns, and a board grid](examples/preview.png)

## Installation and usage

Run these commands from the repository root with Pandoc, `curl` and `shasum`
installed. The first installation downloads EasyTimer.js and the DSEG7 font.

The installer places CSS and JavaScript in the root of Pandoc's data directory,
Lua filters in `filters/`, `slides.yaml` in `defaults/` and downloaded files in
`vendor/`. The command goes in `~/.local/bin` by default.

```sh
./slides/install.sh
pandoc-slides slides/examples/example.md
```

Open [example.html](examples/example.html) in a browser. On slide 4, use the
right and left arrow keys to step through the table. On slides 5 and 6, click
the timer to start each activity. The [Markdown source](examples/example.md)
also shows formulas, columns and boards.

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

## Project layout

Each feature keeps its Lua filter and any related CSS or JavaScript together
in [boards/](boards/), [geogebra/](geogebra/), [tables/](tables/) or [timer/](timer/).
Shared styles live in [css/base.css](css/base.css) for typography and columns
and [css/print.css](css/print.css) for screen and print alternatives.

Pandoc embeds the stylesheets listed in `slides.yaml` in order. The timer
filter adds its own stylesheet and scripts only to decks with a timer.

## Countdown timer

Add a duration in minutes and seconds to a `#` or `##` heading.

```markdown
## Pair work {timer="05:00"}

Compare your answers with a partner.
```

Click the digits to start, pause or resume. The ↺ button restores the original
time and waits for you to start again. Each timer runs independently and keeps
counting when you change slides.

The digits turn amber for the last 30 seconds and red at zero. The slide stays
in place. Click the digits to start another round.

## Code and diagrams

Label a fenced code block with its language. Pandoc highlights the code
without running it. Use a fragment to reveal the answer after students
predict the output.

````markdown
```python
for x in [-1, 0, 1]:
    print(2 * x + 1)
```

::: {.fragment}
The program prints `-1`, `1` and `3`, each on its own line.
:::
````

For diagrams, use a `mermaid` code block and run the optional
[Mermaid CLI](https://github.com/mermaid-js/mermaid-cli) before Pandoc.
Run both commands in the lesson folder.

````markdown
```mermaid
flowchart LR
    A[Input x] --> B[Multiply by 2] --> C[Add 1] --> D[Output y]
```
````

```sh
mmdc -i lesson.md -o rendered.md
pandoc-slides rendered.md
```

Edit `lesson.md` and rerun both commands after changes. Mermaid CLI writes
`rendered.md` and the SVG files beside it. Pandoc embeds the diagrams in
`rendered.html`, so you only need the HTML file to present.

If Mermaid CLI cannot find Chrome, set `PUPPETEER_EXECUTABLE_PATH` to
your Chrome executable when running `mmdc`. For example, on macOS you can use
`PUPPETEER_EXECUTABLE_PATH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" mmdc -i lesson.md -o rendered.md`.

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

## Tables

Every Markdown table is compact by default. A plain table has a pastel blue
header and alternating white and pale blue rows. To change the color, leave
a blank line after the table and add a line beginning with `:`.

```markdown
| Activity |   Time |
|----------|-------:|
| Read     |  5 min |
| Discuss  | 10 min |
| Write    | 15 min |
| Review   |  5 min |

: {color=orange}
```

Choose `blue`, `orange`, `purple`, `red`, `green`, `brown`, `teal` or `yellow`.
For a custom color, use a three- or six-digit hex code such as
`: {color="#B53384"}`. The header, stripes, separators and active row all
use shades of that color.

![Eight preset table colors and one custom hex color](examples/tables.png)

Color and sizing are independent. Set `width` for the whole table and
`widths` for fixed column proportions. Use one positive weight per column.
For example, `1 3` and `25 75` give the same split. With column weights, the
table fills the available width unless you specify a different `width`.

Put visibility classes on the same line as the other table attributes.
For example, `: {.screen-only color=purple}` shows a purple table on screen
and `: {.print-only}` shows a table only in print.

### Highlighting rows

```markdown
| Step | Activity |
|------|----------|
| [Read]{.row-done} | Identify the slope. |
| [Start]{.row-active} | Mark the y-intercept. |
| [Move]{.fragment .highlight-current-row} | Use the slope to find a second point. |
| [Connect]{.fragment .highlight-current-row} | Draw the line. |

: {color=green width="90%" widths="1 3"}
```

Mark text in one cell to control the whole row. All rows stay readable.

- `.row-done` fades a completed row and adds a checkmark.
- `.row-active` highlights the starting row. Neither static marker adds a step.
- `.fragment .highlight-current-row` moves the highlight on the next step.
  The previous row fades and gains a checkmark. Stepping back restores it.

## GeoGebra

Copy the material ID from the end of a GeoGebra link such as
`https://www.geogebra.org/m/rtr26rrs`. The applet loads from GeoGebra
and needs internet access during the presentation.

```markdown
::: {.geogebra id=rtr26rrs height=400 width=1200}
:::
```

Width and height are optional positive integers in pixels. They default to
1200 × 400. Add `.center` to center the applet. Text inside the block appears
below it. For a paper alternative, add `.screen-only` to the applet and put a
screenshot in a separate `.print-only` block.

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
