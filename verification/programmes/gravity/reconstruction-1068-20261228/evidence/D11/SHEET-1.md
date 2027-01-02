# Sheet 1: gas of two kinds in d = 3
- Cell: 14 yes/no numbers: kinds A,B; each 6 movers (one cell per tick along +-axis) and 1 at rest. Net: 64^3 with wrap.
- Tick: (1) in every cell the same fixed permutation of the 16,384 states, which keeps cell number N and cell momentum P (three components); drawn once, seed 11, inside each (N,P) class; (2) every mover steps. Same in all cells and ticks: no partition. One-to-one, nonlinear, finite alphabet. Variant 2: permutation keeps N_A and N_B separately.
- Energy: E = number of particles (each worth 1): additive, on-site, >= 0. Chosen because it is a kept additive scalar; check: dimension of additive on-site kept functions = 4 (variant 1), 5 (variant 2).
- Start: independent cells, filling f = 0.3, exactly stationary; plus density waves of relative height 0.04 in several k at once.
- Observer reads N_k, P_k of long waves; discards the rest. Length cells, time ticks; only ratios of speeds matter.
- Prediction (paper): one isotropic wave speed c = sqrt(2/7) = 0.5345, no matter which kind carries the start; damping ~ k^2; E, P exact; kinds exchange energy (variant 1).
- Pass: speeds at wavelength >= 32 along axis, face, body directions within 2% of 0.5345 and of each other; damping exponent 2 +- 0.4; many periods increasing with wavelength.
- CONTROL that must fail: no collisions (movers pass). Then no common isotropic speed.
