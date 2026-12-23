---
title: Lineare Funktionen
worksheet: 4
lang: de
accent: purple
---

# Vom Graphen zur Gleichung

:::: {.columns-50}
::: {.column}
![Steigungsdreieck](../../slides/examples/images/slope.png){width=84%}
:::

::: {.column}
**Lies** die Steigung und den Achsenabschnitt ab. **Ergänze** die Wertetabelle.

| $x$ | $-1$ | $0$ | $1$ | $2$ |
|:----|:----:|:---:|:---:|:---:|
| $f(x)$ |   | $1$ |     |     |

::: {.hint}
Gehe vom Punkt $(0|1)$ eine Einheit nach rechts. Wie weit geht es nach oben?
:::
:::
::::

::: {.rule}
In $f(x) = mx + b$ ist $m$ die **Steigung** und $b$ der **Achsenabschnitt** auf der $y$-Achse.
:::

# Von der Rechenvorschrift zum Graphen

**Vergleiche** die Rechenvorschrift mit dem Graphen. **Begründe**, ob sie zusammenpassen.

```{=typst}
#let step(body) = box(inset: 2mm, radius: 2mm, stroke: 0.6pt + accent, body)
#align(center)[
  $x arrow.r$ #step[mit $-1$ multiplizieren] $arrow.r$ #step[$2$ addieren] $arrow.r g(x)$
]
```

:::: {.columns-50}
::: {.column}
```{=typst}
#function-plot(x => -x + 2)
```
:::

::: {.column}
::: {.note}
Ein Kästchen entspricht auf beiden Achsen einer Einheit.
:::

[]{lines=3}
:::
::::

**Zeichne** den Graphen von $h(x) = -x - 1$ in dasselbe Koordinatensystem.
**Beschreibe**, wie sich die beiden Geraden unterscheiden.

[]{lines=2}
