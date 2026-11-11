"""Generate the sheet DXFs (border, centring marks, 3rd-angle symbol, general note) that the
Creo formats were built from. The title block itself is a Creo table (formats/titleblock.tbl):
&parameters only survive in a format inside table cells, not in loose or imported notes."""
import sys

def dxf(path, W, H):
    ents = []
    def line(x1, y1, x2, y2, layer="FORMAT"):
        ents.append(f"0\nLINE\n8\n{layer}\n10\n{x1}\n20\n{y1}\n30\n0\n11\n{x2}\n21\n{y2}\n31\n0")
    def rect(x1, y1, x2, y2):
        line(x1, y1, x2, y1); line(x2, y1, x2, y2); line(x2, y2, x1, y2); line(x1, y2, x1, y1)
    def text(x, y, h, s):
        ents.append(f"0\nTEXT\n8\nFORMAT\n10\n{x}\n20\n{y}\n30\n0\n40\n{h}\n1\n{s}")
    def circle(x, y, r):
        ents.append(f"0\nCIRCLE\n8\nFORMAT\n10\n{x}\n20\n{y}\n30\n0\n40\n{r}")

    L, B, R, T = 20, 10, W - 10, H - 10          # ISO 5457: 20 mm binding margin, 10 mm elsewhere
    rect(L, B, R, T)
    # centring marks
    for x in ((L + R) / 2,):
        line(x, B, x, B - 5); line(x, T, x, T + 5)
    for y in ((B + T) / 2,):
        line(L, y, L - 10, y); line(R, y, R + 5, y)

    # Title block values live in a Creo table (titleblock.csv) placed in the bottom-right corner,
    # because loose notes in a format lose their &parameters. Here: only static items above it.
    x0 = R - 180
    text(x0, B + 52, 2.5, "GENERAL TOLERANCES: ISO 2768-m   DO NOT SCALE DRAWING   BREAK SHARP EDGES")
    # third-angle projection symbol (ISO 5456-2): trapezoid left, circles right
    cx, cy = R - 16, B + 53
    line(cx - 12, cy + 4, cx - 12, cy - 4)
    line(cx - 12, cy + 4, cx - 3, cy + 2)
    line(cx - 12, cy - 4, cx - 3, cy - 2)
    line(cx - 3, cy + 2, cx - 3, cy - 2)
    line(cx - 14, cy, cx - 1, cy, "CENTER")
    circle(cx + 7, cy, 4); circle(cx + 7, cy, 2)
    line(cx + 1.5, cy, cx + 12.5, cy, "CENTER"); line(cx + 7, cy - 5.5, cx + 7, cy + 5.5, "CENTER")

    body = "\n".join(ents)
    out = (f"0\nSECTION\n2\nHEADER\n9\n$INSUNITS\n70\n4\n9\n$EXTMIN\n10\n0\n20\n0\n9\n$EXTMAX\n10\n{W}\n20\n{H}\n"
           f"0\nENDSEC\n0\nSECTION\n2\nENTITIES\n{body}\n0\nENDSEC\n0\nEOF\n")
    open(path, "w", newline="\r\n").write(out)
    print("wrote", path, len(ents), "entities")

dxf("A3_sheet.dxf", 420, 297)
dxf("A4_sheet.dxf", 210, 297)
