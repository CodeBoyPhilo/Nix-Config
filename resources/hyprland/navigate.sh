#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 || ! $1 =~ ^[hjkl]$ ]]; then
	echo "Usage: hyprland-navigate h|j|k|l WORKSPACE_SWITCH" >&2
	exit 1
fi

# Serialize rapid presses so focus checks cannot race another navigation process.
exec 9>"${XDG_RUNTIME_DIR:?}/hyprland-navigation-${HYPRLAND_INSTANCE_SIGNATURE:?}.lock"
flock 9

case "$1" in
h) direction=l ;;
j) direction=d ;;
k) direction=u ;;
l) direction=r ;;
esac

context() {
	hyprctl monitors -j | jq -ce '
		.[] | select(.focused)
		| {name, workspace: .activeWorkspace.id, special: .specialWorkspace.id}
	'
}

before=$(context)
address=$(hyprctl activewindow -j | jq -r '.address // ""')
# no_focus_fallback reports NOT_FOUND at an edge; other errors must not switch workspaces.
if ! result=$(hyprctl dispatch movefocus "$direction"); then
	if [[ $result != "Nothing to focus to in direction "* ]]; then
		printf '%s\n' "$result" >&2
		exit 1
	fi
fi
after_address=$(hyprctl activewindow -j | jq -r '.address // ""')
after=$(context)

[[ $address == "$after_address" && $before == "$after" ]] || exit 0
# Special workspaces keep window navigation, but never fall through to regular workspaces.
[[ $(jq -r '.special' <<<"$before") == 0 ]] || exit 0

monitor=$(jq -r '.name' <<<"$before")
workspace=$(jq -r '.workspace' <<<"$before")
case "$monitor:$1" in
HDMI-A-3:k)
	if [[ $workspace == 1 ]]; then
		hyprctl dispatch focusmonitor DP-6
		exit 0
	fi
	step=prev
	;;
HDMI-A-3:j) step=next ;;
DP-6:j)
	hyprctl dispatch focusmonitor HDMI-A-3
	exit 0
	;;
DP-6:h) step=prev ;;
DP-6:l) step=next ;;
*) exit 0 ;;
esac

exec "$2" "$step"
