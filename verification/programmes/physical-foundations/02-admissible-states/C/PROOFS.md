# C: proofs (one author, unreviewed; no novelty claimed)
Net Z^d. B = box of side L, V = L^d cells, A = 2d·L^(d−1) surface links. log = natural. "State" = microscopic configuration unless said otherwise. A *class* C is a set of world states; C_B = its projection to B.
Readings used here:
- **E**: e_x ≥ 0 whole energy; E_B = Σ_B e is a function of the shell of B on C.
- **S**: log|C_B| ≤ s·A for all boxes, s fixed. **S-log**: the same with s replaced by s·log L.
- **L**: *field law* (fields with two transverse waves, divergence zero); *calm* (disturbances small or rare).
- **K** (against the rest): each cell carries a pair (a,b) with p² values; given the state of everything else, at least p ≥ 2 values remain possible. Entropy form: H(X_i | all else) ≥ log p.
K is a statement on a class or a probability law. It has no meaning for one single state.

## P1. Maximum entropy forbids nothing by itself
**Theorem.** X finite, 𝒫 a non-empty compact convex set of probability laws on X. The law p* of largest entropy in 𝒫 is unique, and supp p* = ⋃{supp q : q ∈ 𝒫}.
*Proof.* Existence, uniqueness: H is continuous and strictly concave. Suppose q ∈ 𝒫, q(x) > 0 = p*(x). Put p_t = (1−t)p* + tq ∈ 𝒫. The states with p* = 0 contribute at least −t q(x) log(t q(x)) to H(p_t), which is of order t·log(1/t); the others change H by O(t). So H(p_t) > H(p*) for small t. Contradiction. ∎
*Covers:* exact records (law supported on r⁻¹(y)), averages, invariance under φ, conserved quantities, and lower bounds on conditional entropy (concave), so K in entropy form.
**Consequences.**
(a) A state has probability 0 only if every law allowed by the constraints gives it 0. The constraint forbids; the entropy principle doesn't.
(b) It can't choose X. For every non-empty Y ⊆ X the uniform law on Y is the maximal one of Y. Every law with rational probabilities on a finite set is the image of a uniform law on a larger finite set. So without a given X the principle says nothing.
(c) With an average ⟨f⟩ strictly between min f and max f, all states of X keep positive probability. A state is lost only at an extreme value.
(d) Conditioning on a function of cells outside B leaves B uniform, if X is a product with the uniform law. No record held elsewhere then restricts B. Fixing a conserved total energy doesn't give E either: change the energy of a cell deep in B and compensate in a cell far outside. The shell is the same, E_B differs, and both states have positive probability.
**Limits.** Convexity matters: "H(X_B) ≤ sA" is not a convex condition, so the theorem doesn't treat S as an entropy bound. X infinite: not covered.

## P2. Posit (iv) read literally
The posit asks for an *invariant* law "compatible with the observer's records".
**Proposition.** φ a permutation of finite X, A ⊆ X the states matching a record. An invariant law with probability 1 on A exists iff A contains a full cycle of φ. The maximal one is uniform on core(A) = union of the cycles inside A, the largest φ-kept subset.
*Proof.* The support of an invariant law is a union of cycles. Then apply P1. ∎
*Consequence.* For a record that doesn't stay true for ever, the literal reading has no solution or removes more than the record. Example: X = {0,1}, φ the swap, record "0 now": no such law. Conditioning μ(·|A) exists but isn't invariant. If a restriction A is *given* but not kept, the literal posit trims it to its kept core. It never supplies A.

## P3. Typicality
Uniform law on all (matter, flux) states, |h| ≤ K. Choose a set of pairwise non-adjacent cells, V/2 of them (L even). Give each its own link. Given everything else, at most one of the 2K+1 values of that link fulfils Gauss. So the fraction of allowed states in the box is ≤ (2K+1)^(−V/2). The restricted class is not typical; the exponent is a volume. ∎

