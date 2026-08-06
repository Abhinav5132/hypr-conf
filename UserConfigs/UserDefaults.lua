-- ==================================================
--  KoolDots -> hypr-lua (2026)
--  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
--
-- User default apps (formerly 01-UserDefaults.conf).
-- Set your default editor here (this is auto-set if you pick nvim/vim as default editor).
-- ==================================================

local G = require("_shared")

hl.env("EDITOR", "nvim") -- default editor

-- Preferred text editor for the KooL Quick Settings Menu (SUPER SHIFT E)
-- Script will take the default EDITOR and nano as fallback
G.edit = os.getenv("EDITOR") or "nano"

-- These two are for UserKeybinds.lua & Waybar Modules
G.term  = "kitty"  -- Terminal
G.files = "thunar" -- File Manager

-- Default Search Engine for ROFI Search (SUPER S)
G.Search_Engine = "https://www.google.com/search?q={}"

return G