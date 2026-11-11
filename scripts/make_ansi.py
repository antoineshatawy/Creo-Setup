"""ANSI (ASME Y14.1) sheets A-E: same frame/title block as make_formats.py, plus zone DXFs.
Units cell reads INCH. Output: ANSI_<s>.dxf and ANSI_<s>_zones.dxf (DXF geometry in mm)."""
import sys, os
from make_formats import dxf
from make_zones import make
IN = 25.4
# name: (W in, H in, k, zones across, zones down)
SHEETS = {"A": (8.5, 11, 1.0, 4, 5), "B": (17, 11, 1.0, 8, 5), "C": (22, 17, 1.2, 10, 8),
          "D": (34, 22, 1.4, 16, 10), "E": (44, 34, 1.7, 20, 16)}
out = sys.argv[1] if len(sys.argv) > 1 else "."
for n, (w, h, k, nx, ny) in SHEETS.items():
    W, H = round(w * IN, 2), round(h * IN, 2)
    p = os.path.join(out, f"ANSI_{n}.dxf")
    dxf(p, W, H, k)
    s = open(p, newline="").read().replace("\r\n1\r\nmm\r\n", "\r\n1\r\nINCH\r\n")
    open(p, "w", newline="").write(s)
    make(f"ANSI_{n}", W, H, k, nx, ny, out)
