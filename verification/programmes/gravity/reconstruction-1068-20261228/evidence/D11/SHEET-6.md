# Sheet 6: law 3 (law 2 missed its limit on axis waves: excess 1.4% at 256, 2.1% at 128)
Supposed cause: movers go along axes only, so the x-momentum of every single x-line is kept: infinitely many extra kept numbers, slow memory along axes.
Law 3: one yes/no number per cell for each of 18 movers. Kind A: 6 axis steps, energy 1. Kind B: 12 face-diagonal steps, energy 2. Momentum = step vector. Each tick: fixed permutation of the 2^18 cell states inside each class (energy, momentum), seed 61; then all move. Example: A(+x)+A(+y) <-> B(+x+y). No particles at rest. Kept: E >= 0, P. No kept number of particles, of A or of B.
Start: f_A = 0.3, f_B = 0.1552 (stationary), waves of height 0.05 (box 256x32x32, axis, 500 ticks, seeds 62,63) and 0.03 (64^3, eight directions, 160 ticks, seed 64).
Prediction (from static averages only): c^2 = <Pi_xx;E>^2/(<E;E><P;P>) = 0.5714, c = 0.7559.
Pass: within 1.5% for all wavelengths >= 64 and within 2% for >= 32 in all directions; axis fading exponent 2 +- 0.2. Control stays the collision-free gas.
