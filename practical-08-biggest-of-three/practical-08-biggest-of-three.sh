#!/usr/bin/env bash
# =============================================================================
# Practical 8 : Find the Biggest of Three Numbers Supplied as
#               Command Line Arguments
# Course      : Operating System (03010503PC05)
# Run         : bash practical-08-biggest-of-three.sh 12 45 30
#               bash practical-08-biggest-of-three.sh      (interactive)
# =============================================================================

if [ "$#" -eq 3 ]; then
    num1=$1
    num2=$2
    num3=$3
else
    printf "Enter Num1: "
    read -r num1
    printf "Enter Num2: "
    read -r num2
    printf "Enter Num3: "
    read -r num3
fi

# Validate that all three values are integers.
for n in "$num1" "$num2" "$num3"; do
    if ! [[ "$n" =~ ^-?[0-9]+$ ]]; then
        echo "Invalid input: '$n' is not an integer."
        exit 1
    fi
done

if (( num1 >= num2 && num1 >= num3 )); then
    big=$num1
elif (( num2 >= num1 && num2 >= num3 )); then
    big=$num2
else
    big=$num3
fi

echo "Numbers : $num1 $num2 $num3"
echo "Largest number is: $big"
