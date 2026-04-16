force_color_prompt=yes
#export PATH="$HOME/.rbenv/bin:$PATH"
#eval "$(rbenv init -)"
# Install Ruby Gems to ~/gems
#export GEM_HOME="$HOME/gems"
#export PATH="$HOME/gems/bin:$PATH"




#######
# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
[ -z "$PS1" ] && return

# don't put duplicate lines in the history. See bash(1) for more options
# ... or force ignoredups and ignorespace
HISTCONTROL=ignoredups:ignorespace

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "$debian_chroot" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color) color_prompt=yes;;
esac

# Git prompt function - shows untracked and modified files
git_prompt() {
    local branch untracked modified
    
    if git rev-parse --git-dir >/dev/null 2>&1; then
        branch=$(git branch --show-current 2>/dev/null)
        if [ -n "$branch" ]; then
            # Count untracked files
            untracked=$(git ls-files --others --exclude-standard | wc -l)
            
            # Count modified files (tracked but changed)
            modified=$(git diff --name-only | wc -l)
            
            # Build status string
            if [ "$untracked" -gt 0 ] || [ "$modified" -gt 0 ]; then
                status=""
                [ "$untracked" -gt 0 ] && status+=" +$untracked"
                [ "$modified" -gt 0 ] && status+=" ~$modified"
                echo -n " ${branch}${status}"
            else
                echo -n " ${branch}"
            fi
        fi
    fi
}

# Custom prompt colors
RESET="\[\033[0m\]"
BOLD="\[\033[1m\]"
GREEN="\[\033[38;5;82m\]"
YELLOW="\[\033[38;5;226m\]"
BLUE="\[\033[38;5;39m\]"
RED="\[\033[0;31m\]"

# The prompt - shows user:path on first line, git status on same line, then arrow
PS1="${BOLD}${GREEN}\u${RESET}:${YELLOW}\w${RESET}\$(git_prompt)\n${BLUE}❯${RESET} "

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
    # We have color support; assume it's compliant with Ecma-48
    # (ISO/IEC-6429). (Lack of such support is extremely rare, and such
    # a case would tend to support setf rather than setaf.)
    color_prompt=yes
    else
    color_prompt=
    fi
fi


# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if [ -f /etc/bash_completion ] && ! shopt -oq posix; then
    . /etc/bash_completion
fi

########
########
eval "$(zoxide init bash)"
#######
#######

export JAVA_HOME="/usr/local/bin/jdk-17.0.17+10"
export PATH="$JAVA_HOME/bin:$PATH"

#######
#######

alias wcode='cmd.exe /c code "$(wslpath -w .)"'
mkcd() {
  mkdir -p "$1"
  cd "$1"
}

opend() {
  if [ -z "$1" ]; then
    explorer.exe .
  else
    explorer.exe /select,$(wslpath -w "$1")
  fi
}

alias gs="git status"