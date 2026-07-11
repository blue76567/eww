#!/bin/bash
# wpctl instead of pamixer (pamixer isn't installed; wpctl ships with pipewire)

print_json() {
	out=$(wpctl get-volume @DEFAULT_AUDIO_SINK@) # e.g. "Volume: 0.65 [MUTED]"
	vol=$(awk '{print int($2 * 100)}' <<<"$out")
	if [[ "$out" == *MUTED* ]]; then
		icon="󰖁"
		vol=0
	elif [ "$vol" -le 33 ]; then
		icon="󰕿"
	elif [ "$vol" -le 66 ]; then
		icon="󰖀"
	else
		icon="󰕾"
	fi

	# Output proper JSON
	echo "{\"value\": $vol, \"icon\": \"$icon\"}"
}

# Emit once on start
print_json

# Watch for sink change events
pactl subscribe | stdbuf -oL grep --line-buffered "Event 'change' on sink" | while read -r _; do
	print_json
done
