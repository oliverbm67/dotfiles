## ADDED FROM DOTFILES INSTALL SCRIPT
source_with_check() {
    local FILE_PATH="$1"

    if [ -f "$FILE_PATH" ]; then
        source "$FILE_PATH"
    else
        echo "Warning: '$FILE_PATH' not found, skipping." >&2
    fi
}
# custom prompt
source_with_check "$DOTFILE_SCRIPT_DIR/bash/bash_functions"
# source bash_aliases
source_with_check "$DOTFILE_SCRIPT_DIR/bash/bash_aliases"
# olivier : source bash_export
source_with_check "$DOTFILE_SCRIPT_DIR/bash/bash_export"
## END OF DOTFILES INSTALL SCRIPT
