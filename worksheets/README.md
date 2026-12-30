# pandoc-worksheets

Create modular, stylized Typst worksheets with Pandoc and Markdown. Keep the
content in Markdown, choose a visual style at render time, and get a printable
PDF through Typst.

## One worksheet, multiple styles

Write one Markdown file and render it with a built-in style. The same English
example is shown below; only the style changes. The previews show the first
page only.

<table>
  <thead>
    <tr>
      <th>Markdown</th>
      <th>Styles</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td rowspan="5">
        <pre>

```markdown
---
title: Linear Functions
worksheet: 4
lang: en
---

# From the Graph to the Equation {.ex}

:::: {.columns-50}
::: {.column}
![Slope graph](../../slides/examples/images/slope.png){width=84%}
:::

::: {.column}
**Read** the slope and the y-intercept. **Complete** the value table.

| $x$ | $-1$ | $0$ | $1$ | $2$ |
|:----|:----:|:---:|:---:|:---:|
| $f(x)$ |   | $1$ |     |     |

> [!hint] Hint
> Starting at the point $(0|1)$, move one 
> unit to the right. How far do you move up?
:::
::::

> [!rule] Rule
> In $f(x) = mx + b$, $m$ is the **slope** and $b$ is the **y-intercept**.

A linear function describes a straight line. 
The value $m$ tells you how steeply the line 
rises or falls when you move one unit to the 
right along the $x$-axis. The value $b$ shows 
where the line crosses the $y$-axis. Describe 
in complete sentences how you identify both 
values in a graph.

1. Read the y-intercept $b$.
2. Choose a suitable slope triangle.
3. Transfer the values to the function equation.

## From the Rule to the Graph

**Compare** the rule with the graph. **Explain** whether they match.

A rule can be represented in several ways.
You can complete a value table, plot points 
in a coordinate system, and then connect the 
points with a straight line. Follow the steps 
in the correct order and label the units on the axes.

$x$ → **multiply by $-1$** → **add $2$** → $g(x)$
```

</pre>
        <a href="examples/functions-en.md">Full English Markdown</a>
      </td>
      <td>
        <strong>Minimal</strong><br>
        <small>Implemented · serif, restrained, black and white</small><br>
        <img src="screenshots/functions-minimal.png" alt="First page of Linear Functions in Minimal style" width="280">
      </td>
    </tr>
    <tr>
      <td>
        <strong>Office</strong><br>
        <small>Implemented · ordered, classroom-oriented, Aptos</small><br>
        <img src="screenshots/functions-office.png" alt="First page of Linear Functions in Office style" width="280">
      </td>
    </tr>
    <tr>
      <td>
        <strong>Modern</strong><br>
        <small>Implemented · geometric, crisp, Inter</small><br>
        <img src="screenshots/functions-modern.png" alt="First page of Linear Functions in Modern style" width="280">
      </td>
    </tr>
    <tr>
      <td>
        <strong>Learning</strong><br>
        <small>TODO · larger, slower-paced learning layout</small>
      </td>
    </tr>
    <tr>
      <td>
        <strong>Playful</strong><br>
        <small>TODO · friendly, approachable worksheet layout</small>
      </td>
    </tr>
  </tbody>
</table>

The complete source is [`examples/functions-en.md`](examples/functions-en.md).

## Requirements

