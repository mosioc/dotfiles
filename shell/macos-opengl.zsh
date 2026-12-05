# Opt in by sourcing this file from ~/.zshrc.local on the affected Mac.
# Quit the app normally before using its launcher so the flags reach a new process.
chrome-gl() {
  open -a "Google Chrome" --args --use-angle=gl "$@"
}

vscode-gl() {
  open -a "Visual Studio Code" --args --use-angle=gl "$@"
}
