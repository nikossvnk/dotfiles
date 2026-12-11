# dotfiles
Personal configuration files for everyday tasks.

One theme everywhere: Nord colors on a midnight background (`#11141a`), with a plain
terminal-style prompt and status bars.

## vim

`vimrc` targets Vim 9.2 ([cheat sheet](vim-cheatsheet.md)). Install it and its plugins
(native packages, no plugin manager):

```sh
ln -s "$PWD/vimrc" ~/.vimrc
for r in tpope/vim-surround tpope/vim-repeat airblade/vim-gitgutter nordtheme/vim; do
  git clone --depth 1 "https://github.com/$r.git" ~/.vim/pack/plugins/start/"$(basename "$r" | sed 's/^vim$/nord-vim/')"
done
vim +'helptags ALL' +q
```

## bash and readline

Standalone `bashrc` (works without the extras; uses Starship, `lsd` and `bat` when installed).
`inputrc` holds the readline settings (case-insensitive completion, Up/Down prefix search, …)
for bash and every other readline program.

```sh
ln -sf "$PWD/bashrc" ~/.bashrc
ln -s "$PWD/inputrc" ~/.inputrc
```

Machine-specific bits go in `~/.bashrc.d/*`.

## tmux

Prefix `Ctrl-a`; see the [cheat sheet](tmux-cheatsheet.md).

```sh
ln -s "$PWD/tmux.conf" ~/.tmux.conf
```

## fish, Starship, Ghostty

Needs [Starship](https://starship.rs), `fastfetch`, `lsd` and `bat`.

```sh
ln -s "$PWD/config.fish" ~/.config/fish/config.fish
ln -s "$PWD/fish-functions" ~/.config/fish/functions   # ls/l/ll → lsd, cat → bat
ln -s "$PWD/starship.toml" ~/.config/starship.toml
ln -s "$PWD/ghostty.config" ~/.config/ghostty/config.ghostty
```

## xterm

`Xresources` styles xterm/uxterm the same way (Hack font, Nord midnight colors, Ctrl-Shift-C/V).

```sh
ln -s "$PWD/Xresources" ~/.Xresources && xrdb -merge ~/.Xresources
```
