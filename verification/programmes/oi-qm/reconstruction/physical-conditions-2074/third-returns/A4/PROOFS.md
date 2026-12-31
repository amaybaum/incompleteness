Notation as in A3 (M = the 9 coordinates 1,x,p ⊗ 1,x,p; E = k further numbers; e_a sharp local reading; J quarter turn; B_w: 1->w, v->(v.w)1). All bodies are finite-dimensional and compact, laws respect mixtures, act on accessible states.

# 0. Check of R1
Read line by line: correct. T4 is used only for "x=x_s=1 never together". T3 is needed only for arbitrarily late t. One gap in R1's CONSEQUENCE: "prepared and read at independent times" gives all joint readings e_a⊗e_b, but not that waiting apart acts reversibly on the further number Y. T1-T4 speak of one cell. Example: body = conv{products with Y=0, (maximally mixed, Y=±1)}, waiting = local rotations and Y->e^{-ct}Y; T1-T4 hold on each cell. Repair: S3 below. Also needed: the two cells can wait independently (or have incommensurate speeds; the closure of the joint waiting is then the full torus). Contact on/off is switched from outside.

# 1. Contact law
Contact: V_t, t>=0, continuous semigroup of affine maps Omega->Omega. Random and irreversible allowed.
 S2 (joint lasting sharpness): for all a,b and all t there is a state for which, after contact time t, e_a and e_b are both certain.
 S3: when the cells wait apart, S2 holds and the readings of Y keep their extreme values reachable.

## Lemma 1. W = W_rev + W_dying. On Omega_inf = Omega ∩ W_rev the V_t extend to a group mapping Omega_inf onto itself; dim W_dying <= k under S2.
Proof. V_t is a bounded semigroup: eigenvalues of modulus 1 are semisimple, the rest dies. V_{t_n}->P (projection on W_rev along W_dying) for suitable t_n->infinity, so P Omega = Omega_inf, and V_{t_n - t} -> inverse of V_t on it. By S2 and compactness, for all a,b some state of P Omega has e_a, e_b certain, so its M-part is a⊗b (a state with an extreme local part is a product at M level). These span M. So W_rev projects onto all of M: dim W_rev>=9. QED

