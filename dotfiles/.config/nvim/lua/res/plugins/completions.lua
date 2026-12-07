return {
  ---------------------------------------------
  --- Blink
  ---------------------------------------------
  {
    "saghen/blink.cmp",
    build = function()
      require("blink.cmp").build():pwait()
    end,
    config = function()
      require("res.configs.completions.blink")
    end,
  },
  ---------------------------------------------
  --- Autopairs
  ---------------------------------------------
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  },
  ---------------------------------------------
  --- Autotag
  ---------------------------------------------
  {
    "windwp/nvim-ts-autotag",
    config = function()
      require("res.configs.completions.autotag")
    end,
  },
  ---------------------------------------------
  --- Comment
  ---------------------------------------------
  {
    "numToStr/Comment.nvim",
    opts = {},
  },
  ---------------------------------------------
  --- TreeSitter
  ---------------------------------------------
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("res.configs.completions.treesitter")
    end,
  },
  ---------------------------------------------
  --- Webtool
  ---------------------------------------------
  {
    "ray-x/web-tools.nvim",
    opts = {},
    config = function()
      require("res.configs.completions.webtool")
    end,
  },
}
