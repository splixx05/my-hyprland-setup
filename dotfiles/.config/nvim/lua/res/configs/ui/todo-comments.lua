local c = require("res.theme.colors")
require("todo-comments").setup({
  keywords = {
    FIX = { icon = " ", color = c.red, alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
    TODO = { icon = " ", color = c.cyan },
    HACK = { icon = " ", color = c.yellow },
    WARN = { icon = " ", color = c.orange, alt = { "WARNING", "XXX" } },
    PERF = { icon = " ", color = c.blue, alt = { "PERFORMANCE", "OPTIMIZE" } },
    NOTE = { icon = " ", color = c.green, alt = { "INFO" } },
    TEST = { icon = " ", color = c.magenta, alt = { "TESTING", "PASSED", "FAILED" } },
  },
})
