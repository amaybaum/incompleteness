"""Time-reversed glider search for B2 (RESULT-INTERIM section 8.4), as registered.

Majority rule (at least 4 of 6), v(s) = u(1-s). Seeds 0..19999 of numpy default_rng: radius r in
{1,2,3}, density d ~ U(0.15, 0.8), v(1) and v(2) random off 2Z^3 in {-r..r}^3, then four distinct
face sites of the origin set in v(1). Forward evolution to s = 300 on arrays cropped to the
support (margin 2). Outcomes: "trigger" (an even bit at some s >= 1), "periodic" (pair state
recurs with w = 0), "candidate" (recurs translated by w != 0; sent to glider_check.py), "none"
(none of these by s = 300). Cap: 60 minutes wall clock; the seeds actually run are reported.

Usage: python3 -I glider_search.py OUT_DIR   (writes glider_candidates.json and glider_search_out.txt)
"""
import json, os, subprocess, sys, time
import numpy as np

K = 4; SEEDS = 20000; SMAX = 300; CAP = 3600.0; M = 2

class St:
    """A configuration: dense int8 array `a` whose index 0 sits at coordinate `o`."""
    def __init__(self, a, o): self.a, self.o = a, np.array(o)

def from_points(pts):
    if not pts: return St(np.zeros((1,1,1), np.int8), (0,0,0))
    p = np.array(pts); lo = p.min(0); a = np.zeros(tuple(p.max(0) - lo + 1), np.int8)
    a[tuple((p - lo).T)] = 1; return St(a, lo)

def points(st):
    return [tuple(int(t) for t in p) for p in (np.argwhere(st.a) + st.o)]

def frame(x, y):
    """Common frame of x and y padded by M: returns (X, Y, origin)."""
    pts = [np.argwhere(s.a) + s.o for s in (x, y)]
    pts = np.concatenate(pts) if sum(len(p) for p in pts) else np.zeros((1,3), int)
    lo = pts.min(0) - M; hi = pts.max(0) + M
    sh = tuple(hi - lo + 1); out = []
    for s in (x, y):
        A = np.zeros(sh, np.int8); q = np.argwhere(s.a)
        if len(q): A[tuple((q + s.o - lo).T)] = 1
        out.append(A)
    return out[0], out[1], lo

def nbsum(u):
    s = np.zeros(u.shape, np.int8)
    for ax in range(3):
        s += np.roll(u, 1, ax); s += np.roll(u, -1, ax)
    return s

def step(x, y):
    X, Y, lo = frame(x, y)
    return St(((nbsum(X) >= K).astype(np.int8)) ^ Y, lo)

def even_mask(st, w=(0,0,0)):
    idx = np.indices(st.a.shape) + st.o.reshape(3,1,1,1) - np.array(w).reshape(3,1,1,1)
    return (idx % 2 == 0).all(0)

def has_even(st, w=(0,0,0)): return bool(np.any(st.a.astype(bool) & even_mask(st, w)))

def canon(x, y):
    """Canonical key of the pair (x, y) and the componentwise minimum of its support."""
    X, Y, lo = frame(x, y)
    q = np.argwhere(X | Y)
    if len(q) == 0: return (b"", ()), lo
    a = q.min(0); b = q.max(0) + 1
    sl = tuple(slice(a[i], b[i]) for i in range(3))
    return (X[sl].tobytes() + b"|" + Y[sl].tobytes(), tuple(b - a)), lo + a

def classify(v1, v2, smax=SMAX):
    v = {1: v1, 2: v2}
    for s in (1, 2):
        if has_even(v[s]): return ("trigger", s, None, None)
    seen = {}
    k, m = canon(v[2], v[1]); seen[k] = (2, m)
    for s in range(3, smax + 1):
        v[s] = step(v[s-1], v[s-2])
        if has_even(v[s]): return ("trigger", s, None, None)
        k, m = canon(v[s], v[s-1])
        if k in seen:
            s0, m0 = seen[k]; w = tuple(int(t) for t in (m - m0))
            return ("periodic" if w == (0,0,0) else "candidate", s0, s - s0, w)
        seen[k] = (s, m)
    return ("none", smax, None, None)

