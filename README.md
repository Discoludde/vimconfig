# Dotfiles

Personal editor configuration.

## Vim

Install on a new machine:

```sh
git clone <your-dotfiles-repo> ~/.dotfiles
sh ~/.dotfiles/vim/install.sh
```

The Vim config lives in:

```text
~/.dotfiles/vim/vimrc
```

The install script links it to:

```text
~/.vimrc
```

Active plugins:

- catppuccin/vim
- ervandew/supertab
- tpope/vim-sensible
- inkarkat/vim-autosave

Do not commit installed plugin directories such as `~/.vim/plugged`.
