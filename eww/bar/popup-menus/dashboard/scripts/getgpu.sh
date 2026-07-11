#!/usr/bin/env sh
# Intel iGPU (radeontop is AMD-only and this machine is UHD 620).
# True busy% needs root, so approximate load from current/max GPU clock;
# always prints a number so the eww slider never gets an empty string.
cur=$(cat /sys/class/drm/card*/gt_cur_freq_mhz 2>/dev/null | head -1)
max=$(cat /sys/class/drm/card*/gt_max_freq_mhz 2>/dev/null | head -1)
if [ -n "$cur" ] && [ -n "$max" ] && [ "$max" -gt 0 ]; then
	echo $((cur * 100 / max))
else
	echo 0
fi
