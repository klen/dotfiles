# Integrate zoxide into the shell
command -v zoxide >/dev/null 2>&1 || return

if [ -n "$ZSH_VERSION" ]; then
  eval "$(zoxide init zsh)"
else
  eval "$(zoxide init bash)"
fi