- Python 3
- [Pandoc](https://pandoc.org/) with Lua
- [Typst](https://typst.app/)
- Fonts used by the styles:
  - Minimal: Libertinus Serif, Baskerville, Times New Roman
  - Office: Aptos, Calibri, Arial, Liberation Sans
  - Modern: Inter, Aptos, Arial, Liberation Sans
  - Learning: Century Gothic, Arial, Verdana, Liberation Sans
- Typst packages: [Alertoni](https://typst.app/universe/package/alertoni) 1.0.0,
  [Tableau Icons](https://typst.app/universe/package/tableau-icons) 0.344.0,
  [Linguify](https://typst.app/universe/package/linguify) 0.5.0

## Install

From this directory, run `sh install.sh`. Then run
`pandoc-worksheets example.md` to create `example.pdf`. Add `--debug` for the
layout grid.

## Available components

These are the visual building blocks a teacher can place in a worksheet:
Use answer lines for longer handwritten work and blank fields for short entries
such as a name, date, or missing value.

| Component | Markdown | What it looks like |
|-----------|----------|-------------------|
| Answer lines<br><small>space for handwritten work</small> | `[]{lines=4}` | <img src="screenshots/answer-lines.png" alt="Answer lines with different writing spaces" width="420"> |
| Blank fields<br><small>short inline responses such as a name or date</small> | `[Date]{.blank width=25mm}` | <img src="screenshots/blank.png" alt="Inline blank fields for a name, date, and value" width="300"> |
| Columns<br><small>place tasks side by side</small> | `.columns-50` with `.column` blocks | <img src="screenshots/columns-50.png" alt="Two equal worksheet columns with answer lines" width="420"> |
| Boards<br><small>ready-made writing and drawing surfaces</small> | `[]{.board .grid}` | <img src="../slides/examples/boards.png" alt="Grid, blank, lined, dotted, millimeter, coordinate, isometric, polar, and staff boards" width="560"> |
| Callouts<br><small>highlight hints, rules, notes, or definitions</small> | `> [!hint] Hint` | <img src="screenshots/callouts.png" alt="Example hint, definition, note, and custom callout boxes" width="420"> |

Available board surfaces are `blank`, `grid`, `millimeter`, `dotted`, `lined`,
`lined-margin`, `coordinates`, `isometric`, `polar`, and `staff`.

<details>
<summary>CLI options and Markdown vocabulary</summary>

### Commands

```sh
sh install.sh
pandoc-worksheets input.md [output.pdf]
pandoc-worksheets --typst input.md [output.typ]
pandoc-worksheets --debug input.md
pandoc-worksheets --style modern input.md
pandoc-worksheets --accent blue input.md
pandoc-worksheets --accent "#4472C4" input.md
pandoc-worksheets --help
```

`--style` accepts `office`, `minimal`, `learning`, `modern`, or `playful`.
`--accent` accepts a named accent (`blue`, `orange`, `purple`, `red`, `green`,
`brown`, `teal`, or `yellow`) or a `#RGB` / `#RRGGBB` color.
Short forms are `-s` for `--style`, `-a` for `--accent`, and `-h` for
`--help`.

### YAML

```yaml
title: Linear Functions
worksheet: 4
lang: en
style: office
accent: blue
```

The command-line `--style` and `--accent` values override the corresponding
YAML values for that render.

### Markdown vocabulary

- Exercise heading: `# Title {.ex}` (also `.exercise`)
- Columns: `.columns-20`, `.columns-40`, `.columns-50`, `.columns-60`,
  `.columns-80`, or `.columns-3`, containing `.column` blocks
- Response lines: `[]{lines=4}` or `[]{lines=4 label="Work"}`
- Inline response field: `[Date]{.blank width=2cm}`
- Boards: `[]{.board .grid height=4cm}`
- Page break: `[]{.pagebreak}` or `[]{.pagebreak landscape}`
- Callouts: `> [!hint] Hint`. The type chooses the visual meaning and icon:
  - Information: `info`, `note`, `todo`, `plain`, `quote`, `cite`
  - Learning support: `hint`, `tip`, `important`, `abstract`, `summary`, `tdlr`, `tldr`
  - Explanations: `example`, `definition`, `rule`
  - Warnings and questions: `warning`, `caution`, `attention`, `question`, `help`, `faq`
  - Problems: `danger`, `error`, `failure`, `fail`, `missing`, `bug`
  - Completion: `check`, `done`, `success`

</details>

## License

GPL-3.0 — see [`LICENSE`](../LICENSE).
