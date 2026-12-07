-- -- // Initial
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- -- // Opts & Plugins
require("res.lazy")
require("res.core")

-- -- // Theme
require("res.theme.core").setup()
require("res.theme.plugins").apply()
