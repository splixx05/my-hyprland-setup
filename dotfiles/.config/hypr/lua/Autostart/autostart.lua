--     _         _            _             _
--    / \  _   _| |_ ___  ___| |_ __ _ _ __| |_
--   / _ \| | | | __/ _ \/ __| __/ _` | '__| __|
--  / ___ \ |_| | || (_) \__ \ || (_| | |  | |_
-- /_/   \_\__,_|\__\___/|___/\__\__,_|_|   \__|

-----------------------------------------------
--       Apps to start at the beginning      --
-----------------------------------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("waybar & hyprpaper & hypridle")
	hl.exec_cmd("swaync & pypr")
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("hyprdock --server")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")
	hl.exec_cmd("bash -c '$HOME/.config/eww/launch.sh'")
	hl.exec_cmd("clipse -listen")
end)
