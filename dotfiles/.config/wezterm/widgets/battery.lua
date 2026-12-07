local wezterm = require("wezterm")
local c = require("res.colors")

local M = {}

function M.get()
	local b = wezterm.battery_info()[1]
	if not b then
		return nil
	end

	local percent = math.floor(b.state_of_charge * 100)
	local color = c.acc.cyan
	local icon = "󰁹"

	if b.state == "Charging" then
		icon = "󱐋"
		color = c.acc.orange
	elseif percent < 20 then
		color = c.acc.red
		icon = "󰁺"
	elseif percent < 70 then
		color = c.acc.yellow
		icon = "󰁾"
	elseif percent < 100 then
		color = c.acc.green
		icon = "󰁹"
	elseif percent == 100 then
		color = c.acc.cyan
	end

	if percent == 100 then
		return {
			text = "Battery full ",
			fg = color,
			bg = c.bg.term,
			side = color,
		}
	end

	if b.state == "Charging" then
		return {
			text = icon .. " " .. "Charging ",
			fg = color,
			bg = c.bg.term,
			side = color,
		}
	end

	return {
		text = icon .. " " .. percent .. "% ",
		fg = color,
		bg = c.bg.term,
		side = color,
	}
end

return M
