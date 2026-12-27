# B2 proofs
Set-up. A, B systems; z on each a ±1 reading. Record T from one ready state r0; T and the undoing R act on accessible states and respect mixtures. omega_± = T(±x, r0), where the even mixture of ±x is accessibly the same as the even mixture of ±z. E_±[FG] = mean product in omega_±.
VISIBLE: omega_+ and omega_- differ for some pair of local readings. (Undoing with V>0 gives omega_+≠omega_-; local tomography, LT, then gives VISIBLE.)
IN-BETWEEN: B has a reading g_±, mean g_z*z ± g_w*w on B's states, with g_z+t g_w>1 for the coherence t below. |g_z|+|g_w|<=1 is what a coin choosing between the readings z and w achieves. A ball has g=(cos,sin) in every plane, enough for every t>0.

## 1. Undone record + visible + in-between => CHSH>2
**Theorem 1 (exact record).** A any system with extreme alternatives a1,a2 (Z=±1) left intact, B a ball (d>=2) with sharp affine readings, record faithful, omega_± visible, z-counts of omega_± equal 1/2 (automatic if A is a ball). Then for some ±1 reading X of A and direction w perpendicular to z, t=E_+[Xw]=-E_-[Xw]>0, and
CHSH(Z,X; cos z ± sin w) = 2cos+2t sin, maximum **2 sqrt(1+t^2) > 2**.
Proof. The mixture (omega_++omega_-)/2=(a1 r1+a2 r2)/2 has Z=z_B for certain, so both omega_± do. Conditioned on B's z=±, the average over omega_± is a1 (a2), extreme, so each omega_± gives a1 (a2). Likewise B conditioned on Z is ±z, extreme. Hence all A-marginals, B-marginals and E[X z_B] agree in omega_+ and omega_-; only E[Xw], w perp z, can differ. The mixture has E[Xw]=0, so the values are ±t, t≠0. Insert. QED
Not used: quantum pair space, linear or reversible microscopic law, any property of A beyond the above; LT enters only via VISIBLE. A continuum isn't needed either: two in-between readings on ONE side suffice.

