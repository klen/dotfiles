# Set some options
# ================

# Setup XDG Base Directory specification
export XDG_CACHE_HOME=${XDG_CACHE_HOME:-$HOME/.cache}
export XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
export XDG_STATE_HOME=${XDG_STATE_HOME:-$HOME/.local/state}

# Common settings
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"
export OS=$(uname -s)

# Bash history — the file is shared with zsh (see zsh/.config/zsh/zshrc).
# No HISTTIMEFORMAT: bash would write '#<epoch>' lines zsh cannot read.
export HISTFILE="${XDG_DATA_HOME:-$HOME/.local/share}/shell/history"
mkdir -p "${HISTFILE%/*}" 2>/dev/null
export HISTSIZE=100000
export HISTFILESIZE=100000
export HISTIGNORE="&:cd:ls:[bf]g:exit:bash:la:deactivate:tox:detox:history"
export HISTCONTROL=ignoreboth:erasedups

# Debian package settings
export DEBFULLNAME="Kirill Klenov"
export DEBEMAIL="horneds@gmail.com"

# Mac OS (silence zsh warning message)
export BASH_SILENCE_DEPRECATION_WARNING=1

export CLICOLOR=1
# export LSCOLORS=Hxfxcxdxbxegedabagacad

# for the love of god don't offer to autocomplete this shit
export FIGNORE="#:~:DS_Store:.pyc:.swp:.swo"

export GPGKEY=7000E266

# Load user-specific environment variables
[ -f "$XDG_CONFIG_HOME/env.local" ] && source "$XDG_CONFIG_HOME/env.local"

# User bins first, then system ones; skip missing dirs and existing entries.
prefix=
for d in "$HOME/bin" "$HOME/.local/bin" /usr/local/bin /usr/local/sbin; do
  [ -d "$d" ] || continue
  case ":$PATH:$prefix:" in *":$d:"*) ;; *) prefix="$prefix:$d" ;; esac
done
[ -z "$prefix" ] || PATH="${prefix#:}${PATH:+:$PATH}"

alias env='env | sort'
