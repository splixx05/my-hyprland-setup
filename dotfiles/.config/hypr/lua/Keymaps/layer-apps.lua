--  _  __          _     _           _ _
-- | |/ /___ _   _| |__ (_)_ __   __| (_)_ __   __ _ ___
-- | ' // _ \ | | | '_ \| | '_ \ / _` | | '_ \ / _` / __|
-- | . \  __/ |_| | |_) | | | | | (_| | | | | | (_| \__ \
-- |_|\_\___|\__, |_.__/|_|_| |_|\__,_|_|_| |_|\__, |___/
--           |___/                             |___/

-------------------------------------------------------
--               Keymap for Apps                     --
-------------------------------------------------------

local m = require("lua.utils.variables")
local mod = m.mod
local app = m.apps

local function bind(modifier, bindings)
	for key, action in pairs(bindings) do
		hl.bind(modifier .. " + " .. key, hl.dsp.exec_cmd(action))
	end
end

bind(mod.main, {
	SPACE = app.menu,
	N = "swaync-client -t -sw",
})

bind(mod.exec, {
	T = app.terminal,
	F = app.fileManager,
	B = app.browser,
	N = "swaync-client -t -sw",
})
