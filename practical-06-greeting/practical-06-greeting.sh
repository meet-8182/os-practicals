#!/usr/bin/env bash
# =============================================================================
# Practical 6 : Write a Shell Script to Say Good Morning / Afternoon / Evening
#               as You Log In to the System
# Course      : Operating System (03010503PC05)
# Run         : bash practical-06-greeting.sh [name]
# =============================================================================

name="${1:-Saptarishi}"

# Current hour in 24-hour format (08 -> 8).
hour=$(date +%H)
hour=$((10#$hour))

if (( hour >= 6 && hour < 12 )); then
    greeting="Good morning"
elif (( hour >= 12 && hour < 16 )); then
    greeting="Good afternoon"
elif (( hour >= 16 && hour < 20 )); then
    greeting="Good evening"
else
    greeting="Good night"
fi

echo "Current time: $(date '+%I:%M %p')"
echo "$greeting, $name!"
