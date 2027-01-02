"""wrong cells on stripes, batch first: arrays (B, X, Y, Z) of 0/1; law: toggle iff p>k or k>=p+3"""
import numpy as np
def step(a, b):
    p = np.zeros_like(b); k = np.zeros_like(b)
    p[..., 1:] += b[..., :-1]; p[..., :-1] += b[..., 1:]
    k[:, 1:] += b[:, :-1]; k[:, :-1] += b[:, 1:]; k[:, :, 1:] += b[:, :, :-1]; k[:, :, :-1] += b[:, :, 1:]
    return b, a ^ ((p > k) | (k >= p + 3))
P = lambda n, z: (z < 0 and z + n >= 0 and (z + n) % 4 == 0) or (z > 0 and z + 2 <= n and (n - z) % 4 == 2) or (z == 0 and n % 2 == 0 and n >= 2)
Q = lambda n, z: (n == 0 and z == 0) or (n >= 2 and (z == n - 2 or z == 2 - n))
B = lambda n, z: z == 0 and n % 2 == 1 and n >= 3
def reader(S, h, age=0, turn=False, o=(0, 0)):
    """endless reader at height h, age = ticks it has already run. lane (2,2). columns (0,0) Q,(0,1) B,(0,2),(1,1) sources,(1,2) contact; turn: half turn about the lane"""
    L = S[0].shape[-1]
    for n in (0, 1):
        m = n + age
        for z in range(-m - 3, m + 4):
            if not 0 <= h + z < L: continue
            for f, x, y in ((Q(m, z), 0, 0), (B(m, z), 0, 1), (P(m, z), 0, 2), (P(m, -z), 1, 1)):
                if f:
                    if turn: x, y = 4 - x, 4 - y
                    S[n][:, x + o[0], y + o[1], h + z] ^= 1
def blank(B_, Z, X=7, Y=7): return [np.zeros((B_, X, Y, Z), np.uint8) for _ in (0, 1)]
def signal(S, b, z, x=2, y=2, up=True):
    """a mover present in batch rows with b=1"""
    S[0][:, x, y, z] ^= np.asarray(b, np.uint8); S[1][:, x, y, z + (1 if up else -1)] ^= np.asarray(b, np.uint8)
def run(S, T, f):
    a, b = S; out = [f(a), f(b)]
    for t in range(2, T + 1): a, b = step(a, b); out.append(f(b))
    return np.array(out), (a, b)
def fC(n, z): return (2 <= z <= n - 3 and (n - z) % 6 == 3) or (z <= -2 and 3 <= z + n and (n + z) % 6 == 3) or (z in (1, -1) and n % 2 == 0) or (z == 0 and n % 6 == 1)
def fD(n, z): return (z <= -2 and 0 <= z + n and (n + z) % 6 == 0) or (z == -1 and n % 2 == 1) or (z == 0 and n % 6 == 4)
def gate(S, h, age=0, o=(0, 0)):
    """AND gate (record U2) at height h: lane a (2,2) from below, helper lane (3,3) from above, contact (3,2), sources (4,2),(5,2),(5,1),(6,2)"""
    L = S[0].shape[-1]
    for n in (0, 1):
        m = n + age
        for z in range(-m - 6, m + 7):
            if not 0 <= h + z < L: continue
            for f, x, y in ((z == 0 and m % 2 == 0, 4, 2), (fC(m, z), 5, 2), (fD(m, z), 5, 1), (fD(m, -z), 6, 2)):
                if f: S[n][:, x + o[0], y + o[1], h + z] ^= 1
