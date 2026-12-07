--  _____            _                                _
-- | ____|_ ____   _(_)_ __ ___  _ __ ___   ___ _ __ | |_
-- |  _| | '_ \ \ / / | '__/ _ \| '_ ` _ \ / _ \ '_ \| __|
-- | |___| | | \ V /| | | | (_) | | | | | |  __/ | | | |_
-- |_____|_| |_|\_/ |_|_|  \___/|_|_|_| |_|\___|_| |_|\__|

---------------------------------------------------------
---  set the env param to work with Wayland/Hyprland  ---
---------------------------------------------------------

-- -- // Parameters for Theme
hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Naroz-vr1c")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Naroz-vr1c")

-- -- // Parameters for Wayland
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATIONS", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "hyprland")
hl.env("MOZ_ENABLE_WAYLAND", "1")

-- -- // Parameters for apps
hl.env("HYPRSHOT_DIR", "/home/ricky/myStuff/Pictures/Screenshots")
