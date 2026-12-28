# Sheet 4 (sealed before run). Four-wave golden rule without free parameters, against the simulation
Weak-coupling formula (derivation in PROOFS section 6): Gamma_k = T^2 pi/(96 d^2) * mean over q1,q2 of V^2/prod sin^2(w_i) * sum over signs of delta(w_k ± w1 ± w2 ± w3 mod 2pi), q3 = k-q1-q2,
V = C(k) - C1 C(q2+q3) - C2 C(q1+q3) - C3 C(q1+q2) + 2 C1 C2 C3, C = mean cos q_i = cos w.
Predictions: d = 3, axis, T = 0.5: within 30 % of the measured 2.0e-5, 9.8e-5, 3.7e-4 at wavelengths 32, 16, 8 (measured before, so this is a test of the formula, not of the law). Small k: Gamma/T^2 falls faster than k^2, exponent towards 4 (sheet 3 found 2.0 to 2.3, my prediction there missed). Simulation at T = 0.25, wavelength 16: Gamma(0.5)/Gamma(0.25) = 4 within 25 %.
Stop: 14 s in all.
