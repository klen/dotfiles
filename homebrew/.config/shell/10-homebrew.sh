# Setup Homebrew environment variables and update PATH to include Homebrew's bin.
[ -d /opt/homebrew ] && HOMEBREW_PREFIX="/opt/homebrew" || HOMEBREW_PREFIX="/usr/local"

# Only bin: it is needed to find brew itself, `brew shellenv` below adds sbin,
# MANPATH, INFOPATH, HOMEBREW_CELLAR and the rest.
case ":${PATH}:" in
  *:"${HOMEBREW_PREFIX}/bin":*) ;;
  *) PATH="${HOMEBREW_PREFIX}/bin${PATH+:$PATH}" ;;
esac

# Setup Homebrew bash completion if available.
if command -v brew >/dev/null 2>&1
then
  eval "$(brew shellenv)"

  # bash-completion is bash-only; zsh has its own completion system
  if [ -n "$BASH_VERSION" ]; then
    if [[ -r "${HOMEBREW_PREFIX}/etc/profile.d/bash_completion.sh" ]]
    then
      source "${HOMEBREW_PREFIX}/etc/profile.d/bash_completion.sh"
    else
      for COMPLETION in "${HOMEBREW_PREFIX}/etc/bash_completion.d/"*
      do
        [[ -r "${COMPLETION}" ]] && source "${COMPLETION}"
      done
    fi
  fi

  # brew-only hooks from every package: shell/homebrew/{js,python,...}.sh
  for f in "$XDG_CONFIG_HOME"/shell/homebrew/*.sh; do
    [ -r "$f" ] && . "$f"
  done
fi
