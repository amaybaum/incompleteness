# SHEET 3 (S1), written before the run
Reason: in run 2 one value (L=256, T=20: 0.351 against 0.382) missed the stated tolerance 5/L=0.020. I suspect that the tolerance was wrong (neighbouring cells are correlated), not the formula.
A. 24 independent repetitions, L=128 and L=256, rho=0.003, T=10,20,40, new seed. Standard error from the scatter of the repetitions. Prediction: mean within 4 standard errors of (1-rho)^M(T), i.e. 0.786, 0.382, 0.153. If not: the formula or the theorem is wrong; report.
B. Theorem A for other characters: q=3 and 5, d=2, a=tau-1/tau, a=1+tau, a=1-tau, T<=242 / 130: predicted minimum per block grows by >=1.5 per level although one combination of the two slices is sparse at T=q^m for the first.
C. The same a, only the combination seen by a start with fixed earlier slice (y = tr(A tau^T)): A=1 sparse only at T=3^m t; A=tau-1/tau times itself, A=1+tau, A=1-tau: predicted to grow at ALL T (theorem C, q odd).
Stop 40 s.
