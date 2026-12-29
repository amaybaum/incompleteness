# SHEET 5 (I1) - law W: the wave rule where it is exact, hold otherwise
Law W on Z^d, integers, second order in time like the released rule: S = sum of 2d neighbours now.
 If d divides S: x' = S/d - before. Otherwise x' = before. (Normalised wave rule of SM 4.1 whenever its value is an integer.)
 Exact energy: E = (1/2) * sum over ordered neighbour pairs (n,m) of (x_now(n) - x_next(m))^2 (each term once per n in now, m in next).
 Reason: y -> S/d - y is the only integer reflection that keeps d*y^2 - S*y. Reversible, symmetric under x -> x+c.
## 5a: d=2 and d=3, seeds random in 2^d and 3^d blocks (both time layers), amplitude A=1,2,3,6,12; 60 seeds each (d=3: 20); up to 4000 ticks
 or width>60. Record: E conserved exactly (required control), exact reversal for 5 seeds (required control), final hull width, last tick at which
 the hull grew, displacement of |x|-centre, max number of non-zero cells.
 PREDICTION: hull stops growing quickly for A<d; for larger A it grows by a few cells and stops (single-neighbour excitation dies as a/d);
 no mobile object. Energy exact. Volume bounded by isoperimetry (theorem).
 Mobile candidate: hull of the object at the end disjoint from the start hull or centre displaced > 3 cells with width not larger than at half time.
