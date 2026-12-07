local M = {}

-- =========================================================
-- 🎨 PALETTE SECTION —
-- =========================================================
local c = require("res.theme.colors")

-- =========================================================
-- 🫵 ROLES DEFINITION
-- =========================================================
local roles = {
  UI = {
    Normal = { fg = c.fg.main, bg = c.bg.main },
    Dimmed = { fg = c.ui.dimmed, bg = c.bg.main },
    Titles = { fg = c.ui.title, bg = c.bg.main, bold = true },
    Borders = { fg = c.ui.border, bg = c.bg.main },
    Highlights = { fg = c.ui.highlighted, bg = c.ui.dimmed, bold = true },
  },
  msg = {
    error = c.acc.red,
    warn = c.acc.orange,
    info = c.acc.blue,
    hint = c.acc.cyan,
  },
  Comments = c.ui.dimmed,
  Specials = c.ui.highlighted,
  Diagnostics = c.ui.dimmed,
  Constants = c.alt.orange,
  Identifiers = c.acc.cyan,
  Members = c.acc.cyan, -- Property, Field
  Functions = c.acc.blue, -- Function, Method, Constructor
  Statements = c.acc.violet,
  Preprocessor = c.acc.orange,
  Types = c.acc.violet,
  Modules = c.acc.yellow, -- Module, Namespace, Package
  Search = c.acc.green,
}

