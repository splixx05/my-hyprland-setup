-- =========================================================
-- Import Setup, Helpers & Colors
-- =========================================================
local lualine = require("lualine")
local colors = require("res.theme.colors")
local lualine_helpers = require("res.utils.lualine_helpers")

-- =========================================================
-- Helper Setup
-- =========================================================
vim.api.nvim_set_hl(0, "StatuslineBug", { fg = colors.acc.red, bg = colors.prim.dark })
vim.api.nvim_set_hl(0, "StatuslineNote", { fg = colors.acc.orange, bg = colors.prim.dark })

local conditions = {
  buffer_not_empty = function()
    return vim.fn.empty(vim.fn.expand("%:t")) ~= 1
  end,
  hide_in_width = function()
    return vim.fn.winwidth(0) > 80
  end,
  check_git_workspace = function()
    local filepath = vim.fn.expand("%:p:h")
    local gitdir = vim.fn.finddir(".git", filepath .. ";")
    return gitdir and #gitdir > 0 and #gitdir < #filepath
  end,
}

-- =========================================================
-- Main Config
-- =========================================================
local config = {
  options = {
    disabled_filetypes = { "snacks_dashboard" },
    component_separators = "  ",
    section_separators = "  ",
    theme = {
      normal = { c = { fg = colors.fg.main, bg = colors.prim.dark } },
      inactive = { c = { fg = colors.fg.main, bg = colors.prim.dark } },
    },
  },
  sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_y = {},
    lualine_z = {},
    lualine_c = {},
    lualine_x = {},
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_y = {},
    lualine_z = {},
    lualine_c = {},
    lualine_x = {},
  },
}

-- Inserts a component in lualine_c at left section
local function ins_left(component)
  table.insert(config.sections.lualine_c, component)
end

-- Inserts a component in lualine_x at right section
local function ins_right(component)
  table.insert(config.sections.lualine_x, component)
end

-- -- // Left Section // -- --
ins_left({
  function()
    return " "
  end,
  color = { fg = colors.acc.white },
  padding = { left = 0, right = 1 },
})

ins_left({
  function()
    local mode_icons = {
      n = "󱣱 ", -- Normal
      i = " ", -- Insert
      v = " ", -- Visual
      V = " ", -- Visual line
      c = "", -- Command
      s = "a", -- Select
      S = " ", -- Select line
    }
    return mode_icons[vim.fn.mode()]
  end,
  color = function()
    local mode_color = {
      n = colors.acc.cyan,
      i = colors.acc.green,
      v = colors.acc.violet,
      V = colors.acc.violet,
      c = colors.acc.magenta,
      s = colors.acc.orange,
      S = colors.acc.orange,
    }
    return { fg = mode_color[vim.fn.mode()] }
  end,
  padding = { right = 1 },
})

ins_left({
  "diagnostics",
  sources = { "nvim_diagnostic" },
  symbols = { error = " ", warn = " ", info = " " },
  diagnostics_color = {
    error = { fg = colors.acc.red },
    warn = { fg = colors.acc.yellow },
    info = { fg = colors.acc.blue },
  },
})

ins_left({
  lualine_helpers.build_status_section({
    {
      words = { "bug", "fix", "fixme" },
      icon = " ",
      hl = "StatuslineBug",
    },
    {
      words = { "test", "todo", "note" },
      icon = " ",
      hl = "StatuslineNote",
    },
  }),
})

-- Insert mid section. You can make any number of sections in neovim :)
-- for lualine it's any number greater then 2
ins_left({
  function()
    return "%="
  end,
})

ins_left({
  "filename",
  file_status = true,
  symbols = {
    modified = " ",
    readonly = " ",
  },
  cond = conditions.buffer_not_empty,
  color = function()
    if vim.bo.modified then
      return { fg = colors.acc.violet, gui = "bold" }
    else
      return { fg = colors.acc.cyan, gui = "bold" }
    end
  end,
})

ins_left({
  function()
    local msg = "No Active Lsp"
    local buf_ft = vim.api.nvim_get_option_value("filetype", { buf = 0 })
    local clients = vim.lsp.get_clients()
    if next(clients) == nil then
      return msg
    end
    for _, client in ipairs(clients) do
      local filetypes = client.config.filetypes
      if filetypes and vim.fn.index(filetypes, buf_ft) ~= -1 then
        return client.name
      end
    end
    return msg
  end,
  icon = " :",
  color = { fg = colors.fg.main, gui = "bold" },
})

-- -- // Right Section // -- --
ins_right({
  "branch",
  icon = "",
  color = { fg = colors.acc.green, gui = "bold" },
})

ins_right({
  "diff",
  symbols = { added = " ", modified = "󰝤 ", removed = " " },
  diff_color = {
    added = { fg = colors.acc.green },
    modified = { fg = colors.acc.orange },
    removed = { fg = colors.acc.red },
  },
  cond = conditions.hide_in_width,
})

ins_right({ "location", color = { fg = colors.fg.main } })
ins_right({ "progress", color = { fg = colors.prim.main } })

ins_right({
  function()
    return " "
  end,
  color = { fg = colors.fg.main },
  padding = { left = 1 },
})

lualine.setup(config)
