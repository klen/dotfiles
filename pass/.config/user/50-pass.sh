# pass
command -v pass >/dev/null 2>&1 || return
[[ -z "$PASSWORD_STORE_DIR" ]] && export PASSWORD_STORE_DIR="$HOME/.password-store"

export PASSWORD_STORE_ENABLE_EXTENSIONS=true

# Support for pass otp
PASSWORD_STORE_EXTENSION_COMMANDS+=(otp)

# bash completion only; zsh has no _pass_complete_entries/COMPREPLY
if [ -n "$BASH_VERSION" ]; then
  __password_store_extension_complete_otp() {
    COMPREPLY+=($(compgen -W "-o --option" -- ${cur}))
    _pass_complete_entries 1
  }
fi

# Create a symlink .password-store/.extensions -> ~/.config/pass/.extensions if not already exists
if [[ -d "$HOME/.password-store" && ! -L "$HOME/.password-store/.extensions" ]]; then
  ln -s "$HOME/.config/pass/.extensions" "$HOME/.password-store/.extensions"
fi
