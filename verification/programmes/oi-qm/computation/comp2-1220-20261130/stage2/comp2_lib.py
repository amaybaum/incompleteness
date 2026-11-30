"""COMP-2 Stage 2: shared exact routines (plan rev 1.1 at 18ef7dc8, section 9).

Q is the rounded rule of SM section 4.2 at q = 2**16 on Z^3, evaluated exactly on the
representatives 0..q-1 (as in UNIV-1 univ_checks.stepQ):
    x(t+1) = floor((sum_nn x(t) + 1) / 3) - x(t-1)   mod q.
Arithmetic is numpy int64 on integers below 7 * 2**16; nothing is floating point.
A periodic box of side L stands for Z^3; the no-wrap condition is L >= 2(T + r) + 1,
checked by replay at L + 2. Every run is repeated and compared elementwise.
"""
import itertools
import hashlib
import numpy as np

q = 2 ** 16
c = 2 ** 15                     # declared background c = floor(q/2) (A5-PHYS report section 4)
PAIRS_VALUES = [c - 2, c - 1, c, c + 1, c + 2]
PAIRS = [(s0, s1) for s0 in PAIRS_VALUES for s1 in PAIRS_VALUES if s0 != s1]   # 20 ordered ENC2 pairs


def step(xp, x):
    s = np.zeros_like(x)
    for ax in range(1, x.ndim):
        s += np.roll(x, 1, ax)
        s += np.roll(x, -1, ax)
    return x, ((s + 1) // 3 - xp) % q


def canonical_displacements(maxl1=4):
    """Canonical representatives a >= b >= c >= 0 of the nonzero displacements with l1 norm <= maxl1.
    The rule is invariant under the cubic point group, so these represent every displacement."""
    out = []
    for a in range(maxl1 + 1):
        for b in range(a + 1):
            for cc in range(b + 1):
                if 0 < a + b + cc <= maxl1:
                    out.append((a, b, cc))
    return out


def placements(d, o):
    p1 = tuple(o[i] - d[i] // 2 for i in range(3))
    p2 = tuple(p1[i] + d[i] for i in range(3))
    return p1, p2


def run(L, T, sites, pair, combos, consts=()):
    """Batch over input combinations. sites: list of input cells; combos: list of bit tuples.
    ENC2: current slice of each input cell holds s0 or s1, previous slice holds c.
    consts: list of (cell, value) single-cell constants (current slice; previous slice c).
    Returns the trajectory array of shape (T+2, B, L, L, L): index 0 is x(-1), index t+1 is x(t)."""
    s0, s1 = pair
    B = len(combos)
    xp = np.full((B, L, L, L), c, np.int64)
    x = xp.copy()
    for cell, v in consts:
        x[(slice(None),) + tuple(cell)] = v
    for b, bits in enumerate(combos):
        for cell, bit in zip(sites, bits):
            x[(b,) + tuple(cell)] = s1 if bit else s0
    traj = np.empty((T + 2, B, L, L, L), np.int64)
    traj[0], traj[1] = xp, x
    for t in range(T):
        xp, x = step(xp, x)
        traj[t + 2] = x
    return traj


def digest(a):
    return hashlib.sha256(np.ascontiguousarray(a).tobytes()).hexdigest()


def replay_checks(L, T, sites, pair, combos, traj, o, consts=()):
    """(i) repeat at L and compare elementwise; (ii) run at L + 2 with every cell shifted by one
    and compare the central L-box elementwise (equal iff nothing wrapped)."""
    again = run(L, T, sites, pair, combos, consts)
    same = np.array_equal(traj, again)
    sh = lambda p: tuple(v + 1 for v in p)
    big = run(L + 2, T, [sh(s) for s in sites], pair, combos, [(sh(p), v) for p, v in consts])
    nowrap = np.array_equal(traj, big[:, :, 1:L + 1, 1:L + 1, 1:L + 1])
    return same, nowrap


COMBOS2 = list(itertools.product((0, 1), repeat=2))
COMBOS3 = list(itertools.product((0, 1), repeat=3))
COMBOS4 = list(itertools.product((0, 1), repeat=4))


def anf_degree(table, n):
    """GF(2) degree of a Boolean function given as a list over itertools.product((0,1), repeat=n)."""
    a = list(table)
    for i in range(n):
        step_ = 1 << (n - 1 - i)
        for j in range(len(a)):
            if j & step_:
                a[j] ^= a[j ^ step_]
    return max((bin(j).count("1") for j, v in enumerate(a) if v), default=-1)
