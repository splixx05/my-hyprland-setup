--  _  __          _     _           _ _
-- | |/ /___ _   _| |__ (_)_ __   __| (_)_ __   __ _ ___
-- | ' // _ \ | | | '_ \| | '_ \ / _` | | '_ \ / _` / __|
-- | . \  __/ |_| | |_) | | | | | (_| | | | | | (_| \__ \
-- |_|\_\___|\__, |_.__/|_|_| |_|\__,_|_|_| |_|\__, |___/
--           |___/                             |___/

-------------------------------------------------------
------------  Keymap for navigation  ------------------
-------------------------------------------------------

local m = require("lua.utils.variables")
local mod = m.mod

hl.bind(mod.main .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mod.main .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mod.main .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mod.main .. " + down", hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mod.main .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mod.shift .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mod.main .. " + W", hl.dsp.focus({ window = "cyclenext" }))
hl.bind(mod.main .. " + W", hl.dsp.exec_cmd("bringactivetotop"))
hl.bind(mod.main .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- bind = $m.mod.main, TAB, exec, pypr expose

hl.bind(mod.main .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod.main .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
