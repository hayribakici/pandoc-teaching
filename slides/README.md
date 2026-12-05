# pandoc-slides

Create classroom presentations from Markdown using Pandoc and Reveal.js.

## Usage

```sh
pandoc-slides example.md  # creates example.html
```

Open the HTML file in a browser. Use `---` with blank lines around it to
separate slides. Heading-based slide breaks depend on `--slide-level`;
see [Pandoc Reveal.js syntax](https://pandoc.org/MANUAL.html#structuring-the-slide-show).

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
