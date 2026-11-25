#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Environment setup and GTK Modules
export GTK_MODULES=$GTK_MODULES:appmenu-gtk-module

# Avoid repeating common commands
# Enable colored output for ls
alias grep='grep --color=auto'      # Enable colored output for grep
alias ll='ls -l'                    # More detailed list with ls
alias ls='lsd --color=auto'         # Replace ls with lsd (ls with better formatting)
alias cat='bat'                     # Use bat instead of cat for better output
alias clrscr='clear'                # Clear terminal screen
alias cl='clear'
alias ex='exit'                     # Exit the terminal
alias yeet='sudo pacman -Rns'       # Remove packages and unused dependencies
alias remorph='sudo pacman -Rns $(sudo pacman -Qdtq)' # Remove orphaned packages
# alias update-all='echo "updating pacman:"; sudo pacman -Syuu; echo "yay:"; yay -Syuu' # Update system and yay packages
alias dirtypart='ntfsfix -d -n /dev/sda2'
alias update-arch='~/scripts/update-all.sh'
alias update-aur='yay -Sua'
alias inst='sudo pacman -S'         # Install packages with pacman
alias insty='yay -S'                # Install packages with yay
alias bashsrc='source ~/.bashrc'    # source all bash files
alias yaycache='yay -Sc'            # Remove yay cached files
alias sysinfo='echo "System Info"; uname -a; df -h; free -h; uptime'
alias update-grub='grub-mkconfig -o /boot/grub/grub.cfg'
alias tldr='tldr --color=always'
alias fzf='fzf --preview "cat {}"'
alias suno='sudo nano'
alias suvim='sudo nvim'
alias ipynb='jupyter-notebook'
alias chrome='chromium'
alias refresh='sudo systemctl daemon-reload'
alias open='onlyoffice-desktopeditors'
alias ztx='GDK_BACKEND=x11 zathura'
zt() { zathura "$@" >/dev/null 2>&1 & disown; }
alias xfreerdp='xfreerdp3'
alias tty-view='cd /home/lyniks0611/Applications/TelemetryViewer && ./Telemetry\ Viewer\ v0.9\ \(Linux\ x64\).run'
alias tmog='tmog-task-manager'

# Git Aliases
alias gs='git status'                 # Git status
alias ga='git add'                     # Git add
alias gc='git commit'                  # Git commit
alias gca='git commit --amend'         # Git commit amend
alias gp='git push'                    # Git push
alias gl='git pull'                    # Git pull
alias gd='git diff'                    # Git diff
alias gb='git branch'                  # Git branch
alias gcl='git clone'                  # Git clone
alias gfa='git fetch --all'            # Git fetch all
alias gco='git checkout'               # Git checkout
alias glog='git log --oneline --graph' # Git log with graph and one line per commit
alias gpoh='git push origin HEAD'      # Git push to origin HEAD

git config --global core.editor kate #nvim

# History function from Chris Titus
# This function shows a colored and searchable history
history_search() {
    history | grep --color=always -i "$1" | less -R
}

# Cache cleaner
alias frcache='paccache -rk0' # Clean old package versions using paccache

# Colors and visualizations - optimized version of your 256 color function
colors256() {
    # Show a range of color codes from 0-255
    local c i j

    printf "Standard 16 colors\n"
    for ((c = 0; c < 16; c++)); do
        printf "|%s%3d%s" "$(tput setaf "$c")" "$c" "$(tput sgr0)"
    done
    printf "|\n\n"

    printf "Colors 16 to 231 for 256 colors\n"
    for ((c = 16, i = j = 0; c < 232; c++, i++)); do
        ((i > 5 && (i = 0, ++j))) && printf " |"
        ((j > 5 && (j = 0, 1)))   && printf "\b \n|"
        printf "%s%3d%s" "$(tput setaf "$c")" "$c" "$(tput sgr0)"
    done
    printf "|\n\n"

    printf "Greyscale 232 to 255 for 256 colors\n"
    for ((; c < 256; c++)); do
        printf "|%s%3d%s" "$(tput setaf "$c")" "$c" "$(tput sgr0)"
    done
    printf "|\n"
}

peek() {
    if [ -d "$1" ]; then
        pushd "$1" > /dev/null || return
        ls -la --color=auto
        popd > /dev/null || return
    else
        echo "peek: '$1' is not a directory"
    fi
}

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

