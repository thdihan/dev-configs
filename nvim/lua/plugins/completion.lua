return {
  {
    "saghen/blink.cmp",
    version = "1.*", -- prebuilt Rust fuzzy matcher
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      -- no completion popup in search/replace panes or oil's file listing
      enabled = function()
        return not vim.tbl_contains({ "grug-far", "oil" }, vim.bo.filetype)
          and vim.bo.buftype ~= "prompt"
          and vim.b.completion ~= false
      end,
      -- <CR> accept · <C-j>/<C-k> or <Tab>/<S-Tab> navigate · <C-Space> open/docs · <C-e> close
      keymap = {
        preset = "enter",
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_prev", "fallback" }, -- falls back to signature help mapping when menu is closed
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<C-b>"] = { "scroll_documentation_up", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      },
      appearance = { nerd_font_variant = "mono" },
      completion = {
        list = {
          selection = {
            -- In prose (markdown, text, commit messages) nothing is preselected, so <CR> is a plain
            -- newline unless you pick an item with <Tab>/<C-j> first. In code, <CR> accepts the top item.
            preselect = function()
              return not vim.tbl_contains({ "markdown", "text", "gitcommit" }, vim.bo.filetype)
            end,
            auto_insert = false,
          },
        },
        accept = { auto_brackets = { enabled = true } },
        menu = {
          border = "rounded",
          draw = {
            treesitter = { "lsp" },
            columns = { { "kind_icon" }, { "label", "label_description", gap = 1 }, { "source_name" } },
          },
        },
        documentation = { auto_show = true, auto_show_delay_ms = 200, window = { border = "rounded" } },
        ghost_text = { enabled = true },
      },
      signature = { enabled = true, window = { border = "rounded" } },
      sources = {
        default = { "lazydev", "lsp", "path", "snippets", "buffer" },
        providers = {
          lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
        },
      },
      cmdline = { completion = { menu = { auto_show = true } } },
      fuzzy = { implementation = "prefer_rust_with_warning" },
    },
    opts_extend = { "sources.default" },
  },
}
