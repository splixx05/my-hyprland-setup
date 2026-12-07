--  _  __          _     _           _ _
-- | |/ /___ _   _| |__ (_)_ __   __| (_)_ __   __ _ ___
-- | ' // _ \ | | | '_ \| | '_ \ / _` | | '_ \ / _` / __|
-- | . \  __/ |_| | |_) | | | | | (_| | | | | | (_| \__ \
-- |_|\_\___|\__, |_.__/|_|_| |_|\__,_|_|_| |_|\__, |___/
--           |___/                             |___/
--
---------------------------------------------------------
--------------------  Main Keymap  ----------------------
---------------------------------------------------------
local m = require("lua.utils.variables")
local mod = m.mod

local function bind(modifier, bindings)
	for key, action in pairs(bindings) do
		hl.bind(modifier .. " + " .. key, hl.dsp.exec_cmd(action))
	end
end

bind(mod.main, {
	L = "hyprlock",
	V = "alacritty --class clipse -e 'clipse'",
	C = "hyprpicker -a",
	E = "wofi-emoji",
	B = "pkill -SIGUSR1 waybar",
	F = "~/.config/hypr/scripts/floating.sh",
})

hl.bind(mod.main .. " + Q", hl.dsp.window.close())
hl.bind(mod.main .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod.main .. " + P", hl.dsp.window.pseudo())
hl.bind(mod.main .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only

hl.bind(mod.main .. " + PRINT", hl.dsp.exec_cmd("hyprshot -m window"))
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m output")) -- full size monitor
hl.bind(mod.shift .. " + PRINT", hl.dsp.exec_cmd("hyprshot -m region"))
