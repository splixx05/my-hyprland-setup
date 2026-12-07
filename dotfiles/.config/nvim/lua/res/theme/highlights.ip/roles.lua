local M = {}

local c = require("res.theme.colors")

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

local roles = {
  UI = { fg = c.fg.main, bg = c.bg.main },
  Comments = c.tone.grey,
  Constants = c.acc.orange,
  Identifiers = c.acc.cyan,
  Members = c.acc.cyan, -- Property, Field
  Functions = c.acc.blue, -- Function, Method, Constructor
  Statements = c.acc.violet,
  Preprocessor = c.acc.orange,
  Types = c.acc.violet,
  Modules = c.acc.yellow, -- Module, Namespace, Package
  Specials = c.prim.hi,
  Diagnostics = c.bg.slate,
  LSP = c.bg.slate,
  Search = c.acc.green,
}

function M.setup()
  for group, opts in pairs(roles) do
    hi(group, opts)
  end
end

return M
