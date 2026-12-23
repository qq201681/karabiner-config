#!/bin/zsh
set -euo pipefail

state_file="${HOME}/.cache/karabiner/last_minimized_app"
[[ -f "$state_file" ]] || exit 0

app_name="$(head -n 1 "$state_file")"
[[ -n "$app_name" ]] || exit 0

osascript "$HOME/.config/karabiner/scripts/restore_last_minimized_window.applescript" "$app_name"
