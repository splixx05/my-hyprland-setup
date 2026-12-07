local wezterm = require("wezterm")

local date = require("widgets.date")
local time = require("widgets.time")
local battery = require("widgets.battery")
local utils = require("res.utils")

wezterm.on("update-right-status", function(window, pane)
	local elements = {}

	local segments = {
		battery.get(),
		date.get(),
		time.get(),
	}

	for i, seg in ipairs(segments) do
		local next_seg = segments[i - 1]

		utils.append(elements, utils.segment(seg, next_seg))
	end

	window:set_right_status(wezterm.format(elements))
end)
