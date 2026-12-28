# SHEET 1. World W1 "emission and spreading" (sealed before any calculation of its effect)
**Purpose.** Counterexample test: can energy become readable from outside from ALL bounded starts of the hidden medium, without a constraint written into the law? NOT claimed as a derivation of gravity.
**Cell state.** e(x) whole number >= 0 (matter, visible); phi(x) real (hidden medium).
**Rule, reach 1.** phi' = P phi + kappa e, P = 1/2 + (1/(4d)) sum over 2d neighbours. Every M-th tick a body (all of e at x) compares phi at the two neighbours on one axis (axes in turn) and steps by one cell towards the side with sign s*(phi difference) > 0, if |difference| > 1e-9; s = +1 or -1 or 0 (static).
**Reversible?** No (P contracts). Linear in phi; hopping isn't linear. Shift symmetry phi -> phi + c exact.
**Starts.** phi independent, uniform in [-A, A], every value allowed; e: any finite pattern. Closed box (torus), side 32, d = 3.
**Conserved energy.** Sum of e. It is a label of matter. Why this one: SUPPLIED by the rule that emission is proportional to e (declared input, type F6/F2: static limit is Poisson's equation). It isn't the generator.
**Observer.** Sees phi differences (or their effect on bodies) on links that cross the surface of a cube B of side b, at one tick. Discards phi and e inside.
**Reading.** E_read = J_B/kappa + ebar |B|, J_B = (1/(4d)) sum over crossing links (phi_in - phi_out), ebar = total e / 32^3.
**Distance, time.** Counted in cells and ticks; bodies' own steps. No area or metric claimed.
**Prediction (from paper).** Static e: |error| <= |B| ( A sqrt(2/(pi t))/kappa + max|P^t e - ebar| ).
**Controls, must fail to read:** C1 reversible medium: phi'' = 2 P phi' - phi + kappa e (same starts, second-order, no contraction). C2 lossy medium: phi' = 0.95 P phi + kappa e.
**Decision rule.** W1 "reads" if for 5 random starts the error at t = 1500 is < 5% of E_B and below the bound at every sampled t. C1, C2 must have error > 20% (C2: with reading formula unchanged). If a control reads, verdict void.
**Response test.** Two bodies, energies 6 and 3, distance 8 on one axis, M = 60, s = +1 and -1, kappa = 1, A = 1. Record distance after 1500 warm-up ticks and 1200 further ticks and the reading at the end. Decides only whether readable energy fixes the sign of the response.
