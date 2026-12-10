-- Run code & competitive programming
local run = require("util.run")

vim.api.nvim_create_user_command("Run", function(a)
  run.run({ input = a.args == "input" })
end, { nargs = "?", complete = function() return { "input" } end, desc = "Compile & run current file" })

vim.keymap.set("n", "<leader>rr", function() run.run() end, { desc = "Run file" })
vim.keymap.set("n", "<leader>ri", function() run.run({ input = true }) end, { desc = "Run file < input.txt" })
vim.keymap.set("n", "<F9>", function() run.run() end, { desc = "Run file" })

return {
  {
    "xeluxee/competitest.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    cmd = "CompetiTest",
    keys = {
      { "<leader>rt", "<cmd>CompetiTest run<cr>", desc = "Run testcases" },
      { "<leader>rT", "<cmd>CompetiTest show_ui<cr>", desc = "Show testcase results" },
      { "<leader>ra", "<cmd>CompetiTest add_testcase<cr>", desc = "Add testcase" },
      { "<leader>re", "<cmd>CompetiTest edit_testcase<cr>", desc = "Edit testcase" },
      { "<leader>rx", "<cmd>CompetiTest delete_testcase<cr>", desc = "Delete testcase" },
      { "<leader>rc", "<cmd>CompetiTest receive problem<cr>", desc = "Receive problem (Competitive Companion)" },
      { "<leader>rC", "<cmd>CompetiTest receive contest<cr>", desc = "Receive contest" },
    },
    opts = function()
      local cfg = vim.fn.stdpath("config")
      local args = vim.list_extend(vim.deepcopy(run.cxxflags), { "$(FNAME)", "-o", "$(FNOEXT)" })
      return {
        compile_command = {
          cpp = { exec = run.cxx(), args = args },
          c = { exec = run.cc(), args = { "-std=c17", "-O2", "-Wall", "-DLOCAL", "$(FNAME)", "-o", "$(FNOEXT)", "-lm" } },
        },
        run_command = {
          cpp = { exec = "./$(FNOEXT)" },
          c = { exec = "./$(FNOEXT)" },
          python = { exec = "python3", args = { "$(FNAME)" } },
          go = { exec = "go", args = { "run", "$(FNAME)" } },
          javascript = { exec = "node", args = { "$(FNAME)" } },
        },
        maximum_time = 2000,
        output_compare_method = "squish", -- ignore trailing whitespace differences
        runner_ui = { interface = "popup" },
        template_file = { cpp = cfg .. "/templates/cp.cpp", py = cfg .. "/templates/cp.py" },
        evaluate_template_modifiers = true,
        received_problems_path = "$(HOME)/cp/$(JUDGE)/$(CONTEST)/$(PROBLEM).$(FEXT)",
        received_contests_directory = "$(HOME)/cp/$(JUDGE)/$(CONTEST)",
        received_contests_problems_path = "$(PROBLEM).$(FEXT)",
        received_problems_prompt_path = false,
        received_files_extension = "cpp",
        open_received_problems = true,
        open_received_contests = true,
      }
    end,
  },
}
