--  _  __          _     _           _ _
-- | |/ /___ _   _| |__ (_)_ __   __| (_)_ __   __ _ ___
-- | ' // _ \ | | | '_ \| | '_ \ / _` | | '_ \ / _` / __|
-- | . \  __/ |_| | |_) | | | | | (_| | | | | | (_| \__ \
-- |_|\_\___|\__, |_.__/|_|_| |_|\__,_|_|_| |_|\__, |___/
--           |___/                             |___/
--
---------------------------------------------------------
---------------  Special Key Layer Map  -----------------
---------------------------------------------------------

-- This layer contains cmds for specific apps like mpd, so the main mod is allways supplemented with SHIFT

-- -- // MUSIC
local m = require("lua.utils.variables")
local mod = m.mod

local function bind(modifier, bindings)
	for key, action in pairs(bindings) do
		hl.bind(modifier .. " + " .. key, hl.dsp.exec_cmd(action))
	end
end

bind(mod.shift, {
	S = "mpc stop",
	P = "mpc play",
	N = "mpc next",
	B = "mpc prev",
	U = "mpc update",
	M = "ncmpcpp",
})

-- -- // APPS
