local c = require("res.theme.colors")
local roles = require("res.theme.roles")

return {

  -- UI / Editor
  Normal = { fg = c.fg.main, bg = c.bg.main },
  NormalNC = { link = "Normal" },
  NormalFloat = { link = "Normal" },
  FloatBorder = { link = "Normal" },
  FloatTitle = { fg = c.acc.cyan, bold = true },
  FloatFooter = { fg = c.tone.grey },

  Cursor = {},
  CursorLine = { bg = c.bg.main },
  CursorLineNr = { fg = c.fg.acc, bold = true },
  LineNr = { fg = c.bg.slate },
  Visual = { bg = c.bg.slate },

  SignColumn = {},
  ColorColumn = {},

  StatusLine = {},
  StatusLineNC = {},
  StatusLineTerm = {},
  StatusLineTermNC = {},

  VertSplit = {},
  TabLineFill = {},

  Search = { fg = roles.Search },
  IncSearch = { fg = roles.Search },
  MatchParen = { fg = roles.Search },

  Title = { fg = roles.Types, bold = true },
  Underlined = { underline = true },

  -- Completion Menu
  Pmenu = { fg = c.fg.main, bg = c.bg.slate },
  PmenuSel = { fg = c.bg.term, bg = c.prim.main, bold = true },
  PmenuSbar = { bg = c.bg.slate },
  PmenuThumb = { bg = c.acc.cyan },

  WildMenu = { fg = c.bg.main, bg = c.acc.cyan },

  -- Messages
  MsgArea = { fg = c.fg.main },
  MoreMsg = { fg = c.acc.blue },
  Question = { fg = c.acc.cyan },
  WarningMsg = { fg = c.acc.orange },
  ErrorMsg = { fg = c.acc.red },

  -- Folding
  Folded = { fg = c.tone.grey, bg = c.bg.main },
  FoldColumn = { fg = c.tone.grey },

  -- Search / Replace
  Substitute = { fg = c.bg.main, bg = c.acc.orange },

  -- Diagnostics
  DiagnosticError = { fg = c.acc.red },
  DiagnosticWarn = { fg = c.acc.orange },
  DiagnosticInfo = { fg = c.acc.blue },
  DiagnosticHint = { fg = c.acc.cyan },

  -- Diff
  DiffAdd = { bg = c.acc.green },
  DiffDelete = { bg = c.acc.red },
  DiffChange = { bg = c.acc.blue },

  -- Comments
  Comment = { fg = roles.Comments, italic = true },
  Todo = { fg = roles.Comments, bold = true },

  -- Constants
  Constant = { fg = roles.Constants },
  String = { link = "Normal" },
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
  Constructor = { fg = roles.Functions },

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
}
