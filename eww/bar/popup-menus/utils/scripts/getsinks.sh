#!/bin/bash

# JSON list of audio outputs for the audio popup: [{id, name, default}]
default=$(pactl get-default-sink)
pactl --format=json list sinks | jq -c --arg def "$default" \
	'[.[] | {id: .name, name: (.description // .name), default: (.name == $def)}]'