**Theorem 2 (the value 2 sqrt2).** Let A,B be 3-balls, LT, local rotations possible between recording and undoing, R defined on all states so obtained and valued in the ball, record faithful. Undone x-length V implies t >= V/(2-V). So V=1 gives t=1 and CHSH = 2 sqrt2 exactly (the ball maximum, C's P6).
Proof. By Theorem 1 omega_± = zz + (±t_perp), with t_perp on the 2x2 perpendicular block, singular values t1>=t2 (t=t1). Let r in [-1,1] be the x-output of R, multi-affine; r(omega_±)=±V may be assumed. h, k = half-turns about z on A, on B; both exchange omega_+ and omega_-. r'=(r-r.h-r.k+r.hk)/4 is still in [-1,1], r'(omega_+)=V, and only the block r'=tr(M^T t_perp) is left; singular values p1>=p2 of M. Rotating so that zz falls on p1 and t1 on p2 (signs are free because M has rank <=2 in 3 dimensions): p1+p2 t<=1. And V<=p1 t1+p2 t2<=(p1+p2)t, with p1<=1-p2 t and p2<=p1: linear in p2, maximal at p1=p2=1/(1+t) (or p2=0): V<=2t/(1+t). QED
Discs (d=2): |M|<=1, so V<=t directly.
*Local turns matter.* Without them: T(a,r0)=zz-part + (a_x 1+a_y J)/2 on the perpendicular block and R(a',b')=(a'.b', a'xb')_perp satisfy record and exact undoing with t=1/2, CHSH=sqrt5. A local turn makes R's output 3/2, so this pair is excluded by Theorem 2's hypotheses.

**Theorem 3 (errors).** Balls d=2,3, LT. For inputs ±z each lab's z-reading is wrong with probability <=eps; the undone inputs ±x keep length V. m=d-1. Then
CHSH >= 2 sqrt((1-4eps)^2+t^2), with t >= (V-D)/m, D=(4sqrt3+4sqrt2)sqrt(eps)+4eps; for d=3 also t>=y/(2-y), y=(V-D)/(1+4sqrt2 sqrt(eps)+4eps) (y>=0, same hypotheses as Theorem 2).
CHSH>2 is forced if t^2>8eps-16eps^2. For d=3: V=1: eps<0.0029; V=0.9: eps<0.0023; V=0.5: eps<0.0007.
Proof. q_± = probability of unequal z in omega_±; accessible equality of mixtures: q_++q_-<=4eps. Use directions cos z ± sin w in omega_+ and cos z ∓ sin w in omega_-: the mean of the two CHSH values is >=2cos(1-4eps)+2 sin t, t=(E_+-E_-)[Xw]/2; optimise. For t: conditioned on B's z=∓, A's unnormalised vector u, weight w', wrong part q' obeys |u_perp|<=2sqrt(w'q'); so the perpendicular marginals and the entries t_{perp z}, t_{z perp} are <=2sqrt(q_±); half differences <=2sqrt2 sqrt(eps). z-marginals: affine in the input with z-slope >=1-2eps, so x-slope <=2sqrt(eps). zz: half difference <=4eps. r in [-1,1] has marginal slopes and bilinear norm <=1. So V<=2 sqrt(12eps)+4sqrt2 sqrt(eps)+4eps+tr(M^T dt_perp), and |M|_1<=m. For the last bound repeat Theorem 2 with the average of a turned omega_+ and the correspondingly turned omega_-: zz>=1-4eps, off-block terms cost <=4sqrt2 sqrt(eps), so p1+p2 t<=1+4sqrt2 sqrt(eps)+4eps. QED
Contrapositive: EVERY Bell-local world with such labs (not only divided ones) has t^2<=8eps-16eps^2, so an undone faithful record is limited: V<=D+2 sqrt2 m sqrt(eps).

**Theorem 4 (triangle).** Bell-local hidden states, exact visible undoable record, in-between reading on one side: all three are impossible together (Lean: no_local_world); each pair is possible:
 - no Bell-locality: qubits, CNOT;
 - no in-between reading: bit cells;
 - record not undoable: W_d with read-and-copy; undoable but not visible: **memory-key world**: carriers with vectors a, b. Contact: s=± with probability (1±a_z)/2, a and b become sz, A keeps a in a hidden memory, B a hidden key. Any local operation on A wipes the memory, on B wipes the key. Second contact: if both are fresh, a := memory. All readings sharp, continuous, affine; record faithful; undoing exact; local, so CHSH<=2; +x and -x records look alike to all local readings.
So VISIBLE can't be dropped, and cells show IN-BETWEEN can't.

## 2. Bit cells
They pass: undoable, faithful, visible (xx=1, pp=±1), LT, record in either reading, spare cells. A cell reading that has a value (random or not) at each of the four hidden points has |g_x|+|g_p|<=1. With t=1 CHSH>2 needs g_x+g_p>1. That one property is missing: no reading between x and p better than a coin. Recording in any basis, or spare carriers, do not help: cells have both.

## 3. From one-to-one law to undoing
**Positive (repetition undoes).** (a) Finite hidden pair, one-to-one contact phi, pair isolated, contact repeatable: phi^N=1, so N-1 further contacts undo it; no reversed law is needed. (b) Accessible pair set K compact convex finite-dimensional, T affine, TK=K: powers of T come arbitrarily near T^-1 (closure of the powers lies in the compact group Aut K, and is a group). Bit cells: N=2.
**Extra control needed.** Continuous cells: record (x1,p1,x2,p2)->(x1,p1-p2,x2+x1,p2) is one-to-one (affine symplectic, the only kind A2 allows), yet its powers never return (x2+n x1). A half-turn F of B alone does it: F phi F=phi^-1. So the missing item there is an available sign flip.
**Negative.** Same contact, but the device cell is then shifted one site outward per step along a line of cells (one-to-one, local), and controllers move influences at most one site per step. The record stays outside every later controller's reach: law one-to-one, hiding intact, no inside undoing, ever. On a finite ring only the world's own recurrence undoes it.
So between "one-to-one" and "undoable" stand exactly: (i) no copy escapes (isolation/catchability), (ii) the contact can be switched on again a chosen number of times by something that keeps no record of the input, (iii) compactness or a sign flip.
**The chain doesn't close.** A2's premises give one-to-one laws only for cells with definite local values, i.e. Bell-local worlds. By Theorem 4 such cells can never have an in-between reading. The chain hiding => reversible => undoable => CHSH>2 is therefore impossible inside A2's class; the reversible part would have to be proved without classical state points.

## 4. Towards the full pair
**Theorem 5.** Suppose the record is a reversible map T of the WHOLE pair set (T Omega=Omega), local groups SO(3) on both sides. Then there is a continuous reversible pair motion that is not local. No continuous recording is needed.
Proof. For local one-parameter groups g_s, T g_s T^-1 is such a group of Omega. If all were local, T K T^-1=K for the connected local group K (equal dimension). Products of pure states form one K-orbit, K(z,r0). T maps it to K T(z,r0)=K(z,z), all products; but T(x,r0) isn't a product. Contradiction. QED
With this, the literature theorem (Masanes, Mueller, Perez-Garcia, Augusiak, from memory: balls + LT + non-local continuous reversible motion => quantum two-qubit space) is used ONLY for the full pair, not for CHSH>2 or for 2 sqrt2.
