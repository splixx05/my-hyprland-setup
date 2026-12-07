require("blink.cmp").setup({
  keymap = {
    preset = "default",
    ["<C-CR>"] = { "select_and_accept" },
  },

  cmdline = {
    keymap = {
      ["<Tab>"] = { "show", "accept" },
    },
    completion = { ghost_text = { enabled = false } },
  },

  appearance = {
    nerd_font_variant = "mono",
  },
  completion = {
    ghost_text = {
      enabled = false, -- Autosuggestion like function
    },
    accept = { auto_brackets = { enabled = true } },
    list = { selection = { preselect = false, auto_insert = false } },
    menu = {
      border = "rounded",
      draw = {
        columns = {
          { "label", "label_description", gap = 1 },
          { "kind_icon" },
          { "kind" },
        },
        treesitter = { "lsp" },

        components = {
          label = {
            text = function(ctx)
              return require("colorful-menu").blink_components_text(ctx)
            end,

            highlight = function(ctx)
              return require("colorful-menu").blink_components_highlight(ctx)
            end,
          },
        },
      },
    },

    documentation = {
      auto_show = true,
      window = {
        border = "rounded",
      },
    },
  },

  sources = {
    default = {
      "lsp",
      "path",
      "snippets",
      "buffer",
    },
  },
  snippets = { preset = "default" },
  fuzzy = {
    implementation = "rust",
  },
})
