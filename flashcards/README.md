# pandoc-flashcards

Create printable flashcards from Markdown using Pandoc and LaTeX.

![Flashcards preview](examples/preview.png)

## Installation

Requires Pandoc and a LaTeX distribution with `pdflatex` and the template's
packages. The installer reports missing dependencies.

From the repository root:

```sh
./flashcards/install.sh
```

## Usage

```sh
pandoc-flashcards example.md            # creates example.pdf
pandoc-flashcards example.md cards.pdf  # chooses the output name
```

Each `#` heading starts a card. Its title appears on both sides, with the content
on the front by default.

```markdown
# Linear functions

Recall the general form:

$$f(x) = mx + b$$

# Slope

The parameter $m$ represents the slope.
```

See [example.pdf](examples/example.pdf).
