-- ################## Colors ######################################################
local c = require("electric-midnight")

-- ################## GIT ########################################################

require("git"):setup()

-- ################## Border #####################################################

require("full-border"):setup({
	-- Available values: ui.Border.PLAIN, ui.Border.ROUNDED
	type = ui.Border.ROUNDED,
})

-- ################## Yatline ####################################################

require("yatline"):setup({
	section_separator = { open = "", close = "" },
	part_separator = { open = "|", close = "|" },
	inverse_separator = { open = "", close = "" },

	padding = { inner = 1, outer = 1 },

	style_a = { fg = c.cyan, bg_mode = { select = c.violet, un_set = c.red } },
	style_b = { fg = c.cyan },
	style_c = { fg = c.cyan },

	permissions_t_fg = c.blue,
	permissions_r_fg = c.green,
	permissions_w_fg = c.yellow,
	permissions_x_fg = c.red,
	permissions_s_fg = c.cyan,

	tab_width = 20,

	selected = { icon = "󰻭", fg = c.yellow },
	copied = { icon = "", fg = c.green },
	cut = { icon = "", fg = c.red },
	files = { icon = "", fg = c.blue },
	filtereds = { icon = "", fg = c.violet },

	total = { icon = "󰮍", fg = c.yellow },
	success = { icon = "", fg = c.green },
	failed = { icon = "", fg = c.red },

	show_background = false,
	display_header_line = true,
	display_status_line = true,

	component_positions = { "header", "tab", "status" },

	header_line = {
		left = {
			section_a = {
				{ type = "coloreds", custom = false, name = "tab_path" },
				{ type = "string", custom = false, name = "hovered_name" },
				{ type = "coloreds", custom = false, name = "githead" },
			},
			section_b = {},
			section_c = {
				{ type = "coloreds", custom = false, name = "symlink" },
			},
		},

		right = {
			section_a = {
				{ type = "line", custom = false, name = "tabs", params = { "left" } },
			},
			section_b = {},
			section_c = {},
		},
	},

	status_line = {
		left = {
			section_a = {},
			section_b = {},
			section_c = {},
		},

		right = {
			section_a = {
				{ type = "coloreds", custom = false, name = "permissions" },

				{ type = "coloreds", custom = false, name = "count" },
			},
			section_b = {},
			section_c = {},
		},
	},
})

-- ################### GIT-Head #####################################################

local colorscheme = {
	prefix_color = c.tone.grey,
	branch_color = c.violet,
	commit_color = c.green,
	stashes_color = c.blue,
	state_color = c.magenta,
	staged_color = c.orange,
	unstaged_color = c.red,
	untracked_color = c.yellow,
}
require("yatline-githead"):setup({
	theme = colorscheme,
})

-- #################### Tab-Path ####################################################

require("yatline-tab-path"):setup({
	path_fg = c.cyan,
	filter_fg = c.violet,
	search_fg = c.blue,
	search_label = " search: ",
	filter_label = " filter: ",
	no_filter_label = "",
	flatten_label = " flatten: ",
	separator = "->",
})

-- ##################### Symlink ###################################################

require("yatline-symlink"):setup({
	symlink_color = c.violet,
})

-- ##################### Copy File Content ###################################################

require("copy-file-contents"):setup({
	append_char = "\n",
	notification = true,
})

-- ##################### Bookmarks ###################################################

local bookmarks = {}

require("yamb"):setup({
	bookmarks = bookmarks,
	jump_notify = true,
	cli = "fzf",
	keys = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
	path = (ya.target_family() == "linux" and os.getenv("HOME") .. "/.config/yazi/bookmark"),
})
-- -- ########################################################################

-- -- ########################################################################
