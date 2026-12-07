return {
  ---------------------------------------------
  --- Mason
  ---------------------------------------------
  {
    "mason-org/mason.nvim",
    opts = {
      firewall = {
        enabled = true,
        auto_managed = true,
      },
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },
  ---------------------------------------------
  --- LSP Config
  ---------------------------------------------
  {
    "neovim/nvim-lspconfig",
    config = function()
      require("res.configs.ide.lsp-config")
    end,
  },
  ---------------------------------------------
  --- Trouble
  ---------------------------------------------
  {
    "folke/trouble.nvim",
    opts = {},
    cmd = "Trouble",
  },
  ---------------------------------------------
  --- Linting
  ---------------------------------------------
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("res.configs.ide.linting")
    end,
  },
  ---------------------------------------------
  --- Formatting
  ---------------------------------------------
  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("res.configs.ide.formatting")
    end,
  },
  ---------------------------------------------
  --- Debugger
  ---------------------------------------------
  {
    "mfussenegger/nvim-dap",
    config = function()
      require("res.configs.ide.debugger")
    end,
  },
}
