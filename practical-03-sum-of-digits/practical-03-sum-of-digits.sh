#!/usr/bin/env bash
# =============================================================================
# Practical 3 : Write a Shell Script to Print the Sum of All Digits
#               of a Given Number
# Course      : Operating System (03010503PC05)
# Run         : bash practical-03-sum-of-digits.sh
# =============================================================================

printf "Enter a number: "
read -r num

# Validation: accept positive integers only.
if ! [[ "$num" =~ ^[0-9]+$ ]]; then
    echo "Invalid input: please enter a positive integer."
    exit 1
fi

sum=0
n=$num

# Extract the last digit, add it to sum, then remove the last digit.
while [ "$n" -gt 0 ]; do
    mod=$((n % 10))
    sum=$((sum + mod))
    n=$((n / 10))
done

echo "Sum of digits of $num = $sum"
