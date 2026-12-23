#!/bin/zsh
set -euo pipefail

state_file="${HOME}/.cache/karabiner/last_minimized_app"

front_app="$(osascript <<'APPLESCRIPT'
tell application "System Events"
  set frontApp to first application process whose frontmost is true
  return name of frontApp
end tell
APPLESCRIPT
)"

mkdir -p "$(dirname "$state_file")"
printf '%s\n' "$front_app" > "$state_file"

osascript -e 'tell application "System Events" to keystroke "m" using command down'
