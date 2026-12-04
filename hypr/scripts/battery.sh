#!/bin/bash

BATTERY=$(ls /sys/class/power_supply | grep '^BAT' | head -n 1)

NOTIFIED=false

while true; do
    LEVEL=$(cat /sys/class/power_supply/$BATTERY/capacity)
    STATUS=$(cat /sys/class/power_supply/$BATTERY/status)

    if [ "$STATUS" = "Discharging" ] && [ "$LEVEL" -lt 20 ] && [ "$NOTIFIED" = false ]; then
        notify-send -u critical -t 0 -i battery-caution \
        "Low Battery" "Battery is at ${LEVEL}%. Please connect your charger."

        NOTIFIED=true
    fi

    if [ "$STATUS" = "Charging" ] || [ "$STATUS" = "Full" ]; then
        NOTIFIED=false
    fi

    sleep 195
done