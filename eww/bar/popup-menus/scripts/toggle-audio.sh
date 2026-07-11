#!/bin/bash

# onhoverlost passes "close": never (re)open from a hover-out event
[ "$1" = "close" ] && [ "$(eww get tgarev)" != "true" ] && exit 0

if [ "$(eww get tgarev)" = "true" ]; then
	eww update tgarev=false
	(sleep 0.3 && [ "$(eww get tgarev)" = "false" ] && eww close toggle-menu-audio) &
else
	eww open toggle-menu-audio
	eww update tgarev=true
fi
