local icons = require("util.icons")

return {
  -- Icons (mocks nvim-web-devicons for plugins that expect it)
  {
    "echasnovski/mini.icons",
    opts = {},
    init = function()
      package.preload["nvim-web-devicons"] = function()
        require("mini.icons").mock_nvim_web_devicons()
        return package.loaded["nvim-web-devicons"]
      end
    end,
  },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function()
      return {
        options = {
          theme = "auto", -- follows the active catppuccin flavour (catppuccin-mocha)
          globalstatus = true,
          component_separators = { left = "\u{e0b5}", right = "\u{e0b7}" },
          section_separators = { left = "\u{e0b4}", right = "\u{e0b6}" },
          disabled_filetypes = { statusline = { "snacks_dashboard" } },
        },
        sections = {
          lualine_a = { { "mode", separator = { left = "\u{e0b6}" }, right_padding = 2 } },
          lualine_b = { "branch", { "diff", symbols = icons.git } },
          lualine_c = {
            { "diagnostics", symbols = { error = icons.diagnostics.Error, warn = icons.diagnostics.Warn, info = icons.diagnostics.Info, hint = icons.diagnostics.Hint } },
            { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
            { "filename", path = 1, symbols = { modified = " ●", readonly = " \u{f023}", unnamed = "" } },
          },
          lualine_x = {
            {
              function() return require("noice").api.status.mode.get() end,
              cond = function() return package.loaded["noice"] and require("noice").api.status.mode.has() end,
              color = { fg = "#f38ba8" }, -- shows "recording @q"
            },
            {
              function()
                local names = {}
                for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
                  names[#names + 1] = c.name
                end
                return #names > 0 and ("\u{f085} " .. table.concat(names, " ")) or ""
              end,
              color = { fg = "#a6adc8" },
            },
            { require("lazy.status").updates, cond = require("lazy.status").has_updates, color = { fg = "#fab387" } },
          },
          lualine_y = { "progress" },
          lualine_z = { { "location", separator = { right = "\u{e0b4}" }, left_padding = 2 } },
        },
        extensions = { "lazy", "mason", "trouble", "oil", "quickfix", "nvim-dap-ui" },
      }
    end,
  },

  -- Buffer tabs
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    keys = {
      { "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Pin buffer" },
      { "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<cr>", desc = "Close unpinned buffers" },
      { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
      { "<leader>bl", "<cmd>BufferLineCloseLeft<cr>", desc = "Close buffers to the left" },
      { "<leader>br", "<cmd>BufferLineCloseRight<cr>", desc = "Close buffers to the right" },
      { "[b", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev buffer" },
      { "]b", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
      { "[B", "<cmd>BufferLineMovePrev<cr>", desc = "Move buffer left" },
      { "]B", "<cmd>BufferLineMoveNext<cr>", desc = "Move buffer right" },
    },
    opts = function()
      local opts = {
        options = {
          mode = "buffers",
          separator_style = "slant",
          always_show_bufferline = false,
          close_command = function(n) Snacks.bufdelete(n) end,
          diagnostics = "nvim_lsp",
          diagnostics_indicator = function(_, _, diag)
            local s = {}
            if diag.error then s[#s + 1] = icons.diagnostics.Error .. diag.error end
            if diag.warning then s[#s + 1] = icons.diagnostics.Warn .. diag.warning end
            return table.concat(s, " ")
          end,
          offsets = {
            { filetype = "snacks_layout_box", text = "Explorer", highlight = "Directory", text_align = "left" },
          },
        },
      }
      -- catppuccin bufferline theme (module path changed across catppuccin versions)
      for _, mod in ipairs({ "catppuccin.special.bufferline", "catppuccin.groups.integrations.bufferline" }) do
        local ok, m = pcall(require, mod)
        if ok then
          opts.highlights = (m.get_theme or m.get)()
          break
        end
      end
      return opts
    end,
  },

  -- Command line, messages and LSP popups
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
        },
        signature = { enabled = false }, -- blink.cmp shows signatures
      },
      routes = {
        { filter = { event = "msg_show", any = { { find = "%d+L, %d+B" }, { find = "; after #%d+" }, { find = "; before #%d+" } } }, view = "mini" },
      },
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
        lsp_doc_border = true,
      },
    },
  },

  -- Keymap hints
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "helix",
      delay = 300,
      spec = {
        { "<leader>a", group = "ai (claude)", icon = "󰚩" },
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "code" },
        { "<leader>d", group = "debug" },
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>gh", group = "hunks" },
        { "<leader>L", group = "leetcode", icon = "\u{f121}" },
        { "<leader>r", group = "run / cp", icon = "\u{f04b}" },
        { "<leader>s", group = "search" },
        { "<leader>S", group = "session" },
        { "<leader>u", group = "toggle" },
        { "<leader>x", group = "diagnostics" },
        { "[", group = "prev" },
        { "]", group = "next" },
        { "g", group = "goto" },
        { "gs", group = "surround" },
      },
    },
    keys = {
      { "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Buffer keymaps" },
    },
  },

  -- Sticky function/class header at the top of the window
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = { "BufReadPost", "BufNewFile" },
    opts = { max_lines = 3, multiline_threshold = 1 },
    keys = {
      { "[x", function() require("treesitter-context").go_to_context(vim.v.count1) end, desc = "Go to context" },
    },
  },
}
