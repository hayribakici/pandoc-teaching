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

check_worksheet_pdf() (
    echo "Testing worksheet PDF generation..."
    tmp="$(mktemp -d)"
    trap 'rm -rf -- "$tmp"' EXIT

    export HOME="$tmp"
    export XDG_DATA_HOME="$tmp/.local/share"
    export BIN_DIR="$tmp/bin"

    ./worksheets/install.sh >/dev/null
    for example in columns functions; do
        "$BIN_DIR/pandoc-worksheets" "worksheets/examples/$example.md" "$tmp/$example.pdf" >/dev/null
        if [[ "$(head -c 5 "$tmp/$example.pdf")" != "%PDF-" ]]; then
            echo "Expected $example.pdf to start with a PDF header." >&2
            exit 1
        fi
    done
)

check boards     slides/boards/boards.lua     revealjs html
check geogebra   slides/geogebra/geogebra.lua revealjs html
check images     slides/images.lua            revealjs html
check tables     slides/tables/tables.lua     revealjs html
check worksheets worksheets/worksheets.lua    typst    typ
check flashcards flashcards/cards.lua         latex    tex
check_worksheet_pdf
