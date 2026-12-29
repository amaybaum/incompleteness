# SHEET-1 (written before the runs)
T-N (paper, to be checked): node rule N, d>=2: a conserved quantity with finite-range translation-invariant density whose leading part is quadratic has leading part beta*sum a^2 only. Linear ones: S, J_1..J_d only.
T-W (paper): law W, d>=2: only energy; no linear one.
T-B (paper): N: an isolated body that stays within C of v*t with |v|_1<1 has S=0 and J=0 (even plane by plane).
Predictions.
a) rank.py: nullspace of one-step changes over all quadratic+linear translation-invariant sums. N d=2, range 1: 4 (S,J1,J2,E). N d=3, nearest: 5. W d=2 range 2: 1. W d=3 range 1: 1.
   Controls (must differ): same with states all divisible (linear law): clearly larger, and contains the wave momentum; N in d=1: contains sum(a+^2-a-^2).
b) wave.py: N d=2, warm background sigma 2, sound along the axis, wavelength 64: energy exact; the wave's part of the energy flux falls as exp(-k^2 t/4) within 15 %; along the diagonal the coherent wave does not fall. J total exact.
c) mover.c: N d=2, up to 5 or 6 units +-1 in a 2x2 box: no compact mover other than units flying in parallel. Every body found that stays compact has S=0, J=0.
Decision rule: any mismatch in (a) voids the theorem until explained.
(added after the first runs; original part sealed above) d) larger search mover3.c, 3x3 box: k<=4 units with values +-1,+-2; k<=6 with +-1. Prediction: no moving body other than parallel flight; all still bodies have S=J=0.
