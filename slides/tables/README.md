---
lang: en-US
---

# Tables

```markdown
| Activity |   Time |
|----------|-------:|
| Read     |  5 min |
| Discuss  | 10 min |
| Write    | 15 min |
| Review   |  5 min |
```

## Options

Tables inherit the [presentation accent](../README.md#quick-start) and default to blue.
Use a preset or a quoted hex color for either `accent` or `color`.

![Eight preset table colors and one custom hex color](../examples/tables.png)

Leave a blank line before the `: {...}` line.

| Option | Example |
| --- | --- |
| Presets | `blue`, `orange`, `purple`, `red`, `green`, `brown`, `teal`, `yellow` |
| Override for one table | `: {color=orange}` |
| Custom color | `: {color="#B53384"}` or `: {color="#369"}` |
| Table width | `: {style="width: 90%"}` |
| Column proportions | `: {widths="1 3"}` (25% and 75%) |
| [Visibility](../print/README.md) | `.screen-only` or `.print-only` |

Give one positive weight per column. `widths="1 3"` and `widths="25 75"` give the same split.

## Highlighting a row

```markdown
| Step | Activity |
|------|----------|
| [Read]{.row-done} | Identify the slope. |
| [Start]{.row-active} | Mark the y-intercept. |
| [Move]{.fragment .highlight-current-row} | Use the slope to find a second point. |
| [Connect]{.fragment .highlight-current-row} | Draw the line. |

: {color=green style="width: 90%" widths="1 3"}
```

| Markdown | Screenshot |
| --- | --- |
| **Done**<br>`[Read]{.row-done}` | ![Read is faded and checked](screenshots/row-done.png) |
| **Active at the start**<br>`[Start]{.row-active}` | ![Start is highlighted in green](screenshots/row-active.png) |
| **Current fragment after →**<br>`[Move]{.fragment .highlight-current-row}` | ![Start is checked and the highlight moves to Move](screenshots/current-fragment.png) |

Mark one cell per row. Use ← and → to move the highlight.
