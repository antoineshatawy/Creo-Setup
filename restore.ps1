# Restores this Creo setup onto a Windows PC. Close Creo first.
# Usage (from the repo folder):  powershell -ExecutionPolicy Bypass -File .\restore.ps1
param(
  [string]$Work = 'C:\Users\Public\Documents',   # Creo start-in folder (paths in config.pro assume this)
  [string]$Settings = (Join-Path $env:APPDATA 'PTC\ProENGINEER\Wildfire\.wf\.Settings')
)
$ErrorActionPreference = 'Stop'
$repo  = $PSScriptRoot
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

function Put($src, $destDir) {
  New-Item -ItemType Directory -Force -Path $destDir | Out-Null
  foreach ($f in Get-ChildItem $src) {
    $dest = Join-Path $destDir $f.Name
    if (Test-Path $dest) { Copy-Item $dest "$dest.$stamp.bak" }   # keep what was there
    Copy-Item $f.FullName $dest -Force
    Write-Host "  $($f.Name) -> $destDir"
  }
}

if (Get-Process xtop -ErrorAction SilentlyContinue) { throw 'Creo is running. Close it and run again.' }

Write-Host 'Config, mapkeys, ribbon and shortcuts'
Put "$repo\config\config.pro" $Work
Put "$repo\config\mapkeys.pro" $Settings
Put "$repo\config\creo_parametric_customization.ui" $Settings

Write-Host 'Materials, template, scripts'
Put "$repo\materials\*.mtl" $Work
Put "$repo\templates\*" (Join-Path $Work 'Creo_Templates')
Put "$repo\scripts\*.ps1" $Work

Write-Host 'Drawing formats, title block table, 3rd-angle drawing setup'
Put "$repo\formats\*" (Join-Path $Work 'Creo_Formats')

Write-Host 'Hole charts (Creo defaults + custom)'
$holes = Join-Path $Work 'Creo_Holes'
$creo = Get-ChildItem 'C:\Program Files\PTC' -Directory -Filter 'Creo *' -ErrorAction SilentlyContinue |
        Sort-Object Name | Select-Object -Last 1
if ($creo) { Put (Join-Path $creo.FullName 'Common Files\text\hole\*.hol') $holes }
else { Write-Warning 'Creo install not found; copy its Common Files\text\hole\*.hol into Creo_Holes yourself.' }
Put "$repo\holes\*.hol" $holes

Write-Host "`nDone. Make sure the Creo shortcut's 'Start in' is $Work, then start Creo."
