# pandoc-teaching

Markdown-based tools for creating recurring teaching materials with Pandoc.

## Why this exists

Teachers should be able to focus on their content instead of repeatedly
rebuilding layouts and formatting. `pandoc-teaching` provides separate tools
for common teaching materials while keeping the source in Markdown.

## Choose a module

| Module | Purpose | Example |
|--------|---------|---------|
| [Flashcards](flashcards/README.md) | Printable study and classroom flashcards. | [PDF](flashcards/examples/example.pdf) |
| [Worksheets](worksheets/README.md) | Stylized Typst worksheets from Markdown. | [PDF](worksheets/examples/ab6.pdf) |
| [Slides](slides/README.md) | HTML slides with Reveal.js components. | [Live demo](https://hayribakici.github.io/pandoc-teaching/) |
| [Exams](exams/README.md) | Printable exams and assessments. | [Concept](exams/concept.md) · Planned |

## Install

From the repository root, run the installer and choose a module or `all`:

```sh
./install.sh
```

Install one module directly if preferred:

```sh
./flashcards/install.sh
./slides/install.sh
./worksheets/install.sh
```

Commands are installed in `~/.local/bin` by default. See the selected module's
README for prerequisites, usage, and Markdown syntax.

## Project note

This project was developed with AI assistance and is maintained by hayribakici.

## License

This project is licensed under the GNU General Public License version 3 only.
See [LICENSE](LICENSE) for the full text.