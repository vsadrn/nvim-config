return {
  "saghen/blink.cmp",
  dependencies = { "rafamadriz/friendly-snippets" },
  version = "1.*",
  opts = {
    keymap = { preset = "default" },
    appearance = {
      nerd_font_variant = "mono",
    },

    completion = { documentation = { auto_show = true } },
    sources = {
      default = { "lsp", "path", "buffer" },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },

    keymap = {
      -- set to 'none' to disable the 'default' preset
      preset = "none",

      ["<Up>"] = { "select_prev", "fallback" },
      ["<Down>"] = { "select_next", "fallback" },
      ["<C-k>"] = { "select_prev", "fallback" },
      ["<C-j>"] = { "select_next", "fallback" },

      -- disable a keymap from the preset
      ["<C-e>"] = false, -- or {}

      -- show with a list of providers
      ["<C-space>"] = { function(cmp) cmp.show({ providers = { "snippets" } }) end },
      ["<C-y>"] = { "select_and_accept" },

      -- ["<C-n>"] = {
      --   function(cmp)
      --     if some_condition then return end -- runs the next command
      --     return true -- doesn't run the next command
      --   end,
      --   "select_next",
      -- },
    },
  },
  opts_extend = { "sources.default" },
}
