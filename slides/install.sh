#!/bin/bash
# Maintained by hayribakici
# See LICENSE in the project root for the full license text.

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bin_dir="${BIN_DIR:-$HOME/.local/bin}"

source "$script_dir/../utils.sh"

if ! check_commands pandoc curl shasum; then
    echo 'Install the missing commands, then run this installer again.' >&2
    exit 1
fi

data_dir="$(pandoc_data_dir)"

mkdir -p "$data_dir/filters" "$data_dir/defaults" "$data_dir/vendor" "$bin_dir"

install -m 644 "$script_dir"/{css,boards,lists,mermaid,tables,timer}/*.css "$data_dir/"
install -m 644 "$script_dir"/*.lua "$script_dir"/{boards,geogebra,mermaid,tables,timer}/*.lua "$data_dir/filters/"
install -m 644 "$script_dir"/timer/*.{html,js,mp3} "$data_dir/"
install -m 644 "$script_dir/lists/lists.html" "$data_dir/"
install -m 644 "$script_dir/slides.yaml" "$data_dir/defaults/slides.yaml"
install -m 755 "$script_dir/pandoc-slides" "$bin_dir/pandoc-slides"

# Append the scripts to the freshly installed template using absolute paths.
cat >> "$data_dir/timer.html" <<EOF
<script src="$data_dir/vendor/easytimer.min.js"></script>
<script src="$data_dir/timer.js"></script>
EOF

download_asset \
    "https://cdn.jsdelivr.net/npm/easytimer.js@4.6.0/dist/easytimer.min.js" \
    "$data_dir/vendor/easytimer.min.js" \
    "4dac787402ea683f0725050f519608b5b2f3f77dbf01decd6be2d8727c8891b0"

download_asset \
    "https://cdn.jsdelivr.net/npm/dseg@0.46.0/fonts/DSEG7-Classic/DSEG7Classic-Bold.woff2" \
    "$data_dir/vendor/DSEG7Classic-Bold.woff2" \
    "ec2e7499bc8ac8f8225e1fb6a5d45ff6083c6e2b0efbaf99d37fa7b42a5767ff"

download_asset \
    "https://cdn.jsdelivr.net/npm/reveal.js-mermaid-plugin@11.15.0/plugin/mermaid/mermaid.js" \
    "$data_dir/vendor/mermaid.js" \
    "db99160e9e723dba9fc7fa3513256f97de67404571a159750253b7f1efe7e23c"

printf 'Installed slide resources in %s and pandoc-slides in %s.\n' "$data_dir" "$bin_dir"
show_path_hint "$bin_dir"
