# Neovim config — C++ · JS/TS · Python · Go

A Neovim setup written entirely in Lua for web development and competitive programming, using the Catppuccin Mocha theme. It needs **Neovim ≥ 0.11** and uses the native `vim.lsp.config` / `vim.lsp.enable` API.

![Editing a React component](docs/screenshots/editor.png)

| | | |
|:-:|:-:|:-:|
| ![Dashboard](docs/screenshots/dashboard.png) **Dashboard** | ![Completion](docs/screenshots/completion.png) **Completion + docs** | ![Find files](docs/screenshots/find-files.png) **Fuzzy finder** |
| ![which-key](docs/screenshots/which-key.png) **Key hints** | ![Debugger](docs/screenshots/debugger.png) **Debugger** | ![competitest](docs/screenshots/competitest.png) **Test cases (CP)** |
| ![Lazygit](docs/screenshots/lazygit.png) **Lazygit** | ![Diffview](docs/screenshots/diffview.png) **Diffs** | ![Run](docs/screenshots/cp-run.png) **Compile & run** |

## Documentation

| | |
|---|---|
| **[Feature tour](docs/features.md)** | 26 screenshots, each with what you're looking at and how to use it. |
| **[Keymap reference](docs/keymaps.md)** | Every key: config keys, keys inside plugin windows (picker, explorer, oil, Trouble, diffview, debugger, competitest, LeetCode...), text objects, and which stock Vim keys changed. |
| **[Plugins](docs/plugins.md)** | All 44 plugins: what each does here, where it's configured, the settings that matter, and why it was chosen. |

## Features

- **Language support:** clangd, vtsls, eslint, tailwind, basedpyright + ruff, gopls, lua_ls and more, all installed automatically. Completion (blink.cmp), hover, code actions, rename, inlay hints and diagnostics.
- **Formatting on save:** prettierd, clang-format, ruff, goimports/gofumpt, stylua, shfmt.
- **Finding things:** fuzzy finder for files, grep, symbols, git and keymaps; a file tree; oil for editing folders like text; flash for jumping.
- **Git:** signs and hunk staging, inline blame, side-by-side diffs and file history, lazygit.
- **Debugging:** C/C++, Python, Go and Node, with a full UI and inline variable values.
- **Problem solving:** compile & run with `input.txt`, test-case judging, receiving problems from Competitive Companion, C++/Go templates, and **LeetCode** (browse, run and submit) via `nvim leetcode.nvim` or `<Space>Lo`.
- **Claude Code** in a split, with diffs to accept or reject.
- **Fast:** about 30 ms startup, with almost everything loaded lazily.

## Install (macOS)

```bash
brew install neovim git ripgrep fd lazygit node python go gcc tree-sitter-cli
```

```bash
brew install --cask font-jetbrains-mono-nerd-font ghostty
```

Set your terminal font to **JetBrainsMono Nerd Font**. Ghostty, WezTerm and Kitty all work well. For the `<A-…>` keys (move lines with Option+j/k), make Option act as Alt: in Ghostty add `macos-option-as-alt = true` to its config; in iTerm2 set Profiles → Keys → Left Option to `Esc+`.

If you used another Neovim config before, move its plugin data out of the way so it doesn't mix with this one:

```bash
mv ~/.local/share/nvim ~/.local/share/nvim.bak; mv ~/.local/state/nvim ~/.local/state/nvim.bak
```

Clone the repo and link this folder to `~/.config/nvim`. The installer backs up an existing `~/.config/nvim` for you.

```bash
git clone https://github.com/thdihan/dev-configs ~/dev-configs
```

```bash
~/dev-configs/install.sh nvim
```

Start `nvim`. On the first launch:
1. lazy.nvim installs the plugins.
2. Treesitter compiles its parsers, which needs `tree-sitter-cli`.
3. Mason installs language servers, formatters and debuggers in the background. Watch progress with `<Space>M`.

Run `:checkhealth` once everything finishes.

