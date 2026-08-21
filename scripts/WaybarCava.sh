#!/usr/bin/env bash
# ==================================================
#  KoolDots (2026)
#  Project URL: https://github.com/LinuxBeginnings
#  License: GNU GPLv3
#  SPDX-License-Identifier: GPL-3.0-or-later
# ==================================================
# WaybarCava.sh — playback-gated cava visualizer for waybar
# Streams cava frames only while a media player reports "Playing";
# emits blank frames when idle so the module clears instead of burning
# CPU on a frozen visualizer. Falls back to always-on streaming when
# playerctl is unavailable.

set -euo pipefail

if ! command -v cava >/dev/null 2>&1; then
  echo "cava not found in PATH" >&2
  exit 1
fi

HAVE_PLAYERCTL=0
command -v playerctl >/dev/null 2>&1 && HAVE_PLAYERCTL=1

POLL_INTERVAL="${CAVA_POLL_INTERVAL:-1}"

# Proactively reap any stale Waybar-spawned cava (unique temp conf names)
pkill -f 'waybar-cava\..*\.conf' 2>/dev/null || true

# Single-instance guard (only kill our previous instance if it’s still alive)
RUNTIME_DIR="${XDG_RUNTIME_DIR:-/tmp}"
pidfile="$RUNTIME_DIR/waybar-cava.pid"
if [[ -f "$pidfile" ]]; then
  oldpid="$(cat "$pidfile" || true)"
  if [[ -n "$oldpid" ]] && kill -0 "$oldpid" 2>/dev/null; then
    kill "$oldpid" 2>/dev/null || true
    sleep 0.1 || true
  fi
fi
printf '%d' $$ >"$pidfile"

# Unique temp config + cleanup on exit
config_file="$(mktemp "$RUNTIME_DIR/waybar-cava.XXXXXX.conf")"
cleanup() {
  # Kill children (cava, sed) of this script, then remove files
  pkill -P "$$" 2>/dev/null || true
  rm -f "$config_file" "$pidfile"
}
trap cleanup EXIT INT TERM

cat >"$config_file" <<EOF
[general]
framerate = 30
bars = 10

[input]
method = pulse
source = auto

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
EOF

# 0..7 → ▁▂▃▄▅▆▇█
bar="▁▂▃▄▅▆▇█"
dict="s/;//g"
bar_length=${#bar}
for ((i = 0; i < bar_length; i++)); do
  dict+=";s/$i/${bar:$i:1}/g"
done

playing() {
  [[ $HAVE_PLAYERCTL -eq 0 ]] && return 0
  playerctl --all-players status 2>/dev/null | grep -q '^Playing$'
}

stop_pipeline() {
  [[ -n "${job_pid:-}" ]] || return 0
  kill "$job_pid" 2>/dev/null || true
  wait "$job_pid" 2>/dev/null || true
  job_pid=""
}

job_pid=""
while true; do
  if playing; then
    if [[ -z "$job_pid" ]]; then
      cava -p "$config_file" | sed -u "$dict" &
      job_pid=$!
    fi
    sleep "$POLL_INTERVAL"
  else
    stop_pipeline
    printf '\n'
    sleep "$POLL_INTERVAL"
  fi
done
