# pandoc-flashcards

A Pandoc module for creating printable flashcards from Markdown using Pandoc and LaTeX. Designed for providing hints and short explanations for studying or supporting independent learning in the classroom.

## Usage

Run `pandoc-flashcards example.md` to generate `example.pdf`.

## Installation

Run `./install.sh` to install the Pandoc resources into `~/.pandoc/` and the `pandoc-flashcards` script into `~/.local/bin/`.

## Example

Each level-1 heading (`#`) starts a new flashcard. The heading is printed on the back of the card, while the corresponding content is printed on the front.

```markdown
# Hint 1

Recall the general form of a linear function:

$$f(x) = mx + b$$

# Hint 2

The parameter $m$ represents the slope of the function.

# Hint 3

The parameter $b$ represents the y-intercept.
```
