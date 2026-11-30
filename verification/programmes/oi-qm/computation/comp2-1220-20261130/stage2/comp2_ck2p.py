"""COMP-2 Stage 2, control CK2' (approved replacement of CK2): the rule of SM:240 over Z/2 on a ring of N
sites, N odd, x_i(t+1) = x_{i-1}(t) + x_{i+1}(t) + 1 - x_i(t-1) mod 2. Exact enumeration at N = 3 and 5:
(a) phi has no fixed point (all 4^N two-slice states); (b) for every two-slice background, every pair of
distinct input sites and both ENC2 pairs (0, 1) and (1, 0) (inputs overwrite the current slice; previous
slice keeps the background), every RD2 read (the value mod 2) at ticks 0..16 is affine in (x1, x2).
Each enumeration is run twice and compared."""
import itertools, sys


def step(u, v, N):
    return v, tuple((v[(i - 1) % N] + v[(i + 1) % N] + 1 - u[i]) % 2 for i in range(N))


def check(N, T=16):
    states = list(itertools.product((0, 1), repeat=N))
    fixed = sum(1 for u in states for v in states if step(u, v, N) == (u, v))
    nonaffine = 0
    reads = 0
    for bu in states:
        for bv in states:
            for i, j in itertools.permutations(range(N), 2):
                for s0, s1 in ((0, 1), (1, 0)):
                    tr = {}
                    for x1, x2 in itertools.product((0, 1), repeat=2):
                        v = list(bv); v[i] = s1 if x1 else s0; v[j] = s1 if x2 else s0
                        u, w = bu, tuple(v)
                        seq = [w]
                        for _ in range(T):
                            u, w = step(u, w, N)
                            seq.append(w)
                        tr[(x1, x2)] = seq
                    for t in range(T + 1):
                        for k in range(N):
                            reads += 1
                            if tr[(0, 0)][t][k] ^ tr[(0, 1)][t][k] ^ tr[(1, 0)][t][k] ^ tr[(1, 1)][t][k]:
                                nonaffine += 1
    return fixed, reads, nonaffine


ok = True
for N in (3, 5):
    r1, r2 = check(N), check(N)
    ok &= r1 == r2 and r1[0] == 0 and r1[2] == 0
    print(f"CK2' N={N}: fixed_points={r1[0]} reads={r1[1]} nonaffine_reads={r1[2]} replay={'PASS' if r1 == r2 else 'FAIL'}")
print(f"CK2' {'GREEN' if ok else 'NOT GREEN'}")
sys.exit(0 if ok else 1)
