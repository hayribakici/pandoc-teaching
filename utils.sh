#!/bin/bash
# Maintained by hayribakici
# See LICENSE in the project root for the full license text.


pandoc_data_dir() {
    local directory
    directory="$(pandoc --version | sed -n 's/^User data directory: //p')" || return 1
    if [[ -z "$directory" ]]; then
        echo 'Could not determine the Pandoc data directory.' >&2
        return 1
    fi
    printf '%s\n' "$directory"
}

check_commands() {
    local name missing=0
    for name in "$@"; do
        if command -v "$name" >/dev/null 2>&1; then
            printf 'OK       %s\n' "$name"
        else
            printf 'MISSING  %s\n' "$name" >&2
            missing=1
        fi
    done
    return "$missing"
}

check_latex_packages() {
    local name missing=0
    for name in "$@"; do
        if kpsewhich "$name.sty" >/dev/null 2>&1; then
            printf 'OK       %s LaTeX package\n' "$name"
        else
            printf 'MISSING  %s LaTeX package\n' "$name" >&2
            missing=1
        fi
    done
    return "$missing"
}

show_path_hint() {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) printf '\nAdd this line to your shell configuration, then open a new terminal:\n\n  export PATH=%q:"$PATH"\n' "$1" ;;
    esac
}

# Checks for checksum matches of a file
matches_sha256() {
    [[ -f "$1" ]] &&
        printf '%s  %s\n' "$2" "$1" | shasum -a 256 -c --status
}

download_asset() (
    local url="$1" file="$2" checksum="$3" tmp

    if matches_sha256 "$file" "$checksum"; then
        return 0
    fi

    tmp=$(mktemp "$file.XXXXXX") || return 1
    trap 'rm -f -- "$tmp"' EXIT

    curl -fsSL -o "$tmp" "$url" || return 1

    if ! matches_sha256 "$tmp" "$checksum"; then
        echo "Checksum mismatch: $url" >&2
        return 1
    fi

    mv -- "$tmp" "$file"
)
