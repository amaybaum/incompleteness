"""Search a rod (cross-section W x W columns, any subset of cells, period H along z) with a colouring g such that
 every known cell sees two known ones and two known zeros (then it always toggles, whatever the rest is),
 n (unknown) sees the same, s sees five known cells with exactly one or four ones (then s follows n)."""
import sys, os, itertools, subprocess
CAD = os.environ.get("CADICAL", "cadical")
def solve(W, H, s, n, most, tmo=20, W2=None):
    W2 = W2 or W
    c = [0]; cl = []
    def nv(): c[0] += 1; return c[0]
    cells = [(x, y, z) for x in range(W) for y in range(W2) for z in range(H)]
    p = {r: nv() for r in cells}; q = {r: nv() for r in cells}
    def nb(r):
        o = []
        for a in range(3):
            for d in (1, -1):
                m = list(r); m[a] += d
                if a == 2: m[2] %= H
                o.append(tuple(m))
        return o
    for r in cells:
        cl.append([-p[r], -q[r]])
        if r in (s, n): cl += [[-p[r]], [-q[r]]]
        N = nb(r)
        for v in (p, q):
            L = [v[m] for m in N if m in v]
            for S in itertools.combinations(range(6), 5):
                k = [v[N[i]] for i in S if N[i] in v]
                if r == s: continue
                if r == n: cl.append(k)
                else: cl.append(k + [-p[r]]); cl.append(k + [-q[r]])
    O = [m for m in nb(s) if m != n]
    if any(m not in p for m in O): return None
    f = nv()                                         # f: exactly one is 1 ; not f: exactly one is 0
    for m in O: cl.append([p[m], q[m]])
    for v, l in ((p, f), (q, -f)):
        cl.append([-l] + [v[m] for m in O])
        for a, b in itertools.combinations(O, 2): cl.append([-l, -v[a], -v[b]])
    if most is not None:                              # sequential counter
        k = []
        for r in cells: u = nv(); cl += [[-p[r], u], [-q[r], u]]; k.append(u)
        prev = None
        for u in k:
            cur = [nv() for _ in range(most + 1)]
            cl.append([-u, cur[0]])
            if prev:
                for j in range(most + 1):
                    cl.append([-prev[j], cur[j]])
                    if j: cl.append([-u, -prev[j-1], cur[j]])
            cl.append([-cur[most]]); prev = cur
    t = "p cnf %d %d\n" % (c[0], len(cl)) + "".join(" ".join(map(str, k)) + " 0\n" for k in cl)
    o = subprocess.run([CAD, "-q", "-t", str(tmo)], input=t, capture_output=True, text=True).stdout
    if "s UNSAT" in o: return False
    if "s SAT" not in o: return "time"
    m = {int(x) for l in o.splitlines() if l.startswith("v") for x in l[1:].split()}
    return {r: (1 if p[r] in m else 0 if q[r] in m else None) for r in cells}
def show(g, W, H, s, n, W2=None):
    for z in range(H):
        print("z", z)
        for y in range(W2 or W): print("  ", "".join("s" if (x, y, z) == s else "n" if (x, y, z) == n else "." if g[x, y, z] is None else str(g[x, y, z]) for x in range(W)))
if __name__ == "__main__":
    for W, W2 in ((3,3),(4,3),(4,4),(5,4),(5,5)):
        for H in (2, 4, 6, 8):
            for d in ("z", "x"):
                hit=False
                for sx in range(1, W-1):
                    for sy in range(1, W2-1):
                        s = (sx, sy, 0); n = (sx, sy, 1) if d == "z" else (sx+1, sy, 0)
                        g = solve(W, H, s, n, None, 10, W2)
                        if g and g != "time":
                            hit=True; lo = sum(v is not None for v in g.values()); best = g
                            while True:
                                h = solve(W, H, s, n, lo-1, 5, W2)
                                if not h or h == "time": break
                                best = h; lo = sum(v is not None for v in h.values())
                            print(W, W2, H, d, s, "SAT cells", lo, "of", W*W2*H, "last", h if h in (False,"time") else "", flush=True)
                            show(best, W, H, s, n, W2)
                            break
                    if hit: break
                print(W, W2, H, d, "found" if hit else "none", flush=True)
                if hit and "-a" not in sys.argv: sys.exit()
