---
lang: en-US
---

# Boards

An empty board fills the available slide space. Use your display’s pen tools to write on it.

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
| `.board .grid` | Grid | ![Grid](screenshots/grid.png) |
| `.board .millimeter` | Fine grid, five subdivisions | ![Fine grid](screenshots/millimeter.png) |
| `.board .lined` | Writing lines | ![Writing lines](screenshots/lined.png) |
| `.board .lined-margin` | Writing lines with margin | ![Writing lines with a red margin](screenshots/lined-margin.png) |
| `.board .coordinates` | Cartesian axes | ![Cartesian axes](screenshots/coordinates.png) |
| `.board .isometric` | Isometric grid | ![Isometric grid](screenshots/isometric.png) |
| `.board .polar` | Polar grid, 15° intervals | ![Polar grid](screenshots/polar.png) |
| `.board .staff` | Music staves | ![Music staff](screenshots/staff.png) |

## Board alignment

The board goes below the content by default. Choose a side with `.left`, `.right`, `.top` or `.bottom`. Text, images and other Markdown appear on the opposite side.

<table>
<tr><th>Markdown</th><th>Screenshot</th></tr>
<tr>
<td>

```markdown
::: {.board .left .lined}
Write the opening of a story.
:::
```

</td>
<td>

![Lined board to the left of the instructions](screenshots/board-left.png)

</td>
</tr>
<tr>
<td>

```markdown
::: {.board .right .lined}
Write the opening of a story.
:::
```

</td>
<td>

![Lined board to the right of the instructions](screenshots/board-right.png)

</td>
</tr>
<tr>
<td>

```markdown
::: {.board .top .lined}
Write the opening of a story.
:::
```

</td>
<td>

![Lined board above the instructions](screenshots/board-top.png)

</td>
</tr>
<tr>
<td>

```markdown
::: {.board .bottom .lined}
Write the opening of a story.
:::
```

</td>
<td>

![Lined board below the instructions](screenshots/board-bottom.png)

</td>
</tr>
</table>

Add `.incremental` to reveal the instructions one at a time.

```markdown
::: {.board .right .grid .incremental}
- Draw the axes.
- Plot the points.
- Connect the points.
:::
```

For custom spacing, add `style="--sidebar-width: 35%; --board-grid-size: 30px"`
to the board div.
