#Requires -Version 5.1
<#
  One-click launcher for the zero-dependency CP-02 dashboard proxy.
  Run:  powershell -ExecutionPolicy Bypass -File .\start.ps1
  Or double-click start-powershell.cmd (which bypasses the execution policy).
#>
$ErrorActionPreference = "Stop"
Set-Location -LiteralPath $PSScriptRoot
$Host.UI.RawUI.WindowTitle = "cocan-ultra-dashboard"

$node = Get-Command node -ErrorAction SilentlyContinue
if (-not $node) {
  Write-Host ""
  Write-Host "[cocan-ultra-dashboard] Node.js 18+ is required." -ForegroundColor Yellow
  Write-Host "Install it from https://nodejs.org/ and run this file again."
  Write-Host ""
  Read-Host "Press Enter to close"
  exit 1
}

try {
  $major = [int]((& node -p "process.versions.node" 2>$null).Split(".")[0])
} catch {
  $major = 0
}
if ($major -lt 18) {
  Write-Host ""
  Write-Host "[cocan-ultra-dashboard] Node.js $major detected; Node.js 18+ is required." -ForegroundColor Yellow
  Write-Host ""
  Read-Host "Press Enter to close"
  exit 1
}

Write-Host "[cocan-ultra-dashboard] local:  http://127.0.0.1:8787" -ForegroundColor Cyan
Write-Host "[cocan-ultra-dashboard] LAN:    add --lan"
Write-Host "[cocan-ultra-dashboard] press Ctrl+C to stop"
Write-Host ""

& node .\server.mjs @args
$code = $LASTEXITCODE
if ($code -ne 0) {
  Write-Host ""
  Write-Host "[cocan-ultra-dashboard] server exited with code $code." -ForegroundColor Yellow
  Write-Host "Node.js 18+ is required: https://nodejs.org/"
  Write-Host ""
  Read-Host "Press Enter to close"
}
exit $code
