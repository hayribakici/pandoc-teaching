# Screen and print

[← Slides](../README.md)

Print shows all steps together by default. Use `.screen-only` or `.print-only`
when the handout needs different content.

```markdown
## Practice

A line passes through $(0, 1)$ and $(1, 3)$.

::: {.screen-only}
Which point comes next?
:::

::: {.print-only}
Write the coordinates of two more points on the line.

| Point | $x$ | $y$ |
|-------|-----|-----|
| A     |     |     |
| B     |     |     |

: {color=purple widths="40 30 30"}
:::
```

| Screen | Print |
| --- | --- |
| ![Question for the class](../examples/screen.png) | ![Answer table](../examples/print.png) |

Open `lesson.html?print-pdf` to preview the handout.
