# R1 (coordinator). Roundness from waiting
Accessible states only. A cell has one +-1 reading x. "x_t" = wait t, then read x.
Hypotheses
 T1 (two numbers) the accessible states form a compact convex set K with interior in R^2: two numbers fix every reading of the cell, at every later time.
 T2 (waiting) waiting acts by affine maps U_t: K->K, U_{s+t}=U_s U_t, continuous in t (one unchanging law, respects mixtures). NOT assumed: reversibility.
 T3 (lasting sharpness) for every t>=0 there is a state with x_t=+1 for certain and one with x_t=-1 for certain.
 T4 (alternatives) at some time s no state has x and x_s both certain with x=x_s, and none with x=-x_s. (Implied by: when x is certain, x_s is a fair coin.)
Conclusion. K is a disc in suitable coordinates, U_t is a rotation with non-zero speed; so waiting is reversible on accessible states, and all readings between x and its quarter-turn alternative occur as x_t and are sharp.
Proof. The commuting maps U_t have a common fixed point in K; take it as origin. Then U_t=exp(tG) is linear and bounded for t>=0, so the eigenvalues of G have real part <=0 and those with real part 0 are semisimple.
 (i) Both real parts <0: U_tK shrinks to a point and x_t loses sharpness. Against T3.
 (ii) G has eigenvalue 0. If G=0 then x_s=x, against T4. Otherwise eigenvalues 0 and -c, c>0. Then x_t = y+e^{-ct}(x-y), y the limit. y is +1 somewhere (compactness and T3). At time t some state has x_t=1; x_t is the mean of x and y with weights e^{-ct}, 1-e^{-ct}, both <=1, so for t>0 x=y=1 there and hence x_s=1 for every s. Against T4.
 (iii) Eigenvalues +-iw, w>0: U_t is conjugate to the rotation by wt. K is invariant under all rotations about the origin (U_t K in K for all t, and U_t^-1=U_{2pi/w-t}), so it is a disc in the right coordinates. x is affine with range [-1,1] on it, so x=a.s with |a|=1. QED
Mixed case real parts 0 and <0 with complex pair can't occur: complex eigenvalues come in pairs.

Which hypotheses are needed
 - T1: a classical clock hand, x=sign(cos(theta+t)), satisfies T2-T4 but x_t involves infinitely many independent functions (odd harmonics 1,3,5,...). K isn't two-dimensional. So "two numbers" excludes the classical hand. With 2m numbers the harmonics can be mixed; roundness isn't forced then.
 - T3: a hand with damping fits two numbers and loses sharpness.
 - T4: square with x_t = y+e^{-ct}(x-y): sharp for ever, irreversible, but x and x_t can both be certain.
 - T2: discrete time gives polygons (diamond with quarter turns: the bit cell with one alternative known).
Finite worlds: by D's damping bound (g>=w tan(pi/n) for a time-independent law) no finite hidden world satisfies T1-T4 exactly; violation after time t is at most as small as that bound allows.

# Consequence with A3
Cells that can be prepared and read at independent times give both local rotations (A3's H1). So
 T1-T4 for each cell + pair fixed by joint local statistics and exactly one further number + one reversible pair law that isn't local, exchange or sign change
 => the pair is exactly the pair of real qubits, and CHSH reaches 2 sqrt2.
Status: proof by the coordinator, not yet checked by a critic. Known? The two-dimensional step is elementary; its use here: don't know.
