#!/usr/bin/env python3
# ==================================================
#  KoolDots -> hypr-lua (2026)
#  License: GNU GPLv3 / SPDX: GPL-3.0-or-later
# ==================================================
# Parses Lua keybind configs (hl.bind("MODS + KEY", action, { description = ... }))
# and produces a rofi-friendly listing, mirroring the old hyprlang parser.
import sys
import re
import os

def normalize_combo(combo):
    return combo.replace(" ", "").replace("\t", "")

def extract_combo_from_lua(first_arg):
    """Given the first argument of hl.bind(...), return "MODS,KEY" (or "KEY")."""
    arg = first_arg.strip()

    # Literal string: "SUPER + D"  /  "XF86AudioRaiseVolume"
    m = re.match(r'^["\'](.*)["\']$', arg)
    if m:
        combo = m.group(1)
        return combo

    # Concatenation: mainMod .. " + D"  /  mainMod .. " + SHIFT + Q"
    m = re.match(r'^\s*(mainMod|"SUPER")\s*\.\.\s*["\']\s*(.*?)\s*["\']$', arg)
    if m:
        mod = "SUPER"
        rest = m.group(2)
        if rest.startswith("+"):
            rest = rest[1:].strip()
        combo = f"{mod} + {rest}" if rest else mod
        return combo

    # Variable only: e.g. mainMod  (rare) -> treat as SUPER
    if arg == "mainMod":
        return "SUPER"

    return arg

def find_matching_paren(s, start):
    """s[start] must be '('. Returns index of matching ')'."""
    depth = 0
    for i in range(start, len(s)):
        c = s[i]
        if c == "(":
            depth += 1
        elif c == ")":
            depth -= 1
            if depth == 0:
                return i
    return len(s) - 1

def parse_bind_call(call_body):
    """Parse inside hl.bind( ... ). Returns (combo, description) or None."""
    # Split top-level commas (ignoring parens and strings)
    parts = []
    depth = 0
    cur = []
    in_str = None
    i = 0
    body = call_body
    while i < len(body):
        c = body[i]
        if in_str:
            cur.append(c)
            if c == in_str and (i == 0 or body[i-1] != "\\"):
                in_str = None
            i += 1
            continue
        if c in "\"'":
            in_str = c
            cur.append(c)
        elif c == "(":
            depth += 1
            cur.append(c)
        elif c == ")":
            depth -= 1
            cur.append(c)
        elif c == "," and depth == 0:
            parts.append("".join(cur).strip())
            cur = []
        else:
            cur.append(c)
        i += 1
    if cur:
        parts.append("".join(cur).strip())

    if len(parts) < 2:
        return None, None

    combo = extract_combo_from_lua(parts[0])
    if not combo:
        return None, None

    desc = ""
    for p in parts[2:]:
        m = re.search(r'description\s*=\s*["\']([^"\']*)["\']', p)
        if m:
            desc = m.group(1)
            break
    return combo, desc

def parse_files(files):
    binding_map = {}   # normalized combo -> (combo, desc)
    seen_any_bind = {}

    for file_path in files:
        if not os.path.exists(file_path):
            continue
        try:
            with open(file_path, "r", encoding="utf-8", errors="ignore") as f:
                content = f.read()
        except Exception as e:
            sys.stderr.write(f"Error reading {file_path}: {e}\n")
            continue

        for m in re.finditer(r'\bhl\.bind\s*\(', content):
            open_idx = content.index("(", m.start())
            close_idx = find_matching_paren(content, open_idx)
            call_body = content[open_idx + 1:close_idx]
            combo, desc = parse_bind_call(call_body)
            if not combo:
                continue
            norm = normalize_combo(combo)
            seen_any_bind[norm] = True
            # later files (user configs) override earlier ones
            binding_map[norm] = (combo, desc, file_path)

    return binding_map, seen_any_bind

def format_for_rofi(binding_map, seen_any_bind):
    formatted = []
    for norm in seen_any_bind:
        entry = binding_map.get(norm)
        if not entry:
            continue
        combo, desc, _ = entry
        combo = combo.replace("mainMod", "SUPER")
        if desc:
            formatted.append(f"{combo} — {desc}")
        else:
            formatted.append(combo)
    return formatted

def main():
    if len(sys.argv) < 2:
        sys.exit(0)

    config_files = sys.argv[1:]
    binding_map, seen_any_bind = parse_files(config_files)

    if not seen_any_bind:
        print("no keybinds found.")
        sys.exit(1)

    for line in format_for_rofi(binding_map, seen_any_bind):
        print(line)

if __name__ == "__main__":
    main()