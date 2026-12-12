# Plugins

There are 44 plugins in total, all managed by lazy.nvim. Most of them **load lazily**: only when you press their key, run their command, open a matching file type or reach a certain event. That keeps startup around 30 ms. Exact versions are pinned in [`lazy-lock.json`](../lazy-lock.json).

Each plugin below links to its repository and lists what it does here, where it's configured, and the settings that matter. Keys are in [keymaps.md](keymaps.md), screenshots in [features.md](features.md).

**Contents**

- [At a glance](#at-a-glance)
- [Core](#core)
- [UI](#ui)
- [Pickers, files and navigation](#pickers-files-and-navigation)
- [Editing](#editing)
- [Syntax: treesitter](#syntax-treesitter)
- [Completion and snippets](#completion-and-snippets)
- [Language servers](#language-servers)
- [Formatting and linting](#formatting-and-linting)
- [Git](#git)
- [Debugging](#debugging)
- [Running code and competitive programming](#running-code-and-competitive-programming)
- [AI](#ai)
- [Native Neovim features used instead of plugins](#native-neovim-features-used-instead-of-plugins)
- [Why these choices](#why-these-choices)

---

## At a glance

| Plugin | Purpose | Config file | Loads on |
|---|---|---|---|
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager | `lua/config/lazy.lua` | startup |
| [catppuccin/nvim](https://github.com/catppuccin/nvim) | Colorscheme (Mocha) | `lua/plugins/colorscheme.lua` | startup |
| [snacks.nvim](https://github.com/folke/snacks.nvim) | Picker, explorer, dashboard, notifications, terminal, lazygit, indent guides, zen, toggles... | `lua/plugins/snacks.lua` | startup |
| [mini.icons](https://github.com/echasnovski/mini.icons) | File-type icons | `lua/plugins/ui.lua` | on demand |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline | `lua/plugins/ui.lua` | after startup |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Buffer tabs | `lua/plugins/ui.lua` | after startup |
| [noice.nvim](https://github.com/folke/noice.nvim) | Command-line popup, messages, LSP doc borders | `lua/plugins/ui.lua` | after startup |
| [nui.nvim](https://github.com/MunifTanjim/nui.nvim) | UI library (used by noice, competitest and leetcode.nvim) | — | dependency |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Key hint popup | `lua/plugins/ui.lua` | after startup |
| [nvim-treesitter-context](https://github.com/nvim-treesitter/nvim-treesitter-context) | Sticky function/class header | `lua/plugins/ui.lua` | opening a file |
| [flash.nvim](https://github.com/folke/flash.nvim) | Jump anywhere with labels | `lua/plugins/editor.lua` | after startup |
| [oil.nvim](https://github.com/stevearc/oil.nvim) | Edit directories as buffers | `lua/plugins/editor.lua` | startup |
| [mini.ai](https://github.com/echasnovski/mini.ai) | Extra text objects | `lua/plugins/editor.lua` | after startup |
| [mini.surround](https://github.com/echasnovski/mini.surround) | Add/delete/replace surroundings | `lua/plugins/editor.lua` | its keys |
| [mini.pairs](https://github.com/echasnovski/mini.pairs) | Auto-close brackets and quotes | `lua/plugins/editor.lua` | insert mode |
| [todo-comments.nvim](https://github.com/folke/todo-comments.nvim) | Highlight and search TODO/FIXME | `lua/plugins/editor.lua` | opening a file |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | Diagnostics/references/symbols panel | `lua/plugins/editor.lua` | its keys |
| [persistence.nvim](https://github.com/folke/persistence.nvim) | Sessions per folder | `lua/plugins/editor.lua` | reading a file |
| [grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim) | Project search and replace | `lua/plugins/editor.lua` | its keys |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Parsers for highlighting, indent, folds | `lua/plugins/treesitter.lua` | startup |
| [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects) | Function/class/argument queries and motions | `lua/plugins/treesitter.lua` | after startup |
| [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag) | Auto close/rename HTML & JSX tags | `lua/plugins/treesitter.lua` | opening a file |
| [blink.cmp](https://github.com/saghen/blink.cmp) | Completion engine | `lua/plugins/completion.lua` | insert / `:` mode |
| [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) | Snippet collection | — | with blink.cmp |
| [mason.nvim](https://github.com/mason-org/mason.nvim) | Installs LSPs, formatters, linters, debuggers | `lua/plugins/lsp.lua` | `:Mason` / LSP |
| [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) | Installs and enables language servers | `lua/plugins/lsp.lua` | opening a file |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | Default configs for each language server | `after/lsp/*.lua` | opening a file |
| [mason-tool-installer.nvim](https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim) | Auto-installs formatters/linters/debuggers | `lua/plugins/lsp.lua` | after startup |
| [lazydev.nvim](https://github.com/folke/lazydev.nvim) | Neovim API completion when editing Lua config | `lua/plugins/lsp.lua` | Lua files |
| [SchemaStore.nvim](https://github.com/b0o/SchemaStore.nvim) | JSON/YAML schemas | `after/lsp/jsonls.lua`, `yamlls.lua` | with jsonls/yamlls |
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Formatting | `lua/plugins/formatting.lua` | saving |
| [nvim-lint](https://github.com/mfussenegger/nvim-lint) | Linters without a language server | `lua/plugins/linting.lua` | opening a file |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git signs, hunks, blame | `lua/plugins/git.lua` | opening a file |
| [diffview.nvim](https://github.com/sindrets/diffview.nvim) | Side-by-side diffs and file history | `lua/plugins/git.lua` | its keys |
| [nvim-dap](https://github.com/mfussenegger/nvim-dap) | Debugger client | `lua/plugins/dap.lua` | its keys |
| [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui) | Debugger UI | `lua/plugins/dap.lua` | with nvim-dap |
| [nvim-nio](https://github.com/nvim-neotest/nvim-nio) | Async library (for dap-ui) | — | dependency |
| [nvim-dap-virtual-text](https://github.com/theHamsta/nvim-dap-virtual-text) | Variable values inline while debugging | `lua/plugins/dap.lua` | with nvim-dap |
| [mason-nvim-dap.nvim](https://github.com/jay-babu/mason-nvim-dap.nvim) | Configures codelldb and debugpy | `lua/plugins/dap.lua` | with nvim-dap |
| [nvim-dap-go](https://github.com/leoluz/nvim-dap-go) | Go debugging (delve), debug single tests | `lua/plugins/dap.lua` | with nvim-dap |
| [competitest.nvim](https://github.com/xeluxee/competitest.nvim) | Test cases and judging for CP | `lua/plugins/cp.lua` | its keys |
| [leetcode.nvim](https://github.com/kawre/leetcode.nvim) | Solve, run and submit LeetCode problems | `lua/plugins/leetcode.lua` | `:Leet`, `<Space>Lo`, or `nvim leetcode.nvim` |
| [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Lua utility library (for leetcode.nvim) | — | dependency |
| [claudecode.nvim](https://github.com/coder/claudecode.nvim) | Claude Code integration | `lua/plugins/ai.lua` | its keys |

---

## Core

### lazy.nvim
The plugin manager. It bootstraps itself on first launch (`lua/config/lazy.lua`) and then imports every file in `lua/plugins/`.

- `defaults.lazy = true`: plugins don't load until something needs them, so each spec says when (keys, commands, events, file types).
- `checker` checks for updates in the background **silently**. An update count appears in the statusline when there are some.
- Several built-in Vim plugins are disabled because nothing uses them: gzip, tar, zip, tohtml, tutor, and netrw (oil replaces it).
- `rocks.enabled = false`: no plugin here needs luarocks.

### catppuccin/nvim
The colorscheme, using the **Mocha** flavour. Integrations are turned on for every plugin here, so they all share one palette instead of each picking its own colours. Comments, keywords and conditionals are italic, and diagnostics use undercurls.

To change flavour, set `flavour` to `latte`, `frappe`, `macchiato` or `mocha`. If your terminal is translucent, set `transparent_background = true`.

### snacks.nvim
One plugin from folke that provides many small, consistent tools. It replaces about seven separate plugins. Modules enabled:

| Module | What it does | Replaces |
|---|---|---|
| `picker` | Fuzzy finder for files, grep, buffers, LSP results, git, help, keymaps... (telescope layout, frecency ranking) | telescope.nvim |
| `explorer` | File tree sidebar (it's a picker, so typing filters) | nvim-tree / neo-tree |
| `dashboard` | Start screen | alpha-nvim |
| `notifier` | Notification popups + history | nvim-notify |
| `input` | Nicer `vim.ui.input` boxes (e.g. rename) | dressing.nvim |
| `indent` + `scope` | Indent guides, current-scope highlight, scope text objects | indent-blankline |
| `words` | Highlight references of the word under the cursor, `]]`/`[[` | vim-illuminate |
| `lazygit` | Lazygit in a float, themed to match | lazygit.nvim |
| `terminal` | Toggleable terminal | toggleterm.nvim |
| `zen` | Zen mode and window zoom | zen-mode.nvim, vim-maximizer |
| `toggle` | `<Space>u…` toggles that show on/off state in which-key | — |
| `statuscolumn` | Sign / number / fold column layout | statuscol.nvim |
| `bigfile` / `quickfile` | Disable heavy features on huge files; render files instantly when opened from the shell | — |
| `bufdelete`, `rename`, `gitbrowse` | Close a buffer without breaking the layout; LSP-aware file rename; open in GitHub | — |

## UI

### mini.icons
File-type icons, used by the picker, explorer, bufferline, lualine and others. It also pretends to be `nvim-web-devicons`, so plugins that expect that one work without installing it.

### lualine.nvim
The statusline, one global line across the bottom (`laststatus=3`). It's styled with rounded separators. From left to right it shows:
- mode
- git branch, then added / changed / removed counts
- diagnostics count
- file icon and path relative to the project
- the macro-recording indicator (from noice)
- active language servers
- pending plugin updates
- progress and position

It uses lualine extensions for lazy, mason, trouble, oil, quickfix and dap-ui.

### bufferline.nvim
Open buffers as tabs, with the **slant** style. Each tab shows its diagnostic count, and the bar leaves space for the explorer sidebar. It's hidden when only one buffer is open. Closing uses `Snacks.bufdelete`, so your window layout stays put. It uses catppuccin's bufferline theme.

### noice.nvim (+ nui.nvim)
- Replaces the command line with a centred popup (`command_palette` preset). Search (`/`) stays at the bottom.
- Long messages open in a split, and LSP hover docs get a border.
- Noise like "written 3L, 50B" is routed to a small corner view.
- Signature help is left to blink.cmp, so the two don't fight.

### which-key.nvim
Shows available keys after a short pause (300 ms), using the `helix` preset layout. Group names and icons for every `<Space>` prefix are defined in `lua/plugins/ui.lua`.

### nvim-treesitter-context
Pins the header of the function, class or block you're in to the top of the window, at most 3 lines. `[x` jumps to it.

## Pickers, files and navigation

### flash.nvim
Label-based jumping: `s` jumps, `S` selects a treesitter node, `r`/`R` are remote and treesitter-search operators, and `f`/`t` are enhanced. Flash's labels on normal `/` search are off by default; `<C-s>` while searching turns them on.

### oil.nvim
Directories as editable buffers. Settings:
- It's the default file explorer (`nvim .` opens it).
- Deleted files go to the trash.
- Simple edits don't ask for confirmation.
- Hidden files are shown.
- `q` closes it.
- `<C-h>`/`<C-l>` are unmapped so window navigation works.

### trouble.nvim
A list panel for diagnostics, TODOs, symbols, LSP references and quickfix. `focus = true` puts the cursor in it when it opens.

### persistence.nvim
Saves a session per working directory when you quit, and restores it on request (`<Space>Ss`, or `s` on the dashboard). It does nothing until you ask, so opening a single file never pulls in an old layout.

### grug-far.nvim
Find and replace across the project, powered by ripgrep (ast-grep optional), with a live, editable results buffer.

## Editing

### mini.ai
Better `a`/`i` text objects that work forward on the line. Treesitter-powered ones: `f` function, `c` class, `o` block/conditional/loop. Pattern-based ones: `t` tag, `d` digits, `g` whole buffer. Plus mini.ai's built-ins: arguments, brackets, quotes, next/last variants.

### mini.surround
Surround editing. The mappings are moved to a `gs` prefix (`gsa`, `gsd`, `gsr`, `gsf`, `gsF`, `gsh`, `gsn`) so `s` stays free for flash.

### mini.pairs
Auto-closes brackets and quotes in insert and command-line mode. It's smart about when **not** to pair:
- before letters and digits (`skip_next`);
- inside strings (`skip_ts`);
- when it would leave brackets unbalanced;
- in Markdown, typing ` ``` ` to open a code block adds the closing fence below instead of a fourth backtick, and typing a closing fence adds nothing.

Plain mini.pairs doesn't have these options; a small wrapper in `config` implements them (the same approach LazyVim uses).

### todo-comments.nvim
Highlights `TODO`, `FIXME`, `HACK`, `NOTE`, `WARN` and `PERF` in comments. `]t`/`[t` jump between them, `<Space>ft` searches them and `<Space>xt` lists them.

## Syntax: treesitter

### nvim-treesitter (`main` branch)
This is the maintained rewrite of nvim-treesitter. It installs parsers and their queries; Neovim's own treesitter engine does the highlighting.
- **Parsers installed:** bash, c, cpp, css, diff, dockerfile, go (+ gomod/gosum/gowork), graphql, html, javascript, jsdoc, json, lua, luadoc, make, markdown, prisma, python, query, regex, scss, sql, toml, tsx, typescript, vim, vimdoc, yaml.
- **When it starts:** a `FileType` autocommand starts highlighting for any file type that has a parser, and turns on treesitter indentation where the language supports it.
- **Folding:** folds use `vim.treesitter.foldexpr()`, with everything open by default.
- **Requirement:** it needs the `tree-sitter` CLI to compile parsers (`brew install tree-sitter-cli`).

### nvim-treesitter-textobjects (`main` branch)
Provides the `@function`, `@class` and `@parameter` queries that mini.ai uses. It also adds the `]f [f ]F [F ]c [c ]a [a` motions. In diff mode, `]c`/`[c` fall back to Vim's next/previous change.

### nvim-ts-autotag
Auto-closes and auto-renames HTML/JSX/TSX tags.

## Completion and snippets

### blink.cmp
The completion engine. Its fuzzy matcher is written in Rust and downloaded prebuilt (`version = "1.*"`).
- **Keymap:** the `enter` preset (`<CR>` accepts) plus `<C-j>`/`<C-k>` and `<Tab>`/`<S-Tab>` for moving.
- **Sources:** lazydev (Neovim API in Lua files, highest priority), LSP, path, snippets, buffer.
- **UI:**
  - bordered menu with treesitter-highlighted labels and the source name shown;
  - docs pop up automatically after 200 ms;
  - ghost text;
  - automatic brackets for functions;
  - its own signature help window.
- **Command line:** completion for `:` commands, with the menu shown automatically.
- **Where it's off:** in grug-far and oil buffers, and in prompts.
- It gives its capabilities to every language server via `vim.lsp.config("*", ...)`.

### friendly-snippets
VS Code-style snippets for many languages. blink.cmp also loads the personal snippets in `snippets/`: the C++ CP template (`cp`), `fori`, `readv`, and the Go CP template (`cpgo`).

## Language servers

### mason.nvim
Installs external tools (language servers, formatters, linters, debug adapters) into Neovim's data folder. No system package manager is needed.

### mason-lspconfig.nvim
`ensure_installed` installs these servers on first start, and `automatic_enable` calls `vim.lsp.enable()` for each installed one:

| Language | Servers |
|---|---|
| C/C++ | `clangd` |
| JS/TS/React | `vtsls` (TypeScript), `eslint`, `tailwindcss`, `emmet_language_server`, `html`, `cssls`, `jsonls` |
| Python | `basedpyright` (types), `ruff` (lint + format) |
| Go | `gopls` |
| Other | `lua_ls`, `yamlls`, `marksman` (Markdown), `dockerls`, `bashls` |

### nvim-lspconfig
Provides the default configuration for each server: command, file types, root detection. This config uses Neovim 0.11's native `vim.lsp.config`, not the old `require('lspconfig').x.setup()`. Per-server settings live in `after/lsp/<server>.lua` and are merged over lspconfig's defaults:

| File | Settings |
|---|---|
| `clangd.lua` | Background indexing, clang-tidy, include-what-you-use header insertion, detailed completion, argument placeholders. |
| `vtsls.lua` | Uses the project's TypeScript, server-side fuzzy matching, "move to file" refactor, updates imports on file move, inlay hints for parameters/return types/properties. |
| `eslint.lua` | Linting only (formatting is left to prettier), auto-detects working directories in monorepos. |
| `basedpyright.lua` | `standard` type checking on open files, auto-import completions, argument-name inlay hints. Organize-imports is left to ruff. |
| `gopls.lua` | gofumpt formatting, staticcheck, extra analyses (nilness, unused params/writes), code lenses, all inlay hints. |
| `lua_ls.lua` | Call snippets, inlay hints, `vim` and `Snacks` known as globals, no telemetry. |
| `jsonls.lua` / `yamlls.lua` | Schemas from SchemaStore, so `package.json`, `tsconfig.json`, GitHub Actions and docker-compose files get validation and completion. |
| `tailwindcss.lua` | Class completion also inside `cn(...)`, `cva(...)`, `classList` and `ngClass`. |

`lua/config/lsp.lua` sets up the diagnostics look and the keymaps added when a server attaches. It also hides ruff's hover so basedpyright's richer one shows, and adds the clangd source/header switch.

### mason-tool-installer.nvim
Installs the non-LSP tools on startup, after a 3-second delay so startup isn't slowed: prettierd, stylua, clang-format, goimports, gofumpt, golangci-lint, shfmt, codelldb, debugpy, delve, js-debug-adapter.

### lazydev.nvim
When editing this config, the Lua language server and completion know the Neovim API, `vim.uv`, and the snacks and lazy APIs.

### SchemaStore.nvim
A catalogue of JSON and YAML schemas, used by jsonls and yamlls.

## Formatting and linting

### conform.nvim
Runs formatters on save, with a 1-second timeout. If a file type has no formatter, it falls back to the language server's formatter.

| File types | Formatter |
|---|---|
| JS, TS, JSX, TSX, Vue, Svelte, CSS, SCSS, HTML, JSON, YAML, Markdown, GraphQL | prettierd (a fast prettier daemon) |
| C, C++ | clang-format. Without a `.clang-format` file it uses LLVM style with 4-space indent and 100 columns. |
| Python | ruff (organize imports, then format) |
| Go | goimports, then gofumpt |
| Lua | stylua (settings in `.stylua.toml`) |
| Shell | shfmt |
| everything else | trim trailing whitespace |

It's also set as `formatexpr`, so `gq` uses the same formatters. Format-on-save follows `vim.g.autoformat` (toggle with `<Space>uf`) and the per-buffer `b:autoformat`.

### nvim-lint
For linters that don't have a language server. Configured: **golangci-lint** for Go. It runs on open, save and leaving insert mode, and only if the linter is installed. JS/TS linting comes from the eslint server, Python from ruff, and C++ from clang-tidy via clangd.

## Git

### gitsigns.nvim
- **Signs:** git change signs in the sign column, in a thin `▎` style.
- **Keys:** hunk navigation, stage and reset (also for a selection of lines), inline preview, blame, and the `ih` text object.
- **Inline blame:** available with a 300 ms delay, toggled by `<Space>uB`.

### diffview.nvim
A tab with side-by-side diffs of the working tree, a staging file panel, file history and a merge conflict tool.

Lazygit itself is an external program, run by snacks.nvim; install it with `brew install lazygit`.

## Debugging

### nvim-dap
The Debug Adapter Protocol client. Breakpoint signs are themed: a red dot, a yellow one for conditional breakpoints, and an arrow plus highlighted line for the stopped position.
- **C/C++:** an extra configuration, *"Debug current file (auto-build)"*, compiles the current file with `-g -O0` before launching and uses `input.txt` as stdin when it exists.
- **JavaScript/TypeScript:** set up by hand with `pwa-node`, offering *launch current file* and *attach to process*.

### nvim-dap-ui (+ nvim-nio)
Panels for scopes, watches, stack, breakpoints, REPL and console. They open when a debug session starts and close when it ends.

### nvim-dap-virtual-text
Shows variable values at the end of lines while paused.

### mason-nvim-dap.nvim
Sets up the adapters Mason installs, using their defaults: codelldb for C/C++/Rust and debugpy for Python. Delve and js-debug are skipped here because they're configured elsewhere.

### nvim-dap-go
Delve integration for Go, including "debug the test under the cursor" (`<Space>dg`).

## Running code and competitive programming

### competitest.nvim (+ nui.nvim)
- Receives problems from the Competitive Companion browser extension into `~/cp/<judge>/<contest>/<problem>.cpp`, created from `templates/cp.cpp`. For Python, the template is `templates/cp.py`.
- Stores test cases next to the file and runs them in a popup with CORRECT/WRONG/TLE/RE status and timing.
- Compares output ignoring trailing whitespace (`squish`), with a 2-second limit.
- Compiles with the same flags as `<Space>rr`.

### leetcode.nvim (+ plenary.nvim, nui.nvim)
Browse, solve, run and submit LeetCode problems with the description next to your code.
- **Two ways in:** `nvim leetcode.nvim` (loads at startup only for that argument) or `:Leet` / `<Space>Lo` from any session. The `non_standalone` plugin option is on, so `:Leet` works with files open: it uses its own tab and `:Leet exit` restores your working directory.
- **Picker:** snacks.nvim, the same picker as everywhere else.
- **Language:** C++ by default, with `bits/stdc++.h` injected and folded. Change it per problem with `<Space>Lg`.
- **Keys:** the `<Space>L…` session keys are added by the plugin's `enter` hook and removed by its `leave` hook, so they only exist while it's open.
- **Formatting:** the description uses the `html` treesitter parser, which is already installed.

### `lua/util/run.lua` (not a plugin)
The compile-and-run helper behind `<Space>rr`, `<Space>ri` and `:Run`.
- **Compilers:** it picks Homebrew `g++-N`/`gcc-N` on macOS, because the system `g++` is Apple clang and has no `<bits/stdc++.h>`.
- **How it runs:** it uses short relative paths and runs in a snacks terminal split.
- **Debug builds:** it also provides the debug build used by the C++ debugger configuration.

## AI

### claudecode.nvim
Connects the Claude Code CLI to Neovim through the same protocol the official IDE extensions use.
- **Where it runs:** Claude opens in a snacks terminal split on the right (38% width).
- **What it sees:** it receives your current file and selection.
- **Edits:** its proposed changes open as native diffs to accept or deny.
- **Requirement:** it needs the `claude` CLI on your `PATH`.

---

## Native Neovim features used instead of plugins

Neovim 0.11+ does a lot on its own now, so these need no plugin:

| Feature | Previously needed |
|---|---|
| LSP setup with `vim.lsp.config()` / `vim.lsp.enable()` and `after/lsp/*.lua` files | `lspconfig.x.setup{}` boilerplate |
| Commenting with `gc` / `gcc` | Comment.nvim, vim-commentary |
| Rounded borders on every floating window (`winborder = "rounded"`) | per-plugin border settings |
| Diagnostic virtual lines (`<Space>uv`) | lsp_lines.nvim |
| Snippet expansion and jumping (`vim.snippet`) | LuaSnip |
| Treesitter folding (`vim.treesitter.foldexpr`) | nvim-ufo (for basic folding) |
| Highlight on yank (`vim.hl.on_yank`) | vim-highlightedyank |
| `vim.uv` for file system checks | `vim.loop` (deprecated name) |

## Why these choices

The starting point was [josean-dev's config](https://github.com/josean-dev/dev-environment-files/tree/main/nvim/.config/nvim). It was compared with kickstart.nvim, LazyVim and folke's dotfiles. What changed, and why:

| Instead of | This config uses | Why |
|---|---|---|
| nvim-cmp + 5 source plugins + LuaSnip | blink.cmp + friendly-snippets | One plugin, a faster Rust matcher, signature help built in. |
| telescope, alpha, dressing, indent-blankline, lazygit.nvim, nvim-tree | snacks.nvim | Seven plugins become one coherent, fast one with a consistent look. |
| nvim-autopairs, nvim-surround, substitute.nvim | mini.pairs, mini.surround, mini.ai | Smaller and consistent, plus much better text objects. |
| auto-session | persistence.nvim | Simpler, and never restores anything you didn't ask for. |
| vim-maximizer | snacks zen/zoom | One less plugin. |
| pyright + black + isort + pylint | basedpyright + ruff | Ruff alone replaces three tools and is far faster. |
| ts_ls | vtsls | Better performance on big projects and more refactors. |
| no debugger | nvim-dap + dap-ui | Debugging for C++, Python, Go and Node. |
| no C++/Go setup | clangd, gopls, clang-format, gofumpt, golangci-lint | Your target languages. |
| nothing for problem solving | run helper + competitest + templates | Compile/run/test loop in a couple of keys. |
