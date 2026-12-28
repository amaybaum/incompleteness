# A: proofs
**Notation.** Directions: K − c, dimension m, y' = −y. D_a = the cell comes out in a or a' with its old chances. S_a = 2D_a − 1.
**Laws counted as available ("procedures").** Contacts, in either role for any two cells; their inverses; compositions; limits; fresh sharp cells that are discarded, or returned unlinked in a fixed state.
One-cell turns are NOT assumed: in the theorems they are built, in the worlds they are allowed (which makes NC harder to meet).

**Common hypotheses (H).** 1 (exact questions; "K has more than one state" is enough in place of "not a segment"); 3; 5; for EVERY sharp question a contact with b, c, e, f. (P + NC may replace e, f: A4.) Neither d nor LT nor roundness.
Then g(a*y) = a*Uy, g(a'*y) = a'*U'y, V = U^-1U' is linear on the directions and keeps a scalar product (the one kept by the compact group of symmetries of K).
Bringing the recorder together with a fresh cell in a (g^-1) applies U^-1 to the recorder, linked or not. So g1: a*y -> a*y, a'*y -> a'*Vy is available. "Contact with V" means this.

**(NUR) "Every recorder can fail."** For every contact with b, e there is a sharp start of the recorder from which the record isn't perfect. Same thing: no contact has V = −1 (perfect record from r means V r = −r).
**(NU) "Nothing reverses every state."** No procedure on one cell turns every sharp state into its opposite.
**(4)** A sequence of half turns that does nothing to a free cell does nothing to a linked one. It is one case of NC.

## Theorem 1. (H) + (NUR) => every question has a contact with d, and m is odd. No principle 4, no halving. UNEXPECTED
**Step 0. NU => NUR.** If V = −1, a fresh cell in a' in the first place reverses any recorder.
**Step 1. d.** Take g for a, V r = −r. The limits of powers V^k form a compact commuting group G = T0 x Z_M (T0 connected, V generates it), V = (t, h). Let q = odd part of M; J0 = (1, h^q) is in G and has order a power of 2. "Multiply r by +-1" is a character of G, trivial on T0, −1 on V. So it is −1 on h and on J0. So J0 isn't 1.
- Order of J0 > 2: its power of order 2 isn't 1, and it is +1 on r.
- Order 2: J0 is −1 on r. If J0 = −1 everywhere, NUR is violated. Otherwise it has a fixed direction.
So there is a contact with V = J, JJ = 1, with eigenvalues +1 and −1. A fixed direction, scaled to the boundary of K, is a blank sharp start; a −1 direction is a recording start. (Extensions to linked systems: limits along a subsequence; 5 survives limits.) In particular m >= 2.
**Step 2. Half turns.** By THEOREM.md, steps 1 to 3 (they use 1, 3, b, c, d, e): for every sharp a, S_a is a procedure: g^-1 with a partner in z, then g with a fresh partner in w'. S_a is +1 on a and −1 on a complement; it keeps the scalar product, so it is −1 on everything perpendicular to a. Every direction contains a sharp state. S_b S_a turns the plane of a, b by twice their angle and leaves the rest alone. So all turns of all planes are procedures (also on a linked recorder, with fresh partners that end sharp and unlinked).
**Step 3. m is odd.** Suppose m is even. Take the contact with J of step 1, e a +1 direction, f a −1 direction, both unit, perpendicular. Let t be the quarter turn of the plane (e, f). "Turn the recorder by t^-1, contact, turn it by t" is a contact with tJt^-1; it keeps e_a and is one-to-one on the pair. t exchanges e and f up to sign, so **J tJt^-1 is −1 on the plane (e, f) and +1 on everything perpendicular to it.** Conjugating with turns gives contacts that do this for any plane. Take m/2 perpendicular planes, one contact after the other: V = −1. NUR is violated. QED

## Theorem 2. (H) + (NUR) + (4) => LT for every group of cells
**Proof.** Theorem 1 gives half turns S_a for all a and m odd. Induction on the number of cells: let R be a group with LT (one cell: one-cell readings separate the states of a cell, by 1). Let H be the elements z of the space of cell + R that show 0 in every joint reading of single cells. Such readings separate the span T of the products, and every z has the same readings as some element of T; so the whole space is T + H, T and H share only 0.
(i) *Procedures of the cell keep T and H.* H: given a reading on R, the cell part of z is 0, and by 5 stays 0. T: a sharp x comes out sharp under S_a, so by 3 the result is a product; the state of R is unchanged. So S_a(x*y) = S_a x * y.
(ii) *D_a kills H.* Contact with a fresh partner in r; read the partner. Given either answer the cell is certainly in a, or certainly in a'. By 3 the result is a product. So D_a of any state is in T, and by linearity D_a H lies in T. By (i) it lies in H. So it is 0.
(iii) *S_a = −1 on H.* Partner in w: cell + R changes by B, the partner ends in z, unlinked. In w': by B'. r + r' = w + w' gives B + B' = 2D_a. So B' = −B on H. The inverse contact with a partner in z gives B^-1. So S_a = B'B^-1 = −1 on H.
(iv) Do S_a for m perpendicular directions. Direction i gets (+1)(−1)^(m−1) = 1: nothing happens to a free cell. By (4) nothing happens to cell + R. On H it is (−1)^m = −1. So H = 0. QED
**Then quantum bits:** 1, 3, 5, LT and b, c, e for all questions => n >= 3 cells are n complex quantum bits (corollary in B1-recorders; it quotes results 39, 40; I didn't recheck them).
**Given (H) alone:** NUR => d and principle 6, since S_a is a quarter turn done twice when m is odd (S_a is a product of (m−1)/2 plane half turns).
**Given (H) and (4): NUR <=> NU <=> LT and m >= 2.** NU => NUR: step 0. NUR => LT, m >= 2 => quantum bits: above. Quantum bits => NU: the reversal has determinant −1 on three numbers; every procedure is a completely positive map, and the reversal followed by reading one half of a linked pair has the chance −1/2 (here quantum theory is used, as already derived).

## Theorem 3 (the repaired conjecture)
(H), NC (only: (4), and P => e, f), m odd, and (6'): for ONE contact, V = L L with L any affine map of K into itself => LT for every group.
**Proof.** det V = det(L)^2 >= 0, so det V = +1. A V that keeps a scalar product in odd dimension with det +1 has a fixed direction: this contact has d. T1 (with K1's repair: the helper returns; the recorder is fresh) gives every other question a contact with d and one helper. Then half turns, and steps (i) to (iv). QED

## Counterexamples to the conjecture as worded
**Real quantum bits, laws: real turns (det +1).** Contact |0><0| x 1 + |1><1| x J, J = [[0,−1],[1,0]]. V = half turn of the disc = quarter turn done twice, so 6' holds. 1, 3, 5, b, c, e, f, P, NC hold (K2, 6.3). LT fails (Y x Y). m = 2.
**World T2+ (exact: chk.py). UNEXPECTED.** World T of D-worldT with D = 2, where every frame R_a and every one-cell turn is a proper turn (SO(2)); R_a is the only one with R_a z = a. 1, 3, 5, b, c, e, f: P7 and K2. Laws: n_v -> R_v n_p(v), p in GL(n, F2), R_v in SO(2); a closed group.
- *P*: laws exchange unmixed states, for any number of cells.
- *NC in its strongest form (helpers returned or discarded, turns, limits).* Two lists of vectors give the same state iff they agree up to signs with product +1 on every form f. Let a law return every product X * h0 of sharp cells as X * h1. The vector at e_i must follow u_i, so p(e_i) = e_i, and p(v) = v for all labels of the cells. For the single labels R_v u = +-u for all u; for the others R_v z = +-z; **in SO(2) both give R_v = +-1**. Labels that involve helpers receive only labels that involve helpers; there every input X * h0 has z or h0. So for EVERY state X the output is X * h1, with the same signs as for products; their products are +1. QED (Helpers that are discarded instead: cell i shows a sharp u_i only if again p(e_i) = e_i; labels with a helper part never receive anything that depends on X. Same conclusion.)
- *Every halving principle for one-cell laws*: every reversible one-cell law is a turn of a circle, so it is something done twice. V is the half turn for every contact with b, c. The quarter turn is made of four contacts with one fresh partner (C21 C12 C12 C21: cell by θ, partner by −θ, hidden vector untouched), so it is a procedure.
- *LT fails*: products span 9 of 13 numbers. *d fails* for every law (P7).
So (iii) of the skeleton fails: with m even and universal recorders NC gives no contradiction. K2's sentence "T violates NC" needs D = 3 or reflections.
**World T4+ (chk4.py; m = 4).** Same with D = 4, z = 1 and R_a = left multiplication by the unit quaternion a. Turns: left multiplications. A left multiplication with u z = +-z is +-1, so the proof of NC is word for word the same. b, c from every start, e, f, P, NC hold; −1 = (left multiplication by i) twice. LT and d fail.

## Remark: T with other D
In T_D with contacts in both roles, D >= 3: C12^a C12^b and its conjugate by C21 have as commutator a turn of cell 1 alone (chk4.py). So the commutator group H' of the turns acts on label 1 alone, and conjugated on label 12 alone. NC then demands that k z = +-z only for k = +-1 in H'. H' is transitive on the sphere (known list of transitive groups), so sphere/+- would be a group: D = 4 only (D = 2 above). So **in this family NC and universal recorders live together exactly for m = 1, 2, 4.** Whether NC excludes universal recorders for m = 3 in every world is open.