## P4. Counting for readable total energy
Class G: whole flux h on links, |h| ≤ K (K ≥ 1), net outflow of x = e(m_x) ≥ 0. One content with e = 0; at most g^e contents of energy e; at least one for each e = 0..K. No background. (The law P1 of energy-proofs keeps the full class, so counts hold at all ticks.)
**(a) Micro-states: volume.** d ≥ 2. Let ψ be any 0/1 function on the box, 0 outside. Put h₁ = ∇₂ψ, h₂ = −∇₁ψ, other h = 0, no matter. Then |h| ≤ 1 and the net flux is ∇₁h₁+∇₂h₂ = 0. ψ is recovered from h, because ψ vanishes outside. So at least 2^((L−1)^d) states whose flux lies inside B. Upper bound trivially exp(const·V). Hence log|G_B| = Θ(L^d). All these states have the *same* shell and E_B = 0. *d = 1:* no loops; flux on one link and the contents fix all. Σe ≤ 2K, so log-count O(K log L).
**(b) Matter contents: upper bound.** Σ_B e = net flux ≤ KA =: N. The number of contents is ≤ Σ_{j≤N} g^j·binom(V+j−1, j) ≤ g^N binom(V+N,N). So log ≤ N[1 + log g + log(1+V/N)], V/N = L/(2dK).
**(c) Matter contents: lower bound.** Per column along axis 1, place any contents with total ≤ K; send the flux straight in direction +1 to infinity, h = energy passed so far ≤ K. Columns don't interact. Each column has at least binom(L+K,K) choices. So log ≥ L^(d−1)·K·log((L+K)/K).
**So log(matter contents) = Θ(L^(d−1) log L)** (K, g, d fixed). S fails for matter contents, by exactly one logarithm; S-log holds.
*Exact set of matter contents in B:* those with Σ_U e ≤ K·|∂U| for every U ⊆ B (max-flow min-cut, published; checked here for L = 1, 2, K = 1: 5 and 327 by both counts).
**(d) Average calm.** Mean energy density in B ≤ KA/V = 2dK/L → 0.
**(e) Seen from outside.** (e1) *At one tick:* a neighbour sees the shell only. In every local law with q values per cell at most q^(const·A) classes, restricted class or not. This count is no restriction at all. (e2) *Through T ticks:* at most q^(const·A·T); so after T ~ L ticks a volume law isn't excluded by this argument. (e3) *Only matter counts, loops are declared unobservable:* (b), (c). Matter plus surface flux adds at most A log(2K+1). (e4) Loops are unobservable only if nothing reads the flux. In the law P1 a full link stops matter, so a loop can decide whether a body passes: loops are then observable *(argued)*.
**(f) No loops.** If moreover h = −∇φ (flux without circulation), then for given e and given φ on the outer layer φ is unique (discrete maximum principle for the difference). Differences on B are ≤ dKL, so log(micro-states) ≤ (b) + const·A·log(3dKL) = O(A log L). A single exchange step of P1 alters h on one link only and so creates circulation: this subclass isn't kept by P1.
**(g) Dilute implies S-log.** If a cell has one calm content and at most N = cA cells of B are not calm, log-count ≤ N[1+log q+log(1+V/N)] = O(A log L). So average calm in the strong form of (d) and S-log have the same source; E isn't implied (X1).
**Drop hypotheses.** *Background:* net flux = e − ē. Join cells in neighbouring pairs, one of each pair with e = 1, the other 0, ē = ½, flux ±½ on the link of the pair (whole numbers: e = 2 or 0, ē = 1, flux ±1). 2^(V/2) matter contents. E_B is still flux + ē|B|. So E holds, S and S-log fail. *Signs* (e = ±1): pairs (+,−), (−,+): the same. *Several contents with e = 0:* volume law at once.

