local c = require("res.theme.colors")
local get_hex = require("cokeline.hlgroups").get_hl_attr

--------- // Helper // -------------------
--------- // Filename color // -----------
local function filename(b)
  if b.is_modified and b.is_focused then
    return c.acc.violet
  elseif b.is_focused then
    return c.prim.main
  else
    return c.tone.grey
  end
end

-- // Diagnostics Logic // --
local function is_dirty(b)
  return (b.diagnostics.errors or 0) > 0 or b.is_modified
end

-- // Buffer name for NvimTree and move tab file name to right buffer // --
require("cokeline").setup({
  sidebar = {
    filetype = { "NvimTree", "neo-tree" },
    components = {
      {
        text = function(b)
          return b.filetype
        end,
        fg = c.bg.term,
        bg = function()
          return get_hex("NvimTreeNormal", "bg")
        end,
        bold = true,
      },
    },
  },
})
--------- // Helper END // ---------------

------ // Custom components // -----------
local M = {}

M.left_sep = {
  text = "",
  fg = c.prim.dark,
  bg = c.bg.term,
}
M.right_sep = {
  text = "",
  fg = c.prim.dark,
  bg = c.bg.main,
}

M.index = {
  text = function(b)
    return " " .. b.index
  end,
  bg = c.prim.dark,
}

M.icon = {
  text = function(b)
    return " " .. b.devicon.icon
  end,
  fg = function(b)
    return b.devicon.color
  end,
  bg = c.prim.dark,
}

M.filename = {
  text = function(b)
    return (" %s "):format(b.filename)
  end,
  fg = filename,
  bg = c.prim.dark,
  bold = function(b)
    return b.is_focused
  end,
  underline = function(b)
    return b.is_hovered
  end,
}

M.close = {
  text = function(b)
    return is_dirty(b) and "  " or "  "
  end,
  fg = function(b)
    return is_dirty(b) and c.acc.red
  end,
  bg = c.prim.dark,
  delete_b_on_left_click = true,
}

return M
