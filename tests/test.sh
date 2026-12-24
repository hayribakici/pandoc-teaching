#!/usr/bin/env bash
# Maintained by hayribakici
# See LICENSE in the project root for the full license text.

set -euo pipefail
cd -- "$(dirname -- "$0")/.."

check() {
    local name="$1" filter="$2" format="$3" extension="$4"

    echo "Testing $name..."
    pandoc "tests/$name.md" --wrap=none --lua-filter="$filter" -t "$format" |
        diff -u "tests/$name.$extension" -
}

check_mermaid() {
    echo "Testing conditional Mermaid embedding..."
    local diagram html filter=slides/mermaid/mermaid.lua
    diagram=$'```mermaid\nflowchart LR\n    A --> B\n```'

    html=$(pandoc -t revealjs -L "$filter" <<< 'Plain slide')
    [[ "$html" != *mermaid* ]]

    html=$(printf '%s\n\n' "$diagram" "$diagram" | pandoc -t revealjs -L "$filter")
    [[ $(grep -c '<div class="mermaid">' <<< "$html") == 2 ]]
    [[ $(grep -c '/mermaid.css' <<< "$html") == 1 ]]
    [[ $(grep -c 'vendor/mermaid.js' <<< "$html") == 1 ]]
    [[ $(grep -c 'Reveal.registerPlugin' <<< "$html") == 1 ]]
}

check_worksheet_pdf() (
    echo "Testing worksheet PDF generation..."
    tmp="$(mktemp -d)"
    trap 'rm -rf -- "$tmp"' EXIT

    export HOME="$tmp"
    export XDG_DATA_HOME="$tmp/.local/share"
    export BIN_DIR="$tmp/bin"

    ./worksheets/install.sh >/dev/null
    for input in worksheets/examples/{columns,functions}.md tests/pages.md; do
        output="$tmp/${input##*/}.pdf"
        "$BIN_DIR/pandoc-worksheets" "$input" "$output" >/dev/null
        if [[ "$(head -c 5 "$output")" != "%PDF-" ]]; then
            echo "Expected a PDF for $input." >&2
            exit 1
        fi
    done
)

check boards     slides/boards/boards.lua     revealjs html
check geogebra   slides/geogebra/geogebra.lua revealjs html
check images     slides/images.lua            revealjs html
check_mermaid
check tables     slides/tables/tables.lua     revealjs html
check worksheets worksheets/worksheets.lua    typst    typ
check flashcards flashcards/cards.lua         latex    tex
check_worksheet_pdf
