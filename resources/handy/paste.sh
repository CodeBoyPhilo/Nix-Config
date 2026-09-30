#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
	echo "Usage: handy-paste TEXT" >&2
	exit 1
fi

# Hyprland supplies the actual focused client type, not just the session type.
window=$(hyprctl activewindow -j)
address=$(jq -er '.address | select(type == "string" and length > 0)' <<<"$window")
class=$(jq -er '.class | select(type == "string")' <<<"$window")
xwayland=$(jq -er '.xwayland | select(type == "boolean") | tostring' <<<"$window")

terminal=false
# ponytail: class list covers common terminals; extend when another terminal is used.
case "${class,,}" in
*ghostty* | kitty | foot | footclient | alacritty | *wezterm* | *konsole* | *terminal* | xterm | urxvt | st)
	terminal=true
	;;
esac

if [[ "$xwayland" == true ]]; then
	xfocus=$(xdotool getwindowfocus)
fi

# Keep the transcript available for manual paste, including on injection failure.
printf '%s' "$1" | wl-copy --type 'text/plain;charset=utf-8'
sleep 0.15

if [[ $(hyprctl activewindow -j | jq -er '.address') != "$address" ]]; then
	echo "Focused window changed; transcript left in clipboard." >&2
	exit 1
fi

if [[ "$xwayland" == true ]]; then
	if [[ $(xdotool getwindowfocus) != "$xfocus" ]]; then
		echo "X11 focus changed; transcript left in clipboard." >&2
		exit 1
	fi
	shortcut=ctrl+v
	if [[ "$terminal" == true ]]; then
		shortcut=ctrl+shift+v
	fi
	xdotool key --clearmodifiers "$shortcut"
elif [[ "$terminal" == true ]]; then
	wtype -M ctrl -M shift -k v -m shift -m ctrl
else
	wtype -M ctrl -k v -m ctrl
fi
