"""Generate ISO 5457 sheet DXFs (A4-A0) with a scaled title block + revision box (lines, labels,
3rd-angle symbol, static text). Parameter values are NOT in the DXF: they live in an invisible Creo
table laid over the cells (formats/titleblock_values.tbl), because &parameters only survive in a
format inside table cells.

Title block (k = 1): 180 x 56 mm, revision box 180 x 20 mm above it. Scale k per sheet below.
Value table (k = 1): 5 columns  [24, 26, 55, 35, 40] mm
                     14 rows    [5, 5, 5, 5, 11, 5, 5, 5, 5, 5, 5, 5, 5, 5] mm (top to bottom)
"""
SHEETS = {"A4": (210, 297, 1.0), "A3": (420, 297, 1.0), "A2": (594, 420, 1.2),
          "A1": (841, 594, 1.4), "A0": (1189, 841, 1.7)}
OWNER = "A. SHATAWY"


def dxf(path, W, H, k):
    ents = []
    f = lambda v: f"{v:.3f}"

    def line(x1, y1, x2, y2, layer="FORMAT"):
        ents.append(f"0\nLINE\n8\n{layer}\n10\n{f(x1)}\n20\n{f(y1)}\n30\n0\n11\n{f(x2)}\n21\n{f(y2)}\n31\n0")

    def text(x, y, h, s):
        ents.append(f"0\nTEXT\n8\nFORMAT\n10\n{f(x)}\n20\n{f(y)}\n30\n0\n40\n{f(h)}\n1\n{s}")

    def circle(x, y, r):
        ents.append(f"0\nCIRCLE\n8\nFORMAT\n10\n{f(x)}\n20\n{f(y)}\n30\n0\n40\n{f(r)}")

    def rect(x1, y1, x2, y2):
        line(x1, y1, x2, y1); line(x2, y1, x2, y2); line(x2, y2, x1, y2); line(x1, y2, x1, y1)

    L, B, R, T = 20, 10, W - 10, H - 10          # ISO 5457 frame: 20 mm binding edge, 10 mm elsewhere
    rect(L, B, R, T)
    x = (L + R) / 2; line(x, B, x, B - 5); line(x, T, x, T + 5)
    y = (B + T) / 2; line(L, y, L - 10, y); line(R, y, R + 5, y)

    # title block in local units (k = 1), origin at its bottom-left corner
    X0, Y0 = R - 180 * k, B
    P = lambda u, v: (X0 + u * k, Y0 + v * k)
    def ln(u1, v1, u2, v2): line(*P(u1, v1), *P(u2, v2))
    def lab(u, v, s): text(*P(u + 1, v - 2.6), 1.8 * k, s)          # label at top-left of a cell
    def txt(u, v, s, h=2.5): text(*P(u, v), h * k, s)

    # outline: title block 0..56, revision box 56..76
    ln(0, 0, 180, 0); ln(180, 0, 180, 76); ln(180, 76, 0, 76); ln(0, 76, 0, 0)
    # revision box
    ln(0, 56, 180, 56)
    for v in (61, 66, 71): ln(0, v, 180, v)
    for u in (24, 105, 140): ln(u, 56, u, 76)
    for u, s in ((0, "REV"), (24, "DESCRIPTION"), (105, "DATE"), (140, "BY")):
        txt(u + 1, 57.6, s, 1.8)
    # tolerance block 0..50
    ln(50, 0, 50, 56); ln(0, 40, 50, 40)
    for v in (35, 30, 25, 20, 15, 10, 5): ln(0, v, 50, v)
    txt(1, 51, "GENERAL TOLERANCES", 2.0); txt(1, 46.5, "UNLESS OTHERWISE STATED", 1.8)
    for v, s in ((35, "X"), (30, "X.X"), (25, "X.XX"), (20, "X.XXX"), (15, "ANGLES (deg)")):
        txt(1, v + 1.4, s, 2.0); txt(20.5, v + 1.4, "+/-", 2.0)
    txt(1, 11.4, "SURFACE Ra (um)", 2.0)
    txt(1, 6.4, "DO NOT SCALE DRAWING", 1.8)
    txt(1, 1.4, "BREAK SHARP EDGES", 1.8)
    # middle 50..140
    ln(50, 40, 140, 40); ln(50, 30, 180, 30); ln(50, 20, 180, 20); ln(50, 10, 180, 10)
    ln(105, 30, 105, 40); ln(80, 0, 80, 20); ln(110, 0, 110, 20); ln(140, 0, 140, 56); ln(160, 20, 160, 30)
    lab(50, 56, "TITLE"); lab(50, 40, "DRAWING No."); lab(105, 40, "REV"); lab(50, 30, "MATERIAL")
    lab(50, 20, "DRAWN"); lab(80, 20, "CHECKED"); lab(110, 20, "APPROVED")
    for u in (50, 80, 110): lab(u, 10, "DATE")
    # right 140..180
    lab(140, 56, "PROJECTION"); lab(140, 30, "SCALE"); lab(160, 30, "UNITS"); lab(140, 20, "SHEET"); lab(140, 10, "OWNER")
    txt(161.5, 21.4, "mm"); txt(141.5, 1.4, OWNER)
    # third-angle symbol (ISO 5456-2): truncated cone side view left, end view (circles) right
    cu, cv = 160, 44
    ln(cu - 13, cv + 4, cu - 13, cv - 4); ln(cu - 13, cv + 4, cu - 3, cv + 2)
    ln(cu - 13, cv - 4, cu - 3, cv - 2); ln(cu - 3, cv + 2, cu - 3, cv - 2)
    ln(cu - 15, cv, cu - 1, cv)
    circle(*P(cu + 7, cv), 4 * k); circle(*P(cu + 7, cv), 2 * k)
    ln(cu + 1.5, cv, cu + 12.5, cv); ln(cu + 7, cv - 5.5, cu + 7, cv + 5.5)
    txt(152, 33.5, "3RD ANGLE", 1.8)

    body = "\n".join(ents)
    out = (f"0\nSECTION\n2\nHEADER\n9\n$INSUNITS\n70\n4\n9\n$EXTMIN\n10\n0\n20\n0\n9\n$EXTMAX\n10\n{W}\n20\n{H}\n"
           f"0\nENDSEC\n0\nSECTION\n2\nENTITIES\n{body}\n0\nENDSEC\n0\nEOF\n")
    open(path, "w", newline="\r\n").write(out)
    print(f"{path}: {W}x{H}, k={k}, title block corner at ({R}, {B}), {len(ents)} entities")


if __name__ == "__main__":
    for name, (W, H, k) in SHEETS.items():
        dxf(f"{name}_iso.dxf", W, H, k)
