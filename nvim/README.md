# Neovim config — C++ · JS/TS · Python · Go

A Neovim setup written entirely in Lua for web development and competitive programming, using the Catppuccin Mocha theme. It needs **Neovim ≥ 0.11** and uses the native `vim.lsp.config` / `vim.lsp.enable` API.

## Install (macOS)

```bash
brew install neovim git ripgrep fd lazygit node python go gcc tree-sitter-cli
```

```bash
brew install --cask font-jetbrains-mono-nerd-font ghostty
```

Set your terminal font to **JetBrainsMono Nerd Font**. Ghostty, WezTerm and Kitty all work well.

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

## Layout

```
init.lua                 leader key + loads lua/config/*
lua/config/              options, keymaps, autocmds, lazy bootstrap, LSP (diagnostics + on-attach keymaps)
lua/plugins/             one file per area (ui, snacks, editor, treesitter, completion, lsp, formatting, linting, git, dap, cp, ai)
lua/util/                icons, run (compile & run helper)
after/lsp/<server>.lua   per-server settings, merged over nvim-lspconfig defaults
snippets/                personal VS Code-style snippets (loaded by blink.cmp)
templates/               competitive programming templates (competitest)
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

## Keymaps

Leader is **`<Space>`**. Press it and wait to see every group in which-key. `<Space>?` shows the keymaps for the current buffer.

### Essentials
| Key | Action |
|---|---|
| `jk` | Exit insert mode |
| `<C-s>` / `<Space>w` | Save |
| `<Space>q` / `<Space>Q` | Quit window / quit all |
| `<C-h/j/k/l>` | Move between windows |
| `<C-arrows>` | Resize window |
| `<Space>-` / `<Space>\|` | Split below / right |
| `<S-h>` / `<S-l>` | Previous / next buffer |
| `J` / `K` (visual), `<A-j>` / `<A-k>` | Move lines |
| `<Space>p` (visual) | Paste without losing the register |
| `<C-/>` | Floating terminal |
| `<Esc><Esc>` (terminal) | Leave terminal mode |

### Find — `<Space>f`
| Key | Action |
|---|---|
| `<Space><Space>` | Smart find (frecency) |
| `ff` / `fg` / `fw` | Files / live grep / grep word |
| `fb` / `fr` / `fp` | Buffers / recent / projects |
| `fs` / `fd` / `fD` | Lines in buffer / buffer diagnostics / all diagnostics |
| `fh` / `fk` / `fc` | Help / keymaps / config files |
| `fu` / `ft` / `fR` | Undo tree / todos / resume last picker |

### Files
| Key | Action |
|---|---|
| `<Space>e` | Explorer sidebar |
| `-` | Oil: edit the parent directory as a buffer (rename = edit text, `:w` to apply) |
| `<Space>E` | Oil in a float |

### LSP and code — `g`, `<Space>c`
| Key | Action |
|---|---|
| `gd` / `gD` / `gr` / `gI` / `gy` | Definition / declaration / references / implementation / type definition |
| `K` | Hover docs |
| `<C-k>` (insert) | Signature help |
| `]]` / `[[` | Next / previous reference of the word under the cursor |
| `<Space>ca` | Code action |
| `<Space>cr` | Rename symbol |
| `<Space>cR` | Rename file (updates imports) |
| `<Space>cf` | Format |
| `<Space>co` | Organize imports |
| `<Space>cs` / `cS` | Document / workspace symbols |
| `<Space>cd` | Line diagnostics |
| `<Space>ch` | Switch source/header (C++) |

### Completion (blink.cmp)
`<CR>` accept · `<C-j>`/`<C-k>` or `<Tab>`/`<S-Tab>` select · `<C-Space>` open · `<C-e>` close · `<C-b>`/`<C-f>` scroll docs · `<Tab>` also jumps through snippet fields.

### Diagnostics — `<Space>x`, `]` / `[`
`]d [d` diagnostic · `]e [e` error · `]w [w` warning · `<Space>xx` workspace (Trouble) · `xb` buffer · `xt` todos · `xs` symbol outline · `xq` quickfix

### Motions and text objects
| Key | Action |
|---|---|
| `s` / `S` | Flash jump / flash treesitter select |
| `af` `if` · `ac` `ic` · `aa` `ia` · `ao` `io` · `at` `it` · `ag` | Function · class · argument · block · tag · whole buffer (e.g. `daf`, `vic`, `cia`) |
| `]f [f` · `]c [c` · `]a [a` | Next/prev function · class · argument |
| `gsa` / `gsd` / `gsr` | Add / delete / replace surrounding (e.g. `gsaiw"`, `gsd(`, `gsr"'`) |
| `]t [t` · `]h [h` · `]b [b` | Todo · git hunk · buffer |
| `[x` | Jump to the context (enclosing function) |

### Git — `<Space>g`
`gg` lazygit · `gs` status · `gb` blame line · `gd` diffview · `gH` file history · `gB` open in browser · `ghs`/`ghr` stage/reset hunk · `ghp` preview hunk · `ih` hunk text object

### Run and competitive programming — `<Space>r`
| Key | Action |
|---|---|
| `<Space>rr` / `<F9>` | Compile & run the current file (C, C++, Py, Go, JS, TS, Lua, sh) |
| `<Space>ri` | Run with `input.txt` from the file's folder as stdin |
| `<Space>rc` / `rC` | Receive a problem / contest from Competitive Companion (saved to `~/cp/<judge>/<contest>/`) |
| `<Space>rt` / `rT` | Run all test cases / show results UI |
| `<Space>ra` / `re` / `rx` | Add / edit / delete a test case |

C++ is compiled with `g++-N -std=c++20 -O2 -Wall -Wextra -Wshadow -DLOCAL`. Homebrew GCC is used so `<bits/stdc++.h>` works. Type `cp` + `<Tab>` in a `.cpp` file for the template snippet, or `cpgo` in Go.

### Debug — `<Space>d`
`db` breakpoint · `dB` conditional · `dc`/`<F5>` start/continue · `do`/`<F10>` over · `di`/`<F11>` into · `dO`/`<F12>` out · `dC` run to cursor · `du` UI · `de` eval · `dr` REPL · `dt` stop · `dg` debug Go test.
For C/C++, pick **"Debug current file (auto-build)"**. It compiles with `-g` and feeds `input.txt` if one exists.

### AI (Claude Code) — `<Space>a`
`ac` toggle · `af` focus · `ar` resume · `aC` continue · `ab` add buffer · `as` send selection (visual) / add file (explorer) · `aa`/`ad` accept/deny diff · `am` model

### Toggles — `<Space>u`
`uf` format on save · `uh` inlay hints · `uv` diagnostic virtual lines · `ud` diagnostics · `uw` wrap · `us` spell · `uB` inline git blame · `uz` zen · `uZ` zoom window · `ug` indent guides · `un` dismiss notifications

### Sessions, buffers and tools
`<Space>Ss` restore session · `Sl` last session · `SS` select session · `<Space>bd` delete buffer · `bo` close others · `bp` pin · `<Space>sr` project search & replace · `<Space>l` Lazy · `<Space>M` Mason

## Customizing
- **Theme:** change `flavour` in `lua/plugins/colorscheme.lua` (latte / frappe / macchiato / mocha). Set `transparent_background = true` if you use a translucent terminal.
- **Format on save:** on by default. Toggle with `<Space>uf`, or set `vim.b.autoformat = false` for a buffer.
- **Plugin versions:** they're pinned in `lazy-lock.json`. `~/.config/nvim` is a symlink into `~/dev-configs/nvim`, so `:Lazy update` writes the new lockfile straight into the repo. Commit it from `~/dev-configs`.
