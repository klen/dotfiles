export PYTHONBREAKPOINT=ipdb.set_trace

# Setup pyenv if it is installed
command -v pyenv >/dev/null 2>&1 && {
  eval "$(pyenv init -)"
}

# Setup poetry if it is installed
command -v poetry >/dev/null 2>&1 && {
  export POETRY_CONFIG_DIR=$XDG_CONFIG_HOME/pypoetry
  export POETRY_DATA_DIR=$XDG_DATA_HOME/pypoetry
}
