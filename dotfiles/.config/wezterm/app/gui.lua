local wezterm = require("wezterm")

return {
	-- -- // Scrollbar // -- --
	scrollback_lines = 5000,

	-- -- // Cursor // -- --
	default_cursor_style = "SteadyUnderline",
	cursor_blink_rate = 800,
	animation_fps = 1,
	cursor_blink_ease_in = "Linear",
	cursor_blink_ease_out = "Linear",

	-- -- // Bell event // -- --
	audible_bell = "SystemBeep",
	visual_bell = {
		fade_in_function = "EaseIn",
		fade_in_duration_ms = 150,
		fade_out_function = "EaseOut",
		fade_out_duration_ms = 150,
	},

	-- -- // Command launcher // -- --
	command_palette_bg_color = "#08192c",
	command_palette_fg_color = "#7898C7",
	command_palette_font_size = 17,
	command_palette_rows = 25,
}
