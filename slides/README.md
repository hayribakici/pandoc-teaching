# pandoc-slides

Turn a Markdown lesson into a standalone Reveal.js presentation with Pandoc.
[Try the example](#quick-start) or choose a feature to see its Markdown.

## Classroom activities

| [Boards](boards/README.md) | [Tables](tables/README.md) |
| --- | --- |
| [![Ten board surfaces, from graph paper to music staves](examples/boards.png)](boards/README.md) | [![A highlighted row and two completed steps](examples/steps.png)](tables/README.md) |
| Put a writing surface beside a prompt or fill the slide. | Choose colors and guide the class through one row at a time. |

| [Countdown timer](timer/README.md) | [GeoGebra](geogebra/README.md) |
| --- | --- |
| [![Two independent timers next to discussion prompts](examples/timer.png)](timer/README.md) | [![An embedded GeoGebra graph with playback controls](examples/geogebra.png)](geogebra/README.md) |
| Time an activity in a heading, beside a prompt or in a column. | Embed an interactive graph by material ID. Requires internet access. |

## Writing and layout

| [Slides and formulas](examples/README.md) | [Columns and alignment](columns/README.md) |
| --- | --- |
| [![An equation typeset with MathML](examples/formulas.png)](examples/README.md) | [![Two functions compared side by side](examples/columns.png)](columns/README.md) |
| Start a deck, add images and write formulas in TeX. | Arrange content in two or three columns. |

| [Code and diagrams](code/README.md) | [Screen and print](print/README.md) |
| --- | --- |
| [![Highlighted Python with its output revealed](examples/code.png)](code/README.md) | [![A printable exercise with space for answers](examples/print.png)](print/README.md) |
| Highlight code, reveal answers and render Mermaid diagrams. | Turn a classroom prompt into a handout from the same source. |

## Quick start

With Pandoc, `curl` and `shasum` installed, run these commands from the
repository root. The first install downloads EasyTimer.js and the DSEG7 font.

```sh
./slides/install.sh
pandoc-slides slides/examples/example.md
```

Open [example.html](examples/example.html) in a browser. On slide 4, step
through the table with the arrow keys. On slides 5 and 6, click the timer.
Use the [Markdown source](examples/example.md) as a starting point for your lesson.
