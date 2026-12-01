# ~/.bashrc: executed by bash(1) for non-login shells.
#
# When bash is invoked as an interactive login shell, or as a non-interactive
# shell with the --login option, it first reads and executes commands from the
# file
#   1. `/etc/profile`, if that file exists.
#
#   After reading that file, it looks for
#   2. `~/.bash_profile`
#   3. `~/.bash_login`
#   4. `~/.profile`
#
# In that order, and reads and executes commands from the **first** one that
# exists and is readable.
#
# When an interactive shell that is not a login shell is started, bash reads
# and executes commands from **both**:
#   - `/etc/bash.bashrc`
#   - `~/.bashrc`
#
# if these files exist.


# History File
HISTCONTROL=ignoreboth  # Don't put duplicate lines or lines starting with space in the history
HISTSIZE=1000           # The number of commands to remember in the command history in memory
HISTFILESIZE=2000       # The maximum number of lines contained in the history file saved to disk
shopt -s histappend     # Append to the history file, don't overwrite it

# ---- PATH and command-line tools ----
# Setup fzf
# https://github.com/junegunn/fzf/blob/master/README.md#setting-up-shell-integration
if [[ ! "${PATH}" == *${HOME}/.fzf/bin* ]]; then PATH="${PATH:+${PATH}:}${HOME}/.fzf/bin"; fi
eval "$(fzf --bash)"

# Setup Mise
# https://mise.jdx.dev/getting-started.html#activate-mise
eval "$(${HOME}/.local/bin/mise activate bash)"

# Setup Linuxbrew
# https://docs.brew.sh/Homebrew-on-Linux#install
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv bash)"


# ---- Environment variables ----
if command -v nvim &> /dev/null; then
    export EDITOR=nvim
    export GIT_EDITOR=nvim
else
    export EDITOR=vim
    export GIT_EDITOR=vim
fi


# ---- Aliases ----
alias ls="ls --color=auto"
alias grep="grep --color=auto"
alias fgrep="fgrep --color=auto"
alias egrep="egrep --color=auto"

alias ll="ls -alF"
alias la="ls -A"
alias l="ls -CF"

command -v nvim &> /dev/null && alias vim="nvim"


# ---- Prompt ----
# [2026-12-01 20:06 +0000] <0> *main ~/Projects/dotfiles
# wacko@DESKTOP-3UV4IVT $

function set_custom_prompt() {
    local timestamp
    local directory
    local git_branch
    local git_dirty_indicator
    local git_status
    local exit_code
    local username
    local hostname
    local user_root_indicator
    local prompt_line1
    local prompt_line2

    function green() {
        local text="$1"
        local green="\[\e[32m\]"
        local end="\[\e[0m\]"

        echo -n "${green}${text}${end}"
    }

    function cyan() {
        local text="$1"
        local cyan="\[\e[96m\]"
        local end="\[\e[0m\]"

        echo -n "${cyan}${text}${end}"
    }

    timestamp="[\D{%Y-%m-%d %H:%M %z}]"
    timestamp=$(green "${timestamp}")

    directory="\w"

    git_dirty_indicator="\$([ -z \"\$(git status -s 2>/dev/null)\" ] || echo \"*\")"
    git_branch="\$(git branch --show-current 2>/dev/null | sed '/./s/$/ /')"
    git_status=$(cyan "${git_dirty_indicator}${git_branch}")

    exit_code="<\$?>"
    username="\u"
    hostname="\h"
    user_root_indicator="\$"

    prompt_line1="${timestamp} ${exit_code} ${git_status}${directory}"
    prompt_line2="${username}@${hostname} ${user_root_indicator} "

    export PS1="\n${prompt_line1}\n${prompt_line2}"
}

set_custom_prompt
unset -f set_custom_prompt

