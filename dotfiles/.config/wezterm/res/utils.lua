local M = {}

-- Helper for status bar (powerline segments)

local SIDE = ""

function M.segment(seg, next_seg)
	local next_bg = "NONE"

	if next_seg then
		next_bg = next_seg.bg
	end

	return {
		{ Background = { Color = next_bg } },
		{ Foreground = { Color = seg.bg } },
		{ Text = SIDE },

		{ Attribute = { Intensity = "Bold" } },
		{ Background = { Color = seg.bg } },
		{ Foreground = { Color = seg.fg } },
		{ Text = " " .. seg.text .. " " },
	}
end

function M.append(dest, src)
	for _, v in ipairs(src) do
		table.insert(dest, v)
	end
end

-- Helper end

return M
