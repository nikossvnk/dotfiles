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
