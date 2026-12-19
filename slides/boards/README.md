---
lang: en-US
---

# Boards

Use fenced `div`s (`:::`) to display a board on the slide:

```markdown
::: {.board}
:::
```
## Surfaces

```markdown
::: {.board .grid}
:::
```

| Subtype | Description | Screenshot |
| --- | --- | --- |
| `.board` | Blank | ![Blank board](screenshots/blank.png) |
| `.board .dotted` | Dot grid | ![Dotted grid](screenshots/dotted.png) |
| `.board .grid` | Square grid | ![Square grid](screenshots/grid.png) |
| `.board .millimeter` | Fine grid, five subdivisions | ![Fine grid](screenshots/millimeter.png) |
| `.board .lined` | Writing lines | ![Writing lines](screenshots/lined.png) |
| `.board .lined-margin` | Writing lines with margin | ![Writing lines with a red margin](screenshots/lined-margin.png) |
| `.board .coordinates` | Cartesian axes | ![Cartesian axes](screenshots/coordinates.png) |
| `.board .isometric` | Isometric grid | ![Isometric grid](screenshots/isometric.png) |
| `.board .polar` | Polar grid, 15° intervals | ![Polar grid](screenshots/polar.png) |
| `.board .staff` | Music staves | ![Music staff](screenshots/staff.png) |

## Board alignment

<table>
<tr><th>Markdown</th><th>Screenshot</th></tr>
<tr>
<td>

```markdown
:::: {.board-left}
::: {.board-text}
Write the opening of a story.
:::

::: {.board .lined}
:::
::::
```

</td>
<td>

![Lined board to the left of the instructions](screenshots/board-left.png)

</td>
</tr>
<tr>
<td>

```markdown
:::: {.board-right}
::: {.board-text}
Write the opening of a story.
:::

::: {.board .lined}
:::
::::
```

</td>
<td>

![Lined board to the right of the instructions](screenshots/board-right.png)

</td>
</tr>
<tr>
<td>

```markdown
:::: {.board-bottom}
::: {.board-text}
Write the opening of a story.
:::

::: {.board .lined}
:::
::::
```

</td>
<td>

![Lined board below the instructions](screenshots/board-bottom.png)

</td>
</tr>
</table>

For custom spacing, add `style="--sidebar-width: 35%; --board-grid-size: 30px"`
to the outer div.
