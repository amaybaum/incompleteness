"""Six-angle scanner, downstream receiver and causal controls."""
from collections import Counter
from itertools import product
import json
import numpy as np


FOLD = (17, 18, 20, 21, 22, 22, 21, 19, 18, 18, 19, 20, 21, 21, 21,
        20, 19, 17, 14, 12, 11, 11, 12, 14, 16, 19, 21, 22, 22, 23,
        23, 22, 21, 20, 19, 18, 18, 17, 16, 16)
SW = np.array((2, 1, 1, 0))
A = (0, 2, 0, 2)
B = (1, 1, 1, 4)


def base(t, layer, s, b):
    u = t-layer
    v = t+layer
    f = 0 if b is None else 2*v-v%4+8*(SW[v%4]+b)
    return (-(u+8*s)*((0 <= u) & (u < 192)) + f*((0 <= v) & (v < 192))) % 48


def trial(s, b, edit=False):
    """Full neighbour sum on the quotient by layer and transverse class."""
    layer = np.arange(-240, 272)
    pattern = np.array(FOLD)[(np.arange(40)+27) % 40]

    def start(t):
        return np.tile(base(t, layer, s, b)[:, None], (1, 40))

    old, now = start(-2), start(-1)
    now[240+194] = pattern
    for t in range(144):
        strip = now+np.roll(now, -1, axis=1)+np.roll(now, 1, axis=1)
        n = np.roll(strip, -1, axis=0)+np.roll(strip, 1, axis=0)
        before = int(old[240+71, 0])
        old, now = now, ((n+1)//3-old) % 48
        if t == 49 and edit:
            now[240] = (now[240]+24) % 48
        if 48 <= t and not edit:
            for j in (0, 24):
                assert np.all(now[240+j] == base(t, j, s, b))
        if t == 121:
            out = int(now[240+72, 0])
        if t == 122:
            # One specific neighbour of the flag cell, varying only its input.
            i = 240+71
            rest = int(n[i, 0])-out
            outputs = [int(((rest+val+1)//3-before) % 48)
                       for val in (out, 18, 47)]
            assert outputs[0] == now[i, 0]
    return out, outputs


def isolated():
    """Every isolated replacement on the sole shortest ray."""
    last = 0
    for s, b in product(range(6), repeat=2):
        e = np.arange(48)-base(49, 0, s, b)
        for j in range(1, 72):
            x = base(49+j, j, s, b)
            e = (x+(e+1)//3) % 48-x
            if not np.any(e):
                last = max(last, j)
                break
        assert not np.any(e)
    return last


def front():
    f = np.array(FOLD)
    assert np.all(np.abs(np.roll(f, 1)+np.roll(f, -1)-2*f) <= 1)
    x = (f-1-8*np.arange(6)[:, None]) % 48
    for _ in range(24):
        x = ((x+np.roll(x, 1, axis=1)+np.roll(x, -1, axis=1)+1)//3-2) % 48
    return x


def clicks():
    def tally(ensemble, settings):
        return Counter(tuple(base(48+r+8*j, 0, s, 0) < 24 for j in settings)
                       for s in ensemble for r in range(8))

    def gap(a, b):
        return sum((a-b).values())

    rows = []
    for k in range(6):
        a, b = [tuple((s+k) % 6 for s in group) for group in (A, B)]
        for j in range(6):
            assert tally(a, [j]) == tally(b, [j])
        assert gap(tally(a, [k, k+2]), tally(b, [k, k+2])) == 8
        ca, cb = tally(a, range(12)), tally(b, range(12))
        assert gap(ca, cb) == 8
        rows.append([gap(ca, cb), sum(ca.values())])
    return rows


def run():
    all_outputs = front()
    flags = all_outputs[:, 27].tolist()
    assert flags == [47, 18, 47, 45, 18, 7]
    assert all_outputs[:, 26].tolist() == [3, 14, 2, 29, 16, 5]
    for v in range(48):
        on = [(v-49-8*s) % 48 < 24 for s in range(6)]
        assert {on[s] for s in A} & {on[s] for s in B}
    rows = []
    for s in range(6):
        out, action = trial(s, 0)
        for b in (1, 2, 3, 4, 5, None):
            assert trial(s, b) == (out, action)
        assert out == flags[s]
        assert trial(s, 0, edit=True)[0] == (out+24) % 48
        if s in A+B:
            assert (action[0] < 24) == (s in B)
            assert action[1] < 24 <= action[2]
        rows.append(action)
    assert isolated() == 8
    return dict(flags=flags, downstream_normal_force18_force47=rows,
                protected_entries=36*96*40*2, isolated_ray_last_extinction=8,
                fixed_slot_TV_fractions=clicks())


if __name__ == "__main__":
    print(json.dumps(run(), indent=2, sort_keys=True))
