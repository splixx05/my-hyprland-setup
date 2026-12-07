#!/bin/sh

ACTIVE_JSON=$(hyprctl activewindow -j)

# Check ob floating
IS_FLOATING=$(echo "$ACTIVE_JSON" | jq '.floating')

if [ "$IS_FLOATING" != "true" ]; then
  hyprctl dispatch togglefloating
fi

MONITOR_ID=$(echo "$ACTIVE_JSON" | jq '.monitor')
MONITOR_JSON=$(hyprctl monitors -j | jq ".[] | select(.id == $MONITOR_ID)")

MON_WIDTH=$(echo "$MONITOR_JSON" | jq '.width')
MON_HEIGHT=$(echo "$MONITOR_JSON" | jq '.height')
MON_X=$(echo "$MONITOR_JSON" | jq '.x')
MON_Y=$(echo "$MONITOR_JSON" | jq '.y')

NEW_WIDTH=$(printf "%.0f" "$(echo "$MON_WIDTH * 0.8" | bc -l)")
NEW_HEIGHT=$(printf "%.0f" "$(echo "$MON_HEIGHT * 0.8" | bc -l)")

NEW_X=$(printf "%.0f" "$(echo "$MON_X + ($MON_WIDTH - $NEW_WIDTH) / 2" | bc -l)")
NEW_Y=$(printf "%.0f" "$(echo "$MON_Y + ($MON_HEIGHT - $NEW_HEIGHT) / 2" | bc -l)")

hyprctl dispatch resizeactive exact "$NEW_WIDTH" "$NEW_HEIGHT"
hyprctl dispatch moveactive exact "$NEW_X" "$NEW_Y"
