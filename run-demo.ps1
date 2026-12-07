# Run every OS practical with sample inputs and save the output.
# Usage: powershell -ExecutionPolicy Bypass -File .\run-demo.ps1

$ErrorActionPreference = 'Stop'

$root    = $PSScriptRoot
$outputs = Join-Path $root 'outputs'
New-Item -ItemType Directory -Force $outputs | Out-Null

# ---------------------------------------------------------------- Git Bash --
$bashCandidates = @(
    'C:\Program Files\Git\bin\bash.exe',
    'C:\Program Files (x86)\Git\bin\bash.exe'
)
$bash = $bashCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $bash) {
    $bash = (Get-Command bash -ErrorAction SilentlyContinue).Source
}
if (-not $bash) {
    throw 'Git Bash was not found. Install Git for Windows first.'
}

# --------------------------------------------------------------------- GCC --
$gcc = (Get-Command gcc -ErrorAction SilentlyContinue).Source
if (-not $gcc) {
    $gcc = Get-ChildItem "$env:LOCALAPPDATA\Microsoft\WinGet\Packages" `
        -Recurse -Filter gcc.exe -ErrorAction SilentlyContinue |
        Select-Object -First 1 -ExpandProperty FullName
}
if (-not $gcc) {
    Write-Host '[warn] gcc not found - C programs 12 and 13 will be skipped.' -ForegroundColor Yellow
}

function Invoke-ShellPractical {
    param([string]$Name, [string]$Dir, [string]$Command)
    Write-Host "`n=== $Name ===" -ForegroundColor Cyan
    Push-Location (Join-Path $root $Dir)
    try {
        & $bash -c $Command 2>&1 |
            Tee-Object -FilePath (Join-Path $outputs "$Name-output.txt")
    }
    finally {
        Pop-Location
    }
}

function Invoke-CPractical {
    param([string]$Name, [string]$Dir, [string]$Source, [string]$InputText)
    if (-not $gcc) { return }

    Write-Host "`n=== $Name ===" -ForegroundColor Cyan
    Push-Location (Join-Path $root $Dir)
    try {
        $exe = [System.IO.Path]::GetFileNameWithoutExtension($Source) + '.exe'
        & $gcc -Wall -o $exe $Source
        if ($LASTEXITCODE -ne 0) {
            Write-Host "[error] compilation failed for $Source" -ForegroundColor Red
            return
        }
        $InputText |
            & (Join-Path (Get-Location) $exe) 2>&1 |
            Tee-Object -FilePath (Join-Path $outputs "$Name-output.txt")
    }
    finally {
        Pop-Location
    }
}

function Invoke-LinuxPractical {
    param([string]$Name, [string]$Dir, [string]$Source)
    if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
        Write-Host "`n=== $Name (skipped) ===" -ForegroundColor Yellow
        Write-Host 'fork() needs Linux. Install WSL or start Docker Desktop, then rerun.'
        return
    }

    Write-Host "`n=== $Name (Linux via Docker) ===" -ForegroundColor Cyan
    $container = "os-$Name"
    try {
        docker rm -f $container 2>$null | Out-Null
        docker create --name $container alpine:latest sleep 300 | Out-Null
        docker start $container | Out-Null
        docker exec $container mkdir -p /work
        docker cp (Join-Path $root "$Dir\$Source") "${container}:/work/main.c"
        docker exec $container sh -c `
            'apk add --no-cache gcc musl-dev > /dev/null 2>&1 && cd /work && gcc main.c -o app && ./app' 2>&1 |
            Tee-Object -FilePath (Join-Path $outputs "$Name-output.txt")
    }
    catch {
        Write-Host "[warn] Docker run failed: $($_.Exception.Message)" -ForegroundColor Yellow
    }
    finally {
        docker rm -f $container 2>$null | Out-Null
    }
}

# ------------------------------------------------------------- Practicals ---
Invoke-ShellPractical 'practical-01' 'practical-01-linux-commands' 'bash practical-01-linux-commands.sh'
Invoke-ShellPractical 'practical-02' 'practical-02-shell-basics' "printf 'Joy\nexcellent\n' | bash practical-02-shell-basics.sh"
Invoke-ShellPractical 'practical-03' 'practical-03-sum-of-digits' 'echo 12345 | bash practical-03-sum-of-digits.sh'
Invoke-ShellPractical 'practical-04' 'practical-04-validate-date' 'echo 29-02-2024 | bash practical-04-validate-date.sh; echo 31-04-2023 | bash practical-04-validate-date.sh'
Invoke-ShellPractical 'practical-05' 'practical-05-palindrome' 'echo madam | bash practical-05-palindrome.sh; echo hello | bash practical-05-palindrome.sh'
Invoke-ShellPractical 'practical-06' 'practical-06-greeting' 'bash practical-06-greeting.sh Student'

Invoke-LinuxPractical 'practical-07' 'practical-07-child-process' 'practical-07-child-process.c'

Invoke-ShellPractical 'practical-08' 'practical-08-biggest-of-three' 'bash practical-08-biggest-of-three.sh 12 45 30'
Invoke-ShellPractical 'practical-09' 'practical-09-pattern' 'bash practical-09-pattern.sh 5'
Invoke-ShellPractical 'practical-10' 'practical-10-file-exists' 'bash practical-10-file-exists.sh dp.txt missing.txt'

Invoke-LinuxPractical 'practical-11' 'practical-11-process-creation' 'practical-11-process-creation.c'

Invoke-CPractical 'practical-12-fcfs' 'practical-12-fcfs-round-robin' 'practical-12-fcfs.c' "3`n0 5`n1 3`n2 8`n"
Invoke-CPractical 'practical-12-round-robin' 'practical-12-fcfs-round-robin' 'practical-12-round-robin.c' "3`n0 10`n0 5`n0 8`n2`n"
Invoke-CPractical 'practical-13' 'practical-13-bankers' 'practical-13-bankers.c' `
    "5 3`n7 5 3`n3 2 2`n9 0 2`n2 2 2`n4 3 3`n0 1 0`n2 0 0`n3 0 2`n2 1 1`n0 0 2`n3 3 2`n"

Write-Host "`nAll practicals finished. Outputs are in: $outputs" -ForegroundColor Green
