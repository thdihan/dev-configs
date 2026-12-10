-- snacks.nvim: picker, explorer, dashboard, notifications, terminal, lazygit, indent guides, zen...
return {
  {
    "folke/snacks.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      bigfile = { enabled = true },
      quickfile = { enabled = true },
      input = { enabled = true },
      notifier = { enabled = true, timeout = 3000, style = "compact" },
      scope = { enabled = true },
      words = { enabled = true }, -- highlight other references of the word under cursor
      statuscolumn = { enabled = true },
      indent = { enabled = true, animate = { enabled = true, duration = { step = 15, total = 250 } } },
      scroll = { enabled = false },
      explorer = { enabled = true, replace_netrw = false }, -- oil handles `nvim .`
      picker = {
        enabled = true,
        layout = { preset = "telescope" },
        matcher = { frecency = true },
        sources = {
          explorer = { layout = { layout = { position = "left" } }, auto_close = false },
          files = { hidden = true },
          grep = { hidden = true },
        },
      },
      terminal = { win = { style = "terminal" } },
      lazygit = { configure = true }, -- lazygit picks up catppuccin colors
      zen = { toggles = { dim = false } },
      dashboard = {
        enabled = true,
        preset = {
          header = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
          keys = {
            { icon = "\u{f002} ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = "\u{f15b} ", key = "n", desc = "New File", action = ":ene | startinsert" },
            { icon = "\u{f422} ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = "\u{f1da} ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            { icon = "\u{f503} ", key = "p", desc = "Projects", action = ":lua Snacks.picker.projects()" },
            { icon = "\u{f0c7} ", key = "s", desc = "Restore Session", section = "session" },
            { icon = "\u{f013} ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
            { icon = "\u{f121} ", key = "L", desc = "LeetCode", action = ":Leet" },
            { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
            { icon = "\u{f487} ", key = "m", desc = "Mason", action = ":Mason" },
            { icon = "\u{f426} ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
        sections = {
          { section = "header" },
          { section = "keys", gap = 1, padding = 1 },
          { icon = "\u{f1da} ", title = "Recent Files", section = "recent_files", cwd = true, indent = 2, padding = 1 },
          { section = "startup" },
        },
      },
    },
    keys = {
      -- Find
      { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart find files" },
      { "<leader>ff", function() Snacks.picker.files() end, desc = "Find files" },
      { "<leader>fg", function() Snacks.picker.grep() end, desc = "Live grep" },
      { "<leader>fw", function() Snacks.picker.grep_word() end, desc = "Grep word / selection", mode = { "n", "x" } },
      { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
      { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent files" },
      { "<leader>fh", function() Snacks.picker.help() end, desc = "Help pages" },
      { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
      { "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Config files" },
      { "<leader>fp", function() Snacks.picker.projects() end, desc = "Projects" },
      { "<leader>fd", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer diagnostics" },
      { "<leader>fD", function() Snacks.picker.diagnostics() end, desc = "Workspace diagnostics" },
      { "<leader>fs", function() Snacks.picker.lines() end, desc = "Search in buffer" },
      { "<leader>fu", function() Snacks.picker.undo() end, desc = "Undo history" },
      { "<leader>fn", function() Snacks.picker.notifications() end, desc = "Notification history" },
      { "<leader>f:", function() Snacks.picker.command_history() end, desc = "Command history" },
      { "<leader>fC", function() Snacks.picker.colorschemes() end, desc = "Colorschemes" },
      { "<leader>fR", function() Snacks.picker.resume() end, desc = "Resume last picker" },
      { "<leader>:", function() Snacks.picker.commands() end, desc = "Commands" },
      -- Explorer
      { "<leader>e", function() Snacks.explorer() end, desc = "File explorer" },
      -- Git
      { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
      { "<leader>gl", function() Snacks.lazygit.log() end, desc = "Lazygit log" },
      { "<leader>gf", function() Snacks.picker.git_log_file() end, desc = "File history" },
      { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git status" },
      { "<leader>gB", function() Snacks.gitbrowse() end, desc = "Open in browser", mode = { "n", "x" } },
      -- Buffers
      { "<leader>bd", function() Snacks.bufdelete() end, desc = "Delete buffer" },
      -- Terminal (<C-/> is sent as <C-_> by many terminals)
      { "<C-/>", function() Snacks.terminal() end, desc = "Toggle terminal", mode = { "n", "t" } },
      { "<C-_>", function() Snacks.terminal() end, desc = "which_key_ignore", mode = { "n", "t" } },
      -- Misc
      { "<leader>uz", function() Snacks.zen() end, desc = "Zen mode" },
      { "<leader>uZ", function() Snacks.zen.zoom() end, desc = "Zoom window" },
      { "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss notifications" },
      { "<leader>cR", function() Snacks.rename.rename_file() end, desc = "Rename file (LSP aware)" },
      { "]]", function() Snacks.words.jump(vim.v.count1) end, desc = "Next reference" },
      { "[[", function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev reference" },
    },
    init = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        callback = function()
          -- Toggles (show state in which-key)
          Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
          Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
          Snacks.toggle.option("relativenumber", { name = "Relative number" }):map("<leader>uL")
          Snacks.toggle.diagnostics():map("<leader>ud")
          Snacks.toggle.inlay_hints():map("<leader>uh")
          Snacks.toggle.treesitter():map("<leader>uT")
          Snacks.toggle.indent():map("<leader>ug")
          Snacks.toggle({
            name = "Diagnostic virtual lines",
            get = function() return vim.diagnostic.config().virtual_lines ~= false end,
            set = function(on)
              vim.diagnostic.config({ virtual_lines = on and { current_line = true } or false, virtual_text = not on and { spacing = 2, prefix = "●" } or false })
            end,
          }):map("<leader>uv")
          Snacks.toggle({
            name = "Format on save",
            get = function() return vim.g.autoformat end,
            set = function(on) vim.g.autoformat = on end,
          }):map("<leader>uf")
        end,
      })
    end,
  },
}
