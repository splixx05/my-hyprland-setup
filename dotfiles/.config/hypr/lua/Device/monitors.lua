--  __  __             _ _
-- |  \/  | ___  _ __ (_) |_ ___  _ __ ___
-- | |\/| |/ _ \| '_ \| | __/ _ \| '__/ __|
-- | |  | | (_) | | | | | || (_) | |  \__ \
-- |_|  |_|\___/|_| |_|_|\__\___/|_|  |___/

------------------------------------------
--           Monitor configs						--
------------------------------------------

hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = 1 })
hl.monitor({ output = "DP-1", mode = "preferred", position = "1920x-920", scale = 1 })

-- TODO: 1. Check, if a lidoff/lidon switch script could be better,
--       to recover the formerly config of screen before switching off
--       2. Check how ensure, that the lid is activated after shutdown or before starting the machine
