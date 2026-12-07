#!/usr/bin/env bash
# =============================================================================
# Practical 9 : Printing a Pattern Using a for / while Loop
# Course      : Operating System (03010503PC05)
# Run         : bash practical-09-pattern.sh [size]
# =============================================================================

N="${1:-5}"

if ! [[ "$N" =~ ^[0-9]+$ ]] || [ "$N" -lt 1 ]; then
    echo "Please pass a positive integer as the pattern size."
    exit 1
fi

i=0
while [ "$i" -lt "$N" ]; do
    j=0
    while [ "$j" -lt "$N" ]; do
        if [ "$((N - 1 - i))" -le "$j" ]; then
            printf "/"
        else
            printf " "
        fi
        j=$((j + 1))
    done
    printf "\n"
    i=$((i + 1))
done
