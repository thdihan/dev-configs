-- Debugging: C/C++ (codelldb), Python (debugpy), Go (delve), JS/TS (js-debug)
return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      { "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
      { "theHamsta/nvim-dap-virtual-text", opts = { virt_text_pos = "eol" } },
      "jay-babu/mason-nvim-dap.nvim",
      "leoluz/nvim-dap-go",
    },
    keys = {
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      { "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Condition: ")) end, desc = "Conditional breakpoint" },
      { "<leader>dc", function() require("dap").continue() end, desc = "Start / continue" },
      { "<leader>dC", function() require("dap").run_to_cursor() end, desc = "Run to cursor" },
      { "<leader>di", function() require("dap").step_into() end, desc = "Step into" },
      { "<leader>do", function() require("dap").step_over() end, desc = "Step over" },
      { "<leader>dO", function() require("dap").step_out() end, desc = "Step out" },
      { "<leader>dl", function() require("dap").run_last() end, desc = "Run last" },
      { "<leader>dr", function() require("dap").repl.toggle() end, desc = "Toggle REPL" },
      { "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },
      { "<leader>du", function() require("dapui").toggle() end, desc = "Toggle debug UI" },
      { "<leader>de", function() require("dapui").eval() end, desc = "Eval expression", mode = { "n", "x" } },
      { "<leader>dg", function() require("dap-go").debug_test() end, desc = "Debug Go test under cursor" },
      { "<F5>", function() require("dap").continue() end, desc = "Debug: continue" },
      { "<F10>", function() require("dap").step_over() end, desc = "Debug: step over" },
      { "<F11>", function() require("dap").step_into() end, desc = "Debug: step into" },
      { "<F12>", function() require("dap").step_out() end, desc = "Debug: step out" },
    },
    config = function()
      local dap, dapui = require("dap"), require("dapui")

      -- Signs
      vim.api.nvim_set_hl(0, "DapStoppedLine", { default = true, link = "Visual" })
      local signs = {
        DapBreakpoint = { "\u{f111} ", "DiagnosticError" },
        DapBreakpointCondition = { "\u{f059} ", "DiagnosticWarn" },
        DapBreakpointRejected = { "\u{f06a} ", "DiagnosticError" },
        DapLogPoint = { ".>", "DiagnosticInfo" },
        DapStopped = { "󰁕 ", "DiagnosticWarn", "DapStoppedLine" },
      }
      for name, s in pairs(signs) do
        vim.fn.sign_define(name, { text = s[1], texthl = s[2], linehl = s[3], numhl = s[3] })
      end

      -- UI opens/closes with the session
      dapui.setup()
      dap.listeners.after.event_initialized.dapui = function() dapui.open() end
      dap.listeners.before.event_terminated.dapui = function() dapui.close() end
      dap.listeners.before.event_exited.dapui = function() dapui.close() end

      -- codelldb + debugpy adapters/configs via mason-nvim-dap defaults
      require("mason-nvim-dap").setup({
        automatic_installation = false, -- mason-tool-installer handles installs
        handlers = {
          function(config) require("mason-nvim-dap").default_setup(config) end,
          delve = function() end, -- nvim-dap-go below
          js = function() end, -- configured below
        },
      })

      -- C/C++: compile current file with -g and debug it
      for _, lang in ipairs({ "c", "cpp" }) do
        dap.configurations[lang] = dap.configurations[lang] or {}
        table.insert(dap.configurations[lang], 1, {
          name = "Debug current file (auto-build)",
          type = "codelldb",
          request = "launch",
          program = function() return require("util.run").build_debug() or dap.ABORT end,
          cwd = "${fileDirname}",
          stopOnEntry = false,
          stdio = function()
            local input = vim.fn.expand("%:p:h") .. "/input.txt"
            return vim.fn.filereadable(input) == 1 and { input, nil, nil } or nil
          end,
        })
      end

      -- Go
      require("dap-go").setup()

      -- JavaScript / TypeScript (Node)
      dap.adapters["pwa-node"] = {
        type = "server",
        host = "localhost",
        port = "${port}",
        executable = { command = "js-debug-adapter", args = { "${port}" } },
      }
      for _, lang in ipairs({ "javascript", "typescript", "javascriptreact", "typescriptreact" }) do
        dap.configurations[lang] = {
          { type = "pwa-node", request = "launch", name = "Launch current file (node)", program = "${file}", cwd = "${workspaceFolder}", sourceMaps = true },
          { type = "pwa-node", request = "attach", name = "Attach to process", processId = require("dap.utils").pick_process, cwd = "${workspaceFolder}", sourceMaps = true },
        }
      end
    end,
  },
}
