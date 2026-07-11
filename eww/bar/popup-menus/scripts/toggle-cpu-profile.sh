#!/bin/bash

# onhover passes "open": only open, never close (hover jitter must not toggle)
[ "$1" = "open" ] && [ "$(eww get tgcrev)" = "true" ] && exit 0

# onhoverlost passes "close": never (re)open from a hover-out event
[ "$1" = "close" ] && [ "$(eww get tgcrev)" != "true" ] && exit 0

if [ "$(eww get tgcrev)" = "true" ]; then
	eww update tgcrev=false
	(sleep 0.3 && [ "$(eww get tgcrev)" = "false" ] && eww close toggle-cpu-profile) &
else
	eww open toggle-cpu-profile
	eww update tgcrev=true
fi
