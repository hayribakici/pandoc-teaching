---
title: Linear functions
subtitle: Slope and y-intercept
accent: purple
---

## The general form

$$f(x) = mx + b$$

- $m$ is the slope.
- $b$ is the y-intercept.
- The graph is a straight line.

---

## How a function works

$$f(x) = 2x + 1$$

```mermaid
flowchart LR
    A["Input: 3"]:::done --> B["Multiply by 2"]:::active
    B --> C["Add 1"]:::todo --> D["Output: 7"]:::todo
```

Keep the input at $3$. What is the new output if the slope doubles?

---

## Compare two functions

:::: {.columns-50}
::: {.column}
### Increasing

$$f(x) = 2x + 1$$

- Slope: $2$
- Y-intercept: $1$
:::

::: {.column}
### Decreasing

$$g(x) = -x + 3$$

- Slope: $-1$
- Y-intercept: $3$
:::
::::

---

## Compare the graphs

![](images/graphs.png)

---

## Plan the graph of $f(x) = 2x + 1$

| Step | What to do |
|------|------------|
| [Read]{.row-done} | Identify the slope and the y-intercept. |
| [Start]{.row-active} | Mark the point $(0, 1)$. |
| [Move]{.fragment .highlight-current-row} | Move right $1$ and up $2$ to reach $(1, 3)$. |
| [Connect]{.fragment .highlight-current-row} | Draw the line through both points. |

: {widths="25 75"}

::: {.center}
Which point comes next?
:::

::: {.print-only}
Write the coordinates of two more points on the line.
:::

---

## Simple board

::: {.board}
:::

---

## GeoGebra

::: {.geogebra id=gnah5zmk}
:::

---

## Draw a graph {timer="03:00"}

::: {.board .right .grid .incremental}
Draw $f(x) = 2x + 1$.

- [ ] Label the axes and choose a scale.
- [ ] Mark $(0, 1)$.
- [ ] Move right $1$ and up $2$.
- [ ] Draw a line through the points.
:::

---

## Check your graph

How much does $y$ increase when $x$ increases by $2$?

![](images/slope.png)

---

## Which line matches the slope triangle?

:::: {.columns-50 .center}
::: {.column}
![](images/graphs.png){height=420px}
:::

::: {.column}
![](images/slope.png){height=420px}
:::
::::

---

## Find the equation

::: {.board .bottom}
A line passes through $(0, 2)$ and $(2, 6)$.\
Find its slope and write its equation. []{.alarm timer="02:00"}
:::

---

## Check your answer

$$m = \frac{6 - 2}{2 - 0} = 2$$

The y-intercept is $b = 2$, so:

$$f(x) = 2x + 2$$
