# Copies the live Creo setup from this PC back into the repo, then commits and pushes (needs Git installed).
# Usage (from the repo folder):  powershell -ExecutionPolicy Bypass -File .\backup.ps1
param(
  [string]$Work = 'C:\Users\Public\Documents',
  [string]$Settings = (Join-Path $env:APPDATA 'PTC\ProENGINEER\Wildfire\.wf\.Settings')
)
$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot
Copy-Item "$Work\config.pro" "$repo\config\" -Force
Copy-Item "$Settings\mapkeys.pro", "$Settings\creo_parametric_customization.ui" "$repo\config\" -Force
Copy-Item "$Work\*.mtl" "$repo\materials\" -Force
Copy-Item "$Work\Creo_Templates\*" "$repo\templates\" -Force
Copy-Item "$Work\creo_cheatsheet.ps1", "$Work\open_latest_stl_in_orca.ps1" "$repo\scripts\" -Force
Copy-Item "$Work\Creo_Holes\HEATSET_*.hol", "$Work\Creo_Holes\PRINT_CLR_*.hol" "$repo\holes\" -Force

$fmt = Join-Path $Work 'Creo_Formats'
Copy-Item "$fmt\iso_3rd_angle.dtl", "$fmt\*_sheet.dxf" "$repo\formats\" -Force
Get-ChildItem $fmt -File | Where-Object { $_.Name -match '^(.+\.(frm|tbl))\.(\d+)$' } |
  Group-Object { $Matches[1] } | ForEach-Object {
    $latest = $_.Group | Sort-Object { [int]($_.Name -replace '.*\.','') } | Select-Object -Last 1
    Copy-Item $latest.FullName (Join-Path "$repo\formats" $_.Name) -Force }

if (Get-Command git -ErrorAction SilentlyContinue) {
  git -C $repo add -A
  git -C $repo commit -m "Backup $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
  git -C $repo push
} else { Write-Host 'Files copied. Git not found: commit and push them yourself.' }
