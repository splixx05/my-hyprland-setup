local wezterm = require("wezterm")
local c = require("res.colors")

local LEFT_SIDE = ""
local RIGHT_SIDE = ""

function tab_title(tab_info)
	local title = tab_info.tab_title
	if title and #title > 0 then
		return title
	end
	return tab_info.active_pane.title
end

wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
	local edge_background = "NONE"
	local background = c.prim.dark
	local foreground = c.prim.deep

	if tab.is_active then
		background = c.prim.main
		foreground = "NONE"
	elseif hover then
		background = c.prim.dark
		foreground = c.prim.high
	end

	local edge_foreground = background
	local title = tab_title(tab)
	title = wezterm.truncate_right(title, max_width - 2)

	local is_first = tab.tab_index == 0
	local left_fg = edge_foreground
	local left_bg = edge_background

	if is_first and tab.is_active then
		left_bg = background
		left_fg = background
	end

	return {
		{ Background = { Color = left_bg } },
		{ Foreground = { Color = left_fg } },
		{ Text = LEFT_SIDE },

		{ Background = { Color = background } },
		{ Foreground = { Color = foreground } },
		{ Text = title },

		{ Background = { Color = edge_background } },
		{ Foreground = { Color = edge_foreground } },
		{ Text = RIGHT_SIDE },
	}
end)

return {}
