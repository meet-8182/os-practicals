#!/usr/bin/env bash
# =============================================================================
# Practical 10 : Shell Script to Determine Whether a Given File Exists or Not
# Course       : Operating System (03010503PC05)
# Run          : bash practical-10-file-exists.sh [file ...]
# Default      : dp.txt (created once for the demo)
# =============================================================================

# Create the demo file if no argument was passed.
if [ "$#" -eq 0 ]; then
    [ -f dp.txt ] || echo "This is a demo file." > dp.txt
    files=("dp.txt")
else
    files=("$@")
fi

for File in "${files[@]}"; do
    if [ -f "$File" ]; then
        echo "$File exists"
    else
        echo "$File does not exist"
    fi
done
