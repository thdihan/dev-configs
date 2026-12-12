return {
  -- Jump anywhere in a few keystrokes
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = { modes = { search = { enabled = false } } },
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash treesitter select" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote flash" },
      { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter search" },
      { "<C-s>", mode = "c", function() require("flash").toggle() end, desc = "Toggle flash search" },
    },
  },

  -- Edit directories like buffers
  {
    "stevearc/oil.nvim",
    lazy = false, -- needed so `nvim .` opens oil
    opts = {
      default_file_explorer = true,
      delete_to_trash = true,
      skip_confirm_for_simple_edits = true,
      view_options = { show_hidden = true },
      float = { padding = 4, max_width = 100 },
      keymaps = { ["q"] = "actions.close", ["<C-h>"] = false, ["<C-l>"] = false, ["<C-r>"] = "actions.refresh" },
    },
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Open parent directory (oil)" },
      { "<leader>E", function() require("oil").toggle_float() end, desc = "Oil (float)" },
    },
  },

  -- Better a/i textobjects: af/if function, ac/ic class, aa/ia argument, aq quotes, ab brackets...
  {
    "echasnovski/mini.ai",
    event = "VeryLazy",
    dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
    opts = function()
      local ai = require("mini.ai")
      return {
        n_lines = 500,
        custom_textobjects = {
          f = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),
          c = ai.gen_spec.treesitter({ a = "@class.outer", i = "@class.inner" }),
          o = ai.gen_spec.treesitter({
            a = { "@block.outer", "@conditional.outer", "@loop.outer" },
            i = { "@block.inner", "@conditional.inner", "@loop.inner" },
          }),
          t = { "<([%p%w]-)%f[^<%w][^<>]->.-</%1>", "^<.->().*()</[^/]->$" }, -- html tags
          d = { "%f[%d]%d+" }, -- digits
          g = function() -- whole buffer
            return { from = { line = 1, col = 1 }, to = { line = vim.fn.line("$"), col = math.max(vim.fn.getline("$"):len(), 1) } }
          end,
        },
      }
    end,
  },

  -- Surround: gsa (add), gsd (delete), gsr (replace) — `gs` prefix keeps `s` free for flash
  {
    "echasnovski/mini.surround",
    keys = {
      { "gsa", mode = { "n", "x" }, desc = "Add surrounding" },
      { "gsd", desc = "Delete surrounding" },
      { "gsr", desc = "Replace surrounding" },
      { "gsf", desc = "Find surrounding" },
      { "gsh", desc = "Highlight surrounding" },
    },
    opts = {
      mappings = { add = "gsa", delete = "gsd", replace = "gsr", find = "gsf", find_left = "gsF", highlight = "gsh", update_n_lines = "gsn" },
    },
  },

  -- Auto pairs
  {
    "echasnovski/mini.pairs",
    event = "InsertEnter",
    opts = {
      modes = { insert = true, command = true, terminal = false },
      skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
      skip_ts = { "string" },
      skip_unbalanced = true,
      markdown = true,
    },
    -- mini.pairs itself ignores the skip_* / markdown options above; this wrapper implements them.
    config = function(_, opts)
      local pairs = require("mini.pairs")
      pairs.setup(opts)
      local open = pairs.open
      pairs.open = function(pair, neigh_pattern)
        if vim.fn.getcmdline() ~= "" then return open(pair, neigh_pattern) end
        local o, c = pair:sub(1, 1), pair:sub(2, 2)
        local line = vim.api.nvim_get_current_line()
        local cursor = vim.api.nvim_win_get_cursor(0)
        local next = line:sub(cursor[2] + 1, cursor[2] + 1)
        local before = line:sub(1, cursor[2])

        -- Markdown code fences: typing the third ` of an opening ``` adds the closing fence below;
        -- on a closing fence it just types ` (never ````).
        if opts.markdown and o == "`" and vim.bo.filetype == "markdown" and before:match("^%s*``$") then
          local fences = 0
          for _, l in ipairs(vim.api.nvim_buf_get_lines(0, 0, cursor[1] - 1, false)) do
            if l:match("^%s*```") then fences = fences + 1 end
          end
          if fences % 2 == 1 or next ~= "" then return o end
          return "`\n```" .. vim.api.nvim_replace_termcodes("<Up>", true, true, true)
        end
        -- Don't pair when the next character is a word character, quote, bracket, etc.
        if opts.skip_next and next ~= "" and next:match(opts.skip_next) then return o end
        -- Don't pair inside strings.
        if opts.skip_ts and #opts.skip_ts > 0 then
          local ok, captures = pcall(vim.treesitter.get_captures_at_pos, 0, cursor[1] - 1, math.max(cursor[2] - 1, 0))
          for _, capture in ipairs(ok and captures or {}) do
            if vim.tbl_contains(opts.skip_ts, capture.capture) then return o end
          end
        end
        -- Don't add a closer when the line already has more closers than openers.
        if opts.skip_unbalanced and next == c and c ~= o then
          local _, n_open = line:gsub(vim.pesc(o), "")
          local _, n_close = line:gsub(vim.pesc(c), "")
          if n_close > n_open then return o end
        end
        return open(pair, neigh_pattern)
      end
    end,
  },

  -- TODO / FIXME / HACK highlighting
  {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
    keys = {
      { "]t", function() require("todo-comments").jump_next() end, desc = "Next todo" },
      { "[t", function() require("todo-comments").jump_prev() end, desc = "Prev todo" },
      { "<leader>ft", function() Snacks.picker.todo_comments() end, desc = "Find todos" },
    },
  },

  -- Pretty diagnostics / references / quickfix lists
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = { focus = true },
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Workspace diagnostics" },
      { "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer diagnostics" },
      { "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "Todos" },
      { "<leader>xs", "<cmd>Trouble symbols toggle win.position=right<cr>", desc = "Symbols outline" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list" },
      { "<leader>xl", "<cmd>Trouble lsp toggle win.position=right<cr>", desc = "LSP defs/refs" },
    },
  },

  -- Sessions per directory
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {},
    keys = {
      { "<leader>Ss", function() require("persistence").load() end, desc = "Restore session (cwd)" },
      { "<leader>Sl", function() require("persistence").load({ last = true }) end, desc = "Restore last session" },
      { "<leader>SS", function() require("persistence").select() end, desc = "Select session" },
      { "<leader>Sd", function() require("persistence").stop() end, desc = "Don't save this session" },
    },
  },

  -- Project-wide search & replace
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    opts = { headerMaxWidth = 80 },
    keys = {
      {
        "<leader>sr",
        function()
          local ext = vim.bo.buftype == "" and vim.fn.expand("%:e")
          require("grug-far").open({ prefills = { filesFilter = ext and ext ~= "" and "*." .. ext or nil } })
        end,
        mode = { "n", "x" },
        desc = "Search & replace (project)",
      },
      { "<leader>sw", function() require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>") } }) end, desc = "Replace word under cursor" },
    },
  },
}
