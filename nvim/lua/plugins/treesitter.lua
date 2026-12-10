-- nvim-treesitter `main` branch (the maintained rewrite). Needs the `tree-sitter` CLI: brew install tree-sitter-cli
local parsers = {
  "bash", "c", "cpp", "css", "diff", "dockerfile", "go", "gomod", "gosum", "gowork", "graphql", "html",
  "javascript", "jsdoc", "json", "lua", "luadoc", "make", "markdown", "markdown_inline", "prisma", "python",
  "query", "regex", "scss", "sql", "toml", "tsx", "typescript", "vim", "vimdoc", "yaml",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      -- install missing parsers (async; no-op when already installed)
      local installed = ts.get_installed and ts.get_installed() or {}
      local missing = vim.tbl_filter(function(p) return not vim.tbl_contains(installed, p) end, parsers)
      if #missing > 0 then
        ts.install(missing)
      end

      -- start highlighting + treesitter indentation for any filetype with a parser
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
        callback = function(ev)
          local lang = vim.treesitter.language.get_lang(ev.match)
          if not lang or not pcall(vim.treesitter.start, ev.buf, lang) then
            return
          end
          if vim.treesitter.query.get(lang, "indents") then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },

  -- Treesitter textobject queries (used by mini.ai) + function/class motions
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    event = "VeryLazy",
    opts = { move = { set_jumps = true } },
    config = function(_, opts)
      require("nvim-treesitter-textobjects").setup(opts)
      local move = require("nvim-treesitter-textobjects.move")
      local maps = {
        { "]f", "goto_next_start", "@function.outer", "Next function start" },
        { "]F", "goto_next_end", "@function.outer", "Next function end" },
        { "[f", "goto_previous_start", "@function.outer", "Prev function start" },
        { "[F", "goto_previous_end", "@function.outer", "Prev function end" },
        { "]c", "goto_next_start", "@class.outer", "Next class" },
        { "[c", "goto_previous_start", "@class.outer", "Prev class" },
        { "]a", "goto_next_start", "@parameter.inner", "Next argument" },
        { "[a", "goto_previous_start", "@parameter.inner", "Prev argument" },
      }
      for _, m in ipairs(maps) do
        vim.keymap.set({ "n", "x", "o" }, m[1], function()
          -- keep native ]c/[c in diff mode
          if vim.wo.diff and m[1]:find("[cC]") then
            return vim.cmd("normal! " .. m[1])
          end
          move[m[2]](m[3], "textobjects")
        end, { desc = m[4] })
      end
    end,
  },

  -- Auto close / rename HTML & JSX tags
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },
}
