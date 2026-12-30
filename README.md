# Dotfiles

Personal developer settings for macOS and Linux (Zsh), Windows (PowerShell),
and all three platforms (Git, VS Code, and Neovim). See the
[Mac inventory](docs/mac-inventory.md) for what came from this Mac and which
settings belong with each machine.

- [Ubuntu server configuration](linux/server/README.md) includes Fail2ban,
  journald, OpenSSH, UFW defaults and an optional manual update policy.
- [Linux server first login](linux/README.md) covers SSH client settings,
  access checks and a lightweight Bash and Zsh profile.
- [Agent instructions](AGENTS.md) cover engineering decisions and verification.
  See [worked design examples](docs/design-patterns.md) for concrete cases.
  See [Codex preferences](#codex-preferences) for personal setup.
- [Ubuntu setup](ubuntu/README.md) includes the APT package list and language
  tooling.
- [Project templates](templates/README.md) cover JavaScript, TypeScript, and Python.

Use a current Git when cloning this repository. On this Mac, Apple Git at
`/usr/bin/git` can open its SHA-256 object format.

## Codex preferences

Review [AGENTS.md](AGENTS.md) and merge the rules you want across projects into
`~/.codex/AGENTS.md` or the equivalent under `CODEX_HOME`. Keep repository
decisions in the relevant checkout. See [instruction discovery](https://developers.openai.com/codex/guides/agents-md/).

Merge selected keys from [the settings example](codex/config.example.toml) into
your user `config.toml`. Place top-level keys before the first table and edit
existing tables in place. The example enables memory generation and use for
future sessions. Keep machine trust, account connections and credentials local.
See the [configuration reference](https://developers.openai.com/codex/config-reference/).

## Zsh on macOS and Linux

Compare any existing destination files before copying. The `-i` flag asks
before replacing a file.

| Repository file | Destination |
| --- | --- |
| [shell/zshrc](shell/zshrc) | `~/.zshrc` |
| [shell/zprofile](shell/zprofile) | `~/.zprofile` |
| [shell/p10k.zsh](shell/p10k.zsh) | `~/.p10k.zsh` |

```sh
cp -i shell/zshrc ~/.zshrc
cp -i shell/zprofile ~/.zprofile
cp -i shell/p10k.zsh ~/.p10k.zsh
```

[Oh My Zsh](https://ohmyz.sh/) and [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
reproduce the prompt with MesloLGS NF. The generated prompt configuration
includes the [Powerlevel10k license notice](shell/LICENSE-powerlevel10k).
The Zsh config also works with a plain
prompt. Install any desired custom plugins in the Oh My Zsh custom plugins
directory. The config detects
[zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions),
[zsh-history-substring-search](https://github.com/zsh-users/zsh-history-substring-search)
and [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting).

The login file finds Homebrew on Intel and Apple Silicon. Keep mirrors in
`~/.zprofile.local` and extra paths or tool completions in `~/.zshrc.local`.
The interactive shell uses nvm when installed. Set the default with
`nvm alias default <installed-version>` and verify `node -v` in a new terminal.
For fzf, the shell prefers `fzf --zsh` and falls back to `~/.fzf.zsh` with older
releases, then checks the packaged Ubuntu integration. The Git, `z`, sudo,
extract and colored-man-pages plugins come from Oh My Zsh.

### OpenGL launchers on macOS

This is an opt-in workaround for the affected Mac. Source
[shell/macos-opengl.zsh](shell/macos-opengl.zsh) from `~/.zshrc.local` using
its absolute path, quit the affected app normally, then run `chrome-gl` or
`vscode-gl`. The app and its command-line tools retain their normal launch paths.

For Finder or Dock launchers, create two Automator applications with **Run Shell
Script**. Use one command in each application.

```sh
open -a "Google Chrome" --args --use-angle=gl
open -a "Visual Studio Code" --args --use-angle=gl
```

Save them as **Chrome OpenGL** and **VSCode OpenGL**. To reuse an app icon,
copy the original bundle's icon from Finder's **Get Info** window and paste it
onto the corresponding launcher icon. App behavior depends on the macOS and
Electron or Chromium versions.

## Windows PowerShell

Use [the shared profile](powershell/Microsoft.PowerShell_profile.ps1) in
PowerShell 7 or Windows PowerShell 5.1. Print `$PROFILE.CurrentUserCurrentHost`
in each shell to find its exact location, then merge the profile or copy it to
that path. On a standard Windows installation the PowerShell 7 directory is
`Documents\PowerShell` and the Windows PowerShell 5.1 directory is
`Documents\WindowsPowerShell`.

The profile initializes once when the shell starts. It enables history with
PSReadLine, adds PSFzf's `Ctrl+R` when both
PSFzf and fzf are installed, loads posh-git and zoxide when present, and uses
Oh My Posh's `powerlevel10k_lean` theme when it is available under
`POSH_THEMES_PATH`. Each shell needs compatible modules in its own module path.

## Git

Merge [git/gitconfig.example](git/gitconfig.example) into your Git config
after filling in your own identity and GPG signing key. The example uses
signed commits and tags. If your key is on another machine, restore it using
your usual secure process before enabling signing here.

Merge [git/ignore-global](git/ignore-global) into
`${XDG_CONFIG_HOME:-$HOME/.config}/git/ignore` or the file configured by
`core.excludesFile`. Use [git/ignore-project](git/ignore-project) as a starting
point for a project's `.gitignore`. It allows package lockfiles, example
environment files and shared VS Code settings and recommendations.

## VS Code

Merge [vscode/settings.json](vscode/settings.json) into your user settings.
It carries over relative line numbers, the editor and terminal fonts,
formatters and the Darker Solarized theme. Install JetBrains Mono and MesloLGS
NF for the same typography. On Windows,
[settings.windows.json](vscode/settings.windows.json) adds the optional C/C++
and LaTeX overrides. The C++ override uses the Microsoft C/C++ extension
(`ms-vscode.cpptools`), and the LaTeX formatter needs `latexindent`.

| Platform | VS Code user settings |
| --- | --- |
| macOS | `~/Library/Application Support/Code/User/settings.json` |
| Windows | `%APPDATA%\Code\User\settings.json` |
| Linux | `$XDG_CONFIG_HOME/Code/User/settings.json` (defaults to `~/.config`) |

| Extension list | Purpose |
| --- | --- |
| [Core](vscode/extensions-core.txt) | 25 hand-picked extensions from the two inventories |
| [macOS](vscode/extensions-macos.txt) | All 87 IDs reported by the Mac's VS Code CLI |
| [Windows](vscode/extensions-windows.txt) | All 82 IDs from the supplied Windows list |

The inventories share 64 IDs and contain 105 unique IDs in total. The full
lists preserve platform-specific, overlapping and older extensions for
reference. If using Neovim inside VS Code, install
`asvetliakov.vscode-neovim`, disable VSCodeVim for that profile, and keep
`vscode-neovim.neovimClean` off to use the VS Code mode in this config.

From the repo root, install the core list with the VS Code CLI.

```sh
while IFS= read -r extension; do
  code --install-extension "$extension" || break
done < vscode/extensions-core.txt
```

```powershell
foreach ($extension in Get-Content .\vscode\extensions-core.txt) {
    code --install-extension $extension
    if ($LASTEXITCODE -ne 0) { break }
}
```

## Neovim

This Lua configuration requires Neovim 0.12+ and a current Git. It uses
Telescope for search, Oil for directory editing, Gitsigns for changes,
Solarized Dark, native LSP completion, and manual formatting through Conform.
The first launch fetches the plugins tracked in [lazy-lock.json](nvim/lazy-lock.json).
Later, use `:Lazy restore` to return to the recorded revisions or `:Lazy update`
when you intend to change them.

On macOS or Linux, install `ripgrep` for text search and optionally `fd` for file
search. To try the configuration alongside an existing Neovim setup:

```sh
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$config_dir"
test ! -e "$config_dir/mosioc-nvim" && test ! -L "$config_dir/mosioc-nvim" &&
  cp -R nvim "$config_dir/mosioc-nvim"
NVIM_APPNAME=mosioc-nvim nvim
```

For normal terminal use, place the contents of [nvim/](nvim/) in
`$XDG_CONFIG_HOME/nvim` (defaults to `~/.config/nvim`) or
`%LOCALAPPDATA%\nvim` on Windows. Neovim's `:echo stdpath('config')` reports
the active path. Run `:checkhealth` after setup.

| Keys | Action |
| --- | --- |
| Space f f / Space f g | Find files / search text |
| Space f b / Space f d | Find buffers / diagnostics |
| Space f h / Space f r | Search help / resume the last picker |
| `-` | Open the directory in Oil |
| Space g p | Preview a Git hunk |
| `gd` / `grr` / `K` | LSP definition / references / hover |
| Ctrl+X Ctrl+O | Request LSP completion manually in insert mode |
| Space c f | Format the current buffer |
| Space y | Yank to the system clipboard |

Install external language tools as needed. The config enables servers found
on `PATH`. For JavaScript and TypeScript, install `@vtsls/language-server` and
`typescript`. For HTML, CSS, JSON and ESLint use `vscode-langservers-extracted`.
For Tailwind, YAML and Astro use `@tailwindcss/language-server`,
`yaml-language-server` and `@astrojs/language-server` respectively. Python,
Lua, C/C++ and Rust support uses `basedpyright`, `lua-language-server`,
`clangd` and `rust-analyzer`. Install project-local Prettier when the project
uses it. The other formatters are `stylua`, `black`, `rustfmt` and
`clang-format`. Use `:checkhealth vim.lsp` and `:ConformInfo` to check availability.

For Tree-sitter highlighting, install a C compiler and Tree-sitter CLI 0.26.1+
and run `:TSInstall javascript typescript tsx html css json yaml`. Add parsers
for other languages as needed.

## References

The directory layout draws on
[ArmanJR/dotfiles](https://github.com/ArmanJR/dotfiles).
The Lua layout and editor workflow draw on
[folke/dot](https://github.com/folke/dot/tree/master/nvim),
[asyncedd/dots.nvim](https://github.com/asyncedd/dots.nvim), and
[Takuya Matsuyama's Neovim web development guide](https://www.devas.life/effective-neovim-setup-for-web-development-towards-2024/).
