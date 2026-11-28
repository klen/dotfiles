# RVM support
[ -d $HOME/.rvm ] && {

    case ":${PATH}:" in
      *:"$HOME/.rvm/bin":*) ;;
      *) PATH="${PATH:+$PATH:}$HOME/.rvm/bin" ;;
    esac

    source "$HOME/.rvm/scripts/rvm"
    source "$HOME/.rvm/scripts/completion"

}

# RBEnv support
command -v rbenv >/dev/null 2>&1 && {
  if [ -n "$ZSH_VERSION" ]; then eval "$(rbenv init - zsh)"; else eval "$(rbenv init - bash)"; fi
}

if [ -d "$HOMEBREW_PREFIX/opt/ruby/bin" ]; then
  case ":${PATH}:" in
    *:"$HOMEBREW_PREFIX/opt/ruby/bin":*) ;;
    *) PATH="$HOMEBREW_PREFIX/opt/ruby/bin:$PATH" ;;
  esac
fi

