-- LeetCode inside Neovim: browse problems, read the description, code, run and submit.
-- Start it either way:
--   nvim leetcode.nvim     (dedicated session; quitting the menu quits nvim)
--   :Leet / <leader>Lo     (from any session; opens in its own tab, :Leet exit closes it)
local leet_arg = "leetcode.nvim"

-- Session keys only exist while leetcode.nvim is open, so they never clash with normal editing.
local session_keys = {
  { "<leader>Lm", "menu", "Menu" },
  { "<leader>Ll", "list", "Problem list" },
  { "<leader>Ld", "daily", "Daily problem" },
  { "<leader>LR", "random", "Random problem" },
  { "<leader>Lr", "run", "Run (sample testcases)" },
  { "<leader>Ls", "submit", "Submit" },
  { "<leader>Lc", "console", "Console (testcases / results)" },
  { "<leader>Li", "info", "Problem info (tags, hints)" },
  { "<leader>Lt", "tabs", "Open problems (tabs)" },
  { "<leader>Lg", "lang", "Change language" },
  { "<leader>LD", "desc", "Toggle description" },
  { "<leader>Ly", "yank", "Yank solution code" },
  { "<leader>Lb", "open", "Open in browser" },
  { "<leader>Lu", "last_submit", "Restore last submission" },
  { "<leader>Lx", "reset", "Reset to starter code" },
  { "<leader>Lq", "exit", "Exit LeetCode" },
}

return {
  {
    "kawre/leetcode.nvim",
    -- Load at startup only for `nvim leetcode.nvim`; otherwise wait for :Leet.
    lazy = vim.fn.argv(0, -1) ~= leet_arg,
    cmd = "Leet",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "folke/snacks.nvim", -- picker for problem list / tabs / language
    },
    keys = {
      { "<leader>Lo", "<cmd>Leet<cr>", desc = "Open LeetCode" },
    },
    opts = {
      arg = leet_arg,
      lang = "cpp", -- change per problem with <leader>Lg (python3, typescript, golang, ...)
      picker = { provider = "snacks-picker" },
      plugins = {
        non_standalone = true, -- allow :Leet while other files are open (uses a new tab)
      },
      description = { position = "left", width = "40%", show_stats = true },
      console = {
        open_on_runcode = true,
        size = { width = "90%", height = "75%" },
      },
      hooks = {
        enter = {
          function()
            for _, k in ipairs(session_keys) do
              vim.keymap.set("n", k[1], "<cmd>Leet " .. k[2] .. "<cr>", { desc = k[3] })
            end
          end,
        },
        leave = {
          function()
            for _, k in ipairs(session_keys) do
              pcall(vim.keymap.del, "n", k[1])
            end
          end,
        },
      },
    },
  },
}
