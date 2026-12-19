# pandoc-slides

Create interactive classroom presentation from Markdown using Pandoc.

**[▶ Live Demo](https://hayribakici.github.io/pandoc-teaching/)**
· [Example Markdown](examples/example.md) · [Quick start](#quick-start) 

## Classroom activities

<table>
<tr>
<th width="50%"><a href="boards/README.md">Boards</a></th>
<th width="50%"><a href="geogebra/README.md">GeoGebra</a></th>
</tr>
<tr>
<td valign="top">

[![Ten board surfaces](examples/boards.png)](boards/README.md)

```markdown
::: {.board .grid}
:::
```

</td>
<td valign="top">

[![An interactive GeoGebra graph](examples/geogebra.png)](geogebra/README.md)

```markdown
::: {.geogebra .center id=rtr26rrs}
:::
```


</td>
</tr>
<tr>
<th><a href="timer/README.md">Countdown timer</a></th>
<th><a href="lists/README.md">Incremental checklists</a></th>
</tr>
<tr>
<td valign="top">

[![Two independent countdowns](examples/timer.png)](timer/README.md)

```markdown
## Think, pair, share

How does slope affect the graph?

- Sketch a line. []{timer="00:30"}
- Compare in pairs. []{timer="01:00"}
```


</td>
<td valign="top">

[![One task done, one in progress and one to do](lists/checklist.png)](lists/README.md)

```markdown
## Pair work
::: {.incremental}
- [ ] Read the question.
- [ ] Discuss with a partner.
- [ ] Present your answer.
:::
```

</td>
</tr>
<tr>
<th><a href="columns/README.md">Columns and alignment</a></th>
<th><a href="tables/README.md">Tables</a></th>
</tr>
<tr>
<td valign="top">

[![Two functions side by side](examples/columns.png)](columns/README.md)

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

</td>
<td valign="top">

[![A highlighted row and two completed steps](examples/steps.png)](tables/README.md)

```markdown
| Step | What to do |
|------|------------|
| [Read]{.row-done} | Find $m$. |
| [Start]{.row-done} | Mark $(0,1)$. |
| [Move]{.row-active} | Use $m$. |
| Connect | Draw the line. |

: {color=green widths="1 3"}
```


</td>
</tr>
</table>

## Quick start

Requires Pandoc, `curl`, `shasum` and internet access.

```sh
# From the repository root
./slides/install.sh
export PATH="$HOME/.local/bin:$PATH"
pandoc-slides slides/examples/example.md
```

Open [example.html](examples/example.html) in a browser. It works offline.

Optionally, set an [accent color](tables/README.md#options) for tables and checklists at the top of your Markdown file.

```yaml
---
accent: purple
---
```
