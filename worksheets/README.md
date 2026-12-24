# pandoc-worksheets

Create printable A4 worksheets from Markdown with Pandoc and Typst.

## Quick start

```sh
# From the repository root
./worksheets/install.sh
export PATH="$HOME/.local/bin:$PATH"
pandoc-worksheets worksheets/examples/example.md
```

The PDF appears next to the [Markdown file](examples/example.md).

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

Each `#` heading starts a numbered exercise. Put `[]{lines=4}` on its own to leave four writing lines.

| Language | Sheet | Date | Exercise |
| --- | --- | --- | --- |
| `lang: en` | Worksheet 1 | Date | EXERCISE 1 |
| `lang: de` | AB 1 | Datum | AUFGABE 1 |

Labels default to English when `lang` is missing or has no translation.

## Page orientation and breaks

Worksheets start in portrait. Set `orientation: landscape` in the YAML header to start in landscape.

Put each break in its own paragraph between exercises.

| Markdown | Next page |
|---|---|
| `[]{.pagebreak}` | Keep the current orientation |
| `[]{.pagebreak .landscape}` | Switch to landscape |
| `[]{.pagebreak .portrait}` | Switch to portrait |

The orientation stays in effect until you change it. To change the default for all worksheets, edit `default-orientation` in [worksheets.yaml](worksheets.yaml) and rerun the installer.

## Page margins

Set `margin` in the YAML header. The default is `medium`.

| YAML | Left and right | Top | Bottom |
| --- | ---: | ---: | ---: |
| `margin: small` | 12 mm | 29 mm | 20 mm |
| `margin: medium` | 17 mm | 34 mm | 25 mm |
| `margin: large` | 22 mm | 39 mm | 30 mm |

To change the default for all worksheets, edit `default-margin` in [worksheets.yaml](worksheets.yaml) and rerun the installer.

## Notes, hints and rules

[Example Markdown](examples/functions.md) · [Printable PDF](examples/functions.pdf)

```markdown
::: {.rule}
In $f(x) = mx + b$, **m** is the slope.
:::
```

| Class | English | German |
| --- | --- | --- |
| `.note` | Note | Hinweis |
| `.hint` | Hint | Tipp |
| `.rule` | Rule | Merksatz |

## Images and tables

```markdown
![Slope](images/slope.png){width=84%}

| $x$    | $-1$ | $0$ | $1$ | $2$ |
|:-------|:----:|:---:|:---:|:---:|
| $f(x)$ |      | $1$ |     |     |
```

Use paths relative to the Markdown file. A standalone image with a description gets a caption.

![A captioned image, value table, hint and rule](screenshots/functions.png)

## Function plots and diagrams

Use a raw Typst block for a continuous function. Each square is one unit (5 mm).

````markdown
```{=typst}
#function-plot(x => -x + 2)
```
````

The [example](examples/functions.md) also draws a flow diagram with Typst boxes and arrows.

![A flow diagram, coordinate plot and note](screenshots/plot.png)

## Accent color

Set `accent: purple` or `accent: "#7040a0"` in the YAML header. Choose a dark color for print.

Presets are `teal` (default), `blue`, `purple`, `green`, `red`, `orange`, `yellow` and `brown`.

## Boards

[Example Markdown](examples/boards.md) · [Printable PDF](examples/boards.pdf)

Put a board in its own paragraph. Boards are 4 cm high by default. To change the height, use `[]{.board .grid height=6cm}`. Millimeters also work.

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

`.columns-40` splits the space 40/60 with a 6 mm gap. Use `.columns-3` for three equal columns. Add `.center` to the layout or to a single `.column`.

| Layout | Screenshot |
| --- | --- |
| `.columns-20` | ![Two points beside a calculation with writing lines](screenshots/columns-20.png) |
| `.columns-40` | ![Instructions beside a coordinate grid](screenshots/columns-40.png) |
| `.columns-50` | ![Two equations with equal writing space](screenshots/columns-50.png) |
| `.columns-60` | ![A coordinate grid beside two equations and a question](screenshots/columns-60.png) |
| `.columns-80` | ![A question with a hint on the right](screenshots/columns-80.png) |
| `.columns-3 .center` | ![Three equations centered above their coordinate grids](screenshots/columns-3.png) |
