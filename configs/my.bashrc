# ~/.bashrc — Hermes Style Prompt Setup

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# --- History & behavior ---
HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000
shopt -s checkwinsize

[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# --- Dircolors (LS_COLORS) ---
if [ -x /usr/bin/dircolors ]; then
    cat << 'EOF' > ~/.dircolors-hermes
DIR 01;36       # cyan for directories
LINK 01;33      # yellow for symlinks
EXEC 01;31      # red for executables
BLK 01;33
CHR 01;33
FIFO 01;33
SOCK 01;31
DOOR 01;31
EOF
    eval "$(dircolors -b ~/.dircolors-hermes)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias diff='diff --color=auto'
fi

# --- Handy aliases ---
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# --- Git branch colors (optional) ---
export GIT_PS1_SHOWDIRTYSTATE=1
export GIT_PS1_SHOWCOLORHINTS=1
export GIT_PS1_SHOWUPSTREAM="auto"

# =======================================================
# 🔹 Hermes-style Bash Prompt
# =======================================================
# Colors
RED="\[\033[1;31m\]"
YELLOW="\[\033[1;33m\]"
CYAN="\[\033[1;36m\]"
WHITE="\[\033[0;37m\]"
RESET="\[\033[0m\]"

# Prompt
PS1="\n${RED}┌──[${RED}\u${YELLOW}@${CYAN}\h${RED}][${CYAN}\w${RED}]\n└──${YELLOW}# ${RESET}"

# --- Cursor Color ---
echo -e '\033]12;#ff0000\007'   # red cursor
echo -e '\e[1 q'                # blinking block cursor

# --- Bash completion ---
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# --- Case-insensitive auto-completion ---
bind "set completion-ignore-case on"
