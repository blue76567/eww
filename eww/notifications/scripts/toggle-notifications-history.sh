#!/usr/bin/env sh
# Open the window before revealing, hide before closing (the old version
# had open/close swapped, so the history flashed and vanished).

# onhover passes "open": only open, never close (hover jitter must not toggle)
[ "$1" = "open" ] && [ "$(eww get notifhisrev)" = "true" ] && exit 0

# onhoverlost passes "close": never (re)open from a hover-out event
[ "$1" = "close" ] && [ "$(eww get notifhisrev)" != "true" ] && exit 0

if [ "$(eww get notifhisrev)" = "true" ]; then
	eww update notifhisrev=false
	(sleep 0.3 && [ "$(eww get notifhisrev)" = "false" ] && eww close history-frame) &
else
	eww open history-frame
	eww update notifhisrev=true
fi
