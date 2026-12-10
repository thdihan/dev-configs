-- LSP servers (names are nvim-lspconfig names). mason-lspconfig installs them
-- and calls vim.lsp.enable() for each installed server automatically.
local servers = {
  -- C / C++
  "clangd",
  -- Web
  "vtsls", "eslint", "tailwindcss", "emmet_language_server", "html", "cssls", "jsonls",
  -- Python
  "basedpyright", "ruff",
  -- Go
  "gopls",
  -- Lua / misc
  "lua_ls", "yamlls", "marksman", "dockerls", "bashls",
}

-- Formatters, linters and debug adapters (mason package names)
local tools = {
  "prettierd", "stylua", "clang-format", "goimports", "gofumpt", "golangci-lint", "shfmt",
  "codelldb", "debugpy", "delve", "js-debug-adapter",
}

return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    build = ":MasonUpdate",
    opts = { ui = { border = "rounded", icons = { package_installed = "✓", package_pending = "➜", package_uninstalled = "✗" } } },
  },

  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig", -- provides default server configs (lsp/*.lua)
      "saghen/blink.cmp",
    },
    config = function()
      -- Completion capabilities for every server
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
      require("mason").setup()
      require("mason-lspconfig").setup({ ensure_installed = servers, automatic_enable = true })
    end,
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    event = "VeryLazy",
    dependencies = { "mason-org/mason.nvim" },
    opts = { ensure_installed = tools, run_on_start = true, start_delay = 3000 },
  },

  -- Lua LSP that knows about the Neovim API and your plugins
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = { library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } }, "snacks.nvim", "lazy.nvim" } },
  },

  -- JSON/YAML schemas (package.json, tsconfig, GitHub Actions, docker-compose...)
  { "b0o/SchemaStore.nvim", version = false },
}
