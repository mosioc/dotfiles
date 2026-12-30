# Ubuntu setup

For a remote host, start with the [Linux first-login checklist](../linux/README.md).

Use this checklist on Ubuntu 24.04 LTS or 26.04 LTS. Run the package command from
the root of the dotfiles checkout. Review [the APT package list](packages.txt)
first. Packages such as fzf come from the standard Ubuntu Universe repository.
On a minimal image, enable Universe if it is missing from the configured sources.

```sh
sudo apt-get update
xargs -r -a ubuntu/packages.txt sudo apt-get install
```

Open Zsh with `zsh -l`. Merge the shared [Zsh files](../README.md#zsh-on-macos-and-linux)
into your account, then start a new shell. The Zsh config adds `~/.local/bin`
to `PATH` and loads the integration that matches the distro's fzf package.
Ubuntu calls the fd executable `fdfind`.

For Neovim, check `nvim --version`. If your distro's version is below 0.12,
install the upstream Linux build for your architecture and put `nvim` on
`PATH`. Then follow the [Neovim setup](../README.md#neovim). See
[upstream Linux installation instructions](https://github.com/neovim/neovim/blob/master/INSTALL.md#linux).
For standalone Neovim clipboard integration, install `wl-clipboard` on Wayland
or `xclip` on X11 as needed.

## JavaScript and TypeScript

Install [nvm](https://github.com/nvm-sh/nvm#installing-and-updating) for your
user, then start a new Zsh shell. For the [Node template](../templates/README.md#javascript-and-typescript),
use Node 24 and its pinned pnpm version.

```sh
nvm install 24
nvm alias default 24
npm install --global pnpm@11.10.0
node --version
pnpm --version
```

Run `nvm use` in an existing project that has an `.nvmrc` to select its Node
version. See the [pnpm installation guide](https://pnpm.io/installation).

## Python

Install [uv](https://docs.astral.sh/uv/getting-started/installation/) for your
user, then run `uv --version` in a new shell. The Ubuntu Python package provides
the system interpreter. Use `uv sync` or `python3 -m venv .venv` for project
dependencies. For tools and editor integration, follow the
[Python template instructions](../templates/README.md#python).
