return {
  ---------------------------------------------
  --- Which-Key
  ---------------------------------------------
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
    },
  },
  ---------------------------------------------
  --- Persistence
  ---------------------------------------------
  {
    "folke/persistence.nvim",
    event = "BufReadPre", -- this will only start session saving when an actual file was opened
    opts = {
      dir = vim.fn.stdpath("state") .. "/sessions/", -- directory where session files are saved
      need = 1, -- Set to 0 to always save
      branch = true, -- use git branch to save session
    },
  },
  ---------------------------------------------
  --- Yazi
  ---------------------------------------------
  {
    "mikavilpas/yazi.nvim",
    event = "VeryLazy",
    config = function()
      require("res.configs.workflow.yazi")
    end,
  },
  ---------------------------------------------
  --- Obsidian
  ---------------------------------------------
  {
    "obsidian-nvim/obsidian.nvim",
    version = "*", -- use latest release, remove to use latest commit
    ft = "markdown",
    opts = {
      legacy_commands = false,
      workspaces = {
        {
          name = "buf-parent",
          path = function()
            return assert(vim.fs.dirname(vim.api.nvim_buf_get_name(0)))
          end,
        },
      },
    },
  },
  ---------------------------------------------
  --- Ollama
  ---------------------------------------------
  {
    "nomnivore/ollama.nvim",
    cmd = { "Ollama", "OllamaModel", "OllamaServe", "OllamaServeStop" },
    opts = {},
  },
  ---------------------------------------------
  --- Chezmoi
  ---------------------------------------------
  {
    "xvzc/chezmoi.nvim",
    config = function()
      require("res.configs.workflow.chezmoi")
    end,
  },
}
