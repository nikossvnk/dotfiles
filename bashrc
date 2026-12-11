# ~/.bashrc

# System defaults (Fedora: /etc/bashrc, Debian: /etc/bash.bashrc).
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
elif [ -f /etc/bash.bashrc ]; then
    . /etc/bash.bashrc
fi

# ---------------------------------------------------------------- environment
# Set for every shell, including non-interactive ones (scripts, editors, tools).
path_prepend() {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) [ -d "$1" ] && PATH="$1:$PATH" ;;
    esac
}
path_prepend "$HOME/bin"
path_prepend "$HOME/.local/bin"
path_prepend "$HOME/.opencode/bin"
export PATH
unset -f path_prepend

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

export EDITOR=vim VISUAL=vim
export PAGER=less
export LESS='-R -F -i -M -x4'           # colors, quit if one screen, smart case, verbose prompt
if command -v bat >/dev/null; then
    export MANPAGER="sh -c 'col -bx | bat -l man -p'"
    export MANROFFOPT='-c'
fi

# Machine-specific additions.
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        [ -f "$rc" ] && . "$rc"
    done
    unset rc
fi

# Everything below is for interactive shells only.
case $- in
    *i*) ;;
    *) return ;;
esac

# ---------------------------------------------------------------- history
HISTSIZE=50000
HISTFILESIZE=100000
HISTCONTROL=ignoreboth:erasedups        # no duplicates, no lines starting with a space
HISTIGNORE='ls:ll:l:cd:pwd:exit:clear:history'
HISTTIMEFORMAT='%F %T  '
shopt -s histappend cmdhist lithist
PROMPT_COMMAND="history -a${PROMPT_COMMAND:+; $PROMPT_COMMAND}"   # share history across terminals

# ---------------------------------------------------------------- shell options
shopt -s autocd                 # type a directory name to cd into it
shopt -s cdspell dirspell       # fix small typos in cd / completion
shopt -s globstar extglob       # ** recursive globs, extended patterns
shopt -s checkwinsize
shopt -s no_empty_cmd_completion

# ---------------------------------------------------------------- readline
bind 'set completion-ignore-case on'
bind 'set completion-map-case on'           # - and _ are interchangeable
bind 'set show-all-if-ambiguous on'         # one Tab lists all matches
bind 'set mark-symlinked-directories on'
bind 'set colored-stats on'                 # color completions like ls
bind 'set colored-completion-prefix on'
bind 'set visible-stats on'
bind 'set skip-completed-text on'
bind '"\e[A": history-search-backward'      # Up/Down search history by what's typed
bind '"\e[B": history-search-forward'
bind '"\e[1;5C": forward-word'              # Ctrl-Left/Right move by word
bind '"\e[1;5D": backward-word'

# ---------------------------------------------------------------- aliases
if command -v lsd >/dev/null; then
    alias ls='lsd'
    alias l='lsd'
    alias ll='lsd -l'
    alias la='lsd -lA'
    alias lt='lsd --tree --depth 2'
else
    alias ls='ls --color=auto --group-directories-first'
    alias l='ls -CF'
    alias ll='ls -lh'
    alias la='ls -lhA'
fi
command -v bat >/dev/null && alias cat='bat'

alias grep='grep --color=auto'
alias diff='diff --color=auto'
alias ip='ip -color=auto'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'

alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -I'
alias mkdir='mkdir -p'
alias df='df -h'
alias du='du -h'
alias free='free -h'

alias g='git'
alias gs='git status -sb'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'

# ---------------------------------------------------------------- functions
# Make a directory and cd into it.
mkcd() { mkdir -p -- "$1" && cd -- "$1"; }

# Go up N directories: up 3
up() { local d=; for ((i = 0; i < ${1:-1}; i++)); do d+=../; done; cd "$d" || return; }

# Extract any common archive.
extract() {
    [ -f "$1" ] || { echo "extract: '$1' is not a file" >&2; return 1; }
    case "$1" in
        *.tar.bz2|*.tbz2) tar xjf "$1" ;;
        *.tar.gz|*.tgz)   tar xzf "$1" ;;
        *.tar.xz|*.txz)   tar xJf "$1" ;;
        *.tar.zst)        tar --zstd -xf "$1" ;;
        *.tar)            tar xf "$1" ;;
        *.bz2)            bunzip2 "$1" ;;
        *.gz)             gunzip "$1" ;;
        *.xz)             unxz "$1" ;;
        *.zst)            unzstd "$1" ;;
        *.zip)            unzip "$1" ;;
        *.7z)             7z x "$1" ;;
        *.rar)            unrar x "$1" ;;
        *) echo "extract: unknown archive type: $1" >&2; return 1 ;;
    esac
}

# ---------------------------------------------------------------- completion
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"
# bash-completion itself is loaded by /etc/profile.d on Fedora.
if ! type _comp_load &>/dev/null && ! shopt -oq posix && [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
fi
complete -o default -o bashdefault -F __git_wrap__git_main g 2>/dev/null

# ---------------------------------------------------------------- colors and prompt
# Colored man pages when bat isn't there to do it.
if ! command -v bat >/dev/null; then
    export LESS_TERMCAP_md=$'\e[1;34m' LESS_TERMCAP_me=$'\e[0m'
    export LESS_TERMCAP_us=$'\e[4;32m' LESS_TERMCAP_ue=$'\e[0m'
    export LESS_TERMCAP_so=$'\e[1;30;43m' LESS_TERMCAP_se=$'\e[0m'
fi
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

if command -v starship >/dev/null; then
    # Same prompt as fish: ~/.config/starship.toml
    eval "$(starship init bash)"
else
    # Fallback: user@host dir (git branch) on one line, ❯ on the next, red after a failure.
    [ -f /usr/share/git-core/contrib/completion/git-prompt.sh ] && . /usr/share/git-core/contrib/completion/git-prompt.sh
    GIT_PS1_SHOWDIRTYSTATE=1 GIT_PS1_SHOWUPSTREAM=auto
    __prompt() {
        local status=$? branch=
        type __git_ps1 &>/dev/null && branch=$(__git_ps1 ' (%s)')
        local arrow='\[\e[1;32m\]❯'
        [ $status -ne 0 ] && arrow='\[\e[1;31m\]❯'
        PS1="\n\[\e[1;35m\]\u@\h \[\e[1;34m\]\w\[\e[0;33m\]$branch\n$arrow\[\e[0m\] "
    }
    PROMPT_COMMAND="__prompt; $PROMPT_COMMAND"
fi
