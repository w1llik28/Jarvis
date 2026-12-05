$ErrorActionPreference = 'Stop'
$Project = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Project
$npmPath = (Get-Command npm.cmd -ErrorAction SilentlyContinue).Source
if (-not $npmPath) { $npmPath = "$env:ProgramFiles\nodejs\npm.cmd" }
if (-not (Test-Path $npmPath)) { Write-Host 'Run setup.ps1 first.' -ForegroundColor Yellow; exit 1 }
if (-not (Test-Path (Join-Path $Project 'node_modules\electron'))) { & (Join-Path $Project 'setup.ps1') }
& $npmPath start
