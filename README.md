# pandoc-teaching

Pandoc tools for creating teaching materials from Markdown.

**[▶ Live Demo](https://hayribakici.github.io/pandoc-teaching/)**

![Flashcards preview](flashcards/examples/preview.png)

![Slides preview](slides/examples/preview.png)

## Modules

These modules build on existing tools and technologies, adapting them for everyday teaching. The focus is on simplifying the creation of materials through Markdown while adding practical, classroom-oriented features.

| Module | Description |
|--------|-------------|
| [Flashcards](flashcards/README.md) | Create printable flashcards for studying and classroom support. |
| [Worksheets](worksheets/README.md) | Create printable A4 worksheets with Typst. |
| [Slides](/slides/README.md) | Create classroom presentations using Reveal.js with custom styling. |
| Exams | Create printable exams and assessments. (Planned) |

## Installation

From the repository root, run:

```sh
./install.sh
```

Choose `flashcards`, `slides`, `worksheets`, or `all`. The installer checks dependencies and installs the resources into Pandoc's data directory.

Commands go into `~/.local/bin` by default.

## Usage

After installation, run:

```sh
pandoc-flashcards example.md
```

or

```sh
pandoc-slides example.md
```

or

```sh
pandoc-worksheets example.md
```

See the documentation of each module for detailed usage instructions and examples.

## Disclaimer

This project was developed with AI assistance and is maintained by hayribakici.

## License

This project is licensed under the GNU General Public License version 3 only.
See [LICENSE](LICENSE) for the full text.

Third-party components retain their respective licenses.
