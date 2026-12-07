return {
  ---------------------------------------------
  --- Cockeline
  ---------------------------------------------
  {
    "willothy/nvim-cokeline",
    config = function()
      local components = require("res.configs.ui.cokeline")
      require("cokeline").setup({
        components = {
          components.left_sep,
          components.index,
          components.icon,
          components.filename,
          components.close,
          components.right_sep,
        },
      })
    end,
  },
  ---------------------------------------------
  --- Lualine
  ---------------------------------------------
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require("res.configs.ui.lualine")
    end,
    event = "VeryLazy",
  },
  ---------------------------------------------
  --- Noice
  ---------------------------------------------
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    config = function()
      require("res.configs.ui.noice")
    end,
  },
  ---------------------------------------------
  --- Snacks
  ---------------------------------------------
  {
    "folke/snacks.nvim",
    priority = 1000,
    config = function()
      require("res.configs.ui.snacks")
    end,
  },
  ---------------------------------------------
  --- Colorful-Menu
  ---------------------------------------------
  {
    "xzbdmw/colorful-menu.nvim",
    config = function()
      require("res.configs.ui.colormenu")
    end,
  },
  ---------------------------------------------
  --- Colorizer
  ---------------------------------------------
  {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    config = function()
      require("res.configs.ui.colorizer")
    end,
  },
  ---------------------------------------------
  --- TODO Comment
  ---------------------------------------------
  {
    "folke/todo-comments.nvim",
    config = function()
      require("res.configs.ui.todo-comments")
    end,
  },
}
