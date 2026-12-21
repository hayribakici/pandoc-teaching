# pandoc-worksheets

Create A4 worksheets with Pandoc and Typst.

## Install

Run the installer from the project root.

```sh
./worksheets/install.sh
```

Convert the example to PDF.

```sh
pandoc-worksheets worksheets/examples/example.md
```

## Exercises

```markdown
---
title: Hardware and Software
worksheet: 1
lang: en
---

# Hardware

**Describe** what hardware is and **give** two examples.

[]{lines=4}
```

Each `#` heading starts a numbered exercise. Put `[]{lines=4}` in its own paragraph for four writing lines. Use `lang: de` for German labels or `lang: en` for English (the default).

## Boards

[Example Markdown](examples/boards.md) · [Printable PDF](examples/boards.pdf)

Put a board in its own paragraph. The default height is 4 cm. Use `height=6cm` or `height=60mm` to change it.

| Markdown | Surface | Screenshot |
| --- | --- | --- |
| `[]{.board}` | Blank | ![Blank board](screenshots/blank.png) |
| `[]{.board .dotted}` | Dot grid | ![Dots spaced 5 mm apart](screenshots/dotted.png) |
| `[]{.board .grid}` | 5 mm squares | ![Square grid](screenshots/grid.png) |
| `[]{.board .millimeter}` | 1 mm squares | ![Millimeter paper with heavier lines every 5 mm](screenshots/millimeter.png) |
| `[]{.board .lined}` | Writing lines | ![Writing lines spaced 1 cm apart](screenshots/lined.png) |
| `[]{.board .lined-margin}` | Writing lines with a margin | ![Writing lines with a red left margin](screenshots/lined-margin.png) |
| `[]{.board .coordinates}` | Cartesian coordinates | ![Grid with centered horizontal and vertical axes](screenshots/coordinates.png) |
| `[]{.board .isometric}` | Isometric grid | ![Grid of equilateral triangles](screenshots/isometric.png) |
| `[]{.board .polar}` | Polar grid | ![Concentric circles and rays every 15°](screenshots/polar.png) |
| `[]{.board .staff}` | Music staves | ![Two five-line staves](screenshots/staff.png) |

## Columns

[Example Markdown](examples/columns.md) · [Printable PDF](examples/columns.pdf)

```markdown
:::: {.columns-40}
::: {.column}
Given $f(x) = 2x + 1$.

a) **Calculate** $f(-1)$ and $f(1)$.
b) **Plot** the line on the grid.

Each square represents one unit.
:::

::: {.column}
[]{.board .coordinates height=6cm}
:::
::::
```

`.columns-40` gives the first column 40% of the space and the second 60%, with a 6 mm gap. Use `.columns-3` for three equal columns. Add `.center` to the layout or an individual `.column` to center its contents.

| Layout | Screenshot |
| --- | --- |
| `.columns-20` | ![Two points beside a calculation with writing lines](screenshots/columns-20.png) |
| `.columns-40` | ![Instructions beside a coordinate grid](screenshots/columns-40.png) |
| `.columns-50` | ![Two equations with equal writing space](screenshots/columns-50.png) |
| `.columns-60` | ![A coordinate grid beside two equations and a question](screenshots/columns-60.png) |
| `.columns-80` | ![A question with a hint on the right](screenshots/columns-80.png) |
| `.columns-3 .center` | ![Three equations centered above their coordinate grids](screenshots/columns-3.png) |
