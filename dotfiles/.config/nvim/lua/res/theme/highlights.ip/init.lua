local M = {}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

function M.setup()
  vim.cmd("highlight clear")

  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.o.background = "dark"

  local modules = {
    require("res.theme.highlights.core"),
    require("res.theme.highlights.treesitter"),
    require("res.theme.highlights.lsp"),
  }

  for _, highlights in ipairs(modules) do
    for group, opts in pairs(highlights) do
      hi(group, opts)
    end
  end

  vim.g.colors_name = "electric-midnight"
end

return M
