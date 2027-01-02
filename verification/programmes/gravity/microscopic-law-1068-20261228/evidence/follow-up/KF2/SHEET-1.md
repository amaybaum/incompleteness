# KF2 sheet 1 (sealed before running)
Question: (a) does the three-wave phase factor F(T) fall like T^-(d-1)/2 for w=|k| (F2, 3b)? (b) What is the true slope for the downward bend w=k-0.2k^3 in d=2, where F2 predicted -2 and found -1.6?
Paper prediction: small wave numbers k < T^-1/3 stay in phase inside angle (kT)^-1/2, giving T^-5/3 in d=2 (dominates T^-2 log T) and T^-8/3 in d=3 (hidden under T^-2). So (a) -0.5, -1.0; (b) d=2 -> -5/3, d=3 -> -2 (up to a log). Slopes over T=1e4..1e7, within 0.05 (d=2 bend: may approach -5/3 slowly).
Method: own program. Log variables for k1, k2 and angle, kernel 1/(1+(Omega T)^2) instead of sinc^2 (same scaling, no oscillation). |k1|,|k2|<1 without cut on k3 for the free case; for the bend keep k<0.6.
Control that must differ: sum branch, slope -2 for all T. Two grid sizes must agree to 0.02. Stop: one run, 25 s.
(c) exact: multiplicities (1,4,1), (1,9,45,70,45,9,1): cumulants to order 8.
