# Sheet 1 (F4): registers with exact energy (sealed before any run)
Integer heights; pair energy e(g)=g^2, s(g)=g (valid while |g|<q/2); h = h0 + p^2/(2d), p = S - 2d y. Gibbs start, exp(-E/T), T in grid units. Seeded waves.
Question: do E and P stay exact, how often are cells rejected, what loss follows?
Modes: 0 plain rounding, no registers (control); 1 coordinator's rule (D_E, D_P, cost kappa D^2, rejection); 2 same without D_P (control); 3 my counting rule: states with the same (energy, momentum) matched by rank, multiplicity g(D_E)=D_E^(f-1).
Predictions, d=2, T=1000:
 a) mode 0: energy per cell grows by about 0.5 per tick.
 b) mode 1: E exact; rejection rate rho 0.01 to 0.08, falls only like T^(-1/2); amplitude loss = rho, independent of k (friction).
 c) mode 2: friction >= 0.005.
 d) mode 3: E exact; rho falls with register width W (in steps) at least like W^(-f+1), < 1e-4 at W=4,f=4; loss nu between 1e-4 and 1e-2, scales like 1/T, Gamma ~ k^2.
 e) Running backwards returns the start exactly (modes 1-3).
Success: d) with exponent 1.5 to 2.5 between wavelengths 32 and 16, two sizes. Stop: if mode 3 shows friction above 10 rho, or 60 s used.
