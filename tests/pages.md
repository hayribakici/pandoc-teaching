---
orientation: landscape
---

```{=typst}
#let check-page(number, landscape) = context {
  assert.eq(counter(page).get().first(), number)
  assert.eq(counter(heading).get().first(), number)
  assert.eq(page.flipped, landscape)
}
```

# Start in landscape

`#check-page(1, true)`{=typst}

[]{.pagebreak}

# Keep landscape

`#check-page(2, true)`{=typst}

[]{.pagebreak .portrait}

# Switch to portrait

`#check-page(3, false)`{=typst}

[]{.pagebreak .landscape}

# Return to landscape

`#check-page(4, true)`{=typst}
