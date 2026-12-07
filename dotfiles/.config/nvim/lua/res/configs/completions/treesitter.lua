local configs = require("nvim-treesitter")

configs.setup({
  ensure_installed = {
    "html",
    "css",
    "ecma",
    "typescript",
    "lua",
    "yaml",
    "toml",
    "zsh",
    "bash",
    "python",
    "json",
    "markdown_oxide",
  },
  auto_install = true,
  highlight = {
    enable = true,
  },
  indent = {
    enable = true,
  },
})
