if status is-interactive
    # Catppuccin Mocha syntax colors (matches Vim and the Starship prompt).
    fish_config theme choose catppuccin-mocha --color-theme=dark

    # System info on new terminals instead of the default greeting.
    function fish_greeting
        fastfetch --logo small --structure Title:OS:Kernel:Uptime:Shell:Terminal:CPU:Memory
    end

    # Powerline prompt: ~/.config/starship.toml
    starship init fish | source
end
