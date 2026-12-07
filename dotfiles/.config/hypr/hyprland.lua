--  ___       _ _     _____ _ _
-- |_ _|_ __ (_) |_  |  ___(_) | ___
--  | || '_ \| | __| | |_  | | |/ _ \
--  | || | | | | |_  |  _| | | |  __/
-- |___|_| |_|_|\__| |_|   |_|_|\___|
--
------------------------------------------------------
-- Hyprland config load order (DO NOT RANDOMLY CHANGE)
------------------------------------------------------

-- Hyprland parses configs TOP → BOTTOM.
-- That means:
--   - variables must exist BEFORE they are used
--   - rules must exist BEFORE apps start
--   - later configs OVERRIDE earlier ones
-- TL;DR:
--   Define everything first → THEN start programs

-----------------------------------------------------
-- ENVIRONMENT (must be first)
-----------------------------------------------------
-- Defines environment variables and global flags.
-- EVERYTHING else may depend on this (apps, portals, toolkits, etc.)
require("lua.Environment.env")

-----------------------------------------------------
-- HARDWARE SETUP (early, before anything else)
-----------------------------------------------------

-- Monitor layout (resolution, position, scaling)
-- Must be early so workspace placement and window rules behave correctly.
require("lua.Device.monitors")
--  Input devices (keyboard layout, repeat rate, touchpad, etc.)
--  Keybinds and interaction depend on this.
require("lua.Device.kbmt")

-------------------------------------------------------
--  LOOK & WINDOW BEHAVIOR (define BEFORE apps spawn)
-------------------------------------------------------

--  Visuals: gaps, borders, animations, blur, etc.
--  Pure appearance, but should be defined before windows exist.
require("lua.Appearance.wba")

-- Window rules (floating, workspace assignment, opacity, etc.)
-- MUST be loaded before apps start, otherwise:
require("lua.Appearance.wwr")

----------------------------------------------------
-- APP DEFINITIONS (NO launching here)
----------------------------------------------------

-- Define variables like: $terminal, $browser, $fileManager, etc.
-- IMPORTANT:
--   This file should NOT start apps.
--   Only define reusable commands.
-- require("lua.4Apps.apps") -- actually not needed

--------------------------------------------------
-- KEYBINDS (after variables + input exist)
--------------------------------------------------

-- Key mappings usually depend on:
--   - $mod or other variables
--   - input configuration
require("lua.Keymaps.layer-cmds")
require("lua.Keymaps.layer-special")
require("lua.Keymaps.layer-apps")
require("lua.Keymaps.system")
require("lua.Keymaps.navigation")

--------------------------------------------------
-- AUTOSTART (ALWAYS LAST)
--------------------------------------------------

-- This is where apps are actually launched (exec-once).
-- MUST be last because:
--   - window rules need to exist
--   - env must be set
--   - monitors must be configured
require("lua.Autostart.autostart")
