# B, REPORT: silent interior and link to the first law
**Answer.** The falling price per cell can come from strictly less than the first law only in its *dependence on R* (slow clocks near the horizon). Its *coefficient* is the first law in local form. The scalar b needs less than H-count. An extensive interior can be exactly silent and still interact, but only while no interior cell changes side when the horizon moves. If cells do change side, a volume count spoils b by a factor ~R and turns its sign.

Wanted: beta = 8 pi G sigma/(c^2 kappa eps^2).

**1. Master formula** (proved at largest-term level; Q1). b = (sigma/eps^2 + d ln M/dA)/(dE_B/dA). Silence therefore means: one more boundary cell changes ln M by at most eta sigma. Constants of any size drop out. Deep energy does no harm when kappa is that of the actual horizon. Not said: that the dynamics reaches the maximum.

**2. Moving horizon** (proved, class: fixed lattice, f nats per deep cell, flat slices, fixed Lambda; Q2). b = beta[1 - fR/(2 sigma eps)]. So f must be below about eta * 1e-61 at our horizon. Recorded flux loops have f of order one, so they fail. Level: class, plus the reading "hidden = all cells beyond the horizon". Escapes, all [X]: f = 0; area changes without cells changing side; counting both sides together (argued). GR's "deep cardinality is gauge" assumes a fixed cut.

**3. Loops at fixed cells** (computed exactly on small boxes; Q3) [M]. Never exactly silent: ln M falls quadratically with charge (d=3: -0.125 for one unit, -0.503 for two). Extrapolated: relative error ~1/R if the matter is spread over the horizon size; not silent if concentrated or near saturation (argued).

**4. Exact silence with interaction** (proved; Q4). If the update is one-to-one and the conserved energy doesn't read the deep variables, M is constant however strongly these steer the update. This is compatible with C1, C3, shell and uniform weights. It works by symmetry or kept labels. "No feedback" is silent but breaks C1. Frozen labels give C2 trivially, but then uniform weights can't come from relaxation.

**5. Stability** (formula proved in the quadratic regime, computed; Q5). Energy splitting per deep cell: at most ~R^(-3/2) sqrt(eta); ~R^(-2) if the mean isn't absorbed in the energy zero and beta is computed from total E. For the surface layer alone ~R^(-1). Preparation (proved example; Q6): a boundary bit with uniform marginal, correlated with a silent frozen label, loses all entropy in one tick.

**6. Smallest list for b** (proved; Q7).
- L1 finite system, conserved shell, uniform weights, slope exists [P/X]
- L2 one cell = sigma nats, rest silent [X]
- L3 static energy = local energy x kappa l_0/c^2 [X; formula published]
- L4 local price w_0 at l_0 equal for all horizons [X]
=> b ~ 1/kappa, and hbar = 2 pi l_0 w_0/(sigma c) is the same for all horizons, **without G and without the first law**.
- L5 l_0 w_0 = c^4 eps^2/(8 pi G) [X] => b = beta. Given L3-L4 this is equivalent to the first law; the 1/4 needs it.

An example fails for each one dropped (Q7). The list is minimal in this class, not proved minimal among all lists. Not needed for b: global s = sigma A/eps^2, s ~ E^2, zero deep energy.

**7. OI's frame doesn't give L4 by itself** (algebra proved; Q8) [X against H-frame]. One lattice step inside the horizon, static energy scales as R^0 for matter at rest on the comoving lattice, R^(-1/2) for bodies held in place, R^(-1) only for modes moving inward at light speed. On the hidden side, where GR places its boundary modes, these have *negative* static energy, so the slope would have the wrong sign (argued). A homogeneous exchange of quanta doesn't keep static energy (Lean). Level: OI's reading of the boundary as matter-like cells; geometric boundary modes aren't covered.

**8. The other two sources** (Q9). Growing boundary: fixed tension gives a constant price; tension minus volume gain fits at isolated R only; the required price law is the first law itself. Low collective states: with finite alphabet and energy step g the price can't fall; 1/R enters through hbar omega, which is circular. Closed for that class.

**9. Signs** (proved). Family of horizons and mass at fixed Lambda give the same slope, opposite curvature (+beta/E, -2 beta/E). The probe exchange is the second. So no single system needs the convex s ~ E^2. (Recorded; rechecked.)

**10. Redshifted cells can't follow s ~ E^2** as one system without a ground energy at least equal to the excitation energy (proved, Lean core step; Q10).

**Circularity.** hbar: only if w_0 is taken as a quantum. eps: only eps^2/sigma enters, no test. 1/4: rests on L5, no independent check. G: if L5 defines G, "output G = supplied G" is empty.

**Weakest points.** Finding 3's scaling is extrapolated from boxes up to 9^2 and 3^3. Finding 7's sign consequence is argued for independent matter-like modes. Q1 uses a largest-term estimate.

**Most worth a critic/Lean check.** (a) b = beta[1 - fR/(2 sigma eps)]. (b) `no_double`: f concave, f 0 >= 0, f n > 0 => not 2 f n <= n (f(n+1) - f n) (done in Factor.lean).

Programs: loops.py, stab.py, frame.py, Factor.lean.
