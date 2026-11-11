"""Generate zone-only DXFs (ISO 5457 style location grid) to import on top of the *_iso formats.
Frame matches make_formats.py: left margin 20 mm, others 10 mm.
Numbers 1..n left->right (top and bottom), letters A.. top->bottom (left and right), I and O skipped."""
import sys, os

SHEETS = {"A4": (210, 297, 1.0, 4, 6), "A3": (420, 297, 1.0, 8, 6), "A2": (594, 420, 1.2, 12, 8),
          "A1": (841, 594, 1.4, 16, 12), "A0": (1189, 841, 1.7, 24, 16)}
LETTERS = [c for c in "ABCDEFGHJKLMNPQRSTUVWXYZ"]
TICK = 5.0

def f(v): return f"{v:.4f}"

def make(name, W, H, k, nx, ny, outdir):
    ents = []
    def line(x1, y1, x2, y2):
        ents.append(f"0\nLINE\n8\nZONES\n10\n{f(x1)}\n20\n{f(y1)}\n30\n0\n11\n{f(x2)}\n21\n{f(y2)}\n31\n0")
    def ctext(cx, cy, h, s):  # approx centre: left-baseline TEXT offset by estimated width
        w = 0.72 * h * len(s)
        ents.append(f"0\nTEXT\n8\nZONES\n10\n{f(cx - w/2)}\n20\n{f(cy - h/2)}\n30\n0\n40\n{f(h)}\n1\n{s}")
    L, B, R, T = 20.0, 10.0, W - 10.0, H - 10.0
    h = min(3.5 * k, 5.0)
    dx, dy = (R - L) / nx, (T - B) / ny
    for i in range(1, nx):                      # vertical ticks top & bottom
        x = L + i * dx
        line(x, T, x, T + TICK); line(x, B, x, B - TICK)
    for j in range(1, ny):                      # horizontal ticks left & right
        y = B + j * dy
        line(L, y, L - TICK, y); line(R, y, R + TICK, y)
    for i in range(nx):                         # numbers
        cx = L + (i + 0.5) * dx
        ctext(cx, T + 5, h, str(i + 1)); ctext(cx, B - 5, h, str(i + 1))
    for j in range(ny):                         # letters, A at top
        cy = T - (j + 0.5) * dy
        ctext(L - 6, cy, h, LETTERS[j]); ctext(R + 5, cy, h, LETTERS[j])
    body = "\n".join(ents)
    out = (f"0\nSECTION\n2\nHEADER\n9\n$INSUNITS\n70\n4\n9\n$EXTMIN\n10\n0\n20\n0\n9\n$EXTMAX\n10\n{W}\n20\n{H}\n"
           f"0\nENDSEC\n0\nSECTION\n2\nENTITIES\n{body}\n0\nENDSEC\n0\nEOF\n")
    p = os.path.join(outdir, f"{name}_zones.dxf")
    open(p, "w", newline="\r\n").write(out)
    print(p)

if __name__ == "__main__":
    outdir = sys.argv[1] if len(sys.argv) > 1 else "."
    for n, (W, H, k, nx, ny) in SHEETS.items():
        make(n, W, H, k, nx, ny, outdir)
