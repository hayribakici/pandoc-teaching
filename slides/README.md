# pandoc-slides

Create standalone Reveal.js slides from Markdown. [Quick start](#quick-start)

## Classroom activities

| [Boards](boards/README.md) | [Tables](tables/README.md) |
| --- | --- |
| [![Ten board surfaces, from graph paper to music staves](examples/boards.png)](boards/README.md) | [![A highlighted row and two completed steps](examples/steps.png)](tables/README.md) |

| [Countdown timer](timer/README.md) | [GeoGebra](geogebra/README.md) |
| --- | --- |
| [![Two independent timers next to discussion prompts](examples/timer.png)](timer/README.md) | [![An embedded GeoGebra graph with playback controls](examples/geogebra.png)](geogebra/README.md) |

## Writing and layout

| [Slides and formulas](examples/README.md) | [Columns and alignment](columns/README.md) | [Screen and print](print/README.md) |
| --- | --- | --- |
| [![An equation typeset with MathML](examples/formulas.png)](examples/README.md) | [![Two functions compared side by side](examples/columns.png)](columns/README.md) | [![A printable exercise with space for answers](examples/print.png)](print/README.md) |

## Quick start

Install Pandoc, `curl` and `shasum`. Run from the repository root.

```sh
./slides/install.sh
pandoc-slides slides/examples/example.md
```

The first install downloads EasyTimer.js and the DSEG7 font.

[Example slides](examples/example.html) · [Markdown](examples/example.md)
