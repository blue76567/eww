#!/bin/bash

# onhover passes "open": only open, never close (hover jitter must not toggle)
[ "$1" = "open" ] && [ "$(eww get tgwrev)" = "true" ] && exit 0

# onhoverlost passes "close": never (re)open from a hover-out event
[ "$1" = "close" ] && [ "$(eww get tgwrev)" != "true" ] && exit 0

if [ "$(eww get tgwrev)" = "true" ]; then
	eww update tgwrev=false
	(sleep 0.3 && [ "$(eww get tgwrev)" = "false" ] && eww close toggle-menu-wifi) &
else
	eww open toggle-menu-wifi
	eww update tgwrev=true
fi
