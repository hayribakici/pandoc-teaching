# pandoc-teaching

Pandoc tools for creating recurring teaching materials.

## Why this exists

The aim of this project is to allow teachers to focus on their teaching content rather than repeatedly dealing with layout and formatting.

Teaching materials have recurring, format-specific requirements. While LibreOffice and Word already address many of these requirements through document templates, `pandoc-teaching` is designed for teachers who prefer a Markdown-based workflow.

## Modules

| Module | Description | Link |
|--------|-------------|--|
| [Flashcards](flashcards/README.md) | Create printable flashcards for studying and classroom support. | **[Example](flashcards/examples/example.pdf)**|
| [Worksheets](worksheets/README.md) | Create modern, custumizeable and printable A4 worksheets with pandoc markdown and typst. |**[Example](worksheets/examples/ab6.pdf)** |
| [Slides](/slides/README.md) | Create HTML Slides with pandoc and reveal.js with predefined components. | **[▶ Live Demo](https://hayribakici.github.io/pandoc-teaching/)** |
| Exams | Create printable exams and assessments. (Planned) | | 


## Installation

From the repository root, run:

```sh
./install.sh
```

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
