local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- -- // Common settings // --
config.enable_wayland = false
config.default_prog = { "/usr/bin/zsh" }

-- -- // Merge function // -- --
local function merge(module_path)
	local ok, tbl = pcall(require, module_path)
	if ok then
		if type(tbl) == "table" then
			for k, v in pairs(tbl) do
				config[k] = v
			end
		end
	else
		wezterm.log_error("Load error on: " .. module_path .. " -> " .. tostring(tbl))
	end
end

-- -- // Static modules // -- --
config.keys = require("ess.keymaps")
config.colors = require("ess.colors")

-- -- // Merged modules // -- --
merge("app.tab")
merge("app.gui")
merge("app.win")
merge("app.bg")

-- -- // Events // -- --
require("events.status")
require("events.tabs")

return config
