# Creo setup

My Creo Parametric 13 (Educational) environment, tuned for 3D printing on a Bambu P2S (PLA, PETG, Elegoo PETG-CF).

## Restore on a new PC

1. Install Creo. Set the shortcut's **Start in** to `C:\Users\Public\Documents`.
2. Close Creo, then from this folder run:
   `powershell -ExecutionPolicy Bypass -File .\restore.ps1`
3. Start Creo. Anything the script replaced is kept next to it as `*.<timestamp>.bak`.

To save changes made in Creo back here: `powershell -ExecutionPolicy Bypass -File .\backup.ps1`

## What's in it

| Folder | Contents | Installed to |
|---|---|---|
| `config/config.pro` | Units/template, flat-bottom holes (180°), hole chart path, sketcher defaults | `C:\Users\Public\Documents` |
| `config/mapkeys.pro` | All mapkeys (Creo 13 keeps them outside config.pro) | `%APPDATA%\PTC\ProENGINEER\Wildfire\.wf\.Settings` |
| `config/creo_parametric_customization.ui` | Ribbon (Print Standards tab) and Ctrl+Shift shortcuts | same as mapkeys |
| `holes/` | `HEATSET_*` insert holes and `PRINT_CLR_*` clearance holes per material | `Creo_Holes` (with Creo's default charts) |
| `materials/` | PLA 1.24, PETG 1.27, PETG-CF 1.29 g/cm³ | working folder |
| `formats/` | A3 landscape + A4 portrait formats, title block table, 3rd-angle drawing setup (`iso_3rd_angle.dtl`) | `Creo_Formats` |
| `templates/start_part.prt` | Start part: mm-N-s, PLA, MODELED_BY / REVISION / DESCRIPTION | `Creo_Templates` |
| `scripts/` | F12 cheat sheet, STL→Orca helper, insert test generators | working folder |
| `test-prints/` | Minimal heat-set insert fit test | — |

Press **F12** in Creo for the full, always-current list of mapkeys and shortcuts.

## Drawings

New drawing → uncheck *Use default template* → **Empty with format** → `A3_LANDSCAPE` or `A4_PORTRAIT`.
The title block fills itself from the part once a view is placed: DESCRIPTION, REVISION, part name, material,
MODELED_BY, date, scale and sheet. Projection is 3rd angle (set in `iso_3rd_angle.dtl`).

To change the title block, edit the table in the format. Keep `&parameters` inside table cells:
in a format, loose notes are evaluated immediately and show `-` in drawings.

## Standards

**Material compensation** (added to hole diameter): PLA +0.10, PETG +0.20, PETG-CF +0.15 mm. Clearance holes get the full amount, insert holes half.

**Heat-set inserts** (generic kit, OD per box): base hole = OD − 0.8 (M2: 2.8, M3: 4.2, M4: 5.2, M5: 6.2, M6: 7.2, M8: 9.2). Depth = insert length + 1. Use with *Tapped* unchecked.

**Rounds and chamfers**

| | PLA | PETG | PETG-CF |
|---|---|---|---|
| Round (outside/inside) | 1.0 | 1.5 | 2.0 |
| Top-edge round | 0.5 | 0.8 | 1.0 |
| Bed chamfer | 0.4 | 0.6 | 0.6 |
| Overhang chamfer 45° | 1.0 | 1.0 | 1.0 |
