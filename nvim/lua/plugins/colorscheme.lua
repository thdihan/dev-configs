return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = false, -- set true if your terminal has a background image/blur
      term_colors = true,
      dim_inactive = { enabled = false },
      styles = { comments = { "italic" }, keywords = { "italic" }, conditionals = { "italic" } },
      float = { transparent = false, solid = false },
      integrations = {
        blink_cmp = { style = "bordered" },
        snacks = { enabled = true },
        gitsigns = true,
        diffview = true,
        flash = true,
        grug_far = true,
        mason = true,
        mini = { enabled = true },
        noice = true,
        which_key = true,
        treesitter_context = true,
        lsp_trouble = true,
        dap = true,
        dap_ui = true,
        native_lsp = {
          enabled = true,
          underlines = {
            errors = { "undercurl" },
            hints = { "undercurl" },
            warnings = { "undercurl" },
            information = { "undercurl" },
          },
        },
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
