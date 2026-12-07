return {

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
  ["@punctuation.special.markdown"] = { link = "Delimiter" },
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
  ["@string.documentation"] = { link = "String" },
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
  ["@tag.javascript"] = { link = "ErrorMsg" },
  ["@tag.tsx"] = { link = "Delimiter" },
}
