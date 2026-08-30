local G = require("_shared")

hl.env("EDITOR", "nvim") -- default editor

-- Script will take the default EDITOR and nano as fallback
G.edit = os.getenv("EDITOR") or "nano"

-- These two are for UserKeybinds.lua & Waybar Modules
G.term = "kitty" -- Terminal
G.files = "thunar" -- File Manager
-- Default Search Engine for ROFI Search (SUPER S)
G.Search_Engine = "https://www.google.com/search?q={}"

return G