## Theorem 2 (dichotomy, k=1). Under S2 either (a) V_t is reversible on the whole pair body, or (b) at the level of local readings V_t acts on every product state as local rotations for ever; it correlates nothing.
Proof. dim W_rev = 10: P=1, case (a). dim W_rev = 9: Y is a linear function of M on W_rev, so V_t acts on M alone, for all t in R, and all a⊗b occur. Write Z for its generator on M.
 First order at the zeros of product readings: Z = J⊗S+S'⊗J, S=alpha+B_w+gamma J, S'=beta+B_v (A3: 16 solutions, 7 with normalisation).
 Second order, with readings that move along: for every local generator L, E e^{-tL}e^{tZ}(a⊗b)>=0 with value 0 at t=0 gives E[(Z-L)^2-[L,Z]](a⊗b)>=0. [L,Z] is again among the 7, so its term vanishes. L removes alpha, beta at will.
 For E=e_-a⊗e_b: 4E(Z-L)^2(a⊗b) = 2(alpha'+w.b)^2+n^2-(m+gamma)^2, n=w.Jb, m=v.Ja (checked exactly). Choose alpha'=-w.b: n^2 >= (m+gamma)^2 for all a,b. Take b=±w/|w| (or any b if w=0): n=0, so m+gamma=0 for all a: v=0, gamma=0. The mirrored inequality gives w=0. So Z=alpha J1+beta J2. A product state a⊗b = its W_rev part + a dying part; W_rev contains a state with the same M-part, so the dying part has no M-part and the M-level motion is local. QED
Remark. This also proves, without reversibility: disc cells with local tomography (k=0) admit no contact at all beyond local motion under S2.
Remark. If Omega is the full real two-qubit body, (b) is empty: V fixes products up to rotation, so V kills only Y; but Y->eta*Y, eta<1, sends the Bell state XX=PP=1, Y=-1 to something with weight (eta-1)/4<0 on XX=PP=-1, Y=-1.

## Corollary 3. T1-T4 for each cell; cells can wait independently; pair fixed by joint local statistics + one number; S3 apart; one contact satisfying S2 that correlates some product state. Then the pair is the real two-qubit pair, all these laws are reversible, CHSH reaches 2 sqrt2.
Proof. Lemma 1 with S3: W_rev for waiting apart contains M's 9 dimensions; were it only 9-dimensional, Y would be on it a linear function of M, invariant under all local rotations, hence constant, against S3. So local rotations are reversible on the pair. Contact: case (a) of Theorem 2, non-local. A3, Theorem 1. QED

## Counterexample 4 (single readings are not enough)
S1: every e_a⊗1 and every 1⊗e_b stays sharp for ever, separately. Contact on two real qubits: |11> decays to |00> (jump operator |00><11|), nothing else. States a⊗0 and 0⊗b never change, so S1 holds. The contact is irreversible; the reversible part is the body of a real three-level system {00,01,10}. S2 fails for a=b=1. So S1 forces reversibility on a smaller body only.

# 2. k further numbers
Contacts inside complex two-qubit theory, cells restricted to the (x,p) disc, local rotations about y. Pair numbers counted = everything that influences a joint local reading after some sequence of these laws (exact rank computation):
 y x            k=1   (real theory)
 y y            k=4   {x y, p y, y x, y p}
 xx+pp, Heisenberg xx+pp+yy, x(1+y)   k=5
 xx, xx+yy, yx+yy   k=6 (only yy unseen)      with everything k=7.
No k=2,3 found (not excluded in general). Quaternionic pairs give k=18+1=19 at most (count of Herm_4(H)).
**k=4 has no Bell violation.** The group is a torus: states are mixtures of (a cos t, b cos t, T=ab^T, sin t Ja, sin t Jb) and rotations of these; each has product correlations T=ab^T, so |CHSH|<=2, although the law is reversible, non-local and correlates. Its joint local statistics are divided: weights (1±cos t)/2 on a⊗b and (-a)⊗(-b).
**Reason for the minimum, within this family.** Condition C: whatever happened to a pair, after a reading on cell 2 the behaviour of cell 1 in all later contacts with fresh cells is fixed by its own two numbers. For k=4,5,6,7 the further numbers include y⊗x, y⊗p or y⊗1; reading cell 2 leaves cell 1 with <y>≠0, and the same contact with a fresh known cell turns this into a visible difference: cell 1 has three numbers. For k=1 the only further number is y⊗y and no reading of cell 2 gives cell 1 a y. So C (= "two numbers" taken seriously also after contacts) selects k=1 here. General proof: open.

# 3. Three cells
Hypotheses: pairs real qubits, all pair laws available on each pair; a three-cell state is fixed by the joint local statistics (27) and Y_ij together with 1,x,p of the third cell (9): 36 numbers; a law on two cells acts as itself when the third is independent; if it acts as a local motion of one cell, it does so also for that cell's links to the third.
 G_12 acts on W_12⊗W_3 (30 dimensions) as on the pair. On the other six numbers Y13⊗{1,x2,p2}, Y23⊗{1,x1,p1} (separated by the flip of cell 3) the weights are those of the adjoint representation of so(4); the law y⊗w kills Y13 and Y13⊗w (it is a local rotation when cell 2 is ±w), and sends Y23 -> l Y13⊗n, Y13⊗n -> -l Y23; |l|=1 because all planes have equal length in the invariant inner product. Left: a sign for each pair and each of the two kinds of law, 2^6=64 choices. For each of the 63 non-quantum ones a word of at most 4 quarter-turn laws applied to a product state gives a negative probability for a product reading (exact integers; all 63 witnesses verified in Lean). So the action is the real quantum one. The pair groups generate SO(8), transitive on real unit vectors (known), so states = all real density matrices 8x8, as in A3 step 4. No extra freedom. Three cells: Y12 Y23 = Y13 follows.
