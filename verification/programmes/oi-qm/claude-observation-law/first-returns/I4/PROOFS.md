# PROOFS (I4)

## 0. Setting (all hypotheses)
Finite set of cells, |cells| = m + mu. Alphabet Z/q, any q >= 2. Each cell holds a pair (p,c) = (previous, current value).
Law S: (p,c) -> (c, Ac - p + b), A a symmetric matrix over Z/q (released rule: A = neighbour sum; coefficient-a rule: aA), b constant.
W = all linear quantities (rows). Pairing w((x,y),(x',y')) = x.y' - y.x'. For X in W, X^w = {u : w(u,x)=0 for all x in X}.
"Commute" means w = 0. T = the target's m cells (also its 2m-dimensional quantity space); M = the other mu cells. T^w = M.
Preparation: T uniform; K, a submodule of M, is known to every reader (values fixed); M is uniform on that coset; T, M independent.
K^ = K^w within M. Supply classes: *balanced* K = K^ (one known quantity per cell, commuting; e.g. all c known, p uniform);
*over-known* K^ strictly inside K; *under-known* K strictly inside K^. For prime q: rank of w on K is 2f (f = fully known pairs),
rank of w on K^ is 2g (g = wholly unknown pairs), dim K - dim K^ = 2f - 2g.
A reading space G is the span of the quantities of the state at time t that a reader reads, pulled back to time 0.
D(G,K) = {u in T : u + k in G for some k in K}: past target quantities the reader can compute with certainty.
F_R = D(G_R,K), G_R = all pairs of the cells in region R at time t. R' = the complement of R.
Different coding: Main 3.2 gives each slot its own q-level system, so p and c commute there. Here p and c of a cell are the conjugate pair.

