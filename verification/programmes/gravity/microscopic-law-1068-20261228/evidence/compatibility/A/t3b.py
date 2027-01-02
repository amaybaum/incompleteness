import numpy as np, sys, time
mode, L, T, nt, seed = sys.argv[1], int(sys.argv[2]), float(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
rng = np.random.default_rng(seed); d = 3; sh = (L, L, L)
n = np.indices(sh)
eta = [np.ones(sh), (-1.0) ** n[0], (-1.0) ** (n[0] + n[1])]
def Z(x):
    e, f = x
    ze = sum(np.roll(e, 1, j) + np.roll(e, -1, j) for j in range(d))
    if mode == "dirac": zf = 1j * sum(eta[j] * (np.roll(f, -1, j) - np.roll(f, 1, j)) for j in range(d))
    else: zf = sum(np.roll(f, 1, j) + np.roll(f, -1, j) for j in range(d))
    return np.stack([ze, zf])
def step(y, x):
    z = Z(x); r = (z * np.conj(y)).real.sum(0) * 2 / (abs(z) ** 2).sum(0); return x, r * z - y
def E(y, x): return (2 * d - (np.conj(y) * Z(x)).real.sum(0)).mean()
def heat(x):   # sample a unit vector of C^2 with weight exp(v.z/T)
    z = Z(x); m = np.sqrt((abs(z) ** 2).sum(0)); u = z / m; k = m / T
    dl = np.zeros(sh); todo = np.ones(sh, bool)
    while todo.any():
        s = rng.gamma(1.5, size=sh) / k; ok = todo & (s < 2) & (rng.random(sh) ** 2 < 1 - s / 2); dl[ok] = s[ok]; todo &= ~ok
    g = rng.normal(size=(2,) + sh) + 1j * rng.normal(size=(2,) + sh)
    g = g - (np.conj(u) * g).real.sum(0) * u; g = g / np.sqrt((abs(g) ** 2).sum(0)); c = 1 - dl
    return c * u + np.sqrt(1 - c * c) * g
x = np.zeros((2,) + sh, complex); x[0] = 1; y = x.copy()
for i in range(int(sys.argv[6]) if len(sys.argv) > 6 else 60 if L >= 32 else 120):
    y = heat(x); x = heat(y)
    for _ in range(4): y, x = step(y, x)
e0 = E(y, x)
# projections of xi
if mode == "dirac":
    C = [(-1.0) ** (a * n[0] + b * n[1] + c * n[2]) for a in (0, 1) for b in (0, 1) for c in (0, 1)]
else:
    C = [np.ones(sh)] + [np.exp(2j * np.pi * n[j] / L) for j in range(3)] + [np.exp(-2j * np.pi * n[j] / L) for j in range(3)]
C = np.array(C).reshape(len(C), -1) / L ** 1.5
par = ((n.sum(0)) % 2).ravel()
A = np.zeros((nt, 2 * len(C)), complex); B = np.zeros((nt, 6), complex)
ph = np.array([np.exp(2j * np.pi * n[j] / L) for j in range(3)]).reshape(3, -1) / L ** 1.5
for t in range(nt):
    f = x[1].ravel(); w = (par + t) % 2
    A[t, :len(C)] = C @ (f * w); A[t, len(C):] = C @ (f * (1 - w))
    for w in (0, 1):
        q = x[0].ravel() * ((par + t) % 2 == w); mm = q.sum(); s0 = (q * np.conj(mm)).imag / abs(mm) ; B[t, 3 * w:3 * w + 3] = ph @ s0
    y, x = step(y, x)
print(mode, "L", L, "T", T, "E", e0, "dE", E(y, x) - e0, "|m|", abs(x[0].mean()))
def corr(a):
    F = np.fft.fft(a, 2 * nt, axis=0); c = np.fft.ifft(abs(F) ** 2, axis=0)[:nt] ; return c / (nt - np.arange(nt))[:, None]
c = corr(A)
if mode == "dirac":
    m = c.sum(1); m = (m / m[0])
    r = m * (-1j) ** np.arange(nt)          # e^{-i pi t/2}: spectrum may hold both signs, use even t
    for t in (0, 20, 40, 80, 160, 320, 640, 1280):
        if t + 1 < nt: print(t, "C(t)", np.round(m[t].real, 4), "C(t)*(-1)^(t/2)", np.round((m[t] * (-1) ** (t // 2)).real, 4), "C(t+1)", np.round(abs(m[t + 1]), 4))
else:
    m0 = c[:, [0, 7]].sum(1); m1 = c[:, [i for i in range(14) if i not in (0, 7)]].sum(1); m0 /= m0[0]; m1 /= m1[0]
    env = lambda t: abs(m1[t:t + 60].real).max()
    for t in (0, 80, 160, 320, 640, 1280):
        if t + 60 < nt: print(t, "k=0:", np.round(m0[t].real, 4), " smallest k, envelope:", np.round(env(t), 4))

b = corr(B).sum(1); b = b / b[0]
w = np.arccos((2 + np.cos(2 * np.pi / L)) / 3)
print("phase wave, wavelength", L, "expected period", 2 * np.pi / w, "envelope per period:", [np.round(abs(b[int(i * 2 * np.pi / w):int((i + 1) * 2 * np.pi / w)].real).max(), 4) for i in range(int(nt * .8 * w / 2 / np.pi))])
