# Mermaid diagrams

[← Slides](../README.md) · [Example deck](../examples/example.md)

````markdown
```mermaid
flowchart LR
    A["Input: 3"]:::done --> B["Multiply by 2"]:::active
    B --> C["Add 1"]:::todo --> D["Output: 7"]:::todo
```
````

![Input checked off, multiplication highlighted, addition and output still to do](states.png)

| Rectangle | Appearance |
|---|---|
| `:::done` | Gray with a green check mark |
| `:::active` | Slide accent color with a thicker border |
| `:::todo` | White with a dashed border |

States stay fixed as you present. Leave off the class for Mermaid’s default styling.

Diagrams work offline. Pandoc embeds the [Reveal.js Mermaid plugin](https://github.com/zjffun/reveal.js-mermaid-plugin) once per deck, only when needed.
