-- Most linting comes from LSP servers (eslint, ruff, clangd's clang-tidy, gopls/staticcheck).
-- nvim-lint covers tools without a language server.
return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufNewFile", "BufWritePost" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        go = { "golangcilint" },
      }
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("user_lint", { clear = true }),
        callback = function()
          -- only run linters whose executable is installed
          local names = vim.tbl_filter(function(name)
            local linter = lint.linters[name]
            local cmd = type(linter) == "function" and linter().cmd or (linter and linter.cmd)
            if type(cmd) == "function" then cmd = cmd() end
            return type(cmd) == "string" and vim.fn.executable(cmd) == 1
          end, lint.linters_by_ft[vim.bo.filetype] or {})
          if #names > 0 then
            lint.try_lint(names)
          end
        end,
      })
    end,
    keys = {
      { "<leader>cL", function() require("lint").try_lint() end, desc = "Run linters" },
    },
  },
}
