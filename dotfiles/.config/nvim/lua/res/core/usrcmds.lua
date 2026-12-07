vim.api.nvim_create_user_command("Git", function()
  Snacks.lazygit.open()
end, {})

vim.api.nvim_create_user_command("TSInfo", function()
  local installed = require("nvim-treesitter").get_installed()
  print(table.concat(installed, "\n"))
end, {})
