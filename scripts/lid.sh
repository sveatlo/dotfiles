#!/bin/sh
# Clamshell: turn eDP-1 off on lid close only while an external monitor is active,
# so Hyprland never ends up with zero outputs.
internal=eDP-1

case "$1" in
close)
	external=$(hyprctl monitors -j | jq --arg n "$internal" '[.[] | select(.name != $n)] | length')
	if [ "$external" -gt 0 ]; then
		hyprctl eval "hl.monitor({ output = '$internal', disabled = true })"
	fi
	;;
open)
	hyprctl eval "hl.monitor({ output = '$internal', mode = 'highres', position = 'auto', scale = '1.5' })"
	;;
esac
