# Mac dotfiles inventory

Reviewed on 4 December 2026 on an Intel Mac running macOS 14.6.1.
This record covers user-level configuration. Account stores, histories,
caches and app databases stay on the Mac.

| Found on this Mac | Include? | Where or why |
| --- | --- | --- |
| `~/.zshrc`, `~/.zprofile`, `~/.p10k.zsh` | Yes | [Zsh and prompt settings](../shell). User paths and Homebrew mirrors belong in the local overrides. |
| `~/.bashrc`, `~/.fzf.zsh`, `~/.fzf.bash`, `~/.oh-my-zsh/` | Recreate | The Bash file only sources fzf. Install Oh My Zsh, its custom plugins and fzf from their upstream sources. |
| `~/.nvm/alias/default` | Document | The Mac points to Node 24.22.3. Set the alias to an installed version on each machine. |
| `~/.gitconfig` | Template | [Git signing template](../git/gitconfig.example) keeps the live identity and signing key selection local. |
| VS Code user settings and extension registry | Yes | [Portable settings and inventories](../vscode). Preserve the Mac and supplied Windows extension lists. The Mac keybindings and React snippet contained no entries. |
| `~/.config/zed/settings.json` | Optional | [Zed settings](../zed/settings.json) include Vim mode, font and themes. Merge into the target machine's Zed settings. |
| `~/.config/karabiner/karabiner.json` | Keep local | The current profile contains device-specific entries and no complex modification rules. A reusable rule can be exported individually if added later. |
| Terminal preferences | Export a profile if needed | Use a selected terminal profile export for appearance. The full preferences file includes machine state. |
| `~/.config/mpv`, `~/.config/pip`, `~/.config/uv` | Skip | No reusable mpv config, the pip config is empty, and uv has an installation receipt. |
| `~/.local/bin` | Reinstall | Entries observed were installed tools and interpreter links. |
| `~/.config/nvim` | Add | The Mac has Neovim 0.12.2 and runtime state. No user config directory was present, so the repo includes a [new configuration](../nvim). |
| `~/.npmrc`, `~/.config/gh`, SSH and GPG directories, app and agent state | Keep local | These locations can hold account or registry details, credentials, private keys, endpoints, or histories. |
| Browser and editor GPU workaround | Optional | [macOS launchers](../shell/macos-opengl.zsh) preserve the workaround for the affected machine. |
