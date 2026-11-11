# Moves PDFs just exported by Creo (working dir) into Documents\Creo_PDFs. Called by the Creo "xp" mapkey.
$src = Split-Path -Parent $MyInvocation.MyCommand.Path
$dst = Join-Path ([Environment]::GetFolderPath("MyDocuments")) "Creo_PDFs"
New-Item -ItemType Directory -Force -Path $dst | Out-Null
Start-Sleep -Seconds 2
$cut = (Get-Date).AddMinutes(-2)
Get-ChildItem -Path $src -Filter *.pdf | Where-Object { $_.LastWriteTime -gt $cut } | ForEach-Object { Move-Item -Force $_.FullName (Join-Path $dst $_.Name) }
Start-Process explorer.exe $dst