## P5. Counting for a readable centre
Σ_{i≤j}∇_i∇_j h_ij = e ≥ 0, |h_ij| ≤ K, d ≥ 2, other hypotheses as P4.
*Micro-states: volume.* ψ as in P4(a): h₁₁ = ∇₂ψ, h₁₂ = −∇₁ψ gives ∇₁∇₁∇₂ψ − ∇₁∇₂∇₁ψ = 0.
*Matter: upper.* Recorded (G1 T4, not rederived; constant depends on convention): E_B ≤ c_d·K·L^(d−2). As in P4(b): log ≤ O(L^(d−2) log L).
*Matter: lower.* In each of the L^(d−2) planes along axes 1, 2 at most one body of energy 1, anywhere at (x₀,y₀): h₁₂ = 1 for x ≥ x₀, y ≥ y₀, else 0. log ≥ L^(d−2) log(L²).
**So Θ(L^(d−2) log L): for d = 3, L·log L, far below the surface.** S holds for matter contents, but is not nearly filled. ∎
**Law 1 (energy-proofs P2), d = 2: also the micro-states obey S.** K(x,y+2) = K(x+1,y)+K(x−1,y)−K(x,y−2)−e. So matter plus K on four rows and on the two side columns fix K in the box; likewise K'. Total energy ≤ const·K_max (recorded, energy-review). log ≤ const·L·log(alphabet) + O(K_max log L) = O(L). So volume entropy comes from spare registers (loops), not from readability.

## P6. Flux that counts its own energy
**Theorem.** Whole-number flux, |h| ≤ K, net outflow of x = e_x ≥ 0 on all of Z^d. Suppose each link with h ≠ 0 adds at least 1 to the energy of one of its ends. Then the only state is e = 0, h = 0.
*Proof.* Q_r = cube of radius r, E(r) its energy, b(r) the number of links with h ≠ 0 leaving Q_r. Gauss: E(r) ≤ K b(r). Links leaving Q_{r+1} have both ends in Q_{r+2}∖Q_r: E(r+2) ≥ E(r)+b(r+1) ≥ E(r)(1+1/K). So (Lean `flux_grows`) E(r₀+2j) ≥ (1+1/K)^j E(r₀). But E(r) ≤ 2dK(2r+1)^(d−1). For large j a contradiction unless E ≡ 0. Then no link has h ≠ 0. ∎
*Also* in a finite closed world: total net flux 0, so e = 0.
*Drop:* arbitrarily small energy per link (real numbers; Σh² converges for h ~ r^(−2) in d = 3), or negative field energy: no contradiction. *Read:* in the bounded whole-number class the readable quantity can be matter's energy only, not "all energy".

## P7. K excludes S
**Theorem (counting; Lean `many_states`).** C a non-empty set of states of n cells. For each state in C and each cell, at least p values of this cell, others fixed, give states in C. Then |C| ≥ p^n.
*Proof.* Induction. Fix the first cell of one state: p values v occur. For each, the slice C_v has the same property for n−1 cells. The slices are disjoint. ∎ Apply it to B with the outside held fixed: log|C_B| ≥ V log p.
**Entropy form.** H(X_B) = Σ_i H(X_i | X_1..X_{i−1}) ≥ Σ_i H(X_i | all else). So H(X_i|all else) ≥ log p for every cell gives H(X_B) ≥ V log p.
**Hence S and K can't both hold** once L > 2d·s/log p. Conversely under S the average of H(X_i | all else) over B is ≤ s·2d/L → 0: almost every cell is fixed by the rest.
**Limits.** (1) *Bounded holders.* If K is asked only against holders of at most t other cells, it is compatible with S. Take 2V symbols over F_q such that any 2t+2 are independent and uniform and the total number of states is q^k. This exists if Σ_{i≤2t+1} binom(2V,i)(q−1)^i < q^k (Gilbert–Varshamov, published), so with k = const·A for t up to about const·A/log V. Such a class is not shown to be kept by a local law. (2) *Counting classes:* if both hidden values are declared indistinguishable, the quotient may obey S. (3) *E together with K:* if E holds also for one-cell boxes, the rest fixes e of each cell. So all p alternatives have the same e: energy is on the known side, only something else can be hidden. (4) Cells without a hidden partner are not counted: K for a share θ of the cells gives θV log p.

