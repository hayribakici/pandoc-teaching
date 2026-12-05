# pandoc-slides

Create classroom presentations from Markdown using Pandoc and Reveal.js.

![Slides preview: formulas, two columns, and a board grid](examples/preview.png)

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
