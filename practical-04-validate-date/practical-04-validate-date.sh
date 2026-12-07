#!/usr/bin/env bash
# =============================================================================
# Practical 4 : Write a Shell Script to Validate the Entered Date
#               (Date format: dd-mm-yyyy)
# Course      : Operating System (03010503PC05)
# Run         : bash practical-04-validate-date.sh
# =============================================================================

printf "Enter date (dd-mm-yyyy): "
read -r date

# 1) Check the exact format dd-mm-yyyy
if [[ ! "$date" =~ ^([0-9]{2})-([0-9]{2})-([0-9]{4})$ ]]; then
    echo "$date is an INVALID date (expected format dd-mm-yyyy)."
    exit 1
fi

dd=$((10#${BASH_REMATCH[1]}))
mm=$((10#${BASH_REMATCH[2]}))
yyyy=$((10#${BASH_REMATCH[3]}))

# 2) Leap year check
if (( (yyyy % 400 == 0) || (yyyy % 4 == 0 && yyyy % 100 != 0) )); then
    leap=1
else
    leap=0
fi

# 3) Days allowed in the given month
case "$mm" in
    1|3|5|7|8|10|12) max_day=31 ;;
    4|6|9|11)        max_day=30 ;;
    2)               if (( leap )); then max_day=29; else max_day=28; fi ;;
    *)
        echo "$date is an INVALID date (month must be between 01 and 12)."
        exit 1
        ;;
esac

# 4) Day must be inside the valid range
if (( dd < 1 || dd > max_day )); then
    echo "$date is an INVALID date (day must be between 01 and $max_day)."
    exit 1
fi

echo "$date is a VALID date."
if (( leap )); then
    echo "$yyyy is a leap year."
else
    echo "$yyyy is not a leap year."
fi
