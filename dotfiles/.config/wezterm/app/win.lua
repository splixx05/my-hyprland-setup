local wezterm = require("wezterm")

return {
	window_decorations = "RESIZE",
	line_height = 1.05,
	font_size = 15,
	font = wezterm.font_with_fallback({
		{ family = "JetbrainsMono Nerd Font", weight = "Bold" },
		{ family = "FiraCode Nerd Font", weight = "Bold" },
		{ family = "RobotoMono Nerd Font", weight = "Bold" },
	}),

	-- window_frame = {
	-- 	font = "Roboto",
	-- },

	window_padding = {
		left = 3,
		right = 3,
		top = 15,
		bottom = 0,
	},
}
