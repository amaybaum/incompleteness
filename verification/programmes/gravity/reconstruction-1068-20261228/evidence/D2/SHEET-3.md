# Sheet D2-3: which interaction splits the speeds under exactly stationary equal-action noise
Result of D2-2: the sealed decision rule failed (S: 0.0376(14), U: 0.087(24); U only 3.6 errors, S/U = 0.43). So "equal couplings protect up to mass^2" is void as a prediction. Exploratory runs, no prediction of size:
- W5c: density phase as before, equal masses m=(0.2,0.2), g=(0,0.1), kap=0.06. Question: do unequal couplings alone split?
- W5d: density phase, m=(0.1,0.3), g=(0.06,0.06), kap=0.
- W5e: scalar coupling instead of density: rotate (R_a,L_a) by the angle g_a s_a, s_a=2 Im(R_a* L_a) = psi^dagger sigma_y psi (sigma_y is the mass matrix at k=0; s_a is unchanged by the rotation; norm and volume kept). m=(0.1,0.3), g=(0.06,0.06), kap=0. Question: is the split smaller when the coupling has the form that is boost-symmetric in the continuum?
White start n=1 in all. Same estimator, 280 blocks. A split counts if above 5 errors.
