# Operating System Practicals (03010503PC05)

All 13 practicals from the OS lab manual are extracted here as separate, runnable files.

Everything lives in this folder only: `D:\OS-Practicals`

## Index

| No. | Aim | File | Type |
|-----|-----|------|------|
| 1 | Study of basic commands of Linux | `practical-01-linux-commands/practical-01-linux-commands.sh` | Shell |
| 2 | Study the basics of shell programming | `practical-02-shell-basics/practical-02-shell-basics.sh` | Shell |
| 3 | Sum of all digits of a given number | `practical-03-sum-of-digits/practical-03-sum-of-digits.sh` | Shell |
| 4 | Validate the entered date (dd-mm-yyyy) | `practical-04-validate-date/practical-04-validate-date.sh` | Shell |
| 5 | Check whether a string is a palindrome | `practical-05-palindrome/practical-05-palindrome.sh` | Shell |
| 6 | Say Good morning / Afternoon / Evening on login | `practical-06-greeting/practical-06-greeting.sh` | Shell |
| 7 | C program to create a child process | `practical-07-child-process/practical-07-child-process.c` | C (Linux) |
| 8 | Biggest of three numbers as command line arguments | `practical-08-biggest-of-three/practical-08-biggest-of-three.sh` | Shell |
| 9 | Printing a pattern using loops | `practical-09-pattern/practical-09-pattern.sh` | Shell |
| 10 | Check whether a given file exists | `practical-10-file-exists/practical-10-file-exists.sh` | Shell |
| 11 | Process creation using C (gcc) | `practical-11-process-creation/practical-11-process-creation.c` | C (Linux) |
| 12 | FCFS and Round Robin scheduling | `practical-12-fcfs-round-robin/practical-12-fcfs.c`, `practical-12-round-robin.c` | C |
| 13 | Banker's Algorithm | `practical-13-bankers/practical-13-bankers.c` | C |

Verified sample outputs for every practical are saved in `outputs/`.

## Open in VS Code

```powershell
code D:\OS-Practicals
```

## Requirements (already installed on this machine)

* **Git Bash** – runs all `.sh` files: `C:\Program Files\Git\bin\bash.exe`
* **GCC (MinGW-w64 16.2)** – installed with `winget install BrechtSanders.WinLibs.POSIX.UCRT`.
  Restart VS Code once so the new `gcc` on `PATH` is picked up.
* Practical **7** and **11** use `fork()`, which only exists on Linux. Run them with
  WSL / a Linux machine / Docker. All other practicals run natively on Windows.

## How to run

### Shell scripts

```powershell
bash .\practical-03-sum-of-digits\practical-03-sum-of-digits.sh
```

Interactive scripts ask for input. Two also accept arguments:

```powershell
bash .\practical-08-biggest-of-three\practical-08-biggest-of-three.sh 12 45 30
bash .\practical-09-pattern\practical-09-pattern.sh 5
```

### C programs (Windows)

```powershell
cd .\practical-12-fcfs-round-robin
gcc -Wall -o practical-12-fcfs.exe practical-12-fcfs.c
.\practical-12-fcfs.exe
```

Sample input for FCFS (`3` processes):

```
3
0 5
1 3
2 8
```

### C programs using fork() (Linux)

```bash
gcc practical-07-child-process.c -o practical-07-child-process
./practical-07-child-process
```

On Windows without WSL, Docker works too:

```powershell
docker run --rm -it -v "${PWD}:/work" -w /work gcc:13 bash -c "gcc practical-07-child-process.c -o p7 && ./p7"
```

(If Docker Desktop refuses the folder, enable file sharing for drive `D:` in
**Docker Desktop → Settings → Resources → File sharing**, or use WSL instead.)

### Run every practical automatically

```powershell
powershell -ExecutionPolicy Bypass -File .\run-demo.ps1
```

This feeds sample inputs, runs all shell scripts, builds and runs the Windows C
programs, and saves the result in `outputs/`. Practicals 7 and 11 are executed
through Docker when it is available.

### From VS Code

Press `Ctrl+Shift+B` to build all Windows C programs, or use
**Terminal → Run Task** and pick:

* `OS: Run current shell script (Git Bash)` – runs the `.sh` file that is open
* `OS: Build all C programs (Windows)`
* `OS: Build FCFS` / `OS: Build Round Robin` / `OS: Build Bankers`

## Notes on the code

* Practical 4 in the manual only checks the leap year. This version fully
  validates `dd-mm-yyyy` (format, month range, days in the month, leap year).
* Practical 5 reverses the string with a Bash loop so it does not need the
  external `rev` command (missing in Git Bash).
* Practical 8 supports real command line arguments, matching the aim, and falls
  back to interactive input when no arguments are given.
* Practicals 12 and 13 keep the manual's algorithm and output format.
