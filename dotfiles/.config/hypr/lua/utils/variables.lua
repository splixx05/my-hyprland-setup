local M = {}

M.mod = {
	main = "SUPER",
	shift = "SUPER + SHIFT",
	exec = "SUPER + CTRL",
}

M.apps = {
	terminal = "wezterm",
	fileManager = "pcmanfm-qt",
	menu = "wofi --show drun",
	browser = "vivaldi",
	mail = "thunderbird",
}

return M
