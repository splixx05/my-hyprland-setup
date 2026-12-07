local c = require("res.colors")

return {
	tab_bar = {
		-- -- // Tab colors // --
		background = "NONE", -- formely #000f1f"
		active_tab = {
			bg_color = "NONE",
			fg_color = "NONE",
			intensity = "Bold", -- Half", "Normal" or "Bold"
			underline = "None", -- "None", "Single" or "Double"
			italic = false,
			strikethrough = false,
		},
		inactive_tab = {
			bg_color = "NONE",
			fg_color = "NONE",
		},
		inactive_tab_hover = {
			bg_color = "NONE",
			fg_color = "NONE",
			italic = false,
		},
		new_tab = {
			bg_color = "NONE",
			fg_color = c.prim.deep,
		},
		new_tab_hover = {
			bg_color = "NONE",
			fg_color = c.prim.high,
		},
	},

	-- -- // Terminal colors // --
	foreground = c.fg.main,
	background = c.bg.term,
	cursor_bg = c.ui.cursor,
	cursor_fg = c.ui.dimmed,
	cursor_border = c.ui.border,
	selection_fg = c.ui.highlighted,
	selection_bg = c.ui.dimmed,
	scrollbar_thumb = c.ui.dimmed,
	split = c.ui.dimmed,
	ansi = {
		c.bg.term,
		c.acc.red,
		c.acc.green,
		c.acc.orange,
		c.acc.blue,
		c.acc.violet,
		c.acc.cyan,
		c.fg.main,
	},
	brights = {
		c.prim.dark,
		c.alt.red,
		c.alt.green,
		c.alt.yellow,
		c.alt.lightblue,
		c.acc.magenta,
		c.alt.cyan,
		c.tone.white,
	},
}
