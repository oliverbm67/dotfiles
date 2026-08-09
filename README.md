# Installation #
Retrieve and install these dotfiles with

    git clone https://github.com/oliverbm67/dotfiles.git ~/dotfiles
    cd ~/dotfiles
    ./install.sh

# Tools included #
## Terminal customization ##
Customize bash prompt.

## Vim ##
Minimal vimrc, to be used without external plugin

## Neovim ##
Light neovim setup, requires version 0.12 at minimum

## Git ##
Provide a decent .gitconfig
**USER ACTION REQUIRED** : Update name and email address

# Bugs and workarounds #
## The triangle is not displayed in the terminal ##
The powerline fonts are probably missing, you can install them on debian-based system with

    sudo apt-get install fonts-powerline

and on Fedora

    sudo dnf install powerline-fonts
