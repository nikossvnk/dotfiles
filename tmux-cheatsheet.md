# tmux cheat sheet

Shortcuts set up by `tmux.conf`. Prefix is `Ctrl-a`: press it, let go, then press the key.

## Sessions

| Key / command | Action |
|---|---|
| `tmux` / `tmux new -s name` | start a session (named) |
| `tmux ls` | list sessions |
| `tmux a` / `tmux a -t name` | attach to the last / a named session |
| `prefix d` | detach (session keeps running) |
| `prefix s` | pick a session from a list |
| `prefix $` | rename the session |
| `prefix A` | switch to the last session |

## Windows

| Key | Action |
|---|---|
| `prefix c` | new window in the current directory |
| `prefix C` | new window in `~` |
| `prefix ,` | rename the window |
| `prefix 1`…`9` | go to window N |
| `prefix Ctrl-h` / `prefix Ctrl-l` | previous / next window (repeatable) |
| `prefix Tab` | last window |
| `prefix w` | pick a window from a list |
| `prefix &` | close the window |

## Panes

| Key | Action |
|---|---|
| `prefix \|` or `prefix '` | split side by side |
| `prefix -` or `prefix "` | split top and bottom |
| `prefix h` / `j` / `k` / `l` | move to the pane left / below / above / right |
| `prefix H` / `J` / `K` / `L` | resize by 5 (keep pressing to repeat) |
| `prefix z` | zoom the pane to full window and back |
| `prefix x` | close the pane |
| `prefix q` | show pane numbers (press one to jump) |
| `prefix Space` | cycle layouts |
| `prefix !` | move the pane to its own window |
| mouse | click to focus, drag borders to resize, wheel to scroll |

## Copy mode (vi keys)

| Key | Action |
|---|---|
| `prefix v` or `prefix [` | enter copy mode |
| `h j k l`, `w b`, `Ctrl-u` / `Ctrl-d` | move |
| `/` / `?` then `n` / `N` | search down / up, next / previous match |
| `v` | start selection |
| `Ctrl-v` | toggle block selection |
| `y` | copy to the system clipboard and leave |
| `Esc` / `q` | leave copy mode |
| `prefix p` | paste |

## Other

| Key | Action |
|---|---|
| `prefix m` / `prefix M` | open a man page in a pane below / beside |
| `prefix r` | reload `~/.tmux.conf` |
| `prefix :` | tmux command prompt |
| `prefix ?` | list every key binding |
| `prefix Ctrl-a` | send `Ctrl-a` to the program (start of line in the shell) |

## Status bar

`[session]` on the left turns orange while the prefix is held. Window flags: `*` current,
`-` last, `Z` zoomed, green name = new output. Right side: current directory, time, host.
