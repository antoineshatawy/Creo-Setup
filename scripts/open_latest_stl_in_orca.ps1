# Opens the newest .stl in this folder in Orca Slicer. Called by the Creo "xs" mapkey.
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$stl = Get-ChildItem -Path $dir -Filter *.stl | Sort-Object LastWriteTime | Select-Object -Last 1
if (-not $stl) { exit }
$candidates = @(
  "$env:ProgramFiles\OrcaSlicer\orca-slicer.exe",
  "${env:ProgramFiles(x86)}\OrcaSlicer\orca-slicer.exe",
  "$env:LOCALAPPDATA\Programs\OrcaSlicer\orca-slicer.exe"
)
$orca = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $orca) {
  $cmd = Get-Command orca-slicer.exe -ErrorAction SilentlyContinue
  if ($cmd) { $orca = $cmd.Source }
}
if ($orca) { Start-Process -FilePath $orca -ArgumentList "`"$($stl.FullName)`"" }
else { Start-Process -FilePath $stl.FullName }
