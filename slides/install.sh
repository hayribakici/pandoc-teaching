#!/bin/bash
# Maintained by hayribakici
# See LICENSE in the project root for the full license text.

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bin_dir="${BIN_DIR:-$HOME/.local/bin}"

source "$script_dir/../utils.sh"

if ! check_commands pandoc; then
    echo 'Install Pandoc, then run this installer again.' >&2
    exit 1
fi

data_dir="$(pandoc_data_dir)"

mkdir -p "$data_dir/filters" "$data_dir/defaults" "$bin_dir"

install -m 644 "$script_dir/slides.css" "$data_dir/slides.css"
install -m 644 "$script_dir/slides.lua" "$data_dir/filters/slides.lua"
install -m 644 "$script_dir/slides.yaml" "$data_dir/defaults/slides.yaml"
install -m 755 "$script_dir/pandoc-slides" "$bin_dir/pandoc-slides"

printf 'Installed slide resources in %s and pandoc-slides in %s.\n' "$data_dir" "$bin_dir"
show_path_hint "$bin_dir"
