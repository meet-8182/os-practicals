#!/usr/bin/env bash
# =============================================================================
# Practical 1 : Study of Basic Commands of Linux
# Course      : Operating System (03010503PC05)
# Run         : bash practical-01-linux-commands.sh
# Works on    : Linux, WSL and Git Bash (Windows)
# =============================================================================

set -u

# Work inside a temporary sandbox so nothing in the project is touched.
WORK_DIR="$(mktemp -d 2>/dev/null || mktemp -d -t os-practical)"
cd "$WORK_DIR" || exit 1

show() {
    echo
    echo "================================================================"
    echo " $1"
    echo "================================================================"
}

show "1) pwd : print working directory"
pwd

show "2) mkdir : make a directory"
mkdir os_demo
ls -F

show "3) cd : change directory"
cd os_demo
pwd

show "4) cd .. : move up one directory"
cd ..
pwd

show "5) echo : display text on the screen"
echo "Welcome to the Operating System practical."

show "6) cat : display the contents of a file"
printf 'Line 1: Linux\nLine 2: Commands\nLine 3: cat\nLine 4: head\nLine 5: tail\n' > notes.txt
cat notes.txt

show "7) head : print the first lines of a file"
head -n 2 notes.txt

show "8) tail : print the last lines of a file"
tail -n 2 notes.txt

show "9) cp : copy files"
cp notes.txt notes_copy.txt
ls -l notes*.txt

show "10) mv : rename / move a file"
mv notes_copy.txt renamed.txt
ls -l

show "11) wc : count lines, words and characters"
wc notes.txt

show "12) grep : search text inside a file"
grep -n "Linux" notes.txt

show "13) pipe (|) : output of one command as input of another"
cat notes.txt | grep -c "Line"

show "14) whoami : print the current user"
whoami

show "15) rmdir : remove an empty directory"
mkdir empty_dir
rmdir empty_dir
echo "empty_dir removed."

show "16) free : display RAM details (Linux only)"
if command -v free >/dev/null 2>&1; then
    free -h
else
    echo "[free is a Linux-only command and is not available in Git Bash.]"
fi

show "17) man : display the manual page of a command"
if command -v man >/dev/null 2>&1; then
    man ls | head -n 5
else
    echo "[man is not installed here, Git Bash provides 'ls --help' instead.]"
    ls --help | head -n 3
fi

show "18) clear : clear the screen (kept last)"
echo "[clear is skipped in this demo so the output stays visible.]"

cd ..
rm -rf "$WORK_DIR"

echo
echo "Practical 1 completed successfully."
