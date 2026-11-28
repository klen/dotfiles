# Set some options
# ================

# Common settings
shopt -s checkwinsize # update LINES/COLUMNS after a resize (already on in bash 5, needed for 3.2)
shopt -s cdspell     # fix small typos in cd targets
shopt -s histappend  # append to history on exit instead of overwriting the file
shopt -s dotglob     # `*` includes dotfiles — mind `rm -rf *` in a repo: it takes .git

# When the first word of a simple command cannot be executed, try to cd to it.
if [ "${BASH_VERSINFO:-0}" -ge 4 ]; then
    shopt -s autocd
fi

# When a program crashes, the kernel can dump its whole memory to a `core` file in
# the current dir (gigabytes, and it holds whatever secrets were in memory).
# -c 0 forbids that; -S makes it the soft limit, so a process may still raise it.
ulimit -S -c 0

set -o notify        # report finished background jobs before the next prompt
set -o noclobber     # refuse `> file` on an existing file; `>|` forces the write
set -o ignoreeof     # a stray Ctrl-D does not close the shell, `exit` does

# History search: Up/Down match history lines by the text already typed.
# \eOA/\eOB are what terminals in application-cursor-keys mode send (tmux, after vim).
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'
bind '"\eOA": history-search-backward'
bind '"\eOB": history-search-forward'

# Append history immediately to avoid losing it on crash (the file is shared with zsh)
PROMPT_COMMAND='history -a'
