"""Countercontrols for the DQ (i) check of the clock models: a Fourier PVM placed on a
sector whose readout must be exact (t inside the window with l_t = 0, or a direction
outside l_t) must fail DQ (i)."""
import itertools
from model import Ring
from dq import ClockModel, check_i, ell

r = Ring(3, 3); n = 3
e = lambda i, m: tuple(int(k == i) for k in range(m))
# (a) blur at t = 0, where l_0 = 0
mdl = ClockModel(r, r.P, {0: (e(0, 2 * n), e(0, n))})
print("blur at t=0 (l_0 = 0): DQ (i) holds:", check_i(mdl, range(r.P), all_preps=False)[0], "(countercontrol green iff False)")
# (b) blur at t = 1 along a current direction not in l_1
l1 = ell(r, 1); print("l_1 =", l1)
w = e(n + 0, 2 * n); d = e(0, n)
inl = any(all((d[i] - s * l1[0][i]) % 3 == 0 for i in range(n)) for s in range(3))
mdl = ClockModel(r, r.P, {1: (w, d)})
print("blur at t=1 along e_0 (in l_1:", inl, "): DQ (i) holds:", check_i(mdl, range(r.P), all_preps=False)[0], "(countercontrol green iff False)")
# (c) window model with the blurred sector moved inside the window (sector P-1)
mdl = ClockModel(r, r.P + 1, {r.P - 1: (e(0, 2 * n), e(0, n))})
print("blur at sector P-1 inside the window: DQ (i) holds:", check_i(mdl, range(r.P), all_preps=False)[0], "(countercontrol green iff False)")
r4 = Ring(3, 4); n = 4
mdl = ClockModel(r4, r4.P, {3: (e(n, 2 * n), e(0, n))})
print("q=3 L=4, blur at t=3 (l_3 = 0): DQ (i) holds:", check_i(mdl, range(r4.P), all_preps=False)[0], "(countercontrol green iff False)")
