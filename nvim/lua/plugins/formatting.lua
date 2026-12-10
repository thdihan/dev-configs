return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      { "<leader>cf", function() require("conform").format({ async = true }) end, mode = { "n", "x" }, desc = "Format buffer/selection" },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        c = { "clang-format" },
        cpp = { "clang-format" },
        go = { "goimports", "gofumpt" },
        python = { "ruff_organize_imports", "ruff_format" },
        javascript = { "prettierd" },
        javascriptreact = { "prettierd" },
        typescript = { "prettierd" },
        typescriptreact = { "prettierd" },
        vue = { "prettierd" },
        svelte = { "prettierd" },
        css = { "prettierd" },
        scss = { "prettierd" },
        html = { "prettierd" },
        json = { "prettierd" },
        jsonc = { "prettierd" },
        yaml = { "prettierd" },
        markdown = { "prettierd" },
        graphql = { "prettierd" },
        sh = { "shfmt" },
        bash = { "shfmt" },
        ["_"] = { "trim_whitespace" },
      },
      default_format_opts = { lsp_format = "fallback" },
      format_on_save = function(buf)
        if not vim.g.autoformat or vim.b[buf].autoformat == false then
          return
        end
        return { timeout_ms = 1000, lsp_format = "fallback" }
      end,
      formatters = {
        -- 4-space C++ by default when the project has no .clang-format
        ["clang-format"] = { prepend_args = { "--fallback-style={BasedOnStyle: llvm, IndentWidth: 4, ColumnLimit: 100}" } },
      },
    },
    init = function()
      vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
    end,
  },
}
