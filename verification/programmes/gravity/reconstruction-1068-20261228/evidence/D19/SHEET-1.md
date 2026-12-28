# Sheet 1, D19 (before any run)
Test of "does the cubic vertex transfer by centred differences". Fields depend on z only: q = diag(A,A,B), momenta P1,P3, matter x, px (minimal scalar). Lapse 1, shift 0.
Net Hamiltonian = sum over cells of the ADM density + matter; fields on corners, first differences and flow constraint H_z on edges, two-point averages. Matter feels the metric and feeds it; full non-linear terms, amplitude 0.05. Data: smooth, random, NOT solving the constraints (the identity must hold for any data).
Exact time derivative along the net flow of H_z (continuum: 0) and of H minus D(H_z/B) (continuum: 0), divided by the size of dH_z/dt-type terms (max |D H|).
Predict: both defects fall by 4.0 (+-15%) per doubling of side 16,32,64,128 (last two steps); with four-point differences and averages by 16 (+-20%).
Control: matter wave with a speed 1.2 times the tensor's: the second defect doesn't fall (ratio 1.0 +-10%). Linear part alone (amplitude scaled by 1/10): defect relative scales by 1/10.
Fails if a ratio is outside.
