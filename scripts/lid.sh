#!/bin/sh
# Clamshell: turn eDP-1 off on lid close only while an external monitor is active,
# so Hyprland never ends up with zero outputs.
internal=eDP-1

case "$1" in
close)
	external=$(hyprctl monitors -j | jq --arg n "$internal" '[.[] | select(.name != $n)] | length')
	[ "$external" -gt 0 ] && hyprctl keyword monitor "$internal,disable"
	;;
open)
	hyprctl keyword monitor "$internal,highres,auto,1.5"
	;;
esac
