# Vim plug
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

## vim packages
mkdir -p .vim/pack/external/opt
git clone https://github.com/joshdick/onedark.vim $HOME/.vim/pack/external/opt/onedark.vim
