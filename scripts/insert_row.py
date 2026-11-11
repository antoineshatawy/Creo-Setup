"""Generate a heat-set insert hole test: one bar per thread size, 4 blind holes each.
Holes step -0.2/-0.1/0/+0.1 mm around the PLA chart value. A plain tab marks the
small-hole end of each bar. Output: watertight ASCII STL."""
import math, struct, sys

N = 64                      # circle segments (and perimeter samples per cell)
Q = N // 4                  # samples per cell side
OFFS = [-0.2, -0.1, 0.0, 0.1]
# thread, insert OD, PLA chart hole, test depth (longest common insert + 1)
SIZES = [("M2", 3.2, 2.85, 5), ("M3", 5, 4.25, 7), ("M4", 6, 5.25, 7),
         ("M5", 7, 6.25, 7), ("M6", 8, 7.25, 9), ("M8", 10, 9.25, 9)]
FLOOR = 1.5                 # material under each hole
TAB = 6.0                   # plain tab length at the small-hole end
GAP = 4.0                   # gap between bars

tris = []

def perim(x0, y0, w, h):
    """Q samples per side, counter-clockwise, starting at bottom-left corner."""
    pts = []
    for i in range(Q): pts.append((x0 + w * i / Q, y0))
    for i in range(Q): pts.append((x0 + w, y0 + h * i / Q))
    for i in range(Q): pts.append((x0 + w - w * i / Q, y0 + h))
    for i in range(Q): pts.append((x0, y0 + h - h * i / Q))
    return pts

def add(a, b, c):
    tris.append((a, b, c))

def quad(a, b, c, d):          # a-b-c-d counter-clockwise seen from outside
    add(a, b, c); add(a, c, d)

def cell(x0, y0, w, h, T, dia=None, depth=0):
    P = perim(x0, y0, w, h)
    cx, cy = x0 + w / 2, y0 + h / 2
    # bottom: fan, facing down (clockwise seen from above)
    for i in range(N):
        a, b = P[i], P[(i + 1) % N]
        add((cx, cy, 0), (b[0], b[1], 0), (a[0], a[1], 0))
    if dia is None:
        for i in range(N):
            a, b = P[i], P[(i + 1) % N]
            add((cx, cy, T), (a[0], a[1], T), (b[0], b[1], T))
        return P
    r = dia / 2
    zb = T - depth
    # circle points aligned with perimeter samples (start at the -135 deg corner)
    C = [(cx + r * math.cos(-3 * math.pi / 4 + 2 * math.pi * i / N),
          cy + r * math.sin(-3 * math.pi / 4 + 2 * math.pi * i / N)) for i in range(N)]
    for i in range(N):
        j = (i + 1) % N
        p0, p1, c0, c1 = P[i], P[j], C[i], C[j]
        # top annulus (facing up)
        quad((p0[0], p0[1], T), (p1[0], p1[1], T), (c1[0], c1[1], T), (c0[0], c0[1], T))
        # hole wall (facing inward toward the axis)
        quad((c0[0], c0[1], T), (c1[0], c1[1], T), (c1[0], c1[1], zb), (c0[0], c0[1], zb))
        # flat hole bottom (facing up)
        add((cx, cy, zb), (c0[0], c0[1], zb), (c1[0], c1[1], zb))
    return P

def bar(y0, od, base, depth):
    w = od + 6.0
    T = depth + FLOOR
    cells = [(0.0, TAB, None)] + [(TAB + k * w, w, base + o) for k, o in enumerate(OFFS)]
    for x0, cw, d in cells:
        cell(x0, y0, cw, w, T, d, depth)
    # outer walls: walk the bar outline using each cell's own perimeter samples
    L = TAB + 4 * w
    def wall(a, b):              # outward-facing wall between top/bottom of edge a->b (CCW outline)
        quad((a[0], a[1], 0), (b[0], b[1], 0), (b[0], b[1], T), (a[0], a[1], T))
    for x0, cw, _ in cells:
        P = perim(x0, y0, cw, w)
        for i in range(Q):                       # bottom side (y = y0)
            wall(P[i], P[i + 1])
        for i in range(2 * Q, 3 * Q):            # top side (y = y0 + w)
            wall(P[i], P[(i + 1) % N])
    P = perim(L - w, y0, w, w)                   # right end
    for i in range(Q, 2 * Q): wall(P[i], P[i + 1])
    P = perim(0.0, y0, TAB, w)                   # left end
    for i in range(3 * Q, 4 * Q): wall(P[i], P[(i + 1) % N])
    return w


H = 16.0
T = 9 + FLOOR
x = 0.0
cells = [(0.0, TAB, None, 0)]
x = TAB
for name, od, base, depth in SIZES:
    w = od + 6.0
    cells.append((x, w, base, depth)); x += w
L = x
def wall(a, b):
    quad((a[0], a[1], 0), (b[0], b[1], 0), (b[0], b[1], T), (a[0], a[1], T))
for x0, cw, d, dep in cells:
    cell(x0, 0.0, cw, H, T, d, dep)
    P = perim(x0, 0.0, cw, H)
    for i in range(Q): wall(P[i], P[i + 1])
    for i in range(2 * Q, 3 * Q): wall(P[i], P[(i + 1) % N])
x0, cw = cells[-1][0], cells[-1][1]
P = perim(x0, 0.0, cw, H)
for i in range(Q, 2 * Q): wall(P[i], P[i + 1])
P = perim(0.0, 0.0, TAB, H)
for i in range(3 * Q, 4 * Q): wall(P[i], P[(i + 1) % N])

def normal(a, b, c):
    u = [b[i] - a[i] for i in range(3)]; v = [c[i] - a[i] for i in range(3)]
    n = (u[1]*v[2]-u[2]*v[1], u[2]*v[0]-u[0]*v[2], u[0]*v[1]-u[1]*v[0])
    l = math.sqrt(sum(x * x for x in n)) or 1
    return tuple(x / l for x in n)

# checks: every edge used exactly twice, in opposite directions; positive volume
key = lambda p: tuple(round(x, 6) for x in p)
edges = {}
vol = 0.0
for a, b, c in tris:
    for p, q in ((a, b), (b, c), (c, a)):
        edges[(key(p), key(q))] = edges.get((key(p), key(q)), 0) + 1
    vol += (a[0]*(b[1]*c[2]-b[2]*c[1]) - a[1]*(b[0]*c[2]-b[2]*c[0]) + a[2]*(b[0]*c[1]-b[1]*c[0])) / 6
bad = sum(1 for (p, q), n in edges.items() if n != 1 or edges.get((q, p)) != 1)
print(f"triangles={len(tris)} volume={vol/1000:.1f} cm3 bad_edges={bad}")

out = sys.argv[1] if len(sys.argv) > 1 else "heatset_insert_test_PLA.stl"
with open(out, "wb") as f:
    f.write(b"heatset insert test".ljust(80, b" "))
    f.write(struct.pack("<I", len(tris)))
    for a, b, c in tris:
        f.write(struct.pack("<12fH", *normal(a, b, c), *a, *b, *c, 0))
print("wrote", out)
