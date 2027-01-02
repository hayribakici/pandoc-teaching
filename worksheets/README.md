# pandoc-worksheets

Write modular, stylized and printable grid-based Typst worksheets with Pandoc and Markdown.

<div align="center">
  <img
    src="screenshots/functions-office.png"
    alt="First page of a worksheet in Office style"
    width="280">
</div>

[View the example markdown](examples/functions-en.md)

## Styles

Styles can be chosen from the following style presets:

|                                     Minimal</br><small>(LaTeX-like)</small>                                     |                                    Office</br><small>(Office-like)</small>                                    |                                  Modern</br><small>(Swiss-inspired)</small>                                   |                                      Learning</br><small>(Spacious)</small>                                       |                                      Playful</br><small>(Friendly)</small>                                      |
| :-------------------------------------------------------------------------------------------------------------: | :-----------------------------------------------------------------------------------------------------------: | :-----------------------------------------------------------------------------------------------------------: | :---------------------------------------------------------------------------------------------------------------: | :-------------------------------------------------------------------------------------------------------------: |
| <img src="screenshots/functions-minimal.png" alt="First page of Linear Functions in Minimal style" width="280"> | <img src="screenshots/functions-office.png" alt="First page of Linear Functions in Office style" width="280"> | <img src="screenshots/functions-modern.png" alt="First page of Linear Functions in Modern style" width="280"> | <img src="screenshots/functions-learning.png" alt="First page of Linear Functions in Learning style" width="280"> | <img src="screenshots/functions-playful.png" alt="First page of Linear Functions in Playful style" width="280"> |

## Requirements

- Python 3
- [Pandoc](https://pandoc.org/) with Lua
- [Typst](https://typst.app/)
- Fonts used by the styles:
  - Minimal: [Libertinus Serif](https://ctan.org/pkg/libertinus-fonts), Baskerville, Times New Roman
  - Office: [Aptos](https://learn.microsoft.com/en-us/typography/font-list/aptos), Calibri, Arial, Liberation Sans
  - Modern: [Inter](https://github.com/rsms/inter), Aptos, Arial, Liberation Sans
  - Learning: [Century Gothic](https://learn.microsoft.com/en-us/typography/font-list/century-gothic), Arial, Verdana, Liberation Sans
- Typst packages:
  - [Alertoni](https://typst.app/universe/package/alertoni),
  - [Tableau Icons](https://typst.app/universe/package/tableau-icons),
  - [Linguify](https://typst.app/universe/package/linguify),
  - [Marginalia](https://typst.app/universe/package/marginalia)

## Try it

```sh
sh install.sh
pandoc-worksheets --style office examples/functions-en.md
```

## Components

The worksheet vocabulary stays small. Each component is optional and follows the selected style.

<table width="100%" style="table-layout: fixed;">
  <colgroup>
    <col width="50%">
    <col width="50%">
  </colgroup>
  <tbody>
    <tr>
      <td width="50%" valign="top">
        <h3>Answer lines</h3>
        <img src="screenshots/components/answer-lines.png" alt="Worksheet with answer lines for handwritten work" width="360">
        <p>Space for calculations, explanations, or longer written answers.</p>
        <pre><code>[]{lines=4}</code></pre>
      </td>
      <td width="50%" valign="top">
        <h3>Blank fields</h3>
        <img src="screenshots/components/blank-fields.png" alt="Worksheet with inline blank fields" width="360">
        <p>Short inline response fields for names, dates, values, or missing terms.</p>
        <pre><code>[Date]{.blank width=25mm}</code></pre>
      </td>
    </tr>
    <tr>
      <td width="50%" valign="top">
        <h3>Columns</h3>
        <img src="screenshots/components/columns.png" alt="Two worksheet tasks arranged in columns" width="360">
        <p>Place related tasks next to each other without writing layout code.</p>
        <code>:::: {.columns-50}</code>
      </td>
      <td width="50%" valign="top">
        <h3>Boards</h3>
        <img src="screenshots/components/boards.png" alt="Available grid, lined, dotted, coordinate, isometric, polar, and staff boards" width="360">
        <p>Ready-made surfaces</p>
        <pre><code>[]{.board .grid height=4cm}</code></pre>
      </td>
    </tr>
    <tr>
      <td width="50%" valign="top">
        <h3>Callouts</h3>
        <img src="screenshots/components/callouts.png" alt="Hint, example, rule, warning, and completion callouts" width="360">
        <p>Highlight hints, rules, definitions, examples, warnings etc.</p>
        <code>&gt; [!definition] The slope describes the rate of change.</code>
      </td>
      <td width="50%" valign="top">
        <h3>Side notes</h3>
        <img src="screenshots/components/side-notes.png" alt="A worksheet paragraph with a side note in the outer margin" width="360">
        <p>Place short notes in the outer margin.</br>
        <small>Available in <strong>Office, Modern, and Playful</strong>.</small></p>
        <pre><code>... identify both values in a graph.[^slope]
[^slope]: **Slope** describes ...</code></pre>
      </td>
    </tr>
  </tbody>
</table>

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

</details>

## License

GPL-3.0 — see [`LICENSE`](../LICENSE).
