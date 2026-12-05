-- ╭──────────────────────────────────────────────────────────────────────────╮
-- │                                                                          │
-- │   H Y P R L A N D                                                        │
-- │   wayland compositor · entry point                                       │
-- │                                                                          │
-- │   github.com/andreumassanet/impasto                                      │
-- │                                                                          │
-- ╰──────────────────────────────────────────────────────────────────────────╯

-- Lua config (Hyprland 0.55+); hyprlang is deprecated.
-- https://wiki.hypr.land/Configuring/Start/
--
-- This file only loads the modules in modules/, in order. Hyprland runs each
-- require in its own scope: an error in one module will not break the rest.

require("modules.monitors")
require("modules.plugins")    -- nixos: plugins built by nixos-config
require("modules.autostart")
require("modules.env")
require("modules.look")
require("modules.animations")
require("modules.input")
require("modules.keybinds")
require("modules.windowrules")

-- nixos: règles de l'avatar Aiko (waifu), générées par nixos-config dans
-- ~/.config/waifu/hyprland.lua. dofile et pas require : require lit « . » comme
-- séparateur et casserait « .config ». pcall : rien ne casse si le fichier manque.
pcall(dofile, (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/waifu/hyprland.lua")
