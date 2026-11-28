#!/bin/bash

# $HOME/.bashrc for bash-3.0 (or later)
# By Kirill Klenov horneds@gmail.com
# ======================================
# vim:ft=sh:fdm=marker

# Skip remaining setup if not an interactive shell
[[ $- != *i* ]] && return

# Setup XDG Base Directory specification
export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}

source $XDG_CONFIG_HOME/bash/env.sh

# Load options
source $XDG_CONFIG_HOME/bash/options.sh

# Load colors
source $XDG_CONFIG_HOME/bash/include/colors.sh

# Load functions
source $XDG_CONFIG_HOME/bash/functions.sh

# Setup gpg (disabled now)
# source $XDG_CONFIG_HOME/bash/include/gpg.sh

# Setup PS
source $XDG_CONFIG_HOME/bash/ps.sh

# Setup completions
source /etc/bash_completion 2>/dev/null || source $XDG_CONFIG_HOME/bash/include/bash-completion

# Aliases
source $XDG_CONFIG_HOME/bash/aliases.sh

# Setup tools (automatically load all scripts in the include directory)
for f in "$XDG_CONFIG_HOME"/user/[0-9][0-9]-*.sh; do
  [ -r "$f" ] && . "$f"
done

# Show login screen
source $XDG_CONFIG_HOME/bash/login.sh

# Close prompt
PS1="${PS1}\n$ "

# Smartcd
source $XDG_CONFIG_HOME/bash/smartcd.sh

# Load local settings
source $HOME/.bash_local 2>/dev/null
