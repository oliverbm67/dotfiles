# General use variables
DOTFILE_SCRIPT_DIR=$(dirname "$(realpath "${BASH_SOURCE[0]}")")
# Before any modification, create a backup directory
BACKUP_DIR="$DOTFILE_SCRIPT_DIR/dotfiles_backup_$(date +"%Y_%m_%d_%H_%M_%S")"
mkdir -v "$BACKUP_DIR" || { echo "Failed to create backup directory." >&2; exit 1; }

## Append the customization to bashrc with a backup first
USER_BASHRC="$HOME/.bashrc"
BASHRC_TEMPLATE="$DOTFILE_SCRIPT_DIR/bash/bashrc_template.sh"

if [ ! -f "$BASHRC_TEMPLATE" ]; then
    echo "Error: '$BASHRC_TEMPLATE' not found." >&2
    exit 1
fi

if [ ! -f "$USER_BASHRC" ]; then
    # Ask user whether to continue
    read -rp ".bashrc not found. Do you want to continue the install? (y/n): " ANSWER
    case "$ANSWER" in
        [yY][eE][sS]|[yY])
            
            if ! touch "$USER_BASHRC"; then
                echo "Error: Failed to create .bashrc." >&2
                exit 1
            fi
            ;;
        *)
            echo "Install aborted by user."
            exit 0
            ;;
    esac
else
    # Backup the original bashrc and append the template in it
    cp "$USER_BASHRC" "$BACKUP_DIR/.bashrc" || { echo "Error: Failed to backup bashrc" >&2; exit 1; }
fi
## Add this dotfile directory into bashrc
echo "DOTFILE_SCRIPT_DIR=${DOTFILE_SCRIPT_DIR}" >> "$USER_BASHRC"
## Append bashrc_template into user's bashrc file
if cat "$BASHRC_TEMPLATE" >> "$USER_BASHRC"; then
    echo "Template appended to existing .bashrc successfully."
else
    echo "Error: Failed to append to .bashrc." >&2
    exit 1
fi
# Vim
USER_VIMRC="$HOME/.vimrc"
if [ -f "$USER_VIMRC" ] || [ -L "$USER_VIMRC" ]; then
    cp "$USER_VIMRC" "$BACKUP_DIR/.vimrc" || { echo "Error: Failed to backup vimrc" >&2; exit 1; }
    rm "$USER_VIMRC"
fi
ln -s "$DOTFILE_SCRIPT_DIR/vim/.vimrc" "$USER_VIMRC"
# Neovim
USER_NVIM="$HOME/.config/nvim"
if [ -d "$USER_NVIM" ] || [ -L "$USER_NVIM" ]; then
    cp -r "$USER_NVIM" "$BACKUP_DIR/nvim" || { echo "Error: Failed to backup nvim config." >&2; exit 1; }
    rm -r "$USER_NVIM"
fi
ln -s "$DOTFILE_SCRIPT_DIR/nvim" "$USER_NVIM"
# Git
USER_GIT="$HOME/.gitconfig"
if [ -f "$USER_GIT" ] || [ -L "$USER_GIT" ]; then
    cp "$USER_GIT" "$BACKUP_DIR/.gitconfig" || { echo "Error: Failed to backup gitconfig." >&2; exit 1; }
    rm "$USER_GIT"
fi
ln -s "$DOTFILE_SCRIPT_DIR/git/.gitconfig" "$USER_GIT"

