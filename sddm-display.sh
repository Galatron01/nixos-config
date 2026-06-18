#!/bin/sh

xrandr \
  --output eDP-1 --off \
  --output HDMI-A-2 --primary --mode 3840x2160 --rate 30 --pos 0x0 \
  --output DP-1 --mode 3840x2160 --rate 60 --pos 3840x0
