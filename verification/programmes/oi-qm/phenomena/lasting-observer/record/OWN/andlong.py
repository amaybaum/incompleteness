"""Spacing 4 is enough for the endless AND: my earlier 3-D program (andgate.py, written before the proof) on long words. Prediction: contact wrong exactly at
m0 + Q j + 2 N(j) + 1 for a_j = b_j = 1."""
from andlib import run
import numpy as np
r = np.random.default_rng(9); ok = True
W = lambda n: r.integers(0, 2, n)
for Q in (4, 6, 8, 10):
    n = 40; o = np.ones(n, int); burst = np.r_[np.zeros(20, int), np.ones(20, int)]; alt = np.arange(n) % 2
    L = [(o, o), (burst, o), (o, burst[::-1]), (alt, o), (alt, 1 - alt)] + [(W(n), W(n)) for _ in range(3)]
    k = sum(run(a, b, Q, True)[0] for a, b in L); ok &= k == len(L); print("rod, spacing", Q, ":", k, "of", len(L), "word pairs of 40 bits right")
for Q in (2, 3):
    k = sum(run(W(12), W(12), Q, True)[0] for _ in range(8)); ok &= k < 8; print("control, spacing", Q, ":", k, "of 8 right")
print("all as expected" if ok else "UNEXPECTED")
