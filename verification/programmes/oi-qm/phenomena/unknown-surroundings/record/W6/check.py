"""Own programs on the raw rule in full 3-D (arrays: world, x, y, z).  Everything not named as known is random.  Ends with "all as expected"."""
import numpy as np, itertools, os, subprocess, sys, time
t00 = time.time(); g = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 5); bad = []
def say(name, ok): print(("ok   " if ok else "FAIL ") + name, flush=True); ok or bad.append(name)
def step(old, X):
    m = np.zeros(X.shape, np.uint8)
    for a in (1, 2, 3): m += np.roll(X, 1, a) + np.roll(X, -1, a)
    return ((m + 1) // 3 - old.astype(np.int8)) % 2 == 1
def run(A, B, T):
    S = [A.astype(np.uint8), B.astype(np.uint8)]
    while len(S) <= T: S.append(step(S[-2], S[-1]).astype(np.uint8))
    return S
ROWS = {0: ("100", "0.0", "001"), 1: ("111", "0.0", "111"), 2: ("001", "0.0", "100"), 3: ("101", "1.1", "101")}   # z mod 4 -> rows y, columns x; "." = not known
def known(P, lo, hi, c, plugs, skip=()):            # write the ring into slice P, heights lo..hi (z = 0 at index c[2])
    for z in range(lo, hi + 1):
        for y in range(3):
            for x in range(3):
                if ROWS[z % 4][y][x] != "." and (x, y, z) not in skip: P[:, c[0]+x, c[1]+y, c[2]+z] = int(ROWS[z % 4][y][x])
    for z in plugs: P[:, c[0]+1, c[1]+1, c[2]+z] = 1
rnd = lambda *s: g.integers(0, 2, s, dtype=np.uint8)
F = lambda m: (m >= 2) & (m <= 4)
def ones(X): return sum(np.roll(X, d, a) for a in (1, 2, 3) for d in (1, -1))

# 1. finite block of 58 known cells in random space (13^3 box: nothing gets round within 5 ticks)
W, N = 1500, 13; c = (5, 5, 6); s = (slice(None), 6, 6, 6); n = (slice(None), 6, 6, 7)
def block(skip=(), plugs=(-1,)):
    A, B = rnd(W, N, N, N), rnd(W, N, N, N); known(A, -3, 3, c, plugs, skip); known(B, -3, 3, c, plugs, skip); return A, B
def pair(A, B):                                      # partner start
    B2 = B.copy(); B2[n] ^= 1; return A ^ F(ones(B)) ^ F(ones(B2)), B2
A, B = block(); S = run(A, B, 5); A2, B2 = pair(A, B); S2 = run(A2, B2, 5)
K = np.zeros((N, N, N), bool); K[5:8, 5:8, 3:10] = True; K[6, 6, :] = False; K[6, 6, 5] = True; K[6, 6, 6] = True
say("block: observer has %d cells" % K.sum(), K.sum() == 58)
say("block: slice 4 of s = b in all %d random surroundings, both values of b" % W, (S[4][s] == A[s]).all() and 0 < A[s].mean() < 1)
D = [(S[i] != S2[i]) for i in range(5)]; off = np.ones((N, N, N), bool); off[6, 6, 7] = False
say("block: partner has the same observer start except b", (D[0][:, K].sum(1) == 1).all() and D[0][s].all() and not D[1][:, K].any())
say("block: slices 1, 2, 3 of the partner equal everywhere in space except at n", not any(D[i][:, off].any() for i in (1, 2, 3)))
A3, B3 = pair(A2, B2); say("block: partner of the partner is the start", (A3 == A).all() and (B3 == B).all())
say("block: b is visible again in slice 4 (s differs)", D[4][s].all())
say("block: fixed n, the state of s at slice 2 is b or not b according to n", (S[2][s] == A[s] ^ B[n]).all())
A, B = block(skip=((0, 1, 1),)); S = run(A, B, 4); r = (S[4][s] == A[s]).mean(); say("control: one ring cell unknown (0,1,1): right in %.2f only" % r, r < .95)
A, B = block(); B[:, 6, 6, 5] = 0; S = run(A, B, 4); say("control: plug 0 instead of 1 in slice 1: still returned, but never lost (slice 2 of s is b)", (S[4][s] == A[s]).all() and (S[2][s] == A[s]).all())
# 2. endless ring (torus along z), everything outside AND the holes random, 200 ticks
W2, Z = 40, 24; c = (1, 1, 0); T = 200
def tube(W2):
    A, B = rnd(W2, 6, 6, Z), rnd(W2, 6, 6, Z); p = range(3, Z, 4); known(A, 0, Z-1, c, p); known(B, 0, Z-1, c, p); return A, B
A, B = tube(W2); S = run(A, B, T); sz = np.arange(0, Z, 4); b, h1, b1, h0 = A[:, 2, 2, sz], B[:, 2, 2, sz+1], B[:, 2, 2, sz], A[:, 2, 2, sz+1]
want = (b, b1, b ^ h1, b1 ^ h0)
say("endless ring: s = b, b', b+h1, b'+h0, b, ... at all 200 ticks, 240 stored bits, random outside", all((S[t][:, 2, 2, sz] == want[t % 4]).all() for t in range(T + 1)))
A2, B2 = rnd(W2, 6, 6, Z), rnd(W2, 6, 6, Z); p = range(3, Z, 4); known(A2, 0, Z-1, c, p); known(B2, 0, Z-1, c, p)      # another random outside and other hidden cells
A2[:, 2, 2, sz], B2[:, 2, 2, sz+1], B2[:, 2, 2, sz], A2[:, 2, 2, sz+1] = b ^ 1, h1 ^ 1, b1, h0; S2 = run(A2, B2, T)
O = np.zeros((6, 6, Z), bool); O[1:4, 1:4] = True; O[2, 2] = False; O[2, 2, sz] = O[2, 2, sz+3] = True
say("endless ring: opposite bits, other outside: observer the same at every slice 1, 2, 3 mod 4, different at 0 mod 4", all(((S[t] == S2[t])[:, O].all()) == (t % 4 != 0) for t in range(T + 1)))
q = (S[4*7+2][:, 2, 2, sz+2] == A[:, 2, 2, sz+2] ^ h1).all(); say("warning control: the cell above n carries the same key; an observer that knows its start value never loses b", q)
A2 = A.copy(); A2[:, 1, 2, 9] ^= 1; S3 = run(A2, B, 60); say("control: one wrong ring cell spoils the return", any((S3[4*j][:, 2, 2, sz] != b).any() for j in range(15)))
# 3. convex observer: everything above z = 0 random (n = lowest unknown layer), a box below
W, N = 6000, 11; m = 5; A, B = rnd(W, N, N, N), rnd(W, N, N, N); low = slice(0, m); A[..., low] = 0; B[..., low] = 0
for x, y in ((1, 0), (2, 1), (2, -1)): B[:, m+x, m+y, m-1] = 1
C = B.copy(); C[..., m:] = 0; f = F(ones(C)); A[..., low] = f[..., low]; A[:, m+2, m, m-1] ^= 1; bit = rnd(W); A[:, m, m, m-1] = bit
S = run(A, B, 4); v = [S[3][:, m+x, m+y, m-1] for x, y in ((-1, 0), (0, 1), (0, -1))]; v4 = S[3][:, m+1, m, m-1]; v5 = S[3][:, m, m, m-2]
cert = (v[0] + v[1] + v[2] == 1) & (v4 == 0) & (v5 == 0); out = S[4][:, m, m, m-1] ^ 1
say("box: certificate in %.4f of the runs (3/16 = 0.1875), %d wrong of %d; without certificate right in %.2f" % (cert.mean(), (out != bit)[cert].sum(), cert.sum(), (out == bit)[~cert].mean()), (out == bit)[cert].all() and abs(cert.mean() - 3/16) < .02 and (out == bit)[~cert].mean() < .9)
say("box: certificate chance the same for both bits (%.3f, %.3f)" % (cert[bit == 0].mean(), cert[bit == 1].mean()), abs(cert[bit == 0].mean() - cert[bit == 1].mean()) < .04)
B2 = B.copy(); B2[:, m, m, m] ^= 1; A2 = A ^ F(ones(B)) ^ F(ones(B2)); S2 = run(A2, B2, 4); inn = np.zeros((N, N, N), bool); inn[..., 1:m] = True
say("box: loss exact at slices 1, 2, 3 (pairing, all runs)", (A2[..., 1:m] != A[..., 1:m]).sum() == W and (A2[:, m, m, m-1] != bit).all() and all((S[i] == S2[i])[:, inn].all() for i in (1, 2, 3)))
import flat; best = max(flat.chance(ks, cs, k5, c5) for ks, cs, k5, c5 in [((0, 0, 0, 1), (0, 0, 0, 1), 0, 0)]); say("box: exact count 6 of 32", best == 6)
# 4. stripe ring, lane through a hidden stretch of L cells with EVERY content, stream of random bits every 4 ticks
L = 4; W = 4 ** L; Z = 400; z0 = 200; t, x, y = 0, *np.meshgrid(np.arange(5), np.arange(5), indexing="ij"); a = np.zeros((W, Z), np.uint8); low = z0 - 2*L - 6
pos = np.arange(low % 4 + 4, low, 4); a[:, pos] = rnd(W, len(pos))                                                # message: z - t = pos
def start(a):
    A, B = Rr[0].copy(), Rr[1].copy(); st = ((x + y) % 2)[None, :, :, None]
    A[:, 1:4, 1:4], B[:, 1:4, 1:4] = np.broadcast_to(st, (W, 5, 5, Z))[:, 1:4, 1:4], np.broadcast_to(st, (W, 5, 5, Z))[:, 1:4, 1:4]
    A[:, 2, 2] ^= a; B[:, 2, 2] ^= np.roll(a, 1, 1)
    for i in range(2 * L): (A if i < L else B)[:, 2, 2, z0 + 1 + i % L] ^= (np.arange(W) >> i & 1).astype(np.uint8)
    return A, B
Rr = rnd(W, 5, 5, Z), rnd(W, 5, 5, Z); T = 180; S = run(*start(a), T); w = np.array([S[t][:, 2, 2] ^ (t // 2 % 2) for t in range(T + 1)])
t0 = 2*L + 4; say("lane: after tick %d the word at height L+1 = the word at height 0, L+1 ticks later, for all %d hidden contents" % (t0, W), (w[t0+L+1:, :, z0+L+1] == w[t0:T-L, :, z0]).all() and w[t0:, :, z0].mean() > .1)
k = pos[-12]; a2 = a.copy(); a2[:, k] ^= 1; S2 = run(*start(a2), T); d = np.array([(S[t] != S2[t]) for t in range(T + 1)]); O = np.zeros((5, 5, Z), bool); O[1:4, 1:4] = True; O[2, 2] = False; O[2, 2, [z0-1, z0, z0+L+1, z0+L+2]] = True
see = d[:, :, O].any(2); ok = True; ent = set()
for i in range(W): l = np.flatnonzero(see[:, i]); ent.add(int(l[1])); ok &= list(l - l[1]) == [-1, 0, L+1, L+2]
say("lane: one bit is in the observer at four slices only, e-1, e and e+%d, e+%d, for every content (e between %d and %d: hidden signals delay the word)" % (L+1, L+2, min(ent), max(ent)), ok)
# 5. Lean
lean = os.environ.get("LEAN")
if lean:
    r = subprocess.run([lean, os.path.join(os.path.dirname(os.path.abspath(__file__)), "Return.lean")], capture_output=True, text=True); o = r.stdout + r.stderr
    say("Lean: 13 theorems, standard axioms only", r.returncode == 0 and o.count("depends on axioms") == 13 and "sorry" not in o and "error" not in o and "ofReduce" not in o)
else: print("LEAN not set: Lean part skipped")
print("%.0f s" % (time.time() - t00)); print("all as expected" if not bad else "FAILED: " + "; ".join(bad))
