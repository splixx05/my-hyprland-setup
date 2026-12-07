return {
  ---------------------------------------------
  --- Base Plugins / Must Have
  ---------------------------------------------
  {
    "ibhagwan/fzf-lua",
    "christoomey/vim-tmux-navigator", -- tmux & split window navigation
    "tpope/vim-sleuth", -- auto indent of bash/python
    "nvim-tree/nvim-web-devicons",
  },

  ---------------------------------------------
  --- Dependencies
  ---------------------------------------------
  -- -- // blink.cmp
  {
    "saghen/blink.lib",
    "rafamadriz/friendly-snippets",
    -- "xzbdmw/colorful-menu.nvim", --> allready installed as plugin
  },

  -- -- // debugger
  {
    "rcarriga/nvim-dap-ui",
  },
  -- -- // cokeline
  {
    "nvim-tree/nvim-web-devicons",
    "stevearc/resession.nvim",
  },
  ---------------------------------------------
  --- Noice
  ---------------------------------------------
  {
    "MunifTanjim/nui.nvim",
  },

  ---------------------------------------------
  --- Deprecated
  ---------------------------------------------
  {
    "nvim-lua/plenary.nvim", --> cokeline; will be archived
  },
}
