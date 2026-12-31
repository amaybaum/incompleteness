# D, third stage
**Answer: proof, for every n>=3. CU isn't needed, nor are the count of 36 numbers and the 64 signs.** Own work on paper, not criticised yet; both steps that carry the argument are in Lean (D3.lean, clean); check6.py exact.

## Theorem R (UNEXPECTED, it is so short)
Premises. (a) Each pair in contact is the real pair (4x4 real density matrices, disc cells); reversible pair laws are therefore rotations or reflections O(4), and all of SO(4) is available up to limits. (b) Connected contact graph. (c) All laws are one-cell and pair laws; all states come from products by laws and mixing; a state is what the product readings after laws tell. (d) P4: at every time, given sharp results on all other cells, a contact pair is in a real pair state; a pair law changes it in the ordinary way and leaves the probability of those results alone.
Claim. The world is exactly n real quantum bits: all real density matrices, laws SO(2^n) (O(2^n) if a law of determinant -1 occurs), trace rule for the available readings.
**Lemma.** A pure state of the real pair is fixed by its joint local statistics, among all real pair states.
Proof. Another state with the same statistics is vv^T+tK, K=y⊗y, symmetric, eigenvalues +1 and -1, twice each. The three-dimensional space orthogonal to v meets both two-dimensional eigenspaces. There positivity gives t>=0 and -t>=0. QED (Lean `pure_real`)
**Induction.** Claim: after any word of laws on a pure product the joint local statistics of the n cells are those of the real pure state psi that n real bits would have. True for products. Next law g on pair ij. Fix sharp results E elsewhere, with probability p. By P4 the pair is in a state r. Its joint local statistics are those of psi given E, a pure real state. By the Lemma r is that state, hidden number yy included. By P4 the pair is then in g r, with the same p. So the new statistics are those of (g×1)psi. QED (Lean `step`, `words`)
**End.** All later readings are product readings after words, so they agree with n real bits. Two words with the same psi give the same state. The edge laws generate so(2^n), which acts transitively on real unit vectors; so the body is the hull of all vv^T. QED
Generation: let it hold on m cells, add cell m+1 linked to m. Brackets of y_m x_{m+1} (or z) with so(2^m) give all skew×{1,x,z} (for m=2 both ideals of so(4) are reached, since both y_m x and x_m y occur); brackets of x_m y_{m+1} give all symmetric×y. Together this is so(2^{m+1}). Checked for a star of 4 and a tree of 5 cells: 120, 496.
The sign choices disappear because P4 fixes the state of the *next* pair from its visible statistics; nothing is left to choose.

## Consequence
**P1+NC0+P3+P4, with (c), leave exactly n real or n complex quantum bits (n>=3)**, resting on K2 2.12 for pairs. Complex: R5, or the same induction (orientation and antiunitary contacts excluded by D4a/E1). Local tomography then does nothing but choose.
**Common core (new name PLT): "a pure pair state is fixed by its joint local statistics."** It holds for real and complex pairs. It fails for the quaternionic pair at d=3 (|00>+j|11> against |00>-j|11>) and for complex or quaternionic pairs read in a disc (|0>±i|1>). So with B's Theorem J, PLT selects exactly real and complex; it is weaker than local tomography (real pair), and it is all that the step from pairs to n cells needs.

## Attack
- P4 does the work, in both halves: "given results elsewhere, an allowed state" and "same action, nothing elsewhere".
- (c) is needed: with a genuine contact of three, the world of E4 (36+28 numbers) has exact real pairs. In the complex case P2+P4 give n-cell tomography for every state; in the real case I have shown it only for states made from products. Whether other preparations can add something without a contact of three: open.
- CU isn't refuted by this; it follows for the states reached here.
- "Real pair with all laws" comes from K2 2.12 and T18; I haven't re-proved it. The model side of Lean's induction (conditional states of a real pure state are pure) is elementary and stays on paper.

## What chooses complex over real?
| Statement | Against local tomography | Testable from inside? |
|---|---|---|
| **One cell has three sharp questions, each pair with \|cos\|<1/2** (agreement strictly between 1/4 and 3/4) | About one cell only; logically independent of it, enough beside P1, NC0, P3, P4 | **Yes, finitely, with tolerance: three directions in a disc never do this.** Failure to find them proves nothing |
| Every motion of a cell conserves a non-constant reading (T19) | One cell only; independent | Yes for each given motion; "every" only sampled |
| A random turn of one cell cuts every link (Scr) | Weaker alone; equivalent once NC0 holds | Refutable by one later contact, never confirmed fully |
| If each joint local reading of a pair is pure chance, nothing more can be known about it | Local tomography at a single state; enough here, since (1±yy)/4 violate it | Refutable: a contact tells the two states apart with certainty |
| An unnoticed turn beside a linked pair changes nothing (C*_3) | **Not weaker:** contains it (D3) | Refutable only |
Recommended: the first. It is a positive finding about a single cell, not a statement that something hidden is absent. It replaces P2 entirely, if NC0 is accepted. It gives a reason to believe "complex", not a derivation of why nature has the third question.

## Next step
Derive NC0 or PLT for pairs from P1, P3, P4. That is now the only place where hidden pair numbers are excluded by assumption.
Known (memory): real theory's failure of tomography (Wootters, Hardy); generation by pair laws is standard. Don't know: Lemma + induction in this use.
