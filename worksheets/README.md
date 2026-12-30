# pandoc-worksheets

Create modular, stylized Typst worksheets with Pandoc and Markdown.

## Multiple styles

Write one Markdown and convert it in multiple built-in styles:

<table>
  <thead>
    <tr>
      <th>Markdown</th>
      <th>Preview</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td rowspan="5">
        <pre>

```markdown
---
title: Linear Functions
worksheet: 1
style: minimal
---

# From the Graph to the Equation

Determine the missing values.

| $x$  | $f(x)=x+1$ | Explanation |
|------|------------|-------------|
| $-1$ |            |             |
| $0$  |            |             |
| $1$  |            |             |

[]{lines=3}

> [!definition] Linear Functions
> A linear function is a function 
> that represents a straight line 
> on the coordinate plane. 
> It has the form $f(x) = mx + b$ 
> where $m$ and $b$ are real numbers. 
```

</pre>
      </td>
      <td>Minimal</td>
    </tr>
    <tr>
      <td>Office</td>
    </tr>
    <tr>
      <td>Modern</td>
    </tr>
    <tr>
      <td>Learning</td>
    </tr>
    <tr>
      <td>Playful</td>
    </tr>
  </tbody>
</table>

## Install

Install with `sh install.sh` and call `pandoc-worksheets example.md` to output `example.pdf`.
Add `--debug` when you want the layout grid in the generated worksheet; it is a
compile-time option and does not need to be written into the Markdown YAML.
Use `--style modern` or another built-in style for a one-off override of the
Markdown `style:` value.

## Available components

|Name | Markdown | Preview |
|-----|----------|---------|
| Answer lines | `[]{lines=4}` | <img src="screenshots/answer-lines.png" alt="Answer lines" width="420"> |
| Columns | `.columns-50` with `.column` blocks | <img src="screenshots/columns-50.png" alt="Two worksheet columns" width="420"> |
| Boards </br>(`blank`, `grid`, `millimeter`, `dotted`, `lined`, `coordinates`, `isometric`, `polar` and `staff`) | `[]{.board .grid}` | <img src="../slides/examples/boards.png" alt="Available board surfaces" width="560"> |
| Callouts (`hint`, `note`, `definition`, `example`) | `> [!hint]` | <img src="screenshots/callouts.png" alt="Worksheet callouts" width="420"> |

## Further

- [Typsidian]()
- [obsidius]()
- [ditto]()
- [Alertoni]()
- [calloutly]()
