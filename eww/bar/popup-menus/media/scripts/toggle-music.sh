#!/bin/bash

# onhover passes "open": only open, never close (hover jitter must not toggle)
[ "$1" = "open" ] && [ "$(eww get mediarev)" = "true" ] && exit 0

# onhoverlost passes "close": never (re)open from a hover-out event
[ "$1" = "close" ] && [ "$(eww get mediarev)" != "true" ] && exit 0

if [ "$(eww get mediarev)" = "true" ]; then
	eww update mediarev=false
	(sleep 0.3 && [ "$(eww get mediarev)" = "false" ] && eww close media) &
else
	eww open media
	eww update mediarev=true
fi
