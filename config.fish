if status is-interactive
    # Nord syntax colors (matches Vim, tmux and the Starship prompt).
    fish_config theme choose nord

    # System info on new terminals instead of the default greeting, in Nord blues.
    function fish_greeting
        fastfetch --logo small --logo-color-1 blue --logo-color-2 cyan --color-keys cyan --color-title blue \
            --structure Title:OS:Kernel:Uptime:Shell:Terminal:CPU:Memory
    end

    # Two-line prompt: ~/.config/starship.toml
    starship init fish | source
end
