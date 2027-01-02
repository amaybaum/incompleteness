# Sheet 2 (F4): sealed before the runs
Result of sheet 1: counting rule exact, rho 3e-6, backwards exact, but loss 3.5e-4 is INDEPENDENT of k: prediction d) FAILED.
My explanation (after the fact): rank matching keeps D almost constant; p and D exchange momentum by a slow random walk (steps^2 ~ 2 per tick). Then Gamma = <step^2>/(4 var p) = 2.5e-4 (var p = dT), for waves faster than the relaxation of D (1/250 per tick).
New rule (mode 5): opposite rank order, so the deviation of D changes sign at every visit, and two register sets used in turn (one for each chequerboard class). Controls: mode 4 = opposite order, one register set; mode 3 again.
Theory: nu = <step^2>/(4 d var p) about 1e-4 at T=1000, whatever the register width W; Gamma ~ k^2.
Predictions, d=2, f=8, W=2.8: mode 5: nu within a factor 5 of 0.13/T (T=250: 5e-4; T=1000: 1.3e-4; T=4000: 3e-5); exponent of k 1.5 to 2.5; rho < 1e-6; sizes 64 and 128 agree. Mode 4: k-independent or worse loss (> 1e-4). Mode 3: Gamma = 0.25/T within factor 2 at k=0.2 to 0.4, all T.
Speed in mode 5: lowered by sqrt(varp/(varp+varD)), var D = T/(2 kappa): factor 0.894 (T=250,kappa=1), equal in all directions.
Success: exponent and 1/T law both hold. Stop: 50 s in total.