-- =========================================================
-- 🧠 Helper
-- =========================================================
local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- =========================================================
-- 🎨 HIGHLIGHTS SECTION —
-- =========================================================
local highlights = {
  -- UI / Editor
  Normal = roles.UI.Normal,
  NormalNC = roles.UI.Normal,
  NormalFloat = roles.UI.Normal,
  FloatBorder = roles.UI.Borders,
  FloatTitle = roles.UI.Titles,
  FloatFooter = roles.UI.Dimmed,

  Pmenu = { link = "NormalFloat" },
  PmenuExtra = { link = "Pmenu" },
  PmenuKind = roles.UI.Titles,
  PmenuBorder = roles.UI.Borders,
  PmenuSel = roles.UI.Highlights,
  PmenuSbar = { fg = c.acc.red },
  PmenuThumb = { bg = c.prim.main },
  WildMenu = { fg = c.acc.red, bg = c.acc.cyan },

  Cursor = {},
  CursorLine = { bg = c.bg.main },
  CursorLineNr = roles.UI.Borders,
  LineNr = roles.UI.Dimmed,
  Visual = roles.UI.Highlights,
  Title = roles.UI.Titles,
  Underlined = { underline = true },

  Search = { fg = roles.Search },
  Substitute = { fg = roles.Search },
  IncSearch = { fg = roles.Search },
  MatchParen = { fg = roles.Search },
  Folded = roles.UI.Highlights,

  SignColumn = {},
  ColorColumn = {},
  StatusLine = {},
  StatusLineNC = {},
  StatusLineTerm = {},
  StatusLineTermNC = {},
  VertSplit = {},
  TabLineFill = {},

  -- Messages
  MsgArea = { fg = roles.Search },
  MoreMsg = { fg = roles.msg.info },
  Question = { fg = roles.msg.hint },
  WarningMsg = { fg = roles.msg.warn },
  ErrorMsg = { fg = roles.msg.error },

  -- Diagnostics
  DiagnosticError = { fg = roles.msg.error },
  DiagnosticWarn = { fg = roles.msg.warn },
  DiagnosticInfo = { fg = roles.msg.info },
  DiagnosticHint = { fg = roles.msg.hint },

  -- Diff
  DiffAdd = { bg = roles.msg.warn },
  DiffDelete = { bg = roles.msg.error },
  DiffChange = { bg = roles.msg.info },

  -- Comments
  Comment = { fg = roles.Comments, italic = true },
  Todo = { fg = roles.Comments, bold = true },

  -- Constants
  Constant = { fg = roles.Constants },
  String = { fg = roles.Constants },
  Character = { fg = roles.Constants },
  Number = { fg = roles.Constants },
  Float = { fg = roles.Constants },
  Boolean = { fg = roles.Constants },
  Null = { fg = roles.Constants },

  -- Identifiers
  Identifier = { fg = roles.Identifiers },
  Builtin = { fg = roles.Identifiers },
  Variable = { fg = roles.Identifiers },
  File = { fg = roles.Identifiers },

  -- Functions
  Function = { fg = roles.Functions },
  Method = { fg = roles.Functions },

  -- Members
  Member = { fg = roles.Members },
  Parameter = { fg = roles.Members },
  Property = { fg = roles.Members },
  Field = { fg = roles.Members },

  -- Statements
  Statement = { fg = roles.Statements },
  Conditional = { fg = roles.Statements },
  Repeat = { fg = roles.Statements },
  Label = { fg = roles.Statements },
  Operator = { fg = roles.Statements },
  Keyword = { fg = roles.Statements, italic = true },
  Exception = { fg = roles.Statements },
  Event = { fg = roles.Statements },

  -- Preprocessor
  PreProc = { fg = roles.Preprocessor },
  Include = { fg = roles.Preprocessor },
  Define = { fg = roles.Preprocessor },
  Macro = { fg = roles.Preprocessor },
  Error = { fg = roles.Preprocessor },

  -- Types
  Type = { fg = roles.Types },
  StorageClass = { fg = roles.Types },
  Structure = { fg = roles.Types },
  Typedef = { fg = roles.Types },
  Delimiter = { fg = roles.Types },
  Constructor = { fg = roles.Types },

  Class = { fg = roles.Types },
  Struct = { fg = roles.Types },
  Enum = { fg = roles.Types },
  Array = { fg = roles.Types },
  Object = { fg = roles.Types },
  Key = { fg = roles.Types },

  -- Modules
  Module = { fg = roles.Modules },
  Namespace = { fg = roles.Modules },
  Package = { fg = roles.Modules },

  -- Specials
  Special = { fg = roles.Specials },
  SpecialChar = { fg = roles.Specials },
  Tag = { fg = roles.Specials },
  SpecialComment = { fg = roles.Specials },
  Debug = { fg = roles.Specials },

  -- LSP
  LspReferenceText = { bg = roles.LSP },
  LspReferenceRead = { bg = roles.LSP },
  LspReferenceWrite = { bg = roles.LSP },

  -- Treesitter ------------------------------

  -- Operators, Punctuation & Types
  ["@number"] = { link = "Number" },
  ["@type"] = { link = "Type" },
  ["@type.builtin"] = { link = "Type" },
  ["@type.definition"] = { link = "Type" },
  ["@punctuation"] = { link = "Delimiter" },
  ["@operator"] = { link = "Operator" },
  ["@punctuation.delimiter"] = { link = "Delimiter" },
  ["@punctuation.bracket"] = { link = "Delimiter" },
  ["@punctuation.special"] = { link = "Delimiter" },
  ["@punctuation.special.markdown"] = { fg = c.acc.orange },
  ["@type.qualifier"] = { link = "Keyword" },

  -- Variables
  ["@variable"] = { link = "Variable" },
  ["@variable.builtin"] = { link = "Builtin" },
  ["@variable.member"] = { link = "Member" },
  ["@variable.parameter"] = { link = "Parameter" },
  ["@variable.parameter.builtin"] = { link = "Parameter" },

  -- Fields / Properties
  ["@field"] = { link = "Field" },
  ["@property"] = { link = "Property" },

  -- Functions
  ["@function"] = { link = "Function" },
  ["@function.builtin"] = { link = "Builtin" },
  ["@function.call"] = { link = "Function" },
  ["@method"] = { link = "Method" },
  ["@function.macro"] = { link = "Macro" },
  ["@function.method"] = { link = "Method" },
  ["@function.method.call"] = { link = "Method" },

  -- Keywords
  ["@keyword"] = { link = "Keyword" },
  ["@keyword.function"] = { link = "Keyword" },
  ["@keyword.return"] = { link = "Keyword" },
  ["@keyword.conditional"] = { link = "Conditional" },
  ["@keyword.coroutine"] = { link = "Keyword" },
  ["@keyword.debug"] = { link = "Debug" },
  ["@keyword.directive"] = { link = "PreProc" },
  ["@keyword.directive.define"] = { link = "Define" },
  ["@keyword.exception"] = { link = "Exception" },
  ["@keyword.import"] = { link = "Include" },
  ["@keyword.operator"] = { link = "Operator" },
  ["@keyword.repeat"] = { link = "Repeat" },
  ["@keyword.storage"] = { link = "StorageClass" },

  -- Constants, Numbers & Strings
  ["@constant"] = { link = "Constant" },
  ["@constant.builtin"] = { link = "Constant" },
  ["@constant.macro"] = { link = "Define" },
  ["@string"] = { link = "String" },
  ["@string.escape"] = { link = "String" },
  ["@string.documentation"] = { fg = c.acc.yellow },
  ["@string.regexp"] = { link = "String" }, -- For regexes.
  ["@number.float"] = { link = "Float" },

  -- Comments
  ["@comment"] = { link = "Comment" },
  ["@todo"] = { link = "Comment" },
  ["@comment.error"] = { link = "Comment" },
  ["@comment.hint"] = { link = "Comment" },
  ["@comment.info"] = { link = "Comment" },
  ["@comment.note"] = { link = "Comment" },
  ["@comment.todo"] = { link = "Comment" },
  ["@comment.warning"] = { link = "Comment" },

  -- Diff
  ["@diff.delta"] = { link = "DiffChange" },
  ["@diff.minus"] = { link = "DiffDelete" },
  ["@diff.plus"] = { link = "DiffAdd" },

  -- Annotations & Attributes
  ["@annotation"] = { link = "PreProc" },
  ["@attribute"] = { link = "PreProc" },

  -- Booleans & Characters
  ["@boolean"] = { link = "Boolean" },
  ["@character"] = { link = "Character" },
  ["@character.printf"] = { link = "SpecialChar" },
  ["@character.special"] = { link = "SpecialChar" },

  -- Constructors
  ["@constructor"] = { link = "Constructor" }, -- For constructor calls and definitions: `= { }` in Lua, and Java constructors.
  ["@constructor.tsx"] = { link = "Constructor" },

  -- Labels
  ["@label"] = { link = "Label" }, -- For labels: `label:` in C and `:label:` in Lua.

  -- Modules & Namespaces
  ["@module"] = { link = "Module" },
  ["@module.builtin"] = { link = "Builtin" },
  ["@namespace.builtin"] = { link = "Builtin" },

  -- Tags
  ["@tag"] = { link = "Label" },
  ["@tag.attribute"] = { link = "Property" },
  ["@tag.delimiter"] = { link = "Delimiter" },
  ["@tag.delimiter.tsx"] = { link = "Delimiter" },
  ["@tag.javascript"] = { fg = c.acc.red },
  ["@tag.tsx"] = { link = "Delimiter" },

  -- LSP ------------------------------

  ["@lsp.type.function"] = { link = "Function" },
  ["@lsp.type.method"] = { link = "Method" },

  ["@lsp.type.variable"] = { link = "Variable" },
  ["@lsp.type.parameter"] = { link = "Parameter" },
  ["@lsp.type.property"] = { link = "Property" },

  ["@lsp.type.type"] = { link = "Type" },
  ["@lsp.type.class"] = { link = "Class" },
  ["@lsp.type.enum"] = { link = "Enum" },
  ["@lsp.type.struct"] = { link = "Struct" },
  ["@lsp.type.module"] = { link = "Module" },
  ["@lsp.type.namespace"] = { link = "Namespace" },
  ["@lsp.type.interface"] = { link = "Type" },

  ["@lsp.typemod.function.defaultLibrary"] = { link = "Builtin" },
  ["@lsp.typemod.variable.defaultLibrary"] = { link = "Builtin" },
  ["@lsp.typemod.variable.readonly"] = { italic = true },
  ["@lsp.mod.declaration"] = { link = "Variable" },
  ["@lsp.typemod.parameter.declaration"] = { link = "Parameter" },
  ["@lsp.typemod.variable.declaration"] = { link = "Variable" },
  ["@lsp.typemod.function.declaration"] = { link = "Functions" },
}

-- =========================================================
-- 🚀 SETUP
-- =========================================================
function M.setup()
  vim.cmd("highlight clear")

  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.o.background = "dark"

  for group, opts in pairs(highlights) do
    hi(group, opts)
  end
end

vim.g.colors_name = "electric-midnight"

return M
