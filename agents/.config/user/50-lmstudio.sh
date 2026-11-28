[ -d "$HOME/.lmstudio/bin" ] || return

case ":${PATH}:" in
  *:"$HOME/.lmstudio/bin":*) ;;
  *) PATH="$HOME/.lmstudio/bin:$PATH" ;;
esac
