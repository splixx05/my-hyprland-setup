local wezterm = require("wezterm")
local c = require("res.colors")

local M = {}
local clock = ""

function M.get()
	return {
		text = " " .. clock .. "  " .. wezterm.strftime("%H:%M") .. " ",
		fg = "NONE",
		bg = c.prim.main,
		side = { link = "bg" },
	}
end

return M
