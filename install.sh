#!/bin/bash
# Maintained by hayribakici
# See LICENSE in the project root for the full license text.


PS3="Choose a module to install: "

select choice in flashcards slides worksheets exams all cancel; do
    case "$choice" in
        flashcards)
            (cd flashcards && bash install.sh)
            ;;
        slides)
            (cd slides && bash install.sh)
            ;;
        worksheets)
            (cd worksheets && bash install.sh)
            ;;
        exams)
            (cd exams && bash install.sh)
            ;;
        all)
            (cd flashcards && bash install.sh)
            (cd slides && bash install.sh)
            (cd worksheets && bash install.sh)
            (cd exams && bash install.sh)
            ;;
        cancel)
            break
            ;;
        *)
            echo "Please enter a number from the menu."
            continue
            ;;
    esac
    break
done
