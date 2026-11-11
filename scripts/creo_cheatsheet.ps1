# Builds a searchable Creo mapkey cheat sheet from mapkeys.pro and opens it. Run by the Creo F12 mapkey.
$mk  = Join-Path $env:APPDATA 'PTC\ProENGINEER\Wildfire\.wf\.Settings\mapkeys.pro'
$out = Join-Path $PSScriptRoot 'creo_cheatsheet.html'
function Enc($s) { [System.Net.WebUtility]::HtmlEncode($s) }

$groups = [ordered]@{
  'Features'                 = @('s','e','r','h','c','p','d','g')
  'Datums'                   = @('a','k','$F5','$F6','$F7','$F8','0','9')
  'View & display'           = @('1','2','3','4','z','vf','vt','vr','vi','vh','vu','vx')
  'Selection filter'         = @('fs','fg','ff','fd','fq')
  'Material & analysis'      = @('mp','mg','mc','mw','mm','tk')
  'Print standards (mm)'     = @('jp','jg','jc','jtp','jtg','jtc','up','ug','uc','u4')
  'Print standards (inch)'   = @('qp','qg','qc','qtp','qtg','qtc','yp','yg','yc','y4')
  'Units'                    = @('ui','um')
  'Files & export'           = @('xs','xt','xp','xd','ww','of','$F11','$F12')
}
$map = [ordered]@{}
if (Test-Path $mk) {
  foreach ($line in Get-Content $mk -Encoding UTF8) {
    if ($line -match '^\W*mapkey (\S+) @MAPKEY_NAME(.*?)(?: \(\S+\))?;') { $map[$Matches[1]] = $Matches[2] }
  }
}
$sections = ''
$used = @{}
foreach ($g in $groups.Keys) {
  $rows = ''
  foreach ($k in $groups[$g]) {
    if ($map.Contains($k)) { $rows += "<tr><td class=k>$(Enc ($k -replace '^\$',''))</td><td>$(Enc $map[$k])</td></tr>"; $used[$k] = 1 }
  }
  if ($rows) { $sections += "<section><h2>$(Enc $g)</h2><table>$rows</table></section>" }
}
$rows = ''
foreach ($k in $map.Keys) { if (-not $used.Contains($k)) { $rows += "<tr><td class=k>$(Enc ($k -replace '^\$',''))</td><td>$(Enc $map[$k])</td></tr>" } }
if ($rows) { $sections += "<section><h2>Other</h2><table>$rows</table></section>" }

$shortcuts = @(
  @('Ctrl+Shift+R','Round'), @('Ctrl+Shift+M','Mirror'), @('Ctrl+Shift+L','Shell'),
  @('Ctrl+Shift+P','Datum plane'), @('Ctrl+Shift+O','Datum point'), @('Ctrl+Shift+N','View normal'),
  @('Ctrl+Shift+E','Erase not displayed'), @('Ctrl+Shift+W','Select working directory'),
  @('Ctrl+Shift+I','Assemble (assembly)'), @('Ctrl+Shift+C','Create component (assembly)'),
  @('Ctrl+R','Repaint'), @('Ctrl+Shift+S','Save a copy (Creo default)'), @('Ctrl+Shift+A','Appearance (Creo default)'))
$rows = ($shortcuts | ForEach-Object { "<tr><td class=k>$($_[0])</td><td>$($_[1])</td></tr>" }) -join ''
$sections += "<section><h2>Keyboard shortcuts</h2><table>$rows</table></section>"
$sections += @"
<section><h2>Hole charts (Hole &rsaquo; Standard)</h2><table>
<tr><td class=k>HEATSET_PLA / _PETG / _PETG_CF</td><td>Heat-set insert holes. Uncheck Tapped, depth = insert length + 1.</td></tr>
<tr><td class=k>PRINT_CLR_PLA / _PETG / _PETG_CF</td><td>Screw clearance holes (close / medium / free), compensated per material.</td></tr>
<tr><td class=k>Drill point</td><td>Default 180&deg; (flat). Type 118 for real drilled holes.</td></tr>
</table></section>
"@
$stamp = Get-Date -Format 'yyyy-MM-dd HH:mm'
$html = @"
<!DOCTYPE html><html><head><meta charset="utf-8"><title>Creo cheat sheet</title><style>
body{font:14px/1.4 'Segoe UI',system-ui,sans-serif;margin:0;background:#f4f5f7;color:#1d2330}
header{position:sticky;top:0;background:#1d2330;color:#fff;padding:12px 20px;display:flex;gap:16px;align-items:center}
header h1{font-size:17px;margin:0;font-weight:600}header small{opacity:.6}
input{flex:1;max-width:340px;padding:7px 10px;border-radius:6px;border:0;font-size:14px}
main{columns:3 340px;column-gap:16px;padding:16px 20px}
section{break-inside:avoid;background:#fff;border-radius:8px;padding:10px 14px;margin:0 0 16px;box-shadow:0 1px 2px #0001}
h2{font-size:12px;text-transform:uppercase;letter-spacing:.06em;color:#6b7385;margin:4px 0 6px}
table{border-collapse:collapse;width:100%}td{padding:3px 4px;border-top:1px solid #eef0f3;vertical-align:top}
tr:first-child td{border-top:0}td.k{font:600 13px Consolas,monospace;color:#2f6fd6;white-space:nowrap;width:1%;padding-right:12px}
.hide{display:none}</style></head><body>
<header><h1>Creo cheat sheet</h1><input id=q placeholder="Filter (e.g. round, petg, export)" autofocus><small>updated $stamp</small></header>
<main>$sections</main>
<script>document.getElementById('q').addEventListener('input',e=>{const v=e.target.value.toLowerCase();
document.querySelectorAll('section').forEach(s=>{let any=0;s.querySelectorAll('tr').forEach(r=>{const m=r.textContent.toLowerCase().includes(v);r.classList.toggle('hide',!m);any|=m});s.classList.toggle('hide',!any)})})</script>
</body></html>
"@
Set-Content -Path $out -Value $html -Encoding UTF8
Start-Process $out
