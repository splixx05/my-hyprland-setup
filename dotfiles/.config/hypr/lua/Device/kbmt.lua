--  ___                   _
-- |_ _|_ __  _ __  _   _| |_ ___
--  | || '_ \| '_ \| | | | __/ __|
--  | || | | | |_) | |_| | |_\__ \
-- |___|_| |_| .__/ \__,_|\__|___/
--           |_|
--
-------------------------------------------
-- Keayboard, Mouse & Trackpad configs  ---
-------------------------------------------

hl.config({
	input = {
		kb_layout = "ch",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,
		sensitivity = 0.3, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = true,
			disable_while_typing = true,
		},
	},
})

hl.gesture({
	workspace_swipe_create_new = true,
	workspace_swipe_touch = true,
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

hl.gesture({ fingers = 3, direction = "up", action = "move" })
hl.gesture({ fingers = 4, direction = "down", action = "close" })

hl.device({ name = "epic-mouse-v1", sensitivity = 1 })
