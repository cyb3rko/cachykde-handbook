#!/usr/bin/env bash
# Open a new window of the currently focused app (Umbriel)
set -uo pipefail

log() { notify-send "New window" "$1"; }

app_id="$(umbriel focused-window --json | jq -r '.app_id // empty')"
[ -n "$app_id" ] || { log "No focused window"; exit 1; }

# XDG_DATA_DIRS is colon-separated
data_home="${XDG_DATA_HOME:-$HOME/.local/share}"
IFS=':' read -ra sys_dirs <<< "${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"
dirs="$data_home/applications"
for d in "${sys_dirs[@]}"; do dirs="$dirs $d/applications"; done

desktop=""
for d in $dirs; do
  [ -f "$d/$app_id.desktop" ] && { desktop="$d/$app_id.desktop"; break; }
done
if [ -z "$desktop" ]; then
  desktop="$(grep -rl --include='*.desktop' -F "StartupWMClass=$app_id" $dirs 2>/dev/null | head -n1)"
fi
[ -n "$desktop" ] || { log "No .desktop file found for '$app_id'"; exit 1; }

# 1) Prefer the "new-window" desktop action (grep -F = literal match, 15 lines cover the section)
exec_line="$(grep -F -A15 '[Desktop Action new-window]' "$desktop" | grep -m1 '^Exec=' | cut -d= -f2-)"
# 2) Fallback: first Exec= line in the file (= main entry, [Desktop Entry] always comes first)
[ -n "$exec_line" ] || exec_line="$(grep -m1 '^Exec=' "$desktop" | cut -d= -f2-)"
[ -n "$exec_line" ] || { log "No Exec line in $desktop"; exit 1; }

# Strip field codes (%f, %u, %F, %U, %i, %c, %k)
exec_line="${exec_line//%[fFuUick]/}"
exec_line="$(printf '%s' "$exec_line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"

setsid bash -c "$exec_line" >/dev/null 2>&1 &
