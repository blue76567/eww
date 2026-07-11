#!/bin/bash

# onhover passes "open": only open, never close (hover jitter must not toggle)
[ "$1" = "open" ] && [ "$(eww get tgarev)" = "true" ] && exit 0

# onhoverlost passes "close": never (re)open from a hover-out event
[ "$1" = "close" ] && [ "$(eww get tgarev)" != "true" ] && exit 0

if [ "$(eww get tgarev)" = "true" ]; then
	eww update tgarev=false
	(sleep 0.3 && [ "$(eww get tgarev)" = "false" ] && eww close toggle-menu-audio) &
else
	eww open toggle-menu-audio
	eww update tgarev=true
fi
