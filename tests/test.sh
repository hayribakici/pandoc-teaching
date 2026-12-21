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

check boards     slides/boards/boards.lua     revealjs html
check geogebra   slides/geogebra/geogebra.lua revealjs html
check images     slides/images.lua            revealjs html
check tables     slides/tables/tables.lua     revealjs html
check worksheets worksheets/worksheets.lua    typst    typ
check flashcards flashcards/cards.lua         latex    tex
