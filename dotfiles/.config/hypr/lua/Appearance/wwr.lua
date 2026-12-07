-- __        ___           _                      ___
-- \ \      / (_)_ __   __| | _____      _____   ( _ )
--  \ \ /\ / /| | '_ \ / _` |/ _ \ \ /\ / / __|  / _ \/\
--   \ V  V / | | | | | (_| | (_) \ V  V /\__ \ | (_>  <
-- __ \_/\_/ _|_|_| |_|\__,_|\___/ \_/\_/ |___/  \___/\/
-- \ \      / /__  _ __| | _____ _ __   __ _  ___ ___  ___
--  \ \ /\ / / _ \| '__| |/ / __| '_ \ / _` |/ __/ _ \/ __|
--   \ V  V / (_) | |  |   <\__ \ |_) | (_| | (_|  __/\__ \
--    \_/\_/ \___/|_|  |_|\_\___/ .__/ \__,_|\___\___||___/
--                              |_|

----------------------------------------------------------
--          Windowrules & Workspaces config             --
----------------------------------------------------------

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

hl.window_rule({
	name = "bt",
	match = {
		class = "bluetoothctl",
		title = "Alacritty",
	},
	size = "550 900",
	move = "1348 65",
	float = true,
})

hl.window_rule({
	name = "nm",
	match = { class = "nm-connection-editor" },
	size = "450 900",
	move = "1348 65",
	float = true,
})

hl.window_rule({
	name = "clipse",
	match = { class = "clipse" },
	size = "520 650",
	float = true,
})

hl.window_rule({
	name = "bw",
	match = { title = "Bitwarden" },
	size = "880 880",
	move = "990 80",
	float = true,
})

hl.window_rule({
	name = "wap",
	match = { class = "com.ktechpit.whatsie" },
	size = "1430 920",
	move = "50 80",
	float = true,
})

hl.layer_rule = {
	blur = false,
	match = { class = "waybar" },
}

hl.layer_rule = {
	blur = false,
	match = { class = "wofi" },
}
