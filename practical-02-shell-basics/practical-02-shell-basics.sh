#!/usr/bin/env bash
# =============================================================================
# Practical 2 : Study the Basics of Shell Programming
# Course      : Operating System (03010503PC05)
# Run         : bash practical-02-shell-basics.sh
# =============================================================================

# This line is a comment. Anything after '#' is ignored by the shell.
echo "1) SHEBANG"
echo "   The first line #!/usr/bin/env bash tells the system to use bash."

echo
echo "2) COMMENT"
echo "   Lines beginning with # are comments and are not executed."

echo
echo "3) VARIABLE"
variable="Hello"
echo "   variable = $variable"

echo
echo "4) READ : taking input from the user"
printf "   What is your name? "
read -r name || name=""
name="${name:-Joy}"          # default value if the user presses Enter

printf "   How do you do, $name? "
read -r remark || remark=""
remark="${remark:-excellent}"

echo "   I am $remark too!"

echo
echo "5) ARITHMETIC"
a=10
b=3
echo "   a = $a, b = $b"
echo "   a + b = $((a + b))"
echo "   a - b = $((a - b))"
echo "   a * b = $((a * b))"
echo "   a / b = $((a / b))"
echo "   a % b = $((a % b))"

echo
echo "6) CONDITIONAL (if / elif / else)"
marks=75
if [ "$marks" -ge 90 ]; then
    echo "   Grade A"
elif [ "$marks" -ge 60 ]; then
    echo "   Grade B"
else
    echo "   Grade C"
fi

echo
echo "7) LOOP (for)"
echo -n "   Counting: "
for i in 1 2 3 4 5; do
    echo -n "$i "
done
echo

echo
echo "8) LOOP (while)"
count=3
while [ "$count" -gt 0 ]; do
    echo "   count = $count"
    count=$((count - 1))
done

echo
echo "9) FUNCTION"
greet() {
    echo "   Hello $1, welcome to shell scripting."
}
greet "Student"

echo
echo "10) COMMAND LINE ARGUMENTS"
echo "   Script name : $0"
echo "   Total args  : $#"

echo
echo "11) EXIT STATUS"
ls / > /dev/null 2>&1
echo "   Status of a successful command : $?"
ls /no_such_folder > /dev/null 2>&1
echo "   Status of a failed command     : $?"

echo
echo "Practical 2 completed successfully."
