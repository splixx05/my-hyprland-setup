local wezterm = require("wezterm")
local c = require("res.colors")

local M = {}

local cal = "󱛡 "

function M.get()
	return {
		text = " " .. cal .. " " .. wezterm.strftime("%a - %-d. %b "),
		fg = c.prim.main,
		bg = c.prim.dark,
		side = { link = "bg" },
	}
end

return M
