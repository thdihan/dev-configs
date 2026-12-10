-- Native LSP (Neovim 0.11+): diagnostics look, and keymaps that apply when a server attaches.
-- Servers are installed by mason and enabled by mason-lspconfig (see lua/plugins/lsp.lua).
-- Per-server settings live in after/lsp/<server>.lua.

local icons = require("util.icons").diagnostics
local sev = vim.diagnostic.severity

vim.diagnostic.config({
  severity_sort = true,
  underline = true,
  update_in_insert = false,
  virtual_text = { spacing = 2, source = "if_many", prefix = "●" },
  virtual_lines = false, -- toggle with <leader>uv for a multi-line view
  float = { border = "rounded", source = true },
  signs = {
    text = {
      [sev.ERROR] = icons.Error,
      [sev.WARN] = icons.Warn,
      [sev.HINT] = icons.Hint,
      [sev.INFO] = icons.Info,
    },
  },
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if not client then
      return
    end
    local function map(mode, lhs, rhs, desc, opts)
      vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { buffer = ev.buf, desc = desc }, opts or {}))
    end

    -- Navigation (snacks picker: preview + fuzzy filtering of results)
    map("n", "gd", function() Snacks.picker.lsp_definitions() end, "Goto definition")
    map("n", "gD", function() Snacks.picker.lsp_declarations() end, "Goto declaration")
    -- nowait: fire immediately instead of waiting to see if you meant Neovim's built-in grn/grr/gra...
    map("n", "gr", function() Snacks.picker.lsp_references() end, "References", { nowait = true })
    map("n", "gI", function() Snacks.picker.lsp_implementations() end, "Goto implementation")
    map("n", "gy", function() Snacks.picker.lsp_type_definitions() end, "Goto type definition")
    map("n", "K", function() vim.lsp.buf.hover() end, "Hover docs")
    map("i", "<C-k>", function() vim.lsp.buf.signature_help() end, "Signature help")

    -- Code actions
    map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
    map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
    map("n", "<leader>cs", function() Snacks.picker.lsp_symbols() end, "Document symbols")
    map("n", "<leader>cS", function() Snacks.picker.lsp_workspace_symbols() end, "Workspace symbols")
    map("n", "<leader>cl", function() Snacks.picker.lsp_config() end, "LSP info")
    map("n", "<leader>co", function()
      vim.lsp.buf.code_action({ apply = true, context = { only = { "source.organizeImports" }, diagnostics = {} } })
    end, "Organize imports")

    -- Server-specific tweaks
    if client.name == "ruff" then
      client.server_capabilities.hoverProvider = false -- basedpyright gives richer hovers
    end
    if client.name == "clangd" then
      map("n", "<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", "Switch source/header")
    end
  end,
})
