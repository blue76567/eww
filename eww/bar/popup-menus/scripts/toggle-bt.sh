#!/bin/bash

# onhover passes "open": only open, never close (hover jitter must not toggle)
[ "$1" = "open" ] && [ "$(eww get tgbrev)" = "true" ] && exit 0

# onhoverlost passes "close": never (re)open from a hover-out event
[ "$1" = "close" ] && [ "$(eww get tgbrev)" != "true" ] && exit 0

if [ "$(eww get tgbrev)" = "true" ]; then
	eww update tgbrev=false
	(sleep 0.3 && [ "$(eww get tgbrev)" = "false" ] && eww close toggle-menu-bt) &
else
	eww open toggle-menu-bt
	eww update tgbrev=true
fi
