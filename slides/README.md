# pandoc-slides

**[▶ Live demo](https://hayribakici.github.io/pandoc-teaching/)**

Create HTML Slides with pandoc and reveal.js with predefined components:

<table>
<tr>
<th width="50%"><a href="boards/README.md">Boards</a></th>
<th width="50%"><a href="geogebra/README.md">GeoGebra</a></th>
</tr>
<tr>
<td valign="top">

```markdown
::: {.board .grid}
:::
```

[![Ten board surfaces](examples/boards.png)](boards/README.md)

</td>
<td valign="top">

```markdown
::: {.geogebra .center id=rtr26rrs}
:::
```

[![An interactive GeoGebra graph](examples/geogebra.png)](geogebra/README.md)

</td>
</tr>
<tr>
<th><a href="timer/README.md">Countdown timer</a></th>
<th><a href="lists/README.md">Incremental checklists</a></th>
</tr>
<tr>
<td valign="top">

```markdown
## Think, pair, share

How does the slope change the graph of a line?

- Sketch a line on your own. []{timer="00:30"}
- Compare with a partner. []{timer="01:00"}
```

[![Two independent countdowns](examples/timer.png)](timer/README.md)

</td>
<td valign="top">

```markdown
## Pair work

::: {.incremental}
- [ ] Read the question.
- [ ] Discuss with a partner.
- [ ] Present your answer.
:::
```

[![One task done, one in progress and one to do](lists/checklist.png)](lists/README.md)

</td>
</tr>
<tr>
<th><a href="columns/README.md">Columns and alignment</a></th>
<th><a href="tables/README.md">Tables</a></th>
</tr>
<tr>
<td valign="top">

```markdown
:::: {.columns-50}
::: {.column}
$$f(x) = 2x + 1$$
:::
::: {.column}
$$g(x) = -x + 3$$
:::
::::
```

[![Two functions side by side](examples/columns.png)](columns/README.md)

</td>
<td valign="top">

```markdown
| Step | What to do |
|------|------------|
| [Read]{.row-done} | Identify the slope. |
| [Start]{.row-done} | Mark the point (0, 1). |
| [Move]{.row-active} | Move right 1 and up 2. |
| Connect | Draw the line through both points. |

: {color=green widths="1 3"}
```

[![Two completed steps and the current step highlighted](examples/steps.png)](tables/README.md)

</td>
</tr>
<tr>
<th><a href="mermaid/README.md">Mermaid</a></th>
</tr>
<td valign="top">

  [![](mermaid/states.png)](mermaid/states.png)
  
</td>
</table>

## Quick start

Installation requires Pandoc, `curl`, `shasum` and internet access.

```sh
# From the repository root
./slides/install.sh
export PATH="$HOME/.local/bin:$PATH"
pandoc-slides slides/examples/example.md
```

Open `slides/examples/example.html` in a browser. GeoGebra needs an internet connection during the lesson.

To change the [accent color](tables/README.md#options) for tables and checklists, add `accent: purple` to the YAML header.