**Lemma 0.** (Lean `leap_w`, any commutative ring, any finite cell set.) Symmetric A => S preserves w. Hence G_{R'} = (G_R)^w.
**Lemma 1 (all or nothing).** q prime: if u in T is not in D(G,K), then given the reading and the known values u is uniform on Z/q.
*Proof.* The posterior is uniform on a coset of a subspace on which u is non-constant. QED. Also I(T:R) = log|F_R| (all q).

## 1. Duality theorem
**Theorem 1.** For every submodule G of W and K of M:  D(G,K)^w ∩ T = D(G^w, K^).  Hence |D(G,K)| |D(G^w,K^)| = q^{2m}.
*Proof.* D = T ∩ (G+K). Z/q is self-injective, so (X∩Y)^w = X^w + Y^w, (X+Y)^w = X^w ∩ Y^w, |X||X^w| = |W|. Then
D^w = M + (G^w ∩ K^w), and K^w = T + K^. So t in T lies in D^w iff t = g - n with g in G^w ∩ (T+K^), n in M; then g = t + n and
n in K^. That is t in D(G^w,K^). The count is |X||X^w| = q^{2m} inside T. QED

**Corollary A (region against the rest).** Balanced supply: F_{R'} is exactly the set of target quantities commuting with everything in F_R;
I(T:R) + I(T:R') = 2m log q, for all A symmetric, all q, regions, times. What R lacks entirely, R' has entirely.
**Corollary B (excess).** q prime, e = dim F_R + dim F_{R'} - 2m. Then -2g <= e <= 2f.
*Proof.* dim F_{R'} - dim D(G_{R'},K^) = e. If K=K_0 + (f pairs), K_0 = K∩K^, enlarging the known space from K_0 to K adds at most 2f
dimensions to D(G_{R'},.), and K_0 is contained in K^: upper bound. From K_0 to K^ adds at most 2g: lower bound. QED
Attained: beam splitter below (e = 2 = 2f, f=1); one unknown pair e = -2 (calc).
**Corollary C (shared records commute).** K commuting (K inside K^): any u held by one reader and u' held by a disjoint reader commute. So a
quantity set held by two disjoint readers is commuting. (Lean `redundant_commute`: from B(u+k,u'+k')=0, K commuting, T ⟂ M.)
**Corollary D (present values).** G = the current values of ALL cells at time t satisfies G = G^w. Balanced supply: D = D^w ∩ T, so the
present moment shows exactly half of the past (order q^m), a maximal commuting set, at every t. Two successive slices show all q^{2m}.
**Corollary E (sustained use).** Reader of v cells, target stream of m cells, prime q, balanced supply: reader holds <= 2v quantities, so the
rest holds >= 2m - 2v. Holding N independent target quantities in two disjoint places needs dim K >= N (balanced supply: departure N log q is
enough, e.g. one CNOT-type reading each), consistent with SM 4.1.3 (iii).
*Proof of need.* At fixed time let u_i = r_i - k_i = s_i - l_i with r_i in G_R, s_i in G_{R'}. So r_i - s_i = k_i - l_i in K; the r_i - s_i are
independent, since G_R ∩ G_{R'} = 0 and a relation sum a_i r_i = 0 would give sum a_i u_i in M ∩ T = 0. QED
**Corollary F (mixtures).** If the supply law is any mixture, with a label independent of T, of balanced laws (any balanced spaces), then
I(T:R) + I(T:R') <= 2m log q. *Proof.* I(T:R) <= I(T:R,label) = I(T:R|label); add and use A. QED It covers any product law with p uniform.
**Lemma 2 (no reciprocity).** For ANY bijection: I(T:R)+I(T:R') <= 2m log q + departure of the supply.
*Proof.* H(R)+H(R') <= 2(m+mu) log q; H(R|T)+H(R'|T) >= H(all|T) = H(M). QED So symmetry of A buys the whole departure term.
**Conservation.** f and g are ranks of w, preserved by S: this class of laws never makes or destroys a fully known pair.

## 2. Selection on the recorded past (prime q)
Reading a commuting G of the target by pointers with known c and uniform p. In retrospect the known space of the moment between two readings
is K_T + G, which need not commute; for the future it is G + (K_T ∩ G^w), which commutes if K_T does.
Example (exact enumeration, q=3): read c, then p. Between the readings the pair is certain (1 possible pair); before the first
reading 3 pairs remain (c certain, p uniform); P(record 2 = initial p) = 1/3.
Nothing is destroyed: old p = new p + (pointer's p). A reader who has the pointer's other slot as well recovers it.

## 3. Repeat test "c, p, c again" (exact enumeration, q=3; gates c_j+=c,p-=p_j and c_j+=p,c+=p_j, both preserve w)
| pointers | states | P(third = first) | with middle pointer's other slot | record table |
| half-known (c=0, p uniform) | 243 | 1/3 | 1 | 27 equal entries |
| fully known (0,0) | 9 | 1 | 1 | 9 entries |
| unknown | 6561 | 1/3 | 1/3 | 27 equal entries |
Quantum qutrits, floating point: same tables as half-known, maximal difference 2e-17 (records) and 1.3e-16 (other slot). Gates are supplied by hand.

## 4. When equality is full equality: odd q
**Proposition.** q odd. Quantise each cell as one q-level system, W(u) with W(u)W(v) = tau^{w(u,v)}W(u+v), tau^2 = exp(2 pi i/q), tau^q = 1.
Law: unitary U_S with W(u) -> W(uS) (exists for each symplectic S, q odd). Supply: joint eigenstate of a balanced K; target maximally mixed.
Then for every commuting reading space G at any time the quantum and the classical outcome tables are equal.
*Proof.* Both tables on the commuting set G have a characteristic function. Quantum: tr(rho W(u)), which is the K-phase of u if u in K, else 0
(T-part must vanish as T is maximally mixed). Classical: E exp(2 pi i u(z)/q), the same. On G, W is a true homomorphism. QED
The existence of U_S is a known result (Weil representation), used from memory; not re-proved.
So such an experiment cannot separate the two. Reading a non-commuting G, e.g. both slots of one pointer, has no quantum counterpart.
**q = 2: same amounts hidden, different correlations.** The sets F_R are the same linear algebra. For the three-cell state with parity
rules XXX=+1, XYY=YXY=YYX=-1, classical assignments meet at most 3 of 4 rules (exhaustive, 64 cases); quantum meets 4 of 4.

## 5. Smallest separating experiment (paper + calc)
Target (p_T,c_T), one supply cell (p_M,c_M), q odd. Outputs u = (p_T+p_M, c_T+c_M), v = (p_T-p_M, c_T-c_M). The outputs are w-orthogonal and
each has unit factor 2. Supply fully known: each output holds the full pair, 2+2, e = 2 = 2f. Half-known (c): each holds c only, 1+1.
Unknown: 0+0. In the released rule itself: d=2, q=3, L=5, t=3, target next to the holder cell, all pairs of the holder cell
against all other cells: fully known rest 2+2 (this is SM `torus_copy_three`), half-known rest 0+2, unknown rest 0+0.
Same total departure 7 log q (ring 8, q=3, target 1 cell, 256 regions, t=1..6): all half-known e=0 always; one cell fully known and one
unknown e from -2 to 2. So the shape of the initial order decides, not its amount.

## 6. Where protection fails (exact enumeration; entropies evaluated in floating point; e in units of log q)
| law, half-known supply | e min | e max |
| directed coupling, ring 8 and 4x4, q=3 (ranks) | -2 | 2 |
| rounded floor(sum/2) mod 3, 3x3 torus | -0.135 | +0.200 |
| released coupling + on-site c^2, q=3, ring 4 / ring 5 | -0.060 / -0.017 | +0.205 / +0.053 |
| rounded half-sum floor((l+r)/2), ring 4, q = 3,5,7,9 | -0.698,-0.430,-0.363,-0.327 | 0.347, 0.267, 0.234, 0.215 |
Linear controls: |e| < 1e-9 each. The last row falls in units of log q; in bits it rises: 0.549, 0.619, 0.658, 0.680.
**Nonlinear reciprocal kicks.** On two cells over Z/3 the maps: rotation (p,c)->(c,-p) of either cell, p1+=c2 & p2+=c1, p1+=c1^2, p1+=1
generate a group containing Alt(81) (sympy `is_alt_sym` = True, sound by Jordan's theorem; the code of sympy is trusted). Alt(81) carries any 9-set to
any 9-set, so two half-known cells become one fully known and one unknown cell. This needs a controlled sequence of kicks (charged).
Without the last two maps f is conserved.

## 7. Native trace (ring 41, q=3, one target cell, t = 1,2,3,5,8,12,16)
Smallest arc |n| <= r that holds the full pair: supply c known r = t-1; p known r = t; nothing known r = t. An arc one cell smaller holds one quantity
fewer (t=1, c known: none smaller exists). Balanced: outside the arc 0. Everything still: r = 0, and the outside also holds 2 for t >= 2.
One quantity held twice, natively: ring 8 and 5x5, t=1, p known: cell 0 and the rest both hold the target's initial c.
Three disjoint later readers (ring 9, 2-cell target, 144 cases): 69 pairs both informed, 0 non-commuting pairs.
Clock missing (whole ring 12, same decoder must work at t and t+1, t=1..8): full 1, half-known 0, unknown 0 quantities; with a clock always 2.

## 8. Runs
12 attempted, 12 finished, 0 failed: run1 a,b,c,d; run2; run3; run4; run5; run6 (twice, second only to make it importable); Lean; run7.
17.1 of 200 processor seconds. Duality instances with balanced supply: ranks 1044 of 1044 exact (run1 a,b), plus 1536 regions (run7). Sheets 1-4 sealed first.
Lean 4: Commute.lean; axioms propext, Classical.choice, Quot.sound (`leap_w`); propext, Quot.sound (`redundant_commute`).
