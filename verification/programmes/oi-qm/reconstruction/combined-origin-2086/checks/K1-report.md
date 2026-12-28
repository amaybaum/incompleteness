# K1: independent derivation of S1 to S11
Proofs are my own, on paper, unless marked; no one has checked them.

|S|Verdict|
|---|---|
|1, 2, 3, 4, 5, 10|right|
|6|right only if every law on the path can be undone|
|7|right only if states may be mixed and phi respects mixing|
|8|right, if "hold" means the register's value is the bit|
|9|right only if the apparatus keeps 2^r possible states after writing|
|11|right only if W is an interval and "window" means both slices|

**Notation.** â = a−c; W_a = {n : e_a(n)=0}; b' is the opposite of b; u = total chance; âb̂ means â⊗b̂.
**Tool P.** If g keeps the chances of a and records it perfectly from r, then g(a⊗r)=a⊗s, g(a'⊗r)=a'⊗s' with s sharp. P(e_a yes, e_s no)(x) is affine, ≥0, and zero at the interior point c, so everywhere: e_a and e_s agree perfectly in g(x⊗r) for all x.
**LT gives R2.** A sharp state is extreme, so results on part 2 split it into multiples of itself.

**S1: right.** LT ⇒ AC: LT fixes the extension of a linear map by the map. AC ⇒ LT: maps x⊗e + y⊗(u−e) span, affinely, all maps that keep u, because readings separate states. So id = Σ c_k M_k, with M_k read-and-replace and Σ c_k = 1. With negative terms on the left this is two mixtures that agree on a free cell. By AC, z = Σ c_k M_k(z) in a group. Then induct on the rest.
*Hidden:* AC is LT reworded, not derived.

**S2: right.**
1. LT gives R2. So g(a⊗y)=a⊗Uy, g(a'⊗y)=a'⊗U'y. A fresh cell in a makes U⁻¹ a law, so take U=1. Some limit of powers has U'=J, J²=1, J≠1.
2. For sharp y with Jŷ=−ŷ, let N(y)=g(n⊗y), n in W_a. By P, e_y on cell 2 leaves cell 1 in a or a' both for c+n and c−n. So (1⊗e_y)N(y)=0 and (1⊗u)N(y)=0. Using y and y': (1⊗e_y)g(n⊗c)=0.
3. If J=−1 this holds for all y, so g(n⊗c)=0. But g is one-to-one. **So a blank start exists at once**; three cells aren't needed.
4. For a blank w: g(n⊗w)=Bn⊗w, g(n⊗w')=B'n⊗w', and (1⊗u)g(n⊗c)=0 gives B'=−B. So half turns are laws for every a, and K is a ball (bisectors carry any axis to any other). Also g(n⊗c)=Bn⊗ŵ, so there is only one blank axis: J fixes exactly one dimension.
5. Two such contacts with perpendicular axes compose to one whose J fixes m−2 dimensions. So m−2=1. **This excludes m=2 as well.**
6. By P for (a,r) and (n,w), g(n⊗r̂) is ±t⊗s along the third axes (size 1 since g⁻¹ is of the same kind). So g is the controlled flip, up to handedness. With rotations it generates all unitaries, then as in ACCOUNT step 11.

*Hidden:* LT does the work of R2, R4, R5, R6.

**S3: right.** Half turns give a ball and all rotations. Let p=m−1.
1. P gives g(a⊗r)=a⊗b, g(a'⊗r)=a'⊗b'. h and convexity give g(a⊗r')=a⊗b', g(a'⊗r')=a'⊗b.
2. By P, g(n⊗r)=M_n and g(n⊗r')=M'_n are p×p tables in W_a⊗b^⊥, not zero.
3. h carries every rotated table S M_n R to v⊗r: the states cc+âb̂ ± S M_n R have average image c⊗r, and r is extreme. Likewise S M'_n R goes to v⊗r'.
4. For p≥3 the tables S M_n R span all p×p tables (irreducible), and so do the S M'_n R. Then h is zero on all of them, against h(M_n)=n⊗r. For p=1 one table would go both to n⊗r and n⊗r' (up to factors). So p=2, m=3.
5. For p=2, M_n lies in one of two planes (rotation-like or reflection-like tables). The question (e_x⊗e_r)∘h must be ≥0 on products; this forces |M_n|=1. So g(x⊗r) are pure two-qubit states with every Schmidt angle, up to handedness. (e_x⊗e_r)∘h has trace 1 and value 1 there, so it is the projector. Pairs are exactly two-qubit matrices.
6. Copying twice gives a GHZ state with a set S of parts transposed. Exact computation: with Bell questions of the wrong handedness every S gives a negative chance; with the right one only S = none or all survives, the same state. GHZ states, Bell questions and rotations give every pure state and question of n cells by teleportation.

*Hidden:* **"the same h for y=r and y=r'" is essential.** With two maps h_r, h_r' it is false: see S4.

**S4: right.** *World:* groups = all tables that are ≥0 on product questions of m-balls; laws = all linear maps that carry sums of product questions back to such sums. *Record:* read the recorder in r, discard it, then send x=c+αâ+n to
z(x) = cc + α(â⊗c+c⊗b̂) + âb̂ + n⊗ŵ, with w ⊥ b (for r', b→−b).
Positive on questions with unit directions p, q: (p_a+q_b)² + (1−p_a²)(1−q_b²) = (1+p_aq_b)². *Recovery:* read w; if "no", half turn about a. This works for both starts. *Strong:* for α=0 two correlations add to 2; separable pairs reach 1. *Undoing:* rotations carry one undoable perfect record to every a. S2 would give density matrices, but this world also holds partly transposed Bell tables (m=3).
*Lesson:* recovering x isn't undoing: y is lost.

**S5: right.** By P, if g(x⊗r) has the readings of Σλ_i p_i⊗q_i, each term is a⊗s or a'⊗s'. So "not strong" means exactly: readings of e_a(x) a⊗s+(1−e_a(x)) a'⊗s'. If this holds for all sharp x, it holds for all x by mixing, and equal chances give equal readings. Conversely, unequal readings refute that form. Undoing isn't used.

**S6: wrong as written, right with a change.** *Counterexample:* real quantum bits with g_t=(1−t)·nothing+t·g. All hypotheses hold; m=2.
*With "undoable" laws on the path:* g_t(a⊗y)=a⊗U_t y, so V₀=U⁻¹U' has determinant +1. For m=2, V₀ reverses r̂ and fixes ŵ: determinant −1. So m≠2. Steps 5 to 7 of ACCOUNT (re-derived, no LT) give a ball and m≤3. R5: perpendicular axes. R4: g(n⊗c)=Bn⊗ŵ; if the visible part of g(n⊗r) vanished, that of g(n⊗r') would be 2Bn⊗ŵ, a negative chance. Then S5.
*Remark:* only the contact with the blank start needs a path.

**S7: right with a change.** If allowed states can be mixed and phi respects mixing, T is affine on the convex finite-dimensional set Σ=pi(Ω), and onto. So it is one-to-one, and T⁻¹Σ=Σ. *Counterexample without mixing:* baker's map on the square, pi(x,y)=x, T(x)=2x mod 1. (Finite Σ: true anyway.)
*Hidden:* ONTO. A fresh environment at the start usually breaks it.

**S8: right.** The register is F₀+h d₁+r d₂+c d₃. At c=0 it must depend on h, so d₁≠0; at c=1 it must not, so d₁=0. All 24 bijections of two bits are affine (computed); the controlled swap isn't (control). But a register can still *determine* the bit (store h, r, c), and the wiring mustn't depend on the state.

**S9: right with a change.** *Counterexample:* writing swaps the record into the carriers; no supply is needed. If after every writing the apparatus can be in 2^r states whatever came before, then (record, supply) → (ready, supply) is one-to-one. By induction 2^{Kr} histories need different supply states. *Hidden:* blank carriers are a supply too.

**S10: right** (bias = P(0)−P(1), alpha ≥ 0). The rule can be run back. The flip becomes a flip of every second site up to distance about s in the two first slices (S^{k−1}+S^{k−3}+…, S = shift; computed for s=2..59). The overlap of the two hypotheses is ∏√(1−eps_i²), which tends to 0 iff Σ(1+|i|)^{−2alpha} diverges, iff alpha ≤ 1/2.

**S11: right with a change.** R_t(i)=x_t(i)+x_{t−1}(i−1) moves left unchanged; its mirror image moves right. So what enters W at each tick is a sum of two initial bits never used before, untouched by the observer. Given *both* slices in W, the claim follows. Exact enumeration with uneven bits and an arbitrary policy: holds for W={0,1} and {0,1,2}. **Fails** for {0,1,2} if only the current slice is given and the memory is erased; **fails** for a window with a hole, {0,2}. On a ring signals return, so it fails too (not computed).

## Failed attempts
Breaking S2 with discs; S3 with m=4 (step 4 stops it); S11 with W={0,1} and one slice (needs three sites).

## Strongest objections
S1 to S4 assume LT or equal it: they don't explain it. S3 step 6 is least checked. Programs: `check.py`, `check3.py`, `ghz.py`.
