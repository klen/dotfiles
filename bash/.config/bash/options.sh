# Set some options
# ================

# Common settings
shopt -s checkwinsize # Check the window size after each command, and update LINES and COLUMNS if the size has changed.
shopt -s cdspell # Spelling correction of directory names
shopt -s dotglob  # Include filenames beginning with a ‘.’ in the results of filename expansion
shopt -s histappend

# When the first word of a simple command cannot be executed, try to cd to it.
if [ "${BASH_VERSINFO:-0}" -ge 4 ]; then
    shopt -s autocd
fi

# Dont make core dump files
ulimit -S -c 0

set -o notify
set -o noclobber
set -o ignoreeof

# History search
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# Append history immediately to avoid losing it on crash
PROMPT_COMMAND='history -a'