## P8. Two kinds of restriction
**(a)** E, S, divergence zero and calm pass to every smaller class. K doesn't: a class with one state fulfils E and S trivially and violates K. K passes to unions of classes; E and S don't.
**(b) Doubling.** φ, C kept. World X×X, law φ×φ, class {(x,τx) : x ∈ C}, τ a shift by one cell that commutes with φ (or τ = 1). It is kept (Lean `doubled_kept`), local, one-to-one if φ is. If C fulfils E or S or the field law or calm, so does the double (shell one cell wider; number of states that of a box one cell larger; no independent new wave). K fails: the second copy holds both partners of every cell. ∎
So **no combination of E, S, L implies K**, in any kept class. Restrictions that only remove states can't produce K; what helps K is that states are present.

## P9. Preparation
**(a) Frozen violations.** Law P1 of energy-proofs, used on *all* states. g_x = net outflow − e(m_x). (i) changes neither. (ii) changes outflow and energy of both ends equally. So every g_x is constant for ever. Every device made of these cells obeys the same steps. **No process, at any cost, brings a state with g ≠ 0 into the class.** The violation neither heals nor leaves: it stays as a fixed background number (outcome 4). E_B = flux − Σ_B g. With one earlier knowledge of Σ_B g the reading is exact ever after; that is only conservation of energy with recorded inflow. The same for divergence of the light field under an exact, joint local symmetry. (Checked: 4×4 torus, 2000 steps.)
**(b) Price.** Law one-to-one on finite X_B × W. If all contents of B and all w ∈ W₀ end with B in C_B, then the final contents of W number at least |W₀|·|X_B|/|C_B|. So W₀ ≤ |W|·|C_B|/|X_B|: the surroundings must start known by at least log|X_B| − log|C_B|. If W₀ = W and |C_B| < |X_B|: impossible. *Proof:* injectivity. ∎
For S: V log q − sA, a volume of ready cells. For G where the law allows changing g at all: at least (V/2)log(2K+1) by P3. *Drop one-to-one:* a reset map does it free; but the relation to depth D needs time ≥ D/speed (energy-proofs P5iii).
**(c) K is not prepared but endangered.** Law of the world at time t: δ = distance to uniform in bits, constant under one-to-one laws (record U3). I(cell; everything else) ≤ δ at each time: the mutual information is the smallest divergence from a product law, and the uniform law is a product. With all surroundings unknown K holds, trivially, and there are no records. Known devices can read both partners in the recorded adding and rounded laws. So ordinary preparation gives K up.
**(d) Calm.** Waves can leave a region; the outside must be calm already, otherwise new ones arrive. In a finite one-to-one world (b) applies.

## P10. Separating examples
X1 *One body.* A single body with e = 1 in the world, hopping by a permutation of cells, no field. log|C| = O(log L). S holds. E fails (same empty shell with the body inside or far away). No waves. K fails.
X2 *Bounded flux* (class G, d ≥ 2): E holds; S fails (loops). No light.
X3 *Dimers with background:* E holds, S fails even for matter contents.
X4 *Free link field, divergence zero,* light energy Σ(E²+B²): two transverse waves. A closed loop inside B has energy > 0 and the same shell as no loop: E fails. 0/1 loops in volume number: S fails. (Charge, always 0, is readable: control.)
X5 *All states of a product world, matter only:* K holds with p² values (trivially); with one partner fixed by a neighbouring record cell still p values: K holds, with facts. E, S, light fail.
X6 *Doubling* of X2, X4 or law 1: K fails.
X7 *Law 1:* E, centre and S together.
X8 *Product of X2 with neutral pairs X5 (and X4):* E for matter energy, light's field law and K together. So {E, field law, K} is consistent; {S, K} isn't.
