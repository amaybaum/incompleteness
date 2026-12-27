# K2 verdict, sheet 1
OWN.md was fixed first (sha256 84d52b81...). Then R2/PROOF.md, B/*, CO/REACTION.md, CO/PRIORITY.md, R0/*. C/ was not opened (not on my list); its Theorem 3 and d=2 argument, which R2 cites, are replaced by my own proofs.

| No. | Verdict | Reason | Layer | Known? (memory) |
|---|---|---|---|---|
| 2.1 | **CONFIRMED WITH CHANGE** | Conclusion true. R2's step 5 has a real gap (repaired below). (Ia),(Ib) do no work; (IIIb) is reversibility in other words; three premises are unwritten | paper + cited theorems (1111.4060 Thm 1, 2; Wigner/Kadison). **No Lean for any part of it** | Ball from transitivity: standard. Ball + local tomography + continuous reversible interaction => qubits: Masanes et al. 2011/14; one continuous interaction is enough: de la Torre et al. 2012. A single discrete reversible contact, and the volume argument: I know no source |
| 2.2 | **CONFIRMED WITH CHANGE** | Necessary as four blocks. (Ia),(Ib) singly are NOT necessary (they follow). (I): bits with CNOT shows only "not a segment"; classical trits with a controlled permutation show the rest of (I). Whether (Ic) is needed beside (Ia),(Ib): open. (II): real pair, quaternionic pair. (IIIa): products only. (IIIb): reset to the centre | paper | yes, standard worlds |
| 2.3 | **CONFIRMED** | Own proof; the 12 numbers are antisymmetric, types (1,0)+(0,1), moved by one-cell turns; rank-one readings give C1p, C2p; capacity 4 | paper + exact counts; Lean only for one concrete generator (unseen, moved, returns) | failure of local tomography in quaternionic QM known; use against C* don't know |
| 2.4 | **CONFIRMED** (word it "without demanding C*") | CHSH operator: B^2 is 0 or 8, top eigenspace N^2/4 = rank of the product projector, so 2 sqrt2 is reached and is the maximum. For d=3, N=2 this IS the quantum pair and C* holds | paper; exact check N=4 | Clifford cells: Tsirelson-type construction; as this world don't know |
| 2.5 | **CONFIRMED WITH CHANGE** | Proof right, given Barnum-Hilgert. Add: "perfectly distinguishable" refers to ALL affine 0..1 functions, not only available readings; turns form a continuous group. d=4 isn't excluded by counting (25<=28) but by the algebra | paper + cited deep theorem; exact checks; not Lean | step (i) Barnum-Hilgert; Jordan pair composites Barnum-Graydon-Wilce; C2p => rank 4 and Scr as selector don't know |
| 2.6 | **CONFIRMED WITH CHANGE** | True as a statement about the law and the one-cell (reduced) states. y x x turns cell 1, changes cell 2 by exactly 0. Complex: s_i x s_j acts on both. State by state AR is false in the qubit pair too: z x z at a=x, b=z turns cell 1 only | paper; own sympy check; Lean `no_reaction` is true by definition (rfl) | don't know |

## The gap in R2, step 5, and its repair
R2 shows g(K1xK1)g^-1 is not inside **H0xH0** and concludes that G0 is non-local. Theorem 1 of 1111.4060 only gives G0 inside **SO(d)xSO(d)**; that is no contradiction. The inference is false: d=4, H0 = left unit quaternions, g = reflection of cell 1: g(K1xK1)g^-1 is not in H0xH0, yet G0 is local (k2.py). (This g is excluded by IIIa, but by nothing in step 5.)
Repair. Suppose G0 lies in SO(d)xSO(d), d>=3. g normalises G0, so permutes the simple ideals of its semisimple part l = n1+n2+delta, n_i in cell i, delta glued diagonally. delta commutes with the transitive n1, so delta=0 or sp(1), the latter only with n1=n2=sp(d/4).
- delta=0, or d>=8: every irreducible part of V1xV2 is moved by all ideals of n1 and of n2, whereas V1 is not moved by n2. g keeps {n1,n2} (up to parts, as in step 4), so gV1 is V1 or V2.
- d=4, delta=sp(1): V1=(1/2,0,1/2), V2=(0,1/2,1/2), V1xV2=(1/2,1/2,0)+(1/2,1/2,1). The 12-dimensional part occurs once, so g fixes the third factor; again gV1 is V1 or V2.
Then products go to products, against IIIa. So G0 is not local, d=3. QED. Step 4 itself is right for K1xK1 replaced by n1xn2.

## Are the assumptions of 1111.4060 met?
Yes after changes: connected compact G0 (not G), contains HxH with H any connected transitive group, SAME H and d for both cells, positivity of sharp product readings. d=2 is in Theorem 1. A noisy "certain" outcome 1-k(1-a.x), k<1/2, is no problem: its complement is a multiple of a sharp one. R2's "impossible somewhere" isn't needed.

## (IIIb) is exactly reversibility
Final states with both outcomes certain are products (II), so Phi^n(S) contains the hull P of products, which has volume. |det Phi|^n vol S >= vol P for all n => |det Phi|=1 => Phi(S)=S. Conversely, if products are available and Phi(S)=S, (IIIb) holds. So, given (I) and (II), **(IIIb) <=> products available + Phi reversible.** "Irreversible allowed" excludes nothing extra. It's a good operational reading (a test on sharp outcomes only), not a weaker assumption. Needed: every pair (a,b), unlimited n, the same Phi, finite dimension.

## Unwritten premises of 2.1
1. Both cells are of the same kind.
2. A one-cell law acts on joint readings as on the cell alone (A x 1), and maps the pair body into itself; joint readings e_a x e_b exist without order effects (no signalling).
3. "One-cell symmetries" in IIIa must mean ALL turns and reflections of the ball, allowed or not. Otherwise Phi = reflection of one cell, products only, any d>=2, one-cell laws SO(d), is a counterexample.
4. Phi affine; finite dimension.

## Exact wording for the summary
"Two cells of the same kind, finite-dimensional, not segments. (1) One-cell reversible laws carry every boundary state to every other, also beside a partner, where they act on that cell only; each boundary state has an outcome certain exactly there. (2) Joint local readings fix the pair's state. (3) One affine contact, not a combination of turns, reflections and exchange, which never destroys joint sharpness: after any number of repetitions every pair of sharp outcomes can still be reached with certainty. Then (3) says the contact is reversible, the cells are 3-balls, the pair is the pair of qubits (up to the orientation of one ball) and the contact is unitary or antiunitary. The contact's continuity is not assumed. The proof uses the classification of Masanes, Mueller, Perez-Garcia and Augusiak."
Don't write "reversibility is derived" without adding "from an equivalent condition".

## Most serious objection
Counted honestly, 2.1 is known theorem + one real gain: continuity/connectedness of the PAIR's laws (and transitivity on pure pair states) isn't assumed. One-cell laws transitive on a continuum already bring in continuity; reversibility, local tomography and transitivity remain premises. Nothing here comes from "the observer can't see the complete state". 2.5 isn't shorter: strong symmetry includes reversibility, transitivity and entangling laws at once.
**Shortest honest list:** transitive cell with exact outcomes / local tomography / one reversible non-local contact (products available). It's three principles only because each is a bundle; (Ia),(Ib) should be deleted (or kept, with (Ic) reduced to pure states and without the "certain exactly there" clause, which they imply).
Labels: 2.1 UNIQUENESS (sufficiency), conditional; 2.2 NECESSITY of blocks; 2.3, 2.4 counterexamples; 2.5 UNIQUENESS, conditional on strong symmetry; 2.6 SUFFICIENCY, AR put in by hand. ENFORCEMENT: none.

## Lean
Recompiled B.lean, R0/First.lean, R0/Second.lean: all pass, no sorry, no own axioms (propext, Quot.sound; R0 also Classical.choice). They cover first-/second-order identities on product states and one quaternionic generator. `excluded`, `one_sided_excluded` are only "a product of positives is positive"; the link to a law's second derivative is paper. Nothing covers R3, Theorem J or 2.4.
Programs: k2.py, k26.py.
