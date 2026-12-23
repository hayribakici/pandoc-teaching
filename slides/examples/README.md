# Writing slides and formulas

[← Slides](../README.md)

```markdown
---
title: Linear functions
subtitle: Slope and y-intercept
---

## The general form

$$f(x) = mx + b$$

- $m$ is the slope.
- $b$ is the y-intercept.
- The graph is a straight line.

---

## Practice

Draw the graph of $f(x) = 2x + 1$.
```

![A linear function typeset with MathML](formulas.png)

Pandoc renders TeX as MathML.

## Images

A plain image on its own is centered horizontally and scaled to fit the remaining slide space.

```markdown
## Compare the graphs

![](images/graphs.png)
```

Use paths relative to the lesson file. Reveal can stretch one element per slide.
Set image sizes explicitly in columns, alongside boards or when showing multiple images.

```markdown
![](images/graphs.png){width=60%}
```

[Full example](example.md) · [Mermaid diagrams](../mermaid/README.md) · [Slide settings](../slides.yaml) · [Pandoc syntax](https://pandoc.org/MANUAL.html#structuring-the-slide-show)

After changing slide resources, rerun `./slides/install.sh` from the repository root.
