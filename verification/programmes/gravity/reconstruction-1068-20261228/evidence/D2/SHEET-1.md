# Sheet D2-1: norm-keeping worlds with interaction
Common: a cell holds complex numbers psi. Rule = local unitary mixing + shifts, then a local nonlinear step that keeps |psi|^2 at the cell. Reach finite. Ticks. Reversible, volume keeping, nonlinear. Kept: N = sum |psi|^2 (kept because every step is a rotation; it is the generator of the common phase). Energy: none exact in tick time; for small steps the usual H.
**W4 (one kind, chain).** One period: pair rotations exp(i J d sx) on even bonds, then odd bonds, then psi -> exp(-i g d |psi|^2) psi. J=0.7, g=1, n=1. d=1 (tick world) or d=0.1 (nearly continuous). Start: Gaussian, action n(k)=1+0.8 cos k.
 Prediction: d=1: c1=Re<psi*_x psi_{x+1}>/n falls from 0.4 to 0 (equal action, nothing else kept). d=0.1: c1 stays clearly positive over the same physical time (energy nearly kept).
**W5 (two kinds, each a right- and a left-moving part).** Tick: coin th1=pi/4 on (R,L); shift R by +1; coin th2=-pi/4+m_a; shift L by -1; phase exp(-i g_a rho_a), rho_a=|R_a|^2+|L_a|^2; conversion: rotate (kind 1, kind 2) by the angle kap*s, s=Im(R1* R2+L1* L2) (s is unchanged by the rotation). m=(0.1,0.3).
 (a) start with n1=1.5, n2=0.5: with conversion both go to 1; without it they stay.
 (b) white start n=1. Response of a mean wave = correlation. Fit frequencies of both bands, Om=(w+ - w-)/2, Om^2 - free value = dM^2 + dC^2 k^2, |k|<0.4, and damping.
   Case S: g1=g2=0.15, kap=0.15. Case U: g1=0, g2=0.3, kap=0.15. Case 0: g=(0.15,0.15), kap=0 is not run.
 Paper predictions: one-tick factor of the phase step (1+i g n)^-3, the same at every k; damping does not vanish at small k, of order (g n)^2 per tick. S: dC^2 of the two kinds equal up to order m^2; U: dC^2 differ at order (g n)^2.
 Decision: difference of dC^2 in U more than 5 errors from 0; in S less than one third of that in U. Otherwise prediction void.
Supplied: complex cell content with a common phase symmetry, value of n, equal free speed cos(pi/4) of the two kinds, small steps not needed. Observer: mean waves; discards the noise.
