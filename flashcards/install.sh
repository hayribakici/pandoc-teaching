#!/bin/bash
# Maintained by hayribakici
# See LICENSE in the project root for the full license text.

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bin_dir="${BIN_DIR:-$HOME/.local/bin}"

source "$script_dir/../utils.sh"

if ! check_commands pandoc pdflatex kpsewhich; then
    echo 'Install Pandoc and a LaTeX distribution, then run this installer again.' >&2
    exit 1
fi

data_dir="$(pandoc_data_dir)"

if ! check_latex_packages geometry fontenc inputenc lmodern babel amsmath amssymb \
    xcolor enumitem elzcards hyperref eso-pic; then
    echo 'Install the missing LaTeX packages, then run this installer again.' >&2
    exit 1
fi

mkdir -p "$data_dir/templates" "$data_dir/filters" "$data_dir/defaults" "$bin_dir"
install -m 644 "$script_dir/cards.latex" "$data_dir/templates/cards.latex"
install -m 644 "$script_dir/cards.lua" "$data_dir/filters/cards.lua"
install -m 644 "$script_dir/flashcards.yaml" "$data_dir/defaults/flashcards.yaml"
install -m 755 "$script_dir/pandoc-flashcards" "$bin_dir/pandoc-flashcards"

printf 'Installed flashcard resources in %s and pandoc-flashcards in %s.\n' "$data_dir" "$bin_dir"
show_path_hint "$bin_dir"
