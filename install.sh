#!/bin/bash
# Maintained by hayribakici
# See LICENSE in the project root for the full license text.

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
modules=(flashcards slides worksheets)
PS3="Choose a module to install: "

select choice in "${modules[@]}" all cancel; do
    case "$choice" in
        cancel) exit 0 ;;
        "")
            echo "Please enter a number from the menu."
            continue
            ;;
    esac

    for module in "${modules[@]}"; do
        if [[ "$choice" == all || "$choice" == "$module" ]]; then
            bash "$script_dir/$module/install.sh"
        fi
    done
    break
done
