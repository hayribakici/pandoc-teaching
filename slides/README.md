# pandoc-slides

Turn a Markdown lesson into a standalone Reveal.js presentation.

[Quick start](#quick-start) · [Example Markdown](examples/example.md) · [Example HTML](examples/example.html)

## Classroom activities

| [Boards](boards/README.md) | [Tables](tables/README.md) |
| :---: | :---: |
| [![Ten board surfaces](examples/boards.png)](boards/README.md) | [![A highlighted row and two completed steps](examples/steps.png)](tables/README.md) |
| **[Countdown timer](timer/README.md)** | **[GeoGebra](geogebra/README.md)** |
| [![Two independent countdowns](examples/timer.png)](timer/README.md) | [![An interactive GeoGebra graph](examples/geogebra.png)](geogebra/README.md) |

| [Columns and alignment](columns/README.md) | [Incremental checklists](lists/README.md) |
| :---: | :---: |
| [![Two functions side by side](examples/columns.png)](columns/README.md) | [![One task done, one in progress and one to do](lists/checklist.png)](lists/README.md) |

## Quick start

Requires Pandoc, `curl`, `shasum` and internet access.

```sh
# From the repository root
./slides/install.sh
export PATH="$HOME/.local/bin:$PATH"
pandoc-slides slides/examples/example.md
```

Open [example.html](examples/example.html) in a browser. It works offline.
