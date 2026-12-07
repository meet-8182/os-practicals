#!/usr/bin/env bash
# =============================================================================
# Practical 5 : Write a Shell Script to Check Whether the Entered String
#               is a Palindrome or Not
# Course      : Operating System (03010503PC05)
# Run         : bash practical-05-palindrome.sh
# =============================================================================

printf "Enter a string: "
read -r str

# Remove spaces and ignore case while comparing.
clean=$(printf '%s' "$str" | tr -d '[:space:]' | tr '[:upper:]' '[:lower:]')

# Reverse the string without using the external 'rev' command.
revstr=""
for (( i=${#clean}-1; i>=0; i-- )); do
    revstr+="${clean:i:1}"
done

echo "Original string : $str"
echo "Reversed string : $revstr"

if [ "$clean" = "$revstr" ]; then
    echo "The string is a palindrome."
else
    echo "The string is not a palindrome."
fi
