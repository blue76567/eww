#!/bin/bash
# Keyed off the revealer var (not active-windows) so a stuck/hidden window
# self-heals; the delayed close re-checks in case it was reopened meanwhile.

# onhover passes "open": only open, never close (hover jitter must not toggle)
[ "$1" = "open" ] && [ "$(eww get dashrev)" = "true" ] && exit 0

# onhoverlost passes "close": never (re)open from a hover-out event
[ "$1" = "close" ] && [ "$(eww get dashrev)" != "true" ] && exit 0

if [ "$(eww get dashrev)" = "true" ]; then
	eww update dashrev=false
	(sleep 0.3 && [ "$(eww get dashrev)" = "false" ] && eww close dash) &
else
	eww open dash
	eww update dashrev=true
fi
