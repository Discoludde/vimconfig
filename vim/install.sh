#!/usr/bin/env sh
set -eu

DOTFILES_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"

mkdir -p "$HOME/.vim/autoload" "$HOME/.vim/plugged"
ln -sf "$DOTFILES_DIR/vim/vimrc" "$HOME/.vimrc"

if [ ! -f "$HOME/.vim/autoload/plug.vim" ]; then
  curl -fLo "$HOME/.vim/autoload/plug.vim" --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi

vim +PlugInstall +qall

printf '%s\n' 'Vim config installed. ~/.vimrc now points to ~/.dotfiles/vim/vimrc.'
