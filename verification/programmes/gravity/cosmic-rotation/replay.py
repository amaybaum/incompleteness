"""Reproduce the discrete witness and Gaussian diagnostic. Python 3, stdlib."""
import itertools as it
import json
import math
from fractions import Fraction
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run without -O")
sites = list(it.product(range(4), repeat=3))
axes = list(it.permutations(range(3)))
frames = [(p, s) for p in axes for s in it.product((-1, 1), repeat=3)]


def shift(t, i, u):
    return tuple((n + (u if j == i else 0)) % 4 for j, n in enumerate(t))


def hand(p, s):
    return math.prod(s) * (-1)**sum(p[i] > p[j] for i in range(3) for j in range(i+1, 3))


def field(a, b, c):
    C = [1, 0, -1, 0]
    return ((-1)**b * ((a+b) % 2) * C[c]
            + (-1)**c * int((b+c) % 4 == 1) * C[a]
            + (-1)**a * int((c+a) % 4 == 3) * C[b])


def neighbor_sum(x, t):
    return sum(x[shift(t, i, j)] for i in range(3) for j in (-1, 1))


def step(prev, now, t, rounded):
    n = neighbor_sum(now, t)
    return (((n+1)//3 if rounded else n) - prev[t]) % 8


def density(x, t):
    d = [[x[shift(t, i, 1)]**p - x[shift(t, i, -1)]**p for p in (1, 2, 3)]
         for i in range(3)]
    return sum(hand(p, (1, 1, 1))*math.prod(d[i][p[i]] for i in range(3)) for p in axes)


def response(prev, now, rounded, amplitudes):
    out = {1: [0]*8, -1: [0]*8}
    for t, (p, s) in it.product(sites, frames):
        probe = now.copy()
        for i, j, amplitude in zip(p, s, amplitudes):
            z = shift(t, i, j)
            probe[z] = (probe[z]+amplitude) % 8
        out[hand(p, s)][step(prev, probe, t, rounded)] += 1
    assert all(sum(v) == 1536 for v in out.values())
    return [out[1], out[-1]]


def active_centers(x):
    # Independent threshold count. Pairwise sign sums reduce to a determinant.
    out = []
    for t in sites:
        pairs = [(x[shift(t, i, 1)], x[shift(t, i, -1)]) for i in range(3)]
        (a, b, c), (d, e, f), (g, h, k) = [
            [int(u < j)-int(v < j) for j in (1, 2, 4)] for u, v in pairs]
        m = a*(e*k-f*h)-b*(d*k-f*g)+c*(d*h-e*g)
        if m:
            assert x[t] == 2 and m == 1
            out.append(list(t))
    return out


def lattice():
    F = {t: field(*t) for t in sites}
    assert min(F.values()) == -2 and max(F.values()) == 2
    assert all(neighbor_sum(F, t) == 0 for t in sites)
    for p, s in frames:
        x = {t: 2+F[tuple(s[i]*t[p[i]] % 4 for i in range(3))] for t in sites}
        assert sum(density(x, t) for t in sites) == -288*hand(p, s)
    centers = active_centers({t: 2+F[t] for t in sites})
    assert centers == [[0, 0, 2], [0, 2, 0], [0, 2, 2], [2, 2, 0]]
    assert all(F[tuple((i+2) % 4 for i in t)] == -F[t] for t in sites)
    output = {}
    for parity in (1, -1):
        cycle = [{t: 2+sign*F[tuple(parity*k % 4 for k in t)] for t in sites}
                 for sign in (1, 1, -1, -1)]
        for i, x in enumerate(cycle):
            assert sum(density(x, t) for t in sites) == -288*parity
            for rounded in (False, True):
                prev = cycle[i-1]
                assert all(step(prev, x, t, rounded) == cycle[(i+1) % 4][t] for t in sites)
                ctrl = response(prev, x, rounded, (1, 2, 3))
                assert ctrl[0] == ctrl[1]
                a, b = response(prev, x, rounded, (-1, -2, -4))
                tv = Fraction(sum(abs(u-v) for u, v in zip(a, b)), 2*1536)
                assert tv == (Fraction(1, 128) if rounded else 0)
                assert a[2]-b[2] == (12*parity if rounded else 0)
                tag = ('rounded' if rounded else 'selected') + ('_mirror' if parity < 0 else '')
                z = dict(proper=a, improper=b, TV=str(tv))
                assert output.setdefault(tag, z) == z
    return dict(centers=centers, frames=len(frames), sums=[-288, 288], response=output)


def compare(c, sc, sr, r=0.48):
    # Rounded inputs in degrees. Independent Gaussian summary model.
    weight = sc**2/(sc**2+sr**2)
    common = c+(r-c)*weight
    se = sr*math.sqrt(weight)
    d = (r-c)/math.hypot(sc, sr)
    gain = (r/sr)**2-d*d
    values = dict(radio_sigma=sr, weight=weight, common=common, se=se, z=common/se,
                  contrast_z=d, chi2_early_minus_common=gain, max_likelihood_ratio=math.exp(gain/2))
    return {k: round(v, 6) for k, v in values.items()}


def checks():
    # Common achromatic offset plus a different Faraday coefficient in each bin.
    a, b = Fraction(1, 10), Fraction(1, 4)
    def measure(angle, rm):
        return [angle+Fraction(7, 9)+rm*u for u in (1, 4)]
    def intercept(y):
        return (4*y[0]-y[1])/3
    assert intercept(measure(b, 6))-intercept(measure(a, -3)) == b-a
    # Naokawa and Namikawa Eq. 4 with illustrative Omega_Lambda = 0.7.
    def g(z):
        return 1.77/(3*.7)*math.log(1/(.3+.7/(1+z)**3))
    sr = math.hypot(.35, .30)
    return dict(lattice=lattice(), original=compare(.277, .057, .35),
                with_radio_prior=compare(.277, .057, sr),
                alternative=compare(.200, math.hypot(.036, .064), sr),
                slow_roll_fraction=[round(g(z), 6) for z in (.2, .5, 1., 2.)],
                contrast=str(b-a))


if __name__ == '__main__':
    result = checks()
    print(json.dumps(result, indent=2, sort_keys=True))
    assert result == json.loads(Path(__file__).with_name("expected.json").read_text())
