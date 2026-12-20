# pandoc-worksheets

Create an A4 worksheet with Pandoc and Typst.

```sh
./worksheets/install.sh
pandoc-worksheets worksheets/examples/example.md
```

The PDF is saved beside the Markdown file. Pass a second path to choose the output file.

```markdown
---
title: Hardware und Software
worksheet: 1
lang: de
---

# Hardware

**Erkläre**, was Hardware ist. **Nenne** zwei Beispiele.

[]{lines=4}
```

Each `#` heading starts a numbered exercise. Put `[]{lines=4}` in its own paragraph for four writing lines. Use `lang: de` for German labels or `lang: en` for English (the default).