For the AI integration, install the [Claude Code CLI](https://docs.claude.com/en/docs/claude-code) so `claude` is on your `PATH`.
For competitive programming, install the **Competitive Companion** browser extension.
For LeetCode, run `nvim leetcode.nvim` (or `<Space>Lo` inside Neovim) and sign in with your browser cookie. The steps are in [keymaps.md](docs/keymaps.md#leetcode).

## Updating

Because `~/.config/nvim` is a symlink into the repo, updating is a `git pull`:

```bash
git -C ~/dev-configs pull
```

Then make your plugins match the pinned versions in `lazy-lock.json`, which also installs any newly added plugins:

```bash
nvim --headless "+Lazy! restore" +qa
```

Or open `nvim` and run `:Lazy restore`. If `git pull` complains that `nvim/lazy-lock.json` has local changes (`:Lazy update` writes to it), either commit them first or discard them with `git -C ~/dev-configs checkout -- nvim/lazy-lock.json`.

## Layout

```
init.lua                 leader key + loads lua/config/*
lua/config/              options, keymaps, autocmds, lazy bootstrap, LSP (diagnostics + on-attach keymaps)
lua/plugins/             one file per area (ui, snacks, editor, treesitter, completion, lsp, formatting, linting, git, dap, cp, leetcode, ai)
lua/util/                icons, run (compile & run helper)
after/lsp/<server>.lua   per-server settings, merged over nvim-lspconfig defaults
snippets/                personal VS Code-style snippets (loaded by blink.cmp)
templates/               competitive programming templates (competitest)
docs/                    feature tour, keymap reference, plugin guide, screenshots
```

**Adding a language:** add the LSP name to `servers` in `lua/plugins/lsp.lua`, add the formatter in `lua/plugins/formatting.lua`, and add the parser in `lua/plugins/treesitter.lua`. Put any server settings in `after/lsp/<name>.lua`.

## Language tooling (installed automatically by Mason)

| Lang | LSP | Format | Lint | Debug |
|---|---|---|---|---|
| C/C++ | clangd | clang-format | clang-tidy (clangd) | codelldb |
| JS/TS/React | vtsls, eslint, tailwindcss, emmet, html, cssls, jsonls | prettierd | eslint | js-debug-adapter |
| Python | basedpyright, ruff | ruff | ruff | debugpy |
| Go | gopls | goimports + gofumpt | golangci-lint, staticcheck | delve |
| Lua | lua_ls (+ lazydev) | stylua | n/a | n/a |

## Most-used keys

Leader is **`<Space>`**. Press it and wait: which-key shows every key that can follow. The **[full keymap reference](docs/keymaps.md)** documents all of them.

| Key | Action | Key | Action |
|---|---|---|---|
| `<Space><Space>` | Smart find files | `gd` / `gr` | Go to definition / references |
| `<Space>ff` / `fg` | Find files / live grep | `K` | Hover docs |
| `<Space>e` / `-` | File tree / oil | `<Space>ca` / `cr` | Code action / rename |
| `<S-h>` / `<S-l>` | Previous / next buffer | `]d` / `[d` | Next / previous diagnostic |
| `s` | Flash jump | `<Space>xx` | Diagnostics list |
| `gsa` / `gsd` / `gsr` | Add / delete / replace surrounding | `<Space>cf` | Format |
| `<Space>gg` | Lazygit | `<Space>rr` / `ri` | Run file / with `input.txt` |
| `<Space>gd` | Diff view | `<Space>rt` | Run test cases |
| `<Space>ghp` / `ghs` | Preview / stage hunk | `<Space>db` / `dc` | Breakpoint / start debugging |
| `<Space>sr` | Search & replace | `<Space>ac` | Toggle Claude |
| `<C-/>` | Terminal split | `<Space>fk` | Search all keymaps |
| `<Space>Lo` | LeetCode | `<Space>Lr` / `Ls` | LeetCode run / submit |

## Customizing
- **Theme:** change `flavour` in `lua/plugins/colorscheme.lua` (latte / frappe / macchiato / mocha). Set `transparent_background = true` if you use a translucent terminal.
- **Format on save:** on by default. Toggle with `<Space>uf`, or set `vim.b.autoformat = false` for a buffer.
- **Plugin versions:** they're pinned in `lazy-lock.json`. `~/.config/nvim` is a symlink into `~/dev-configs/nvim`, so `:Lazy update` writes the new lockfile straight into the repo. Commit it from `~/dev-configs`.
