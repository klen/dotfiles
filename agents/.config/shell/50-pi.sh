command -v pi >/dev/null 2>&1 || return

# PI Coding Agent
export PI_CODING_AGENT_DIR="$XDG_CONFIG_HOME/agents"

alias pic="pi -c"
alias pix="pi --print --no-session"
