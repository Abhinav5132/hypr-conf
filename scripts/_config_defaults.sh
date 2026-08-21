#!/usr/bin/env bash
# ==================================================
#  KoolDots -> hypr-lua (2026)
#  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
# ==================================================
# Shared helper: source default app values from the Lua config tree.
# Replaces sourcing the old hyprlang 01-UserDefaults.conf / UserDefaults.conf.
#
# Provides: $term, $files, $edit, $Search_Engine
# ==================================================

_hypr_lua_root="$HOME/.config/hypr"
_shared_lua="$_hypr_lua_root/_shared.lua"

# Extract a quoted string value: G.<key> = "value"  (or  G.<key> = "value",)
_lua_get() {
  local file="$1" key="$2"
  grep -oP "G\.${key}\s*=\s*\"\K[^\"]*" "$file" 2>/dev/null | head -n1
}

term="$(_lua_get "$_shared_lua" term)"
files="$(_lua_get "$_shared_lua" files)"
Search_Engine="$(_lua_get "$_shared_lua" Search_Engine)"

# G.edit is os.getenv("EDITOR") or "nano" in Lua; mirror it here
edit="${EDITOR:-nano}"

# Fallbacks if the Lua file is missing or unreadable
[[ -z "$term" ]] && term="kitty"
[[ -z "$files" ]] && files="thunar"
[[ -z "$Search_Engine" ]] && Search_Engine="https://www.google.com/search?q={}"

export term files edit Search_Engine