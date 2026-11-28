# Integrate zoxide into the shell

type -P zoxide > /dev/null || return
eval "$(zoxide init bash)"
