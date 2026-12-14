# Copy every skill in this repo into every agent's global skills folder. Real copies, never symlinks:
# Antigravity and Gemini cannot read symlinked skills.
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$targets = @(
  '.claude\skills', '.cursor\skills', '.grok\skills', '.agents\skills', '.config\opencode\skills',
  '.gemini\skills', '.gemini\antigravity\skills', '.gemini\antigravity-cli\skills', '.gemini\config\skills'
) | ForEach-Object { Join-Path $HOME $_ }
$skills = Get-ChildItem -Directory $repo | Where-Object { Test-Path (Join-Path $_.FullName 'SKILL.md') }
if (-not $skills) { throw "no skills found in $repo" }
foreach ($t in $targets) {
  New-Item -ItemType Directory -Force -Path $t | Out-Null
  foreach ($s in $skills) {
    $dest = Join-Path $t $s.Name
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse -Force $s.FullName $dest
  }
  Write-Host "installed $($skills.Count) skills -> $t"
}
