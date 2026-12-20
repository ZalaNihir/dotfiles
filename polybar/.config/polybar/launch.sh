#!/usr/bin/env bash

# Kill existing Polybar instances
killall -q polybar

# Wait until existing processes exit
while pgrep -u "$UID" -x polybar >/dev/null; do
    sleep 1
done

# Launch Polybar
polybar example 2>&1 | tee -a /tmp/polybar.log &

echo "Polybar launched!"
