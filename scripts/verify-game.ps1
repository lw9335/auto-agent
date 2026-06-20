param(
  [string]$Path = "index.html"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $Path)) {
  throw "Missing game file: $Path"
}

$html = Get-Content -Raw -LiteralPath $Path
$checks = @(
  @{ Name = "declares an HTML document"; Pattern = "<!doctype html>" },
  @{ Name = "contains the game canvas"; Pattern = 'id="gameCanvas"' },
  @{ Name = "contains score UI"; Pattern = 'id="score"' },
  @{ Name = "contains lives UI"; Pattern = 'id="lives"' },
  @{ Name = "defines startGame"; Pattern = "function startGame" },
  @{ Name = "defines resetGame"; Pattern = "function resetGame" },
  @{ Name = "defines updateGame"; Pattern = "function updateGame" },
  @{ Name = "uses requestAnimationFrame"; Pattern = "requestAnimationFrame" },
  @{ Name = "supports keyboard control"; Pattern = "keydown" },
  @{ Name = "supports pointer control"; Pattern = "pointermove" }
)

foreach ($check in $checks) {
  if ($html -notlike "*$($check.Pattern)*") {
    throw "Verification failed: $($check.Name)"
  }
}

if ($html -match "https?://") {
  throw "Verification failed: game should not require external network assets"
}

Write-Output "Game verification passed."