FACES = [(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]

def seed_data(seed):
    rng = np.random.default_rng(seed)
    r = int(rng.integers(1, 4)); d = rng.uniform(0.15, 0.8)
    g = np.indices((2*r+1,)*3).reshape(3, -1).T - r
    odd = ~(g % 2 == 0).all(1)
    v1 = [tuple(int(t) for t in p) for p in g[(rng.random(len(g)) < d) & odd]]
    v2 = [tuple(int(t) for t in p) for p in g[(rng.random(len(g)) < d) & odd]]
    for i in rng.choice(6, 4, replace=False): v1.append(FACES[int(i)])
    return sorted(set(v1)), sorted(set(v2))

# ---- controls -------------------------------------------------------------------------------
B12_0 = [[-1,-1,-1],[-1,-1,1],[-1,0,-1],[-1,0,0],[-1,0,1],[-1,1,-1],[0,-1,-1],[0,-1,0],
         [0,-1,1],[0,0,-1],[0,1,1],[1,-1,-1],[1,-1,1],[1,0,0],[1,1,1]]
B12_1 = [[-1,0,-1],[-1,0,1],[-1,1,-1],[-1,1,0],[0,-1,1],[0,1,-1],[0,1,0],[1,-1,0],
         [1,0,-1],[1,0,1],[1,1,-1],[1,1,0]]
OSC120_0 = [[-2,-1,-2],[-2,-1,-1],[-2,-1,0],[-2,-1,1],[-2,0,1],[-1,-2,-1],[-1,-2,0],[-1,-2,1],
            [-1,-1,-1],[-1,-1,1],[-1,-1,2],[-1,0,-1],[-1,0,0],[-1,1,-1],[-1,1,0],[-1,1,1],[-1,1,2],
            [-1,2,-2],[-1,2,0],[-1,2,1],[0,-2,1],[0,-1,-1],[0,-1,2],[0,1,-2],[0,1,-1],[0,2,1],
            [1,-2,-2],[1,-2,2],[1,-1,1],[1,-1,2],[1,0,-2],[1,0,2],[1,1,-2],[1,1,-1],[2,-2,1],
            [2,-1,2],[2,1,-1],[2,1,0]]
OSC120_1 = [[-2,-2,-1],[-2,0,-1],[-2,1,-1],[-2,1,0],[-2,1,1],[-2,1,2],[-2,2,1],[-1,-2,-1],
            [-1,-2,2],[-1,-1,-1],[-1,0,-2],[-1,0,-1],[-1,0,2],[-1,1,0],[-1,2,-1],[0,-2,1],
            [0,0,-1],[1,-2,0],[1,-2,1],[1,-2,2],[1,-1,0],[1,0,-1],[1,0,1],[1,0,2],[1,1,-1],
            [1,1,1],[1,1,2],[1,2,0],[1,2,1],[2,-2,1],[2,-1,-1],[2,-1,2],[2,0,-1],[2,1,-1],
            [2,1,0],[2,1,1],[2,1,2],[2,2,-1]]

def controls():
    res = []
    # reversibility of this simulator: 20 ticks forward, then 20 back
    x, y = from_points(B12_0), from_points(B12_1)
    for _ in range(20): x, y = step(x, y), x
    x, y = y, x
    for _ in range(20): x, y = step(x, y), x
    res.append(("reversibility over 20 ticks", sorted(points(y)) == sorted(map(tuple, B12_0))
                and sorted(points(x)) == sorted(map(tuple, B12_1))))
    c = classify(from_points(OSC120_0), from_points(OSC120_1))
    res.append(("OSC120 classified periodic (w = 0, P = 120)", c[0] == "periodic" and c[2] == 120))
    c = classify(from_points(B12_0), from_points(B12_1))
    res.append(("B12 reversed classified trigger at s = 14", c[0] == "trigger" and c[1] == 14))
    # detector positive control: pairs p0, p1, p2, then the translate of p0 by w
    p = [from_points([(0,0,1),(1,2,0)]), from_points([(2,1,0)]), from_points([(1,1,1),(0,2,0)])]
    w = (5, -3, 2)
    seq = p + [St(p[0].a.copy(), p[0].o + np.array(w)), St(p[1].a.copy(), p[1].o + np.array(w))]
    seen = {}; found = None
    for s in range(1, len(seq)):
        k, m = canon(seq[s], seq[s-1])
        if k in seen:
            found = (s - seen[k][0], tuple(int(t) for t in m - seen[k][1])); break
        seen[k] = (s, m)
    res.append(("detector returns P = 3, w = (5, -3, 2) on a synthetic translate", found == (3, w)))
    return res

if __name__ == "__main__":
    out = sys.argv[1]; lines = []
    ctr = controls()
    for name, ok in ctr: lines.append("control: %s: %s" % (name, "PASS" if ok else "FAIL"))
    counts = {"trigger": 0, "periodic": 0, "candidate": 0, "none": 0}
    cands = []; maxdepth = 0; t0 = time.time(); ran = 0
    for seed in range(SEEDS):
        if time.time() - t0 > CAP: break
        v1, v2 = seed_data(seed)
        kind, s, P, w = classify(from_points(v1), from_points(v2))
        counts[kind] += 1; ran += 1
        if kind == "trigger": maxdepth = max(maxdepth, s - 1)
        if kind == "candidate":
            cands.append({"seed": seed, "v1": [list(p) for p in v1], "v2": [list(p) for p in v2],
                          "s0": s, "P": P, "w": list(w)})
    cj = os.path.join(out, "glider_candidates.json")
    with open(cj, "w") as f: json.dump(cands, f, indent=0); f.write("\n")
    lines.append("seeds run: 0..%d (%d of %d)%s" % (ran - 1, ran, SEEDS, "" if ran == SEEDS else "; cap reached"))
    lines.append("outcomes: trigger %d, periodic %d, candidate (w != 0) %d, none within %d ticks %d"
                 % (counts["trigger"], counts["periodic"], counts["candidate"], SMAX, counts["none"]))
    lines.append("largest record-free depth among trigger outcomes: ticks 0..-%d (finite stage only)" % (maxdepth - 1) if maxdepth >= 1 else "no trigger outcome")
    chk = subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "glider_check.py"), cj],
                         capture_output=True, text=True)
    clines = chk.stdout.strip().splitlines()
    lines += ["checker: " + l for l in clines]
    ctl_ok = all(ok for _, ok in ctr) and chk.returncode == 0 and clines and clines[0].endswith("PASS")
    passed = [l for l in clines if l.startswith("candidate ") and l.endswith(": PASS")]
    if not ctl_ok:
        lines.append("VERDICT: void (a control failed)")
    elif passed:
        lines.append("VERDICT: found. A certificate passes the independent checker: not SublatticePastTwoSided maj (even sublattice), for every configuration. Nothing follows for positive Haar measure.")
    else:
        lines.append("VERDICT: not found. No conclusion; this is not evidence for a positive answer. Nothing follows for positive Haar measure.")
    with open(os.path.join(out, "glider_search_out.txt"), "w") as f: f.write("\n".join(lines) + "\n")
    print("\n".join(lines))
