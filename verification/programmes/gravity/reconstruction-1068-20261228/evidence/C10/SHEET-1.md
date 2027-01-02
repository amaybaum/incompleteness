# Sheet 1, C10 (written before any run)
Test A (exact fractions, side 4, random starts, 6 ticks). Matter x'' = a*(sum of 6 neighbours)x' + b x' - x, any a,b.
 rho_t = x_t^2 - x_{t+1}x_{t-1} (corner); P_i = a[x_{t+1}(n)x_t(n+i) - x_{t+1}(n+i)x_t(n)] (edge);
 T_ij = a^2[x_t(n+i)x_t(n+j) - x_t(n)x_t(n+i+j)] (square), T_ii = a^2[x_t(n)^2 - x_t(n+i)x_t(n-i)] (corner).
 Predict exactly: rho'-rho = D.P, P'-P = D.T; with p' = p - inc(h'/6) + T, V-P and s-2rho never change, for OI's (1/3,0) and two kinds (1/3,0)+(1/5,1/7) together; undo exact.
 Control: x from the rounded rule floor((Sx+1)/3)-y: fails; the error in the first identity is exactly x_{t+1}e_t - x_t e_{t+1}, e = rounding residue.
 Field side: with rho = Lap psi, any psi: rho(n)psi(n+i) - rho(n+i)psi(n) = D_j tau_ij exactly, tau_ij = psi(n+i)psi(n+j)-psi(n)psi(n+i+j).
Test B (floats, d=2 slice of the d=3 rule, 256^2, packet width 24, 60 ticks). Matter feels a slowly varying field: N = -g psi x, g = 1e-3.
 Kept-flow force on matter / force that a source density a*g*x^2 needs = cos k_i, i = direction of the slope.
 Wave along x, length 8,16,32: slope along x 0.7071, 0.9239, 0.9808 (within 1%); slope along y: 1.000 (within 1%).
 Fails if a ratio is outside.
