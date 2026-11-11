"""Minimal heat-set insert fit test: one cup per size (chart hole, 2 mm wall, 1 mm floor)."""
import math, struct, sys

N = 64
WALL, FLOOR, GAP = 2.0, 1.0, 3.0
# thread, PLA chart hole, depth (common insert length + 1)
SIZES = [("M2", 2.85, 5), ("M3", 4.25, 7), ("M4", 5.25, 7),
         ("M5", 6.25, 7), ("M6", 7.25, 9), ("M8", 9.25, 9)]
tris = []
add = lambda a, b, c: tris.append((a, b, c))

def cup(cx, cy, hole, depth):
    ri, ro = hole / 2, hole / 2 + WALL
    H = depth + FLOOR
    zb = FLOOR
    ang = [2 * math.pi * i / N for i in range(N)]
    O = [(cx + ro * math.cos(a), cy + ro * math.sin(a)) for a in ang]
    I = [(cx + ri * math.cos(a), cy + ri * math.sin(a)) for a in ang]
    for i in range(N):
        j = (i + 1) % N
        o0, o1, i0, i1 = O[i], O[j], I[i], I[j]
        add((cx, cy, 0), (o1[0], o1[1], 0), (o0[0], o0[1], 0))                      # bottom, down
        add((o0[0], o0[1], 0), (o1[0], o1[1], 0), (o1[0], o1[1], H))                # outer wall
        add((o0[0], o0[1], 0), (o1[0], o1[1], H), (o0[0], o0[1], H))
        add((o0[0], o0[1], H), (o1[0], o1[1], H), (i1[0], i1[1], H))                # top rim, up
        add((o0[0], o0[1], H), (i1[0], i1[1], H), (i0[0], i0[1], H))
        add((i0[0], i0[1], H), (i1[0], i1[1], H), (i1[0], i1[1], zb))               # inner wall
        add((i0[0], i0[1], H), (i1[0], i1[1], zb), (i0[0], i0[1], zb))
        add((cx, cy, zb), (i0[0], i0[1], zb), (i1[0], i1[1], zb))                   # hole floor, up
    return ro

x = 0.0
for name, hole, depth in SIZES:
    ro = hole / 2 + WALL
    x += ro
    cup(x, 0.0, hole, depth)
    x += ro + GAP

def normal(a, b, c):
    u = [b[i] - a[i] for i in range(3)]; v = [c[i] - a[i] for i in range(3)]
    n = (u[1]*v[2]-u[2]*v[1], u[2]*v[0]-u[0]*v[2], u[0]*v[1]-u[1]*v[0])
    l = math.sqrt(sum(t * t for t in n)) or 1
    return tuple(t / l for t in n)

key = lambda p: tuple(round(t, 6) for t in p)
edges, vol = {}, 0.0
for a, b, c in tris:
    for p, q in ((a, b), (b, c), (c, a)):
        edges[(key(p), key(q))] = edges.get((key(p), key(q)), 0) + 1
    vol += (a[0]*(b[1]*c[2]-b[2]*c[1]) - a[1]*(b[0]*c[2]-b[2]*c[0]) + a[2]*(b[0]*c[1]-b[1]*c[0])) / 6
bad = sum(1 for (p, q), n in edges.items() if n != 1 or edges.get((q, p)) != 1)
print(f"triangles={len(tris)} volume={vol/1000:.2f} cm3 bad_edges={bad} length={x-GAP:.1f} mm")

out = sys.argv[1] if len(sys.argv) > 1 else "heatset_insert_cups_PLA.stl"
with open(out, "wb") as f:
    f.write(b"heatset insert cups".ljust(80, b" "))
    f.write(struct.pack("<I", len(tris)))
    for a, b, c in tris:
        f.write(struct.pack("<12fH", *normal(a, b, c), *a, *b, *c, 0))
print("wrote", out)
