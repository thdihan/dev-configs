# Feature tour

Every screenshot here is real Neovim running this config. It was captured from a terminal session on a small demo project (React + TypeScript frontend, Go API, Python scripts, a C++ solution) and rendered with JetBrainsMono Nerd Font. Each section says how to use the feature. The full key list is in [keymaps.md](keymaps.md) and the plugin details are in [plugins.md](plugins.md).

**Contents**

- [Dashboard](#dashboard)
- [The editor](#the-editor)
- [Completion](#completion)
- [Hover docs](#hover-docs)
- [Code actions](#code-actions)
- [Rename](#rename)
- [Inlay hints](#inlay-hints)
- [Diagnostics](#diagnostics)
- [Trouble](#trouble)
- [Finding files](#finding-files)
- [Live grep](#live-grep)
- [Searching keymaps](#searching-keymaps)
- [File explorer](#file-explorer)
- [Oil](#oil)
- [which-key](#which-key)
- [Flash jumps](#flash-jumps)
- [Command line](#command-line)
- [Git hunks](#git-hunks)
- [Diffview](#diffview)
- [Lazygit](#lazygit)
- [Search and replace](#search-and-replace)
- [Running code](#running-code)
- [Competitive programming](#competitive-programming)
- [LeetCode](#leetcode)
- [Debugger](#debugger)
- [Plugin manager](#plugin-manager)
- [Claude Code](#claude-code)

---

## Dashboard

![Dashboard](screenshots/dashboard.png)

Run `nvim` with no file to get the start screen. Press a letter to act: `f` find file, `g` grep text, `r` recent files, `p` projects, `s` restore the last session for this folder, `c` open the config, `l` plugins, `m` Mason. The bottom line shows the startup time. Plugins load lazily, so only a handful start with Neovim.

## The editor

![Editor](screenshots/editor.png)

What you're looking at, from top to bottom:

- **Bufferline:** open files as tabs, with file-type icons, error counts per file, and a dot on unsaved files. Switch with `<S-h>` / `<S-l>`.
- **Sticky context:** the `export function TaskList(...)` line pinned at the top. When you're deep inside a function, its header stays visible. `[x` jumps to it.
- **Relative line numbers:** the current line shows its real number (`40`) and the others show their distance, so `5j` or `d3k` are easy to count.
- **Git signs:** the yellow/green bars in the left column are lines changed since the last commit.
- **Diagnostics:** the red `●` sign and message at the end of the line are an error from the TypeScript server (a misspelled `priorty`). The hint icon marks a deprecation warning.
- **Reference highlighting:** every use of the word under the cursor (`remaining`) is highlighted. `]]` / `[[` jump between them.
- **Indent guides:** the current scope's guide is highlighted.
- **Treesitter highlighting:** keywords, JSX tags, attributes and strings are coloured by syntax tree, not by regex.
- **Statusline:** the mode, git branch, added/changed/removed counts, error/hint counts, file path, the active language server (`vtsls`), position in the file and cursor position.

## Completion

![Completion](screenshots/completion.png)

The menu appears as you type. It shows the item kind icon, the name and the source (LSP, Snippets, Buffer...). The panel on the right shows the selected item's full signature and docs. `<C-j>`/`<C-k>` or `<Tab>`/`<S-Tab>` move, and `<CR>` accepts. Ghost text shows the completion inline before you accept it. Function completions add their brackets for you.

## Hover docs

![Hover](screenshots/hover.png)

Press `K` on any symbol to see its type and documentation, with links. Press `K` again to move into the popup and scroll it. Here it's React's `useMemo`.

## Code actions

![Code actions](screenshots/code-action.png)

`<Space>ca` lists the quick fixes and refactors available at the cursor. Here the server offers to fix the typo (`Change spelling to 'priority'`), declare the missing property, or apply refactors such as extracting a type or moving code to a new file. Type to filter, then `<CR>` to apply.

## Rename

![Rename](screenshots/rename.png)

`<Space>cr` renames a symbol across the whole project. Edit the name in the box and press `<CR>`. Every reference in every file is updated by the language server, not by text search, so unrelated things with the same name are left alone. `<Space>cR` renames the *file* and fixes its imports.

## Inlay hints

![Go with inlay hints](screenshots/go-inlay-hints.png)

`<Space>uh` toggles inlay hints: the dimmed inline labels show inferred types (`out []*Task`, `t *Task`) and parameter names (`key:`, `value:`, `pattern:`, `handler:`). This is Go with gopls; TypeScript, Python and C++ have them too. The notification in the corner confirms the toggle; all toggles show one.

## Diagnostics

![Python diagnostics as virtual lines](screenshots/python-diagnostics.png)

By default the message sits at the end of the line, which gets cut off when it's long. `<Space>uv` switches to **virtual lines**, which print the full message under the code, pointing at the exact column. This Python example shows basedpyright catching a string passed where a `Task` was expected. Use `]d`/`[d` to jump between problems, or `]e`/`[e` for errors only.

## Trouble

![Trouble](screenshots/trouble.png)

`<Space>xx` opens every diagnostic in the project, grouped by file, at the bottom of the screen. Move with `j`/`k` and press `<CR>` to jump to the problem. The same panel can show TODOs (`<Space>xt`), a symbol outline (`<Space>xs`), references (`<Space>xl`) or the quickfix list (`<Space>xq`).

## Finding files

![Find files](screenshots/find-files.png)

`<Space>ff` fuzzy-finds files in the project, with a syntax-highlighted preview. Typing `task` matches `TaskList.tsx` and `useTasks.ts`. Results respect `.gitignore` and include hidden files. `<Space><Space>` is a smarter version that mixes open buffers, recent files and project files, and ranks files you use often first.

## Live grep

![Live grep](screenshots/live-grep.png)

`<Space>fg` searches file contents across the project as you type, using ripgrep. It's fast even on large repositories. Each result shows the file, line and column, and the preview jumps to the match. `<C-q>` sends all results to the quickfix list. `<Space>fw` greps for the word under the cursor.

## Searching keymaps

![Keymaps picker](screenshots/keymaps-picker.png)

Forgot a key? `<Space>fk` searches every keymap by key or description. Here, typing `git` lists all git-related keys. The preview shows where each one is defined, so this is also a quick way to find something in the config.

## File explorer

![File explorer](screenshots/explorer.png)

`<Space>e` opens a file tree. It reveals the current file and marks files with git changes and diagnostics: the dots on the right show modified and error status. Use `a` to add, `r` to rename (imports are updated), `d` to delete, `m` to move and `c` to copy. Typing filters the tree.

## Oil

![Oil](screenshots/oil.png)

Press `-` to open the current file's folder **as a text buffer**. You rename, create, delete and move files by editing lines like normal text, then save with `:w`. `-` again goes up a level, and `<CR>` opens. `nvim .` opens oil too.

## which-key

![which-key](screenshots/which-key.png)

Press `<Space>` and wait a moment: a menu lists everything that can follow. Groups start with `+`, e.g. `+find`, `+git`, `+code`, `+debug`. Pick one to see its keys:

![which-key: find group](screenshots/which-key-find.png)

This works for every prefix (`g`, `]`, `[`, `z`, `<C-w>`...), so you never need to memorise the whole keymap.

## Flash jumps

![Flash](screenshots/flash.png)

Press `s` and type a couple of characters of where you want to go. Every match gets a highlighted label (the letters replacing parts of `ta…` above); type the label to jump there. It works as a motion too: `ds` + label deletes up to that point. `S` labels the surrounding treesitter nodes instead, so you can select a whole expression or function in two keys.

## Command line

![Command line popup](screenshots/cmdline.png)

Typing `:` opens a centred command palette (noice) instead of the bottom line, with completion for commands and their arguments. Here it's completing `:Lazy` subcommands. Long messages open in a split, and search (`/`) stays at the bottom.

## Git hunks

![Git hunk preview](screenshots/git-hunk.png)

`<Space>ghp` previews a change inline: the removed version in red, the new one in green. `]h`/`[h` move between changes, `<Space>ghs` stages one and `<Space>ghr` throws it away. `<Space>gb` shows who last changed the line, and when.

## Diffview

![Diffview](screenshots/diffview.png)

`<Space>gd` opens a side-by-side diff of all your uncommitted changes. Changed files are listed on the left (`-` stages one), the old version is in the middle and the new version on the right. `<Tab>` goes to the next file. `<Space>gH` shows the history of the current file the same way. Close with `<Space>gD`.

## Lazygit

![Lazygit](screenshots/lazygit.png)

`<Space>gg` opens lazygit in a floating window. It's a complete git UI: stage files or individual lines, commit, push and pull, manage branches, browse history, rebase interactively, and stash. Press `?` inside it for keys and `q` to come back to Neovim. It uses the same Catppuccin colours.

## Search and replace

![grug-far](screenshots/grug-far.png)

`<Space>sr` opens project-wide find and replace. Fill in **Search**, **Replace**, an optional **Files Filter** (pre-filled with the current file type) and flags. Matches update live below, grouped by file. Press `\r` to replace everything, or edit the result lines directly and press `\s` to write just those edits back.

## Running code

![Run with input.txt](screenshots/cp-run.png)

`<Space>rr` (or `<F9>`) saves, compiles and runs the current file in a terminal split. `<Space>ri` feeds `input.txt` as stdin, which is handy for problem solving. C++ uses Homebrew GCC with `-std=c++20 -O2 -Wall -DLOCAL`, so `<bits/stdc++.h>` and the template's `dbg()` macro work. Python, Go, JS/TS, Lua and shell scripts run directly.

## Competitive programming

![competitest](screenshots/competitest.png)

`<Space>rt` compiles once and runs every test case. Each one gets **CORRECT**, **WRONG**, a timeout or a runtime error, plus how long it took. Select a test with `j`/`k` to see its input, your output, the expected output and stderr side by side. Here, test 2's expected answer doesn't match the program's output on the second line. `d` toggles a diff.

To get problems in, run `<Space>rc` and click the **Competitive Companion** browser extension on a Codeforces, AtCoder or CSES problem. The source file is created from the template, with all sample tests attached.

## LeetCode

![leetcode.nvim](screenshots/leetcode.png)

Solve LeetCode problems without leaving Neovim. Start it with `nvim leetcode.nvim` from a shell (a dedicated session: quitting the menu quits Neovim), or with `<Space>Lo` / `:Leet` / `L` on the dashboard from any session (it opens in its own tab, and `<Space>Lq` closes it and takes you back).

The first time, choose **Sign in (By Cookie)** and paste your LeetCode cookie (see [keymaps.md](keymaps.md#leetcode) for how to get it). Then the menu lets you browse problems, open the daily problem or a random one, and see your stats. Opening a problem shows the description on the left and your solution on the right, with full LSP and completion. `<Space>Lr` runs the sample tests in a console (results on the right, editable test cases on the left), and `<Space>Ls` submits. Solutions start in C++; switch a problem's language with `<Space>Lg`.

## Debugger

![Debugger](screenshots/debugger.png)

Set a breakpoint with `<Space>db` (the arrow and highlighted line show where execution stopped), then `<Space>dc` to start. The UI opens automatically:

- **left:** local and global variables (expandable), the call stack and breakpoints;
- **bottom:** the REPL (type expressions to evaluate) and the step/continue/stop controls;
- **in the code:** current values printed as virtual text next to each line, e.g. `done = 2` and `by_priority = Counter(...)`.

Step with `<Space>do` (over), `<Space>di` (into) and `<Space>dO` (out), or with `F10`/`F11`/`F12`. This is Python; C/C++, Go and Node work the same way. For C++, the "auto-build" configuration compiles with debug info for you.

## Plugin manager

![lazy.nvim](screenshots/lazy.png)

`<Space>l` shows every plugin, how long it took to load, and what triggered it (a key, a command, a file type, startup). `U` updates, `S` syncs, `P` profiles startup and `L` shows what changed in recent updates. Versions are pinned in `lazy-lock.json` so every machine gets the same plugins.

## Claude Code

`<Space>ac` opens the Claude Code CLI in a split on the right, connected to the editor. Claude can see the file you're in and your selection (`<Space>as` sends it). When it edits code, the change opens as a diff for you to accept (`<Space>aa`) or reject (`<Space>ad`). It needs the `claude` CLI installed and signed in, so there's no screenshot here.
