# dotfiles
Personal configuration files for everyday tasks

## vim

`vimrc` targets Vim 9.2. Install it and its plugins (native packages, no plugin manager):

```sh
ln -s "$PWD/vimrc" ~/.vimrc
for r in tpope/vim-surround tpope/vim-repeat airblade/vim-gitgutter; do
  git clone --depth 1 "https://github.com/$r.git" ~/.vim/pack/plugins/start/"${r#*/}"
done
vim +'helptags ALL' +q
```

## bash

Standalone `bashrc` (works without the extras; uses Starship, `lsd` and `bat` when installed):

```sh
ln -sf "$PWD/bashrc" ~/.bashrc
```

Machine-specific bits go in `~/.bashrc.d/*`.

## tmux

Prefix `Ctrl-a`. Splits `|` / `-`, panes `h j k l` (resize `H J K L`), copy mode `v` then `v`/`y` (copies to the system clipboard), reload `r`.

```sh
ln -s "$PWD/tmux.conf" ~/.tmux.conf
```

## fish, Starship, Ghostty

Catppuccin Mocha everywhere. Needs [Starship](https://starship.rs), `fastfetch`, `lsd` and `bat`;
Ghostty ships the Nerd Font symbols the prompt uses.

```sh
ln -s "$PWD/config.fish" ~/.config/fish/config.fish
ln -s "$PWD/fish-functions" ~/.config/fish/functions   # ls/l/ll → lsd, cat → bat
ln -s "$PWD/starship.toml" ~/.config/starship.toml
ln -s "$PWD/ghostty.config" ~/.config/ghostty/config.ghostty
```
