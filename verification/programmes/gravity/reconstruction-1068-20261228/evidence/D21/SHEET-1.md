# Sheet D21-1 (basic rule x' = Sx - x_before mod q)
A. Orbits of characters (u,v) -> (-v, u+Sv), d=2, all non-zero ones in a W x W box. Paper bound: width along axis 1 and axis 2 both <= W is impossible at any tick t >= 3W. Test q=2,3,4 (W=1) and q=2,3 (W=2), t<=12. Prediction: last return tick <= 3W-1. Also: along one axis widths are convex in t.
 Control d=1: q=3, W=2: some never leave (gliders).
 Control torus d=2, L=2, q=2: S=0, so the rule only exchanges the two slices: a one-cell real conserved sum exists (L >= 2W+1 fails).
B. d=3, whole numbers. Uniform start p=y=1: prediction 1,5,29,169,985,5741,33461: first value beyond 32767 at tick 6. Then one cell y=1; lumps round(A exp(-r^2/2s^2)) with A=1, s=3 and A=10, s=3, at rest (p=y): first tick with a value outside -32768..32767. No prediction beyond "a few ticks more than 6 for one cell; at most 6 for A=10".
C. q=65536, 6, 2, d=3, random start on 6^3: rho,P,T of C10 with a=1 balance mod q in every cell; sum of rho = sum(p^2+y^2-p S y) mod q. Prediction: exact. Must fail: same formulas with T_ii replaced by 0.
D. Glider x=(-1)^{n2} f(n1-t) solves the rule for d=3 for every q (whole numbers too).
