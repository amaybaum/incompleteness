# Sheet 5 (F4): last small checks, sealed before the runs
1. Mode 0 heated 200 times faster than predicted (2054 -> 42372 in 400 ticks). Cause (after the fact): ties always rounded up, a constant push, uniform acceleration 0.25 per tick^2. With ties to even: energy grows 0.5 per cell per tick.
2. Mode 1, T=16000, kappa=32 (same register width as T=1000, kappa=2): rejection rate 4 times smaller than 0.022 (T^(-1/2)).
3. Mode 4, T=250, kappa=4 (W=1.4 instead of 2.8): Gamma(k=0.785) the same as 7.5e-6 within a factor 2; rho about 4e-6 (depends on W only); speed factor 0.97.
Stop: 7 s. No further runs.
