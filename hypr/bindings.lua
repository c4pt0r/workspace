-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- Super(Command)+Space switches input method (replaces the Omarchy menu; SUPER + P still opens it).
o.rebind("SUPER + SPACE", "Switch input language", "omarchy-input-method cycle")

-- ---- From c4pt0r/workspace ----

-- Close window, in addition to the default SUPER + W. (was: Calculator)
o.rebind("SUPER + SHIFT + Q", "Close window", hl.dsp.window.close())

-- SUPER + P opens the Omarchy menu/launcher, same as SUPER + SPACE. (was: Pseudo window)
o.rebind("SUPER + P", "Omarchy menu", { menu = "root" })

-- CTRL + P also opens the Omarchy menu/launcher, same as SUPER + P.
-- Note: this is global, so apps no longer receive CTRL + P.
o.bind("CTRL + P", "Omarchy menu", { menu = "root" })

-- Pseudo window moves here. (was: Google Photos webapp)
o.rebind("SUPER + SHIFT + P", "Pseudo window", hl.dsp.window.pseudo())

-- Voice input: hold Right Ctrl, speak Chinese, release to get English on screen.
-- Press of Control_R arrives as modmask 0, release as modmask 4 (CTRL still set),
-- so press binds plain and release binds the CTRL variant; the third is a
-- fallback. vinput-ptt guards on daemon state, so duplicate triggers are safe.
o.bind("Control_R",        "Voice zh->en (hold to talk)", "/home/dongxu/.local/bin/vinput-ptt start press")
o.bind("CTRL + Control_R", "Voice zh->en (release)",      "/home/dongxu/.local/bin/vinput-ptt stop release-ctrl", { release = true })
o.bind("Control_R",        "Voice zh->en (release alt)",  "/home/dongxu/.local/bin/vinput-ptt stop release-plain", { release = true })
