#!/usr/bin/env bash
# ==================================================
#  KoolDots (2026)
#  Project URL: https://github.com/LinuxBeginnings
#  License: GNU GPLv3
#  SPDX-License-Identifier: GPL-3.0-or-later
# ==================================================
# PowerProfilesAuto.sh — sync power-profiles-daemon + CPU boost to AC state
#   battery -> power-saver + cpufreq boost off
#   AC      -> balanced    + cpufreq boost on
# The boost toggle requires root; runs triggered via the udev rule execute
# as root. Unprivileged runs (e.g. session start) only sync the profile.

set -euo pipefail

ac_connected=0
for supply in /sys/class/power_supply/A*; do
  [[ -e "$supply" ]] || continue
  [[ "$(cat "$supply/type" 2>/dev/null)" == "Mains" ]] || continue
  if [[ "$(cat "$supply/online" 2>/dev/null)" == "1" ]]; then
    ac_connected=1
    break
  fi
done

if (( ac_connected )); then
  target="balanced"
else
  target="power-saver"
fi

if command -v powerprofilesctl >/dev/null 2>&1; then
  current="$(powerprofilesctl get 2>/dev/null || true)"
  if [[ "$current" != "$target" ]]; then
    powerprofilesctl set "$target"
  fi
fi

boost_file="/sys/devices/system/cpu/cpufreq/boost"
if [[ -f "$boost_file" && -w "$boost_file" ]]; then
  if (( ac_connected )); then
    echo 1 >"$boost_file" 2>/dev/null || true
  else
    echo 0 >"$boost_file" 2>/dev/null || true
  fi
fi
