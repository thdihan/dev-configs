# dev-configs

My development environment configs. Each tool has its own folder, which gets symlinked into place, so editing a config edits the repo.

*Author:* [Tanvir Hossain Dihan](https://github.com/thdihan)

![Neovim](nvim/docs/screenshots/editor.png)

| Config | Folder | Linked to | Docs |
|---|---|---|---|
| Neovim | [`nvim/`](nvim/) | `~/.config/nvim` | [README](nvim/README.md) · [features](nvim/docs/features.md) · [keymaps](nvim/docs/keymaps.md) · [plugins](nvim/docs/plugins.md) |

## Install

```bash
git clone https://github.com/thdihan/dev-configs ~/dev-configs
```

```bash
~/dev-configs/install.sh nvim
```

Run `./install.sh` with no arguments to list the configs, or `./install.sh all` to link everything. If something already exists at a target path, it's moved to `<path>.bak.<timestamp>` first, and running it again is safe.

## Updating

Configs are symlinked, so pulling the repo updates them in place:

```bash
git -C ~/dev-configs pull
```

Each config's README covers any extra step (for Neovim, `:Lazy restore`).

## Adding a config

1. Put the files in a new folder, e.g. `ghostty/`.
2. In `install.sh`, add the name to `CONFIGS` and a line to `target()`, e.g. `ghostty) echo "$HOME/.config/ghostty" ;;`.
3. Add a row to the table above.
