# Project templates

Copy the relevant template into a new project's root, including its dotfiles,
and change the placeholder project name. For an existing project, merge the
settings you need into its existing configuration.

## JavaScript and TypeScript

The [Node template](node) uses Node 24, pnpm 11.10.0, ESLint flat config,
Prettier, and strict TypeScript checking. Put source files under `src/`. JS
files participate in type checking, so the template also works for JS-only
projects and gradual JS-to-TS migration. For browser apps and frameworks,
use the project's own TypeScript module and JSX settings and extend its lint
configuration as needed. See [typescript-eslint's flat config guide](https://typescript-eslint.com/getting-started/).

From the new project root, after adding at least one source file, run the
following on macOS or Linux. On Windows, install Node 24 and pnpm 11.10.0
first, then start with `pnpm install`.

```sh
nvm install
nvm use
pnpm install
pnpm lint
pnpm typecheck
pnpm format:check
```

Run `pnpm format` to apply Prettier. Commit `pnpm-lock.yaml` for the project.
The [Ubuntu guide](../ubuntu/README.md#javascript-and-typescript) shows how
to install the pinned pnpm version with npm. VS Code uses the configured
Prettier extension. For Neovim's TypeScript language server, follow the
[editor setup](../README.md#neovim).

## Python

The [Python template](python/pyproject.toml) uses Python 3.12 or newer,
uv for the environment and lockfile, Ruff for linting and import sorting,
Black for formatting, basedpyright for type checking, and pytest for tests.

From the new project root, after adding source files:

```sh
uv sync
uv run ruff check .
uv run black --check .
uv run basedpyright
```

Use `uv run pytest` once the project has tests and `uv run black .` to
apply formatting. Commit `uv.lock` for the project.

In VS Code, select the project's `.venv` with **Python: Select Interpreter**.
The shared settings use Black from that environment when available. Start
Neovim with `uv run nvim .` so Black and basedpyright are available in the
project environment.
