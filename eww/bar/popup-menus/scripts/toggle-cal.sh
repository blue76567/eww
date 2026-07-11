#!/bin/bash

# onhoverlost passes "close": never (re)open from a hover-out event
[ "$1" = "close" ] && [ "$(eww get calrev)" != "true" ] && exit 0

if [ "$(eww get calrev)" = "true" ]; then
	eww update calrev=false
	(sleep 0.3 && [ "$(eww get calrev)" = "false" ] && eww close calender) &
else
	eww open calender
	eww update calrev=true
fi
