# Vim cheat sheet

Shortcuts set up by `vimrc`. Leader is `Space`.

## Files, buffers, search

| Key | Action |
|---|---|
| `Space f` | fuzzy find a file in the project (`:find`); `Enter` opens the best match |
| `Space b` | switch buffer (`:buffer`) |
| `Space e` | file browser (netrw) |
| `Space /` | grep the project with ripgrep; results open in the quickfix list |
| `Space *` | grep the project for the word under the cursor |
| `[b` / `]b` | previous / next buffer |
| `[q` / `]q` | previous / next quickfix result |
| `Space w` | save (only if changed) |
| `Space q` | quit |

## Windows

| Key | Action |
|---|---|
| `Ctrl-h` / `Ctrl-j` / `Ctrl-k` / `Ctrl-l` | move to the split left / below / above / right |

## Editing

| Key | Action |
|---|---|
| `Y` | copy to end of line |
| `J` / `K` (visual) | move selected lines down / up |
| `<` / `>` (visual) | indent and keep the selection |
| `p` (visual) | paste over the selection, keeping what you copied |
| `gcc` | toggle comment on the line |
| `gc{motion}` / `gc` (visual) | toggle comment on a range |

## System clipboard (Wayland)

| Key | Action |
|---|---|
| `Space y` / `Space y` (visual) | copy to the system clipboard |
| `Space Y` | copy to end of line to the system clipboard |
| `Space p` / `Space P` | paste from the system clipboard after / before |

Plain `y` / `p` use Vim's own registers as usual.

## Completion

| Key | Action |
|---|---|
| `Tab` / `Shift-Tab` | next / previous suggestion (insert mode, menu open) |
| `Enter` | accept the selected suggestion |
| `Ctrl-e` | close the menu |
| `Up` / `Down` | command-line history (even with the suggestion menu open) |

## Surround (vim-surround)

| Key | Action |
|---|---|
| `cs"'` | change surrounding `"` to `'` |
| `ds"` | delete surrounding `"` |
| `ysiw)` | surround word with `()` (`(` adds inner spaces) |
| `yss"` | surround the whole line with `"` |
| `S"` (visual) | surround the selection with `"` |

`.` repeats these (vim-repeat).

## Git (vim-gitgutter)

| Key | Action |
|---|---|
| `]c` / `[c` | next / previous change |
| `Space hp` | preview the change |
| `Space hs` | stage the change |
| `Space hu` | undo the change |
