export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.config/emacs/bin:$PATH"
export PATH="/usr/games:$PATH"
export COLORTERM=truecolor

#  --- Doom Emacs Shortcuts ---
alias em="emacs -nw"                   # Open Emacs in the terminal
alias doom-sync="~/.config/emacs/bin/doom sync"  # Quick command to sync Doom config

# --- Shows folder structure down 2 levels with colors
alias t2="tree -L 2 -C"

# --- Modern CLI Replacements ---
# Use batcat (on Debian/Ubuntu) for syntax-highlighted file viewing
if command -v batcat &> /dev/null; then
    alias cat="batcat --style=plain"
    alias preview="batcat"
fi

# Use eza for beautiful, color-coded directory listings
if command -v eza &> /dev/null; then
    alias ls="eza --color=always --group-directories-first"
    alias la="eza -la --color=always --group-directories-first --icons=auto"
    alias ll="eza -l --color=always --group-directories-first"
fi

# --- Figlet | lolcat ---
figlet -f slant "DoW - Cloudshell" | lolcat

# --- fzf | Search for files ---
alias fd="cd \$(find . -maxdepth 3 -type d | fzf)"

# --- Handy Quality of Life Shortcuts ---
alias ..="cd .."
alias ...="cd ../.."
alias c="clear"
alias path='echo -e ${PATH//:/\\n}'    # Displays your PATH environment variable line-by-line
alias reload="exec bash"               # Quickly restart your shell to apply changes

# --- Git Shortcuts ---
alias gs="git status"
alias gd="git diff"
alias ga="git add"
alias gc="git commit -m"
alias gp="git push"
alias gl="git log --oneline --graph --decorate"
alias dotfiles="/usr/bin/git --git-dir=\$HOME/.dotfiles/ --work-tree=\$HOME"
