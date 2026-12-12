# Keymap reference

This page covers every key this config defines. It also covers the keys that work inside plugin windows (picker, explorer, oil, Trouble, diffview, the debugger and so on) and the Neovim built-ins that are worth knowing. Screenshots of most features are in [features.md](features.md).

**Contents**

- [Reading this page](#reading-this-page)
- [Finding keys from inside Neovim](#finding-keys-from-inside-neovim)
- [Essentials](#essentials)
- [Editing](#editing)
- [Windows and splits](#windows-and-splits)
- [Buffers](#buffers)
- [Find (pickers)](#find-pickers)
- [Inside a picker](#inside-a-picker)
- [File explorer](#file-explorer)
- [Oil](#oil)
- [LSP: code navigation](#lsp-code-navigation)
- [LSP: code actions](#lsp-code-actions)
- [Completion](#completion)
- [Snippets](#snippets)
- [Diagnostics](#diagnostics)
- [Trouble](#trouble)
- [Formatting and linting](#formatting-and-linting)
- [Motions: flash](#motions-flash)
- [Motions: code structure](#motions-code-structure)
- [Text objects](#text-objects)
- [Surround](#surround)
- [Auto pairs and auto tags](#auto-pairs-and-auto-tags)
- [Comments](#comments)
- [Git](#git)
- [Diffview](#diffview)
- [Lazygit](#lazygit)
- [Search and replace](#search-and-replace)
- [Run code](#run-code)
- [Competitive programming](#competitive-programming)
- [LeetCode](#leetcode)
- [Debugging](#debugging)
- [AI: Claude Code](#ai-claude-code)
- [Toggles](#toggles)
- [Sessions](#sessions)
- [Terminal](#terminal)
- [Plugin and tool manager windows](#plugin-and-tool-manager-windows)
- [Which-key](#which-key)
- [Neovim built-ins worth knowing](#neovim-built-ins-worth-knowing)
- [Default keys this config changes](#default-keys-this-config-changes)

---

## Reading this page

| Notation | Meaning |
|---|---|
| `<Space>` | The **leader** key. `<Space>ff` means press Space, then `f`, then `f`, one after another, not held together. |
| `\` | The **local leader** key. It's used by a few plugin windows, such as grug-far. |
| `<C-x>` | Hold Ctrl and press `x`. |
| `<A-x>` | Hold Alt and press `x`. On macOS that's **Option**, but your terminal must send Option as Alt. In Ghostty, add `macos-option-as-alt = true`. In iTerm2, go to Settings → Profiles → Keys and set Left Option to `Esc+`. |
| `<S-x>` | Shift + `x`. |
| `<CR>` / `<Esc>` / `<Tab>` / `<BS>` | Enter / Escape / Tab / Backspace. |
| `<F5>` | Function key. On a Mac keyboard you may need to hold `fn`. |

**Modes** in the tables: **n** normal · **i** insert · **x** visual (select) · **o** operator-pending (after `d`, `c`, `y`...) · **t** terminal · **c** command line.

Keys under "LSP" only exist in buffers where a language server is running. Keys under "Git" hunks only exist in files tracked by git.

## Finding keys from inside Neovim

| Key | Mode | What it does |
|---|---|---|
| `<Space>` (then wait) | n | which-key pops up and lists every key that continues from what you've typed. It works for any prefix: `<Space>g`, `]`, `[`, `g`, `z`, `"`... |
| `<Space>?` | n | Shows the keys that only exist in the current buffer, such as LSP and git ones. |
| `<Space>fk` | n | A searchable list of **all** keymaps with descriptions. Press `<CR>` on one to jump to where it's defined. |
| `g?` | n | Help inside oil, grug-far and diffview windows. In Trouble, lazy and the pickers, it's `?`. |

---

## Essentials

Defined in `lua/config/keymaps.lua`.

| Key | Mode | What it does |
|---|---|---|
| `jk` | i | Leave insert mode, the same as `<Esc>`. Type the two letters quickly. |
| `<Esc>` | n, i | Leave insert mode **and** clear search highlighting. |
| `<C-s>` | n, i, x | Save the file and return to normal mode. |
| `<Space>w` | n | Save the file. |
| `<Space>q` | n | Close the current window. It asks first if there are unsaved changes. |
| `<Space>Q` | n | Quit Neovim. It asks about any unsaved buffers. |
| `<Space>:` | n | Searchable list of every command (`:` commands). |
| `<Space>l` | n | Open lazy.nvim, the plugin manager. |
| `<Space>M` | n | Open Mason, the language server, formatter and debugger installer. |

## Editing

| Key | Mode | What it does |
|---|---|---|
| `<A-j>` / `<A-k>` | n | Move the current line down / up. It re-indents as it goes. |
| `J` / `K` | x | Move the selected lines down / up. The selection stays active, so you can keep pressing. |
| `<` / `>` | x | Indent left / right and **keep** the selection, so you can press repeatedly. |
| `x` | n | Delete the character under the cursor **without** copying it, so your clipboard is untouched. |
| `<Space>p` | x | Paste over the selection **without** losing what you copied. Normally pasting over text replaces your register with the deleted text. |
| `<Space>D` | n, x | Delete without copying. Use it with a motion: `<Space>Dw`, `<Space>Dd`, or on a selection. |
| `<C-d>` / `<C-u>` | n | Scroll half a page down / up and keep the cursor line centred. |
| `n` / `N` | n | Next / previous search match, centred on screen and unfolded. |
| `j` / `k` | n, x | Move by **screen line** on wrapped text. With a count, as in `5j`, they move by real lines, so relative numbers still work. |
| `gc` / `gcc` | n, x, o | Comment toggle. See [Comments](#comments). |

The system clipboard is shared: `y` copies to the macOS clipboard and `p` pastes from it (`clipboard=unnamedplus`).

## Windows and splits

| Key | Mode | What it does |
|---|---|---|
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | n | Move to the window left / below / above / right. |
| `<C-Up>` / `<C-Down>` | n | Make the window taller / shorter. |
| `<C-Left>` / `<C-Right>` | n | Make the window narrower / wider. |
| `<Space>-` | n | Split the window horizontally, so the new window is below. |
| `<Space>\|` | n | Split the window vertically, so the new window is on the right. |
| `<Space>=` | n | Make all splits equal size. |
| `<Space>uZ` | n | Zoom: show the current window full screen. Press again to restore. |
| `<C-w>` + key | n | All of Neovim's built-in window commands still work: `<C-w>o` closes the others, `<C-w>x` swaps, `<C-w>T` moves to a new tab. which-key lists them after `<C-w>`. |

## Buffers

A buffer is an open file. They're shown as tabs at the top (bufferline). The bar only appears once you have more than one buffer open.

| Key | Mode | What it does |
|---|---|---|
| `<S-h>` / `<S-l>` | n | Previous / next buffer. |
| `[b` / `]b` | n | Previous / next buffer, in the order shown in the bufferline. |
| `[B` / `]B` | n | Move the current buffer's tab left / right in the bufferline. |
| `<Space>bb` | n | Jump back to the buffer you were in before. |
| `<Space>bd` | n | Close the buffer but keep the window layout. It asks if there are unsaved changes. |
| `<Space>bo` | n | Close every other buffer. |
| `<Space>bl` / `<Space>br` | n | Close all buffers to the left / right of this one. |
| `<Space>bp` | n | Pin / unpin the buffer. Pinned buffers stay at the left and survive `<Space>bP`. |
| `<Space>bP` | n | Close all buffers that aren't pinned. |
| `<Space>fb` | n | Fuzzy-search open buffers. |

Clicking a tab with the mouse switches to that buffer, and the `×` on it closes it.

## Find (pickers)

These open the snacks.nvim picker: a search box, a results list and a live preview. Type to fuzzy-filter, then press `<CR>` to open. See [Inside a picker](#inside-a-picker) for everything you can do inside it.

| Key | Mode | What it does |
|---|---|---|
| `<Space><Space>` | n | **Smart find**: open buffers, recent files and project files merged into one list. Files you open often rank higher. |
| `<Space>ff` | n | Find files in the project. Hidden files are included, and anything in `.gitignore` is excluded. |
| `<Space>fg` | n | **Live grep**: search file *contents* across the project as you type (ripgrep). |
| `<Space>fw` | n, x | Grep for the word under the cursor, or for the selected text. |
| `<Space>fb` | n | Open buffers. |
| `<Space>fr` | n | Recently opened files. |
| `<Space>fp` | n | Projects (git repos you've worked in). Opening one switches the working directory. |
| `<Space>fs` | n | Search lines in the current buffer. |
| `<Space>fd` | n | Diagnostics (errors and warnings) in the current buffer. |
| `<Space>fD` | n | Diagnostics in the whole workspace. |
| `<Space>ft` | n | TODO / FIXME / HACK / NOTE comments in the project. |
| `<Space>fh` | n | Neovim help pages. |
| `<Space>fk` | n | All keymaps. |
| `<Space>fc` | n | Files in this Neovim config. |
| `<Space>fu` | n | Undo history as a list with a diff preview. `<CR>` restores that state. |
| `<Space>fn` | n | History of notifications, so you can re-read a message that disappeared. |
| `<Space>f:` | n | Command history. |
| `<Space>fC` | n | Colorschemes, with a live preview as you move. |
| `<Space>fR` | n | Reopen the last picker exactly as you left it. |
| `<Space>:` | n | Commands. |

## Inside a picker

The picker has an **input** window, where you type, and a **list** window. You start in the input in insert mode.

| Key | Where | What it does |
|---|---|---|
| *type* | input | Fuzzy filter. Separate words with spaces to match all of them in any order. Start a word with `!` to exclude it, with `'` to match it exactly, or `^`/`$` to anchor it. |
| `<C-j>` / `<C-k>` | both | Move down / up the list. `<C-n>` / `<C-p>` and the arrow keys do the same. |
| `<CR>` | both | Open the selected item. |
| `<C-v>` / `<C-s>` / `<C-t>` | both | Open in a vertical split / horizontal split / new tab. |
| `<S-CR>` | both | Choose which window to open it in. |
| `<Tab>` / `<S-Tab>` | both | Select / deselect several items, moving down / up. `<CR>` then opens all of them. |
| `<C-a>` | both | Select everything. |
| `<C-q>` | both | Send the results, or the selected ones, to the quickfix list. |
| `<C-d>` / `<C-u>` | both | Scroll the list half a page. |
| `<C-f>` / `<C-b>` | both | Scroll the preview down / up. |
| `<C-g>` | input | In grep pickers, toggle **live** mode. Off means: grep once, then fuzzy-filter those results. |
| `<A-h>` / `<A-i>` | both | Toggle hidden files / git-ignored files. |
| `<A-r>` | both | Toggle regex matching. |
| `<A-p>` | both | Hide / show the preview. |
| `<A-m>` | both | Maximise the picker. |
| `<A-f>` | both | Toggle "follow symlinks". |
| `<A-w>` | both | Cycle focus between input, list and preview. |
| `/` | both | Jump between the input and the list. |
| `<C-Up>` / `<C-Down>` | both | Previous / next search you typed in this picker. |
| `<C-r><C-w>` | input | Insert the word that was under the cursor. `<C-r>%` inserts the current file name. |
| `<C-w>H` / `J` / `K` / `L` | both | Move the picker layout left / bottom / top / right. |
| `j` / `k`, `gg` / `G` | list | Move, or jump to the top / bottom. |
| `i` | list | Go back to typing. |
| `?` | both | Show all of the picker's keys. |
| `<Esc>` / `q` | both | Close. In the input, the first `<Esc>` goes to normal mode and the second closes. `<C-c>` closes straight from insert mode. |

## File explorer

`<Space>e` opens a file tree on the left. It's the snacks explorer, which is a picker too, so typing filters the tree. It reveals the current file and shows git status and diagnostics next to each file.

| Key | What it does |
|---|---|
| `<Space>e` | Open / close the explorer. |
| `j` / `k` | Move. |
| `<CR>` / `l` | Open the file, or expand the folder. |
| `h` | Collapse the folder. |
| `<BS>` | Go up to the parent directory. |
| `.` | Make the folder under the cursor the root. |
| `Z` | Collapse everything. |
| `a` | **Add** a file. End the name with `/` to create a folder, and nested paths like `a/b/c.ts` work. |
| `d` | **Delete**. Files go to the system trash when a trash command is available (`/usr/bin/trash` on recent macOS); otherwise they're deleted after confirmation. |
| `r` | **Rename**. LSP-aware: imports pointing at the file are updated. |
| `c` | **Copy** to a new name. |
| `m` | **Move** the selected files to the folder under the cursor. |
| `y` / `p` | Yank (copy) files / paste them into the folder under the cursor. |
| `<Tab>` | Select several files, for use with `m`, `d` or `y`. |
| `o` | Open with the default macOS app (Finder, Preview...). |
| `P` | Toggle preview. |
| `H` / `I` | Show / hide hidden files / git-ignored files. |
| `u` | Refresh. |
| `]g` / `[g` | Next / previous file with git changes. |
| `]d` / `[d`, `]e` / `[e`, `]w` / `[w` | Next / previous file with a diagnostic / error / warning. |
| `<C-c>` | Change Neovim's working directory to this folder. |
| `<C-t>` | Open a terminal in this folder. |
| `<Space>/` | Grep inside this folder. |
| *type* / `i` | Filter the tree by name. |
| `?` | All explorer keys. |
| `q` / `<Esc>` | Close. |

## Oil

Oil shows a directory **as a text buffer**. You manage files by editing text, then save with `:w` to apply the changes. It also opens when you run `nvim .`.

| Key | What it does |
|---|---|
| `-` | Open the folder of the current file. Inside oil, `-` goes up to the parent. |
| `<Space>E` | Open oil in a floating window. |
| `<CR>` | Open the file or folder under the cursor. |
| `<C-s>` | Open in a vertical split. |
| `<C-t>` | Open in a new tab. |
| `<C-p>` | Preview the file under the cursor. |
| `_` | Jump to Neovim's working directory. |
| `` ` `` / `g~` | Change Neovim's working directory to this folder (global / just this tab). |
| `gs` | Change sorting. |
| `g.` | Show / hide hidden files. Hidden files are **shown** by default. |
| `gx` | Open with the default macOS app. |
| `g\` | Show the trash. |
| `<C-r>` | Refresh. |
| `q` / `<C-c>` | Close oil. |
| `g?` | Help. |

**Editing files as text:**
- **Rename:** edit the name and save.
- **Create:** add a new line with a name and save. End it with `/` for a folder.
- **Delete:** delete the line (`dd`) and save. Files go to the trash.
- **Move/copy:** `dd` a line, go to another folder, `p` it and save. That moves the file; use `yy` instead of `dd` to copy.

Simple edits are applied without asking. Anything destructive asks for confirmation first.

`<C-h>` and `<C-l>` are deliberately **not** mapped in oil, so window navigation still works.

## LSP: code navigation

These exist when a language server is attached to the buffer. The lualine statusline shows its name, such as `vtsls`, `clangd`, `gopls` or `basedpyright`.

| Key | Mode | What it does |
|---|---|---|
| `gd` | n | **Go to definition.** If there are several, a picker opens. `<C-o>` jumps back. |
| `gD` | n | Go to declaration. In C/C++ that's the header; elsewhere it's often the same as `gd`. |
| `gr` | n | **List references**: every place the symbol is used, in a picker with preview. |
| `gI` | n | Go to implementation, for interfaces and abstract methods. |
| `gy` | n | Go to the **type** definition of the symbol, e.g. jump to the `Task` interface from a variable of that type. |
| `K` | n | **Hover**: show docs and the type signature in a popup. Press `K` again to move into the popup so you can scroll it. |
| `<C-k>` | i | Signature help: the parameters of the function you're calling. It only does this when the completion menu is closed; while the menu is open, `<C-k>` moves up in it. |
| `]]` / `[[` | n | Next / previous place the word under the cursor appears. The LSP highlights these automatically. |
| `<Space>cs` | n | Symbols (functions, classes, variables) in this file, searchable. |
| `<Space>cS` | n | Symbols across the whole workspace. |
| `<Space>xs` | n | Symbols outline in a sidebar (Trouble). |
| `<Space>xl` | n | Definitions and references of the symbol in a sidebar (Trouble). |
| `<Space>ch` | n | **C/C++ only:** switch between source and header (`.cpp` ↔ `.h`). |
| `<C-o>` / `<C-i>` | n | Jump back / forward through the places you've been. These are Neovim built-ins; they pair with `gd`. |

## LSP: code actions

| Key | Mode | What it does |
|---|---|---|
| `<Space>ca` | n, x | **Code action**: quick fixes and refactors for the cursor or selection. Examples: "Change spelling to...", "Add missing import", "Extract to function". Pick one from the list. |
| `<Space>cr` | n | **Rename the symbol** everywhere in the project. A box opens with the current name. |
| `<Space>cR` | n | **Rename the file** and update imports that point to it. |
| `<Space>co` | n | Organize imports: sort them and remove unused ones. |
| `<Space>cf` | n, x | Format the file, or just the selection. See [Formatting](#formatting-and-linting). |
| `<Space>cl` | n | LSP info: which servers are attached and their settings. |
| `<Space>uh` | n | Toggle **inlay hints**: inline type and parameter-name hints. |

## Completion

Completion is blink.cmp. The menu opens automatically as you type. Docs for the selected item show on the right, and ghost text previews the completion inline.

| Key | Mode | What it does |
|---|---|---|
| `<CR>` | i | **Accept** the selected item. If nothing is selected or the menu is closed, it inserts a newline as usual. In code the top item is selected automatically. In Markdown, plain text and commit messages nothing is preselected, so `<CR>` stays a newline unless you pick an item with `<Tab>`/`<C-j>` first. |
| `<C-j>` / `<C-n>` / `<Down>` | i | Select the next item. |
| `<C-k>` / `<C-p>` / `<Up>` | i | Select the previous item. With the menu closed, `<C-k>` shows signature help instead. |
| `<Tab>` / `<S-Tab>` | i | With the menu open: next / previous item. Inside a snippet: jump to the next / previous field. Otherwise: a normal Tab. |
| `<C-Space>` | i | Open the menu manually, then toggle the docs panel. |
| `<C-e>` | i | Close the menu and undo the preview. |
| `<C-b>` / `<C-f>` | i | Scroll the docs panel up / down. |

**Sources, in priority order:** Neovim API (Lua files only), LSP, file paths (type `./` or `/`), snippets, words in open buffers. The source name is shown on the right of each item.

When you accept a function, its brackets are added automatically: `useMemo` becomes `useMemo(|)`.

**In the command line (`:` and `/`):** the menu shows automatically. `<Tab>` / `<S-Tab>` select next / previous (the first `<Tab>` opens the menu), `<Left>` / `<Right>` move through items, `<C-y>` accepts, `<C-e>` cancels, and `<End>` hides the menu.

Completion is turned off in grug-far and oil windows.

## Snippets

Type the snippet's prefix and accept it from the completion menu, then `<Tab>` / `<S-Tab>` jump between its fields.

- **friendly-snippets** gives you hundreds of community snippets for every language: `rfc` (React function component), `useState`, `clg` (console.log), `ifmain`, `forr`, and so on.
- **Personal snippets** are in `snippets/`:

| Prefix | Language | Inserts |
|---|---|---|
| `cp` | C++ | Competitive programming template: `bits/stdc++`, fast IO, a `dbg()` macro that's only active locally, and a multi-test-case `solve()` loop. |
| `fori` | C++ | `for (int i = 0; i < n; i++) { }`, where you can tab through `i`, `0` and `n`. |
| `readv` | C++ | Read `n` values into a `vector`. |
| `cpgo` | Go | Competitive programming template with buffered IO. |

To add your own, edit or create `snippets/<language>.json` (VS Code snippet format) and list it in `snippets/package.json`.

## Diagnostics

Diagnostics are errors, warnings and hints from language servers and linters. They show as an icon in the sign column, an undercurl under the code, and a message at the end of the line.

| Key | Mode | What it does |
|---|---|---|
| `]d` / `[d` | n | Next / previous diagnostic. A popup with the full message opens. |
| `]e` / `[e` | n | Next / previous **error** only. |
| `]w` / `[w` | n | Next / previous **warning** only. |
| `]D` / `[D` | n | Last / first diagnostic in the buffer (Neovim built-in). |
| `<Space>cd` | n | Show all diagnostics on the current line in a popup. `<C-w>d` does the same (built-in). |
| `<Space>uv` | n | Toggle **virtual lines**: long messages show in full on lines under the code, instead of being cut off at the end of the line. |
| `<Space>ud` | n | Hide / show all diagnostics. |
| `<Space>fd` / `<Space>fD` | n | Search diagnostics in a picker (buffer / workspace). |
| `<Space>xx` / `<Space>xb` | n | Diagnostics list in Trouble (workspace / buffer). |

## Trouble

Trouble is a panel at the bottom that lists diagnostics, references, symbols, TODOs or the quickfix list, grouped by file.

| Key | What it does |
|---|---|
| `<Space>xx` | Toggle workspace diagnostics. |
| `<Space>xb` | Toggle diagnostics for the current buffer. |
| `<Space>xt` | Toggle TODO comments. |
| `<Space>xs` | Toggle the symbol outline (right side). |
| `<Space>xl` | Toggle LSP definitions and references for the symbol under the cursor (right side). |
| `<Space>xq` | Toggle the quickfix list. |

**Inside the Trouble window:**

| Key | What it does |
|---|---|
| `j` / `k` | Move. |
| `<CR>` | Jump to the item. |
| `o` | Jump to the item and close Trouble. |
| `<C-v>` / `<C-s>` | Open in a vertical / horizontal split. |
| `p` / `P` | Preview the item / toggle automatic preview. |
| `}` / `{`, `]]` / `[[` | Next / previous item. |
| `zo` / `zc` / `za` | Open / close / toggle the fold (file group) under the cursor. `zR` / `zM` open / close all. |
| `dd` | Remove the item from the list. |
| `s` | Cycle the severity filter (all → errors → warnings → ...). |
| `r` | Refresh. |
| `?` | Help. |
| `q` / `<Esc>` | Close. |

## Formatting and linting

| Key | Mode | What it does |
|---|---|---|
| *saving* | — | Files are **formatted automatically on save** with prettierd, clang-format, ruff, goimports + gofumpt, stylua or shfmt, depending on the language. |
| `<Space>cf` | n, x | Format now: the whole file, or the selection. |
| `<Space>uf` | n | Toggle format-on-save on / off globally. |
| `<Space>cL` | n | Run linters now. golangci-lint runs automatically on open, save and leaving insert mode. |
| `gq` + motion | n, x | Format with a motion using the same formatters (e.g. `gqip` for a paragraph). |

To turn format-on-save off for a single buffer: `:let b:autoformat = v:false`.

## Motions: flash

flash.nvim lets you jump anywhere on screen in about three keystrokes.

| Key | Mode | What it does |
|---|---|---|
| `s` | n, x, o | **Jump.** Type one or two characters of where you want to go. Every match gets a coloured label; type the label to jump there. It works with operators: `ds` + target deletes up to that spot. |
| `S` | n, x, o | **Treesitter select.** Labels appear on the code structures around the cursor (expression, statement, function...). Type a label to select that whole node, e.g. `S` then a label, then `y` to copy a whole function. |
| `r` | o | **Remote action.** Do something at another spot without moving: `yr`, jump to a word, then `iw` copies that word and returns you to where you were. |
| `R` | o, x | Treesitter search: type a search, then pick one of the matching nodes as the range. |
| `<C-s>` | c | While searching with `/`, toggle flash labels on the matches so you can jump straight to one. |
| `f` `F` `t` `T` | n, x, o | Neovim's character jumps, enhanced: matches are highlighted, and pressing `f` again goes to the next match. `;` and `,` also repeat forward / backward. |

## Motions: code structure

| Key | Mode | What it does |
|---|---|---|
| `]f` / `[f` | n, x, o | Next / previous **function** start. |
| `]F` / `[F` | n, x, o | Next / previous function **end**. |
| `]c` / `[c` | n, x, o | Next / previous **class**. In diff mode they keep their usual meaning: next / previous change. |
| `]a` / `[a` | n, x, o | Next / previous function **argument / parameter**. |
| `[x` | n | Jump up to the enclosing context, i.e. the function or class header shown pinned at the top of the window. Use a count, as in `2[x`, to go further out. |
| `]]` / `[[` | n | Next / previous reference of the word under the cursor. |
| `]t` / `[t` | n | Next / previous TODO / FIXME / HACK / NOTE comment. |
| `]h` / `[h` | n | Next / previous git change (hunk). |
| `]q` / `[q` | n | Next / previous quickfix item. |
| `]n` / `[n`, `]N` / `[N` | x | Expand / shrink the selection to the next / previous treesitter node or sibling (Neovim 0.12+ built-in). |
| `%` | n | Jump between matching brackets (built-in). |

## Text objects

Text objects are used after an operator (`d` delete, `c` change, `y` copy, `v` select, `gc` comment...): `a` means "around", including the surroundings, and `i` means "inside". They're provided by mini.ai, so they also work when the cursor is **before** the object on the line, not just inside it.

| Object | `a…` (around) | `i…` (inside) | Example |
|---|---|---|---|
| `f` | whole function | function body | `daf` deletes the function, `vif` selects its body |
| `c` | whole class | class body | `yac` copies the class |
| `a` | argument + its comma | argument | `cia` changes one argument, `daa` removes it cleanly |
| `o` | block / if / loop | its contents | `dio` empties an `if` block |
| `t` | HTML/JSX tag + contents | tag contents | `cit` changes the text inside `<p>…</p>` |
| `b` | any bracket pair `() [] {}` | inside it | `dib` |
| `q` | any quote pair `" ' `` ` `` | inside it | `ciq` changes the string |
| `(` `)` `[` `]` `{` `}` `<` `>` | that bracket | inside it | `ci(` changes function arguments. The opening bracket (`a(`) also includes surrounding whitespace. |
| `"` `'` `` ` `` | that quote | inside it | `ci"` |
| `d` | a number | a number | `cid` changes the number |
| `g` | the whole file | the whole file | `yag` copies the file, `=ag` re-indents it |
| `?` | asks for left / right edges | | `di?` then type `*` and `*` |

**Extras:**
- `n` / `l` after `a`/`i` target the **next** / **last** object instead of the current one: `cin(` changes inside the next parentheses, `dal"` deletes the previous string.
- Counts work: `v2af` selects the function around the current function.
- `g[` / `g]` move the cursor to the left / right edge of an "around" object: `g[(` goes to the opening parenthesis.
- `ih` is the current git **hunk**: `dih` removes it, `vih` selects it.
- `gc` as a text object means a comment block: `dgc` deletes the comment block.

## Surround

mini.surround adds, deletes and replaces surrounding pairs. It uses a `gs` prefix so it doesn't conflict with flash's `s`.

| Key | Mode | What it does | Example |
|---|---|---|---|
| `gsa` + motion + char | n | **Add** a surrounding | `gsaiw"` puts quotes around the word · `gsaiw)` gives `(word)` · `gsaiw(` gives `( word )` |
| `gsa` + char | x | Add around the selection | select text, then `gsa]` |
| `gsd` + char | n | **Delete** a surrounding | `gsd"` removes the quotes around the cursor · `gsdt` removes the HTML tag |
| `gsr` + old + new | n | **Replace** a surrounding | `gsr"'` changes `"…"` to `'…'` · `gsr)]` changes `(…)` to `[…]` |
| `gsf` / `gsF` + char | n | Jump to the right / left part of a surrounding | `gsf)` |
| `gsh` + char | n | Briefly highlight a surrounding | `gsh{` |
| `gsn` | n | Change how many lines around the cursor are searched | |

Add `n` or `l` after the key to act on the **next** / **last** surrounding instead of the one around the cursor: `gsdn"`, `gsrl)]`.

**Special surroundings:** `t` is an HTML tag (it asks for the name: `gsaiwt`, then `div`, gives `<div>word</div>`). `f` is a function call (it asks for the name: `gsaiwf`, then `print`, gives `print(word)`). `?` asks for the left and right text.

## Auto pairs and auto tags

These work automatically; there are no keys to learn.

- Typing `(` `[` `{` `"` `'` `` ` `` inserts the closing character too. Typing the closing character when it's already next to the cursor just moves past it.
- `<BS>` between an empty pair deletes both characters. `<CR>` between `{}` opens an indented block.
- Pairs aren't added when the next character is a letter or digit, inside strings, or when it would leave brackets unbalanced. The same pairs work in the `:` command line.
- **Markdown code blocks:** typing ` ``` ` adds the closing ` ``` ` on the line below and leaves the cursor after the opening one, so you type the language (`python`), press `<CR>` and write code inside the block. If you type a closing ` ``` ` yourself, nothing extra is added. Fence lines and the language name are always visible in Markdown (conceal is off there), so you can see where each block starts and ends.
- In HTML/JSX/TSX, typing the `>` of `<div>` adds `</div>`, and renaming an opening tag renames its closing tag.

## Comments

These are Neovim's built-in commenting keys, aware of the language under the cursor (e.g. JS inside HTML).

| Key | Mode | What it does |
|---|---|---|
| `gcc` | n | Toggle a comment on the current line. A count works: `3gcc`. |
| `gc` + motion | n | Toggle comments over a motion: `gcip` comments a paragraph, `gcaf` a function. |
| `gc` | x | Toggle comments on the selection. |
| `gc` | o | Text object for a comment block: `dgc` deletes it. |

## Git

**Hunks** (gitsigns). These keys exist in files tracked by git. Changed lines are marked in the sign column: `▎` green for added, yellow for changed, and a red `▸` for deleted.

| Key | Mode | What it does |
|---|---|---|
| `]h` / `[h` | n | Next / previous hunk. |
| `<Space>ghp` | n | Preview the hunk inline: the old lines appear in red above the new ones. |
| `<Space>ghs` | n, x | Stage the hunk, or only the selected lines. |
| `<Space>ghr` | n, x | Reset the hunk, which discards your change, or only the selected lines. |
| `<Space>ghS` | n | Stage the whole file. |
| `<Space>ghR` | n | Reset the whole file. |
| `<Space>gb` | n | Blame the current line: commit, author, date and message, in a popup. |
| `<Space>uB` | n | Toggle inline blame at the end of the current line. |
| `ih` | o, x | Hunk text object: `vih`, `dih`. |

**Repository:**

| Key | Mode | What it does |
|---|---|---|
| `<Space>gg` | n | Open **lazygit**, a full git UI, in a floating window. See [Lazygit](#lazygit). |
| `<Space>gl` | n | Lazygit opened on the commit log. |
| `<Space>gs` | n | Git status in a picker: changed files with a diff preview. |
| `<Space>gf` | n | History of the current file in a picker, with each commit's diff. |
| `<Space>gd` | n | Open **diffview**: side-by-side diffs of all your changes. See [Diffview](#diffview). |
| `<Space>gD` | n | Close diffview. |
| `<Space>gH` | n | Commit history of the current file in diffview. |
| `<Space>gB` | n, x | Open the file, or the selected lines, on GitHub / GitLab in your browser. |

## Diffview

Inside diffview (`<Space>gd`), the left panel lists changed files and the right shows the old and new versions side by side.

| Key | Where | What it does |
|---|---|---|
| `<Tab>` / `<S-Tab>` | anywhere | Next / previous changed file. |
| `<CR>` / `o` | file panel | Open the diff for the file. |
| `-` / `s` | file panel | Stage / unstage the file. |
| `S` / `U` | file panel | Stage all / unstage all. |
| `X` | file panel | Restore the file, discarding your changes. |
| `R` | file panel | Refresh. |
| `L` | file panel | Show the commit log. |
| `gf` | diff | Open the file for editing in the previous tab. |
| `<Space>e` | anywhere | Focus the file panel. Inside diffview this replaces the explorer key. |
| `<Space>b` | anywhere | Show / hide the file panel. |
| `]x` / `[x` | diff | Next / previous merge conflict, when resolving a merge. |
| `]c` / `[c` | diff | Next / previous change in the file. |
| `do` / `dp` | diff | Get the change from / put the change to the other side (built-in diff commands). |
| `g?` | anywhere | Help. |

Close it with `<Space>gD` or `:DiffviewClose`.

## Lazygit

`<Space>gg` opens lazygit, a separate program, in a floating window. It uses its own keys:

| Key | What it does |
|---|---|
| `1`–`5` or `<Tab>` | Switch panel: status, files, branches, commits, stash. |
| `j` / `k` | Move. |
| `<Space>` | Stage / unstage the file or hunk. |
| `a` | Stage / unstage all. |
| `c` | Commit. `C` commits with your `$EDITOR`. |
| `P` / `p` | Push / pull. |
| `<CR>` | Open the file, commit or branch to see details or stage individual lines. |
| `d` | Discard changes. |
| `n` (branches) | New branch. `<Space>` on a branch checks it out. |
| `?` | All keys for the current panel. |
| `q` | Quit lazygit and return to Neovim. |

## Search and replace

grug-far is project-wide find and replace with a live preview.

| Key | Mode | What it does |
|---|---|---|
| `<Space>sr` | n, x | Open grug-far. The file filter is pre-filled with the current file's extension (e.g. `*.tsx`); clear it to search everything. |
| `<Space>sw` | n | Open grug-far with the word under the cursor already in the search field. |

**Inside grug-far:** fill in the fields at the top. `<Tab>` / `<S-Tab>` move between them, and results update as you type.

| Field | Purpose |
|---|---|
| Search | Text or regex (ripgrep syntax). |
| Replace | Replacement. Use `$1` for capture groups. |
| Files Filter | Globs like `*.ts` or `!*.test.ts`. |
| Flags | Extra ripgrep flags: `--ignore-case`, `--fixed-strings`, `--multiline`... |
| Paths | Limit to folders. |

| Key (normal mode) | What it does |
|---|---|
| `\r` | **Replace** everywhere. |
| `\s` | Sync: apply your edits from the results list back to the files. You can edit the results list directly. |
| `\l` | Sync only the current line. |
| `\j` / `\k` | Apply the next / previous single match. |
| `<CR>` | Go to the match under the cursor. |
| `<Up>` / `<Down>` | Open the previous / next match in the other window. |
| `\o` / `\i` | Open / preview the match location. |
| `\q` | Send results to the quickfix list. |
| `\t` / `\a` | Open the search history / save the current search to it. |
| `\f` | Refresh. |
| `\e` | Switch engine (ripgrep ↔ ast-grep). |
| `\w` | Show the underlying rg command. |
| `\b` | Abort a long search. |
| `\c` | Close. |
| `g?` | Help. |

## Run code

| Key / command | Mode | What it does |
|---|---|---|
| `<Space>rr` / `<F9>` | n | **Save, compile if needed, and run** the current file in a terminal split at the bottom. You can type input into the program there. |
| `<Space>ri` | n | Same, but stdin comes from **`input.txt`** in the file's folder. |
| `:Run` / `:Run input` | — | The same two actions as commands. |

| Language | What runs |
|---|---|
| C++ | `g++-N -std=c++20 -O2 -Wall -Wextra -Wshadow -DLOCAL -o ./file file.cpp && ./file`. Homebrew GCC is picked automatically so `<bits/stdc++.h>` works. `-DLOCAL` enables the `dbg()` macro from the template. |
| C | `gcc-N -std=c17 -O2 -Wall -DLOCAL ... -lm` |
| Python | `python3 file.py` |
| Go | `go run file.go` |
| JavaScript / TypeScript | `node file.js` / `npx tsx file.ts` |
| Lua / shell | `nvim -l file.lua` / `bash file.sh` |

Running again closes the previous run's terminal first. In the terminal, `<Esc><Esc>` goes to normal mode so you can scroll and copy, and `q` (in normal mode) hides it.

## Competitive programming

competitest.nvim manages test cases and checks your output against the expected output. It works with the **Competitive Companion** browser extension: open a problem on Codeforces, AtCoder, CSES or similar, click the extension, and the problem plus its sample tests arrive in Neovim.

| Key | Mode | What it does |
|---|---|---|
| `<Space>rc` | n | **Receive a problem.** Start this, then click Competitive Companion in the browser. The file is created as `~/cp/<judge>/<contest>/<problem>.cpp` from the template, with test cases saved next to it. |
| `<Space>rC` | n | Receive a whole contest: every problem gets its own file. |
| `<Space>rt` | n | **Run all test cases.** A results window opens with CORRECT / WRONG / TIMEOUT / RE for each test, plus time. |
| `<Space>rT` | n | Reopen the results window. |
| `<Space>ra` | n | Add a test case. An editor opens with *input* and *expected output* panes. |
| `<Space>re` | n | Edit a test case: choose one from the list. |
| `<Space>rx` | n | Delete a test case. |

**In the results window:**

| Key | What it does |
|---|---|
| `j` / `k` | Select a test case. Its input, output, expected output and errors show in the panes. |
| `d` | Toggle a diff view of output vs expected. |
| `i` / `a` / `o` / `e` | Open the input / expected answer / your output / stderr in a bigger window. |
| `R` | Run the selected test again. |
| `<C-r>` | Run all tests again. |
| `K` / `<C-k>` | Kill the selected / all running tests. |
| `q` | Close. |

**In the test case editor (`<Space>ra` / `<Space>re`):** `<C-h>` / `<C-l>` switch between the input and output panes, `<C-s>` saves and closes, and `q` cancels.

Test cases are stored as `<file>_input0.txt` / `<file>_output0.txt` next to the source file. The time limit is 2 seconds, and trailing whitespace differences are ignored.

## LeetCode

[leetcode.nvim](https://github.com/kawre/leetcode.nvim) lets you browse, solve, run and submit LeetCode problems inside Neovim. There are two ways to start it:

- **`nvim leetcode.nvim`** from a shell. This is a dedicated session, and exiting the menu quits Neovim.
- **`<Space>Lo`**, `:Leet`, or **`L`** on the dashboard, from any session. It opens in a new tab, and `<Space>Lq` (`:Leet exit`) closes it and returns you to your files.

**Signing in (once).** Log in to leetcode.com in your browser and open the developer tools (`Cmd+Option+I`). In the **Network** tab, reload the page and click any request to `leetcode.com`. Under **Request Headers**, copy the whole value of `Cookie` (not `set-cookie`). In Neovim, choose **Sign in (By Cookie)** (`s`) and paste it. The cookie expires after a few weeks; renew it with `:Leet cookie update`.

**Session keys.** These exist only while leetcode.nvim is open, so they never get in the way of normal editing. `<Space>Lo` works everywhere.

| Key | Command | What it does |
|---|---|---|
| `<Space>Lo` | `:Leet` | Open LeetCode (or jump back to its menu). |
| `<Space>Lm` | `:Leet menu` | Go to the menu. |
| `<Space>Ll` | `:Leet list` | Pick a problem from the full list (fuzzy search by title, filter by difficulty/status). |
| `<Space>Ld` | `:Leet daily` | Open today's daily problem. |
| `<Space>LR` | `:Leet random` | Open a random problem. |
| `<Space>Lr` | `:Leet run` | Run your code against the test cases in the console. |
| `<Space>Ls` | `:Leet submit` | Submit. The result (accepted, wrong answer with the failing input, runtime, memory) shows in the console. |
| `<Space>Lc` | `:Leet console` | Show or hide the console. |
| `<Space>Li` | `:Leet info` | Problem info: topics, hints, similar problems. |
| `<Space>Lt` | `:Leet tabs` | Switch between open problems (each problem is a tab). |
| `<Space>Lg` | `:Leet lang` | Change the solution language for this problem. |
| `<Space>LD` | `:Leet desc` | Show or hide the description panel. |
| `<Space>Ly` | `:Leet yank` | Copy just your solution code. |
| `<Space>Lb` | `:Leet open` | Open the problem in the browser. |
| `<Space>Lu` | `:Leet last_submit` | Replace your code with your last submission. |
| `<Space>Lx` | `:Leet reset` | Reset your code to the starter code. |
| `<Space>Lq` | `:Leet exit` | Close leetcode.nvim. |

**In the menu:** each item shows its key on the right. From the main menu, `p` opens **Problems** (then `p` list, `r` random, `d` daily), `s` shows your statistics, `c` manages the cookie, `q` goes back and `qa` quits. You can also move with `j`/`k` and press `<CR>`.

**In the console** (opens on `<Space>Lr`):

| Key | What it does |
|---|---|
| `H` / `L` | Focus the test cases (left) / the result (right). |
| `1`, `2`, `3`... | In the result, show test case 1, 2, 3... |
| `U` | Copy the failing input from the result into your test cases. |
| `r` | Reset the test cases to the problem's samples. |
| `q` | Close the console. |

In the description panel, `q` hides it. Other useful commands: `:Leet list difficulty=easy status=notac`, `:Leet random difficulty=medium tags=dp`, `:Leet cache update` (refresh the problem list), `:Leet cookie delete` (sign out).

Solutions are saved in `~/.local/share/nvim/leetcode/` (one file per problem and language). They start in **C++** with `#include <bits/stdc++.h>` and `using namespace std;` added and folded at the top. These lines aren't submitted. To use another default language, change `lang` in `lua/plugins/leetcode.lua` (`python3`, `typescript`, `golang`, `javascript`...).

## Debugging

nvim-dap with a visual UI. It covers C/C++ (codelldb), Python (debugpy), Go (delve) and JavaScript/TypeScript on Node (js-debug).

| Key | Mode | What it does |
|---|---|---|
| `<Space>db` | n | Toggle a **breakpoint** on the current line (red dot). |
| `<Space>dB` | n | Conditional breakpoint: it only stops when an expression is true, e.g. `i == 5`. |
| `<Space>dc` / `<F5>` | n | **Start** debugging, or **continue** to the next breakpoint. On start you pick a configuration if there are several. |
| `<Space>do` / `<F10>` | n | Step **over** the current line. |
| `<Space>di` / `<F11>` | n | Step **into** the function call. |
| `<Space>dO` / `<F12>` | n | Step **out** of the current function. |
| `<Space>dC` | n | Run to the cursor line. |
| `<Space>dl` | n | Re-run the last debug configuration. |
| `<Space>de` | n, x | Evaluate the expression under the cursor, or the selection, and show its value. |
| `<Space>du` | n | Show / hide the debugger UI. It opens and closes automatically with the session. |
| `<Space>dr` | n | Toggle the REPL, where you can type expressions to evaluate while paused. |
| `<Space>dt` | n | Stop debugging. |
| `<Space>dg` | n | **Go:** debug the test function under the cursor. |

The **UI** shows variables (scopes), watched expressions, the call stack and breakpoints on the left, plus the REPL and the program's console at the bottom. While paused, variable values also appear as virtual text next to the code.

**Inside the UI panels:**

| Key | What it does |
|---|---|
| `<CR>` | Expand / collapse a variable or stack frame. |
| `o` | Open (jump to) a frame or breakpoint location. |
| `e` | Edit a variable's value, or a watch expression. |
| `i` / `a` | In the watches panel: type a new expression to watch. |
| `d` | Remove a watch or breakpoint. |
| `t` | Toggle a breakpoint on / off. |
| `r` | Send to the REPL. |

**Configurations:**
- **C/C++:** choose *"Debug current file (auto-build)"*. It compiles the file with `-g -O0` and starts it. If `input.txt` exists next to the file, it's used as stdin.
- **Python:** *"Launch file"* runs the current file.
- **Go:** *"Debug"* runs the package; use `<Space>dg` for a single test.
- **JS/TS:** *"Launch current file (node)"*, or *"Attach to process"* to attach to a running `node --inspect` process.

## AI: Claude Code

claudecode.nvim runs the Claude Code CLI in a split on the right and connects it to the editor. Claude sees your current file and selection, and proposes edits as diffs you accept or reject.

| Key | Mode | What it does |
|---|---|---|
| `<Space>ac` | n | Open / close Claude. |
| `<Space>af` | n | Focus the Claude window. If it's closed, this opens it. |
| `<Space>ar` | n | Open Claude and pick a past conversation to resume. |
| `<Space>aC` | n | Continue the most recent conversation. |
| `<Space>am` | n | Choose the Claude model. |
| `<Space>ab` | n | Add the current file to Claude's context. |
| `<Space>as` | x | Send the selected code to Claude. |
| `<Space>as` | n (in oil / explorer) | Add the file under the cursor to Claude's context. |
| `<Space>aa` | n | **Accept** the diff Claude proposed. |
| `<Space>ad` | n | **Deny** the proposed diff. |

Inside the Claude window you're typing into the CLI. Press `<Esc><Esc>` to go to normal mode, then `<C-h>` to move back to your code.

## Toggles

All toggles are under `<Space>u`. which-key shows whether each is currently on or off.

| Key | What it toggles |
|---|---|
| `<Space>uf` | Format on save. |
| `<Space>uh` | LSP inlay hints (inline types / parameter names). |
| `<Space>uv` | Diagnostic virtual lines: full messages under the code. |
| `<Space>ud` | All diagnostics. |
| `<Space>uw` | Line wrapping. |
| `<Space>us` | Spell checking. On by default in Markdown and commit messages. `]s` / `[s` go to the next / previous misspelling, and `z=` suggests fixes. |
| `<Space>uL` | Relative line numbers. |
| `<Space>ug` | Indent guides. |
| `<Space>uT` | Treesitter syntax highlighting. |
| `<Space>uB` | Inline git blame. |
| `<Space>uz` | **Zen mode**: centres the current buffer and hides the UI. |
| `<Space>uZ` | Zoom the current window to full screen. |
| `<Space>un` | Dismiss all notifications. |

## Sessions

A session remembers the open files, splits and cursor positions **per project folder**. It's saved automatically when you quit.

| Key | What it does |
|---|---|
| `<Space>Ss` | Restore the session for the current folder. The dashboard's `s` does the same. |
| `<Space>Sl` | Restore the last session, from any folder. |
| `<Space>SS` | Pick a saved session from a list. |
| `<Space>Sd` | Don't save a session for this run, e.g. after opening a one-off file. |

## Terminal

| Key | Mode | What it does |
|---|---|---|
| `<C-/>` | n, t | Open / hide a terminal **split at the bottom**. It keeps running in the background when hidden. Some terminals send `<C-_>` for this key; that's mapped too. |
| `<Esc><Esc>` | t | Leave terminal mode, so you can scroll, search and copy with normal keys. `i` goes back to typing. |
| `q` | n (terminal) | Hide the terminal. |
| `gf` | n (terminal) | Open the file path under the cursor, e.g. from a compiler error. |
| `<C-h/j/k/l>` | n | Move out of the terminal window, after `<Esc><Esc>`. |

## Plugin and tool manager windows

**lazy.nvim** (`<Space>l`): `I` install missing · `U` update · `S` sync (install + clean + update) · `X` clean unused · `C` check for updates · `L` log of recent changes · `R` restore versions from `lazy-lock.json` · `P` profile startup time · `D` debug · `?` help · `q` close. With the cursor on a plugin, `<CR>` shows details and the uppercase keys act on just that plugin.

**Mason** (`<Space>M`): `i` install · `u` update · `U` update all · `X` uninstall · `c` check this package for a new version · `C` check all for new versions · `<CR>` details · `<C-f>` filter by language · `g?` help · `q` close. Every tool this config needs installs itself on first start, so normally you only open Mason to watch progress.

## Which-key

| Key | What it does |
|---|---|
| `<Space>` and wait 300 ms | Show the menu of keys that follow. Keep typing to continue. |
| `<BS>` | Go back up one level in the menu. |
| `<Esc>` | Close the menu. |
| `<Space>?` | Show keys local to the current buffer. |

Groups shown under `<Space>`: `a` ai (claude) · `b` buffer · `c` code · `d` debug · `f` find · `g` git · `gh` hunks · `r` run / cp · `s` search · `S` session · `u` toggle · `x` diagnostics. Prefixes `[`, `]`, `g`, `gs`, `z`, `"`, `'` and `<C-w>` also get menus.

## Neovim built-ins worth knowing

These come with Neovim itself and still work as normal.

| Key | Mode | What it does |
|---|---|---|
| `gx` | n, x | Open the URL or file path under the cursor in the browser / default app. |
| `[<Space>` / `]<Space>` | n | Add an empty line above / below without leaving normal mode. |
| `gO` | n | Document symbols in the location list. |
| `<C-w>d` | n | Diagnostics under the cursor in a float. |
| `Y` | n | Copy to the end of the line. |
| `*` / `#` | n, x | Search for the word under the cursor, or the selection, forward / backward. |
| `.` | n | Repeat the last change. It works with surround, comment and other plugin actions. |
| `u` / `<C-r>` | n | Undo / redo. Undo history survives restarts (`undofile`). |
| `za` / `zR` / `zM` | n | Toggle fold / open all folds / close all. Folding follows treesitter, with everything open at start. |
| `q{a-z}` … `q`, `@{a-z}` | n | Record / play a macro. The statusline shows "recording @q". |
| `zt` / `zz` / `zb` | n | Scroll so the cursor line is at the top / middle / bottom. |
| `ma` / `` `a `` | n | Set mark `a` / jump to it. Typing `` ` `` or `'` shows your marks in which-key. |
| `"` | n | Shows the registers in which-key, so you can see what's in them before pasting. |

## Default keys this config changes

If you're used to stock Vim, these behave differently:

| Key | Stock Vim | Here | Stock behaviour is still at |
|---|---|---|---|
| `s` | substitute character | flash jump | `cl` |
| `S` | substitute line | flash treesitter select | `cc` |
| `x` | delete char into a register | delete char, no register | `"xx` or `dl` |
| `H` / `L` | cursor to top / bottom of screen | previous / next buffer | `zt`+`k`… or `<C-u>`/`<C-d>` |
| `J` / `K` in visual | join lines / keyword help | move selection down / up | `J` in normal mode still joins lines |
| `<C-s>` | (terminal flow control) | save | — |
| `gr` | prefix for `grn`, `grr`, `gra`, `gri`, `grt` (Neovim 0.11+) | references, fires immediately | `<Space>cr`, `gr`, `<Space>ca`, `gI`, `gy` |
| `]a` `[a` | next / previous arglist file | next / previous argument | `:next` / `:prev` |
| `]t` `[t` | next / previous tag match | next / previous TODO | `:tnext` / `:tprev` |
| `]c` `[c` | next / previous diff change | next / previous class (diff mode keeps the original) | — |
| `<C-h/j/k/l>` | various | window navigation | — |
| `-` | line up, first non-blank | open oil | `k^` |