# Custom prompt to keep it light and visually clean
PS1='[\u@\h \W]\$ '    # You mentioned your current prompt, so keeping it as is

# Load system info and list directory contents (preserve your theme settings)
# neofetch
# lsd
# Run startup commands only on the first terminal of a session

if [[ $- == *i* ]]; then
    FLAG_FILE="$XDG_RUNTIME_DIR/konsole_startup_has_run"
    PID_FILE="$XDG_RUNTIME_DIR/konsole_startup_pid"
    
    # Check if the terminal that ran startup commands is still alive
    SHOULD_RUN=false
    
    if [ ! -f "$FLAG_FILE" ]; then
        # No flag file exists, we're the first
        SHOULD_RUN=true
    elif [ -f "$PID_FILE" ]; then
        # Check if the PID in the file is still running
        STARTUP_PID=$(cat "$PID_FILE" 2>/dev/null)
        if ! kill -0 "$STARTUP_PID" 2>/dev/null; then
            # The startup terminal is gone, we should run
            SHOULD_RUN=true
        fi
    else
        # Flag exists but no PID file (shouldn't happen, but handle it)
        SHOULD_RUN=true
    fi
    
    if [ "$SHOULD_RUN" = true ]; then
        # Store our PID and create flag
        echo $$ > "$PID_FILE"
        touch "$FLAG_FILE"
        
        # Set up cleanup on exit
        trap 'rm -f "$FLAG_FILE" "$PID_FILE" 2>/dev/null' EXIT
        
        neofetch
        lsd
    fi
fi

# Starship initialization (keep your preferred font/theme)
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
eval "$(starship init bash)" 

# Load "thefuck" and "fk" if you use them (without relying on GitHub dependencies)
eval "$(thefuck --alias)"
eval "$(thefuck --alias fk)"

# zoxide configuration
export _ZO_DATA_DIR="$HOME/.config/zoxide"
export _ZO_ECHO=1
export _ZO_EXCLUDE_DIRS="$HOME:$HOME/tmp"
export _ZO_FZF_OPTS="--height=40% --layout=reverse"
export _ZO_RESOLVE_SYMLINKS=1

eval "$(zoxide init --cmd cd bash)"

#anicli

alias ani='ani-cli'
alias anc='ani-cli -c'

# Other possible optimizations:

# Enable case-insensitive command and file completion
bind "set completion-ignore-case on"

# History search (reverse search with Ctrl-R)
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# Avoid loading certain things if not needed (only load for interactive shells)
if [[ $- =~ i ]]; then
    # Bash-completion (if installed, it can speed up commands like 'cd' or 'git')
    if [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi

    # Preload commonly used commands to speed up shell startup
    hash ls 2>/dev/null  # Cache ls command path
    hash grep 2>/dev/null  # Cache grep command path
    hash git 2>/dev/null  # Cache git command path
    hash pacman 2>/dev/null  # Cache pacman command path
    hash yay 2>/dev/null  # Cache yay command path
    hash paccache 2>/dev/null  # Cache paccache command path
fi

# Enable autojump (if installed)
[ -f /usr/share/autojump/autojump.bash ] && . /usr/share/autojump/autojump.bash

# Ensure system tools are available early in the session for performance (optimized)
export PATH="$HOME/.local/bin:$PATH" # Ensure local user binaries are included

# Minimize unnecessary exports or variables
unset HISTFILESIZE   # Reduce the history file size limit if you're fine with a smaller history
export HISTSIZE=5000  # Keep more command history
export HISTCONTROL=ignoredups:ignorespace  # Avoid duplicates and space-prefixed commands from being recorded
shopt -s histappend    # Append to the history file, not overwrite
shopt -s cmdhist      # Save multi-line commands as single entries

# API keys live outside the repo
[ -f ~/.bashrc.secrets ] && . ~/.bashrc.secrets


export PATH=/path/to/pokeshell:$PATH

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export PATH="$HOME/.local/bin/adafruit-nrfutil:$PATH"
export ESPTOOL_CFGFILE=$HOME/esptool.cfg

export PATH="/home/lyniks0611/.pixi/bin:$PATH"

# Zephyr: enter workspace + venv
alias zep='cd ~/zephyrproject && source .venv/bin/activate'
