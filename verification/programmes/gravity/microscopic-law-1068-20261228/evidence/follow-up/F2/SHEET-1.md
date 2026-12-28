# F2 sheet 1 (sealed before running)
**Question.** K3/coordinator: a non-zero n-th derivative of the mean flux gives V ~ t^{2-(n-1)d/p}, i.e. products of n waves with wave numbers summing to 0 stay in phase. Is that right for n = 3?
**Method.** Free-wave model (frequency |k|), wave numbers k1,k2,k3 = -(k1+k2), all |k| < 1. F(T) = mean over k1,k2 of sinc^2(Omega T/2), Omega = |k1|+|k2|-|k3|. Then V(t) = t^2 K^{2d} F(K t), K = t^{-1/p}. Radial/angular quadrature. d = 2, 3.
**My prediction.** F ~ T^{-(d-1)/2}: slope -0.5 (d=2), -1.0 (d=3), because only nearly parallel triples stay in phase. Hence p limit from n = 3 is (3d+1)/(5-d): 7/3 in d=2, 5 in d=3, not (n-1)d/2 = 2, 3.
**Lead's prediction.** slope 0.
**Controls.** (a) n = 2 (k,-k same branch): Omega = 0, slope 0 exactly (trivial). (b) must behave differently: Omega with concave dispersion |k|-0.2|k|^3: slope tends to -2 (no triples in phase). (c) sum branch |k1|+|k2|+|k3|: slope -2.
**Success** slopes within 0.1 of prediction for T in 100..3000, at two quadrature sizes agreeing within 0.03. **Stop** one run; at most 30 s.
# part 2
Computer algebra: solve the resonance condition T_m(a(m),a(m'),a(m')) = 0 for the axis-symmetric cubic terms. Prediction: A = D = E = 0, B = C free. And: multiplicities 1,4,1 on -1,0,1 give fourth cumulant 0; find positive integer multiplicities on -N..N with cumulants 4 and 6 zero.
