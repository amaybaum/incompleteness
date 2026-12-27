Notation as in PROOFS.md, D (IC, E1, E2, LL), K1 (NC0). "Visible" = fixed by joint local readings. NC0 has two clauses: N ("looks like nothing" => is nothing) and T ("looks like a turn of one cell" => changes nothing besides; for the turns themselves this is C*).

# S1. (i) is empty
Further numbers are defined by: they influence a visible number after some law. If a law g changes any number that matters, some h exists such that a joint local reading after h g differs from the one after h. So "every change can be noticed by some later joint use" holds in every world, by definition, after the numbers that never matter have been removed. NC0 says more: noticed AT ONCE, by local readings, without another contact.

# S2. (ii) and (iii): NC0 doesn't follow from devices made of cells, IC, C1p, C2p (d=2)
Take D's E2 worlds: any number of cells, every contact and every device inside the world, start and end in local readings only.
 - Shared unit, F=C, d=2 (qubits read in the disc): IC, C1p, C2p, connected laws, all pure pair states connected. Clause N holds (a law trivial on {1,X,Z}x{1,X,Z} is a scalar). Clause T fails: the turn of cell 1 changes y-numbers such as X x Y.
 - Private units, F=H, d=2: also clause N fails. exp(theta 1xJ), J a unit of the pair, is a law (generator symmetric x J), leaves every product and every joint local reading alone, and doesn't commute with the contacts exp(t (X x X)J'), JJ'=-J'J.
So a covert law isn't excluded by "settings are fixed by local readings": this fixes WHICH law acts; covertness is about when its effect shows. QED
Pair level, d=3: in the quaternionic pair e^{i theta} is covert (commutes with complex matrices, not with the j-part): clause N fails with C1p+C2p.
What C1p does give: a law trivial on M fixes every pure product (its image is certain in the same way). That isn't enough, as these worlds show.

# S3. Reduction to turns
IC + mixtures + clause T for turns of a THIRD cell (C*_3) => clause N for pairs. Proof (D3's idea): g covert, r'=gr differs from r for some later law h and reading. s=(r'×c+r×(-c))/2 looks in all joint local readings like r×(centre), for every c. A turn of cell 3 isn't noticed, but changes what h and the reading show together with cell 3. QED. Price: the same argument excludes the real pair (D3), so this gives more than NC0.

# S4. A hidden-carrying pair beside quantum partners (d=3)
Setting: cells 1,2 with an arbitrary pair 12 (compact law group, any further numbers). Partners 3,4; the pairs 13,34,24 are ordinary complex pairs with all their laws. IC (also pair state × pair state), overlapping laws, readings >=0. C1p for pair 12 **also given results on 3,4** (call it C1p').
**Theorem CP.** For every law g of 12 the visible map Phi_g on products (a×b -> visible part of g(a×b), extended linearly to 4x4 matrices) is completely positive and trace preserving. For a one-parameter group, d/dt Phi at 0 is i[H,.] with H Hermitian.
Proof. Prepare Bell(13)×Bell(24). Given results on 3 and 4, cells 1 and 2 are certain in some a',b'; by C1p' pair 12 is a'×b'. So all product numbers after g are those of (Phi_g x id)(Bell×Bell). A later law of 13, 34 or 24 turns product readings into combinations of product readings (these pairs have no further numbers). The words of the tree 1-3-4-2 generate SU(16), so every rank-one projector chi is a combination available as a reading: <chi|Choi(Phi_g)|chi> >=0. Trace: normalisation. For a group: Phi_t=1+tL+O(t^2), t of both signs; (Phi_{t/n})^n -> e^{tL}, completely positive for both signs, hence reversible, hence unitary. QED
 This contains D's E1 (the quaternionic law gives the transposition, Choi value -1) and forbids every other visible map that isn't completely positive, without strong symmetry.
 What remains visible of E: second order, a dissipator, as with labels or an unseen mixed factor.
**Labels (exact example).** Label world, d=3, contact exp(-it s YxY), s=z1z2 hidden and even. Quarter turn on |00>, exchange cells 1,2 with fresh cells 3,4 (partner laws), read on 34 the projector on (|00>-i YY|00>)/sqrt2. The result comes with probability 1/2 and then s=+1 for certain. Pair 12 is now certain in 0,0 but a second quarter turn followed by the same reading gives 1; a genuine product gives 1/2 (chk4.py). So C1p' fails. A hidden label can be **distilled** by partners; pairwise C1p doesn't see this, C1p' does, and C2p isn't needed.
**Theorem M.** Add
 OP: two procedures carried out by the partners on cells 1,2 (fresh 3,4, laws of 13,34,24, a result on 34) or mixtures of such procedures that agree in all quantum effects on the cells they touch (same completely positive map, by the ordinary rules) have the same effect on pair 12, further numbers included; "doing nothing" counts as a procedure; the dependence is linear.
Then pair 12 has no further number: joint local readings fix it. With T18 (or C1) it is a product-law pair or the complex pair, and NC0, C* hold.
Proof. On 4x4 matrices the identity map is a real combination sum_k c_k p_k tr(chi_k .), p_k pure products, chi_k rank-one projectors (products span the Hermitian matrices). Each term is a procedure: read chi_k on the cells swapped out, put fresh cells in p_k. By OP r = sum_k c_k P(chi_k|r) r_k, r_k the state of 12 after procedure k. In r_k both cells are certain, so r_k=p_k by C1p'. So r is a combination of products; further numbers vanish on products. QED
 Both premises needed: labels satisfy OP and violate C1p'. OP without C1p' leaves hidden factors.
 OP isn't derived. It is NC0 demanded of the standard devices only; the theorem carries it over to every other law of the pair. For d=2 with real partners the identity isn't such a combination (it also acts on the antisymmetric part), so the real pair isn't touched.
