---
title: Lokale Änderung
worksheet: 6
lang: de
accent: blue
margin: small
---

# Herr Müller · Teil II

Wie schnell fährt Herr Müller nach **0,5 Stunden (30 Minuten)**? Die folgende Funktion beschreibt den zurückgelegten Weg $s$ in Kilometern. Die Zeit $t$ wird in Stunden gemessen.

$$s(t) = -100t^3 + 150t^2 + 46t$$

```{=typst}
#show math.equation: equation => {
  show ",": comma => math.class("normal", comma)
  equation
}
#set table.cell(align: center + horizon)
#set table(rows: 17mm, stroke: 0.4pt + accent.lighten(70%))
#show heading.where(level: 2): set block(above: 11mm, below: 6mm)
```

a)  **Berechne** die mittlere Änderungsrate für jedes Intervall.

    | $[0,5; x_2]$              | $$\frac{s(x_2)-s(0,5)}{x_2-0,5}$$                   |
    |:-------------------------:|:---------------------------------------------------:|
    | $[0,5; 0,9]$              | $$\frac{s(0,9)-s(0,5)}{0,9-0,5} =$$                 |
    | $[0,5; 0,8]$              |                                                     |
    | $[0,5; 0,6]$              |                                                     |
    | $[0,5; 0,51]$             |                                                     |
    | $[0,5; 0,501]$            |                                                     |
    | $[0,5; 0,5001]$           |                                                     |

b)  **Beschreibe** in einem Satz, was dir an den Ergebnissen auffällt.

    []{lines=2}

c)  **Bestimme** ungefähr die Geschwindigkeit von Herrn Müller nach 30 Minuten.

    []{lines=2}

[]{.pagebreak}

::::: {.rule}
:::: {.columns-50}
::: {.column}
[]{lines=4}
:::

::: {.column}
![](images/tangente.svg){width=100%}
:::
::::

[]{lines=4}
:::::

## Beispielaufgabe · Die Ableitung an der Stelle 4

:::: {.columns-50}
::: {.column}
**Bestimme** näherungsweise die Ableitung von $f(x) = x^2$
an der Stelle $x_1 = 4$.

**Lösung**

Erstelle eine Näherungstabelle. Setze für $x_2$ Werte ein,
die immer näher bei $4$ liegen.

Für $x_2 = 4,1$ ergibt sich zum Beispiel der Differenzenquotient $8,1$.

Je näher $x_2$ an $4$ liegt, desto näher liegt der Differenzenquotient bei $8$.

**Vermutung**

$$f'(4) \approx 8$$
:::

::: {.column}
| $[4; x_2]$                | $$\frac{f(x_2)-f(4)}{x_2-4}$$                       |
|:-------------------------:|:---------------------------------------------------:|
| $[4; 5]$                  | $$\frac{5^2-4^2}{5-4} = 9$$                         |
| $[4; 4,1]$                | $$\frac{(4,1)^2-4^2}{4,1-4} = 8,1$$                 |
| $[4; 4,01]$               | $$\frac{(4,01)^2-4^2}{4,01-4} = 8,01$$              |
| $[4; 4,001]$              | $$\frac{(4,001)^2-4^2}{4,001-4} = 8,001$$           |
:::
::::

[]{.pagebreak}

```{=typst}
#set table(rows: (12mm, 9mm), inset: (x: 2mm, y: 1mm))
```

:::: {.columns-50}
::: {.column}
# Ableitung schätzen

**Bestimme** näherungsweise die Ableitung der Funktion
$f(x) = x^2$ an der Stelle $x_1 = 1$. **Fülle** dazu die
Näherungstabelle mit den Differenzenquotienten **aus**.

$f'(1) \approx \underline{\qquad\qquad}$
:::

::: {.column}
| $[1; x_2]$                | $$\frac{f(x_2)-f(1)}{x_2-1}$$                       |
|:-------------------------:|:---------------------------------------------------:|
| $[1; 2]$                  | $$\frac{f(2)-f(1)}{2-1} =$$                         |
| $[1; 1,1]$                |                                                     |
| $[1; 1,01]$               |                                                     |
| $[1; 1,001]$              |                                                     |
:::
::::

# Steigungen mit GeoGebra

**Nutze** GeoGebra (QR-Code vorne). **Verschiebe** den freien Punkt schrittweise in Richtung $x = 1$. **Notiere** die Sekantensteigungen und **bestimme** näherungsweise $f'(1)$.

:::: {.columns-50}
::: {.column}
a)  $f(x) = x^2 + 3$

    | $[1; x_2]$                | $$m = \frac{f(x_2)-f(1)}{x_2-1}$$                   |
    |:-------------------------:|:---------------------------------------------------:|
    | $[1; 2]$                  |                                                     |
    | $[1; 1,5]$                |                                                     |
    | $[1; 1,4]$                |                                                     |
    | $[1; 1,3]$                |                                                     |
    | $[1; 1,2]$                |                                                     |
    | $[1; 1,1]$                |                                                     |
    | $[1; 1,01]$               |                                                     |
    | $[1; 1,001]$              |                                                     |

    $f'(1) \approx \underline{\qquad\qquad}$
:::

::: {.column}
b)  $f(x) = 2x^3 - 1$

    | $[x_1; 1]$                | $$m = \frac{f(1)-f(x_1)}{1-x_1}$$                   |
    |:-------------------------:|:---------------------------------------------------:|
    | $[0,5; 1]$                |                                                     |
    | $[0,6; 1]$                |                                                     |
    | $[0,7; 1]$                |                                                     |
    | $[0,8; 1]$                |                                                     |
    | $[0,9; 1]$                |                                                     |
    | $[0,95; 1]$               |                                                     |
    | $[0,99; 1]$               |                                                     |
    | $[0,999; 1]$              |                                                     |

    $f'(1) \approx \underline{\qquad\qquad}$
:::
::::

# Zum Weiterdenken ★

Es gilt $f'(x_1) = 0$. **Beschreibe** die Lage der Tangente an dieser Stelle.

[]{lines=1}
