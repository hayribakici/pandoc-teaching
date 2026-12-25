#!/bin/bash
# Maintained by hayribakici
# See LICENSE in the project root for the full license text.

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bin_dir="${BIN_DIR:-$HOME/.local/bin}"

source "$script_dir/../utils.sh"

if ! check_commands pandoc typst; then
    echo 'Install Pandoc and Typst, then run this installer again.' >&2
    exit 1
fi

data_dir="$(pandoc_data_dir)"
mkdir -p "$data_dir/templates" "$data_dir/filters" "$data_dir/defaults" "$data_dir/filters/components" "$bin_dir"
install -m 644 "$script_dir/worksheet.typ" "$data_dir"
install -m 644 "$script_dir/templates"/{template.typst,default.typst} "$data_dir/templates/"
install -m 644 "$script_dir/filters/"*.lua "$data_dir/filters/"
install -m 644 "$script_dir/worksheets.yaml" "$data_dir/defaults/"
install -m 755 "$script_dir/pandoc-worksheets" "$bin_dir/"

printf 'Installed worksheet resources in %s and pandoc-worksheets in %s.\n' "$data_dir" "$bin_dir"
show_path_hint "$bin_dir"
