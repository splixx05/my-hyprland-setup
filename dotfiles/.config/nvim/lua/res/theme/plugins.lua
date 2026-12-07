local c = require("res.theme.colors")

M = {}

-- =========================================================
-- 🧠 Helper
-- =========================================================
local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end
------------------------------------------------------------

local highlights = {
  --------------------------------------
  -- Dashboard
  --------------------------------------
  SnacksDashboardHeader = { fg = c.prim.main, bg = "NONE" },
  SnacksDashboardKey = { fg = c.acc.cyan, bg = "NONE" },
  SnacksDashboardIcon = { fg = c.prim.cyan, bg = "NONE" },
  SnacksDashboardDesc = { fg = c.prim.deep, bg = "NONE" },
  SnacksDashboardDir = { fg = c.prim.deep, bg = "NONE" },
  SnacksDashboardFile = { fg = c.acc.cyan, bg = "NONE" },
  SnacksDashboardTitle = { fg = c.acc.violet, bg = "NONE" },

  -- // File Picker
  SnacksPickerDir = { fg = c.prim.deep, bg = "NONE" },
  SnacksPickerDirectory = { fg = c.acc.cyan, bg = "NONE" },
  SnacksPickerPathHidden = { fg = c.prim.deep, bg = "NONE" },
  SnacksPickerLink = { fg = c.acc.violet, bg = "NONE" },
  SnacksPickerFile = { fg = c.fg.main, bg = "NONE" },
  SnacksPickerTitle = { fg = c.acc.violet, bg = "NONE" },
  SnacksPickerBorder = { fg = c.prim.main, bg = "NONE" },

  --------------------------------------
  -- Wich Key
  --------------------------------------
  WhichKey = { fg = c.prim.main, bg = "NONE" },
  WhichKeyBorder = { fg = c.prim.main, bg = "NONE" },
  WhichKeyDesc = { fg = c.fg.main, bg = "NONE" },
  WhichKeyGroup = { fg = c.fg.main, bg = "NONE" },
  WhichKeyIconAzure = { fg = c.prim.main, bg = "NONE" },
  WhichKeyIconBlue = { fg = c.acc.blue, bg = "NONE" },
  WhichKeyIconCyan = { fg = c.acc.cyan, bg = "NONE" },
  WhichKeyIconGrey = { fg = c.tone.grey, bg = "NONE" },
  WhichKeyIconOrange = { fg = c.acc.orange, bg = "NONE" },
  WhichKeyIconPurple = { fg = c.acc.violet, bg = "NONE" },
  WhichKeyIconRed = { fg = c.acc.red, bg = "NONE" },
  WhichKeyIconYellow = { fg = c.acc.yellow, bg = "NONE" },
  WhichKeyNormal = { fg = c.fg.main, bg = "NONE" },
  WhichKeySeparator = { fg = c.acc.violet, bg = "NONE" },
  WhichKeyTitle = { fg = c.acc.violet, bg = "NONE" },
  WhichKeyValue = { fg = c.acc.magenta, bg = "NONE" },

  --------------------------------------
  -- Telescope
  --------------------------------------
  TelescopeBorder = { fg = c.prim.main, bg = "NONE" },
  TelescopePromptBorder = { fg = c.prim.main, bg = "NONE" },
  TelescopePromptTitle = { fg = c.acc.violet, bg = "NONE" },
  TelescopePreviewTitle = { fg = c.acc.violet, bg = "NONE" },
  TelescopeResultsTitle = { fg = c.acc.violet, bg = "NONE" },
  TelescopeMatching = { fg = c.acc.green, bg = "NONE", bold = true },
  TelescopeFile = { fg = c.acc.green, bg = "NONE", bold = true },
  --------------------------------------
  -- Blink CMP
  --------------------------------------
  BlinkCmpMenuBorder = { link = "PmenuBorder" },
  BlinkCmpDoc = { link = "Pmenu" },
  BlinkCmpDocBorder = { link = "PmenuBorder" },
  --------------------------------------
  -- LSP
  --------------------------------------
  LspReferenceRead = { fg = c.prim.main, bg = c.prim.dark },

  --------------------------------------
  -- Mason
  --------------------------------------
  MasonHeader = { fg = c.prim.main, bg = c.bg.main },
  MasonMuted = { fg = c.acc.red, bg = c.bg.main },
  MasonHighlight = { fg = c.acc.green, bg = c.bg.main },
  MasonHeading = { fg = c.prim.main, bg = c.bg.main },
  MasonMutedBlock = { fg = c.prim.deep, bg = c.prim.dark },
  MasonHighlightBlockBold = { fg = c.acc.cyan, bg = c.prim.dark },

  --------------------------------------
  -- CheckHealth
  --------------------------------------
  helpCommand = { fg = c.prim.main, bg = c.bg.main },
  helpHeader = { fg = c.acc.violet, bg = c.bg.main },
  DiagnosticOk = { fg = c.acc.green, bg = c.bg.main },
}

-- =========================================================
-- 🚀 SETUP
-- =========================================================
function M.apply()
  for group, opts in pairs(highlights) do
    hi(group, opts)
  end
end

return M
