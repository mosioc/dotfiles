# Source from an interactive Bash or Zsh session on a Linux server.
case $- in
  *i*) ;;
  *) return 0 ;;
esac

case ":${PATH}:" in
  *:"$HOME/.local/bin":*) ;;
  *) export PATH="$HOME/.local/bin:$PATH" ;;
esac

if command -v nvim >/dev/null 2>&1; then
  export EDITOR=nvim VISUAL=nvim
fi
