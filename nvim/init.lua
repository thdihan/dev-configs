-- ┌──────────────────────────────────────────┐
-- │  Neovim config — requires Neovim >= 0.11  │
-- └──────────────────────────────────────────┘
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
require("config.lsp")
