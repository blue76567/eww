#!/bin/bash

# DisplayDevice is upower's aggregate of all batteries (this machine has
# BAT0 + BAT1; reading only BAT0 shows 100% while BAT1 drains).
DEV="/org/freedesktop/UPower/devices/DisplayDevice"

print_bat() {
	upower -i "$DEV" | awk '
		/state:/      { state = $2 }
		/percentage:/ { sub(/%/, "", $2); percent = int($2) }
		END {
			if (state == "charging" || state == "fully-charged")
				icon = (percent > 80) ? "󰂅" : "󰂄"
			else if (percent > 80) icon = "󰁹"
			else if (percent > 60) icon = "󰂀"
			else if (percent > 40) icon = "󰁾"
			else if (percent > 20) icon = "󰁼"
			else                   icon = "󰁺"
			printf "{\"icon\": \"%s\", \"percent\": %d}\n", icon, percent
		}'
}

print_bat # Output current state immediately

upower --monitor | while read -r _; do
	print_bat # Output on every change event
done
