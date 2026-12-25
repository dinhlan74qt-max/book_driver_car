param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$AuditArgs
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$PyScript = Join-Path $ScriptDir "run_qa_audit.py"

$PythonExe = $null
$CmdPython = Get-Command python -ErrorAction SilentlyContinue
if ($CmdPython -and $CmdPython.Source -notlike "*WindowsApps*") {
    $PythonExe = $CmdPython.Source
}

if (-not $PythonExe) {
    $Candidates = @(
        (Join-Path $env:LOCALAPPDATA "Programs\Python\Python312\python.exe"),
        (Join-Path $env:LOCALAPPDATA "Programs\Python\Python311\python.exe"),
        (Join-Path $env:LOCALAPPDATA "Programs\Python\Python313\python.exe")
    )
    foreach ($Candidate in $Candidates) {
        if (Test-Path $Candidate) {
            $PythonExe = $Candidate
            break
        }
    }
}

if (-not $PythonExe) {
    $CmdPy = Get-Command py -ErrorAction SilentlyContinue
    if ($CmdPy) {
        & $CmdPy.Source -3 $PyScript @AuditArgs
        exit $LASTEXITCODE
    }
    Write-Error "Python 3 not found. Please install Python 3 or add it to PATH."
    exit 2
}

& $PythonExe $PyScript @AuditArgs
exit $LASTEXITCODE
