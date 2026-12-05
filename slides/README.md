# pandoc-slides

Create classroom presentations from Markdown using Pandoc and Reveal.js.

![Slides preview: formulas, two columns, and a board grid](examples/preview.png)

## Features

- Column layouts (20/80, 40/60, 50/50, 60/40, 80/20, or three equal columns).
- Board grids on the left, right, bottom, or across the full slide width.

## Installation

From the repository root:

```sh
./slides/install.sh
```

The installer adds `pandoc-slides` to `~/.local/bin` by default.

## Usage

```sh
pandoc-slides example.md
```

See [Pandoc Reveal.js syntax](https://pandoc.org/MANUAL.html#structuring-the-slide-show).

```markdown
---
title: Linear functions
---

## Introduction

- A linear function has the form $f(x) = mx + b$.
- $m$ is the slope.
- $b$ is the y-intercept.

---

## Practice

Draw the graph of $f(x) = 2x + 1$.
```

See [example.html](examples/example.html).
