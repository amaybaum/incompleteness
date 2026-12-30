# decisions in long random plans, both sides; reference: density matrix of the visible cells with forgotten decision
from w import *
import numpy as np, sys, collections
def U(a, n):
    N = np.arange(2 ** n); M = np.zeros((2 ** n, 2 ** n), complex)
    if a[0] == 'H':
        b = 1 << a[1]
        for i in N: M[i, i] += (-1 if i & b else 1) / 2 ** .5; M[i ^ b, i] += 1 / 2 ** .5
    elif a[0] == 'S':
        for i in N: M[i, i] = 1j if i >> a[1] & 1 else 1
    else:
        for i in N: M[i ^ ((i >> a[1] & 1) << a[2]), i] = 1
    return M
nv = 4; UU = {a: U(a, nv) for a in acts(range(nv))}; N = np.arange(16); PR = {(c, d): np.diag((N >> c & 1 == d).astype(float)) for c in range(nv) for d in (0, 1)}
def ref(r, act):
    if act[0] != 'D': u = UU[act]; return u @ r @ u.conj().T
    o = 0
    for d in (0, 1):
        u = PR[act[1], d]
        if d == act[3]: u = UU[act[2]] @ u
        o = o + u @ r @ u.conj().T
    return o
def world(s, act, n, note, turn):
    if act[0] != 'D': return do(s, act, n)
    if note is not None:
        if turn: s = do(s, ('H', note), n)
        s = do(s, ('C', act[1], note), n)
    if s[1] >> act[1] & 1 == act[3]: s = do(s, act[2], n)
    return s
def plan(rng, L, sides=((0, 1), (2, 3))):
    out = [rng.choice(acts(range(nv))) for _ in range(12)]; w = []
    for _ in range(L):
        S = rng.choice(sides)
        if rng.random() < .3:
            c = rng.choice(S); t = [i for i in S if i != c][0]; w.append(('D', c, rng.choice([('H', t), ('H', t), ('S', t)]), rng.randrange(2)))
        else: w.append(rng.choice(acts(S)))
    return out + w
def go(M, unknown, turn, plans, L, seed, both=True):
    rng = random.Random(seed); n = nv + (2 if both else 1) * M; bad = []; dec = []
    for _ in range(plans):
        p = plan(rng, L); st = []
        for y in range(2 ** n):
            for x in range(2 ** (n - nv) if unknown else 1):
                psi = tuple((2 * (x >> (i - nv) & 1) if i >= nv else 0, 0, 1 << i) for i in range(n)); st.append((psi, x << nv, y))
        r = np.zeros((16, 16), complex); r[0, 0] = 1; ptr = [0, 0]; hit = None
        for a in p:
            note = None; tu = False
            if a[0] == 'D' and M:
                k = a[1] // 2 if both else 0; note = nv + k * M + ptr[k] % M; tu = turn and (ptr[k] // M) % 2 == 1; ptr[k] += 1
            elif a[0] == 'D': ptr[a[1] // 2] += 1
            st = [world(s, a, n, note, tu) for s in st]; r = ref(r, a)
            h = np.bincount([s[1] & 15 for s in st], minlength=16) / len(st)
            if abs(h - np.real(np.diag(r))).max() > 1e-9: hit = max(ptr); break
        bad.append(hit); dec.append(max(ptr))
    f = sorted(b for b in bad if b); return ('wrong in', len(f), 'of', plans, 'plans; decisions of the busier side at first wrong chance: least', f[0] if f else None, 'median', f[len(f) // 2] if f else None, '; most decisions reached without error', max([d for d, b in zip(dec, bad) if not b] + [0]))
if __name__ == '__main__':
    print('no copy        ', *go(0, 0, 0, 100, 60, 1), flush=True)
    for M in (1, 2, 3): print('ring', M, 'blank  ', *go(M, 0, 0, 60 if M < 3 else 25, 60, 2), flush=True)
    for M in (1, 2): print('one ring', M, 'unknown      ', *go(M, 1, 0, 40, 60, 3, False), flush=True)
    for M in (1, 2): print('one ring', M, 'unknown,turned', *go(M, 1, 1, 40, 60, 3, False), flush=True)
    for M in (1, 2, 3, 4): print('one ring', M, 'blank,turned  ', *go(M, 0, 1, 40, 60, 3, False), flush=True)
