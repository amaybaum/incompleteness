# K1, verdict on sheet 7 (OWN7.md fixed before R8 was opened)

| No. | Verdict | Reason, exact change | Layer |
|---|---|---|---|
| 1.25 | CONFIRMED | Same proof found independently: after a record the pair is a mixture of two products, so H=0 for partner r and r'; hence S_a = 2D_a-1 gives H -> -H. Doesn't use (N), reversibility or oddness. **Say:** (Rec) and (CU) hold for linked cells and given the partner's result; H = deviation from the span of products, which is well defined; "even number of half turns" covers all of SO(d) | Paper; `switch` in Records.lean (recompiled, clean) applies in form; real pair checked numerically (H 1 -> 0, 0, 1, -1 for r, r', w, w') |
| 1.26 | CONFIRMED | d perpendicular half turns: (-1)^(d-1) on the cell, (-1)^d on H. d odd: the weak form "what does nothing to a free cell does nothing to a linked one" (R8's N1) is enough. d even: H changes sign with the orientation of each cell, no contradiction, so H may remain | Paper |
| 1.27 | CONFIRMED WITH CHANGE | Even d>=4 and odd d>=5 are really excluded, but **by the reversible contact through T18/1.1**, not by Rec, CU, N alone (irreversible recorders exist for every d, sheet 6). Real branch: gap closed by the recording contact. State as part of (N): for pair laws and for procedures with fresh partners. Add: fresh partners in contact with every cell; for "n real" all states come from products | Paper, on T18, sheet 1 (1.2 without reflections), sheet 5 (2.19) |

**Correction to my sheet 6:** I said NC0 must also cover "S_a twice". Not needed once CU holds: S_a^2 = 1 on H by itself.
**Alternative to (N):** with C* derived, connected pair laws (H1 of T18) serve as well for the pair. So: Rec + CU + either (N) or connectedness => real or complex pair.

## Judge
**Is CU+N local tomography in other words? No.** The real pair satisfies (Q), (Rec), (CU), (N), and violates local tomography. So this is not a fifth wording of the "one insight". My objection of sheet 4 doesn't apply to it.
For **odd** d it does become equal to local tomography given Rec: there tomography is a conclusion by parity. That is a real explanation of why three-parameter cells hide nothing and two-parameter cells may: a hidden number must be odd under half turns, and for odd d a half turn is itself a turn.
**Compared with NC0 / K2 2.12.** NC0 = "looks like nothing" + "looks like a turn". Gained: the second clause (the old C*, the least motivated premise of round 1) is a consequence. Also gone: ball and free turns. Paid: (Rec) for linked cells, and (CU).
(CU) is of another kind than NC0: it speaks about states with certainty, not about laws, and it follows from local tomography but not conversely. It can be refuted by an observer (a later contact shows a link of a fully known cell), never confirmed completely.
(N) remains a no-covert premise and does the final cut for odd d; without it (or connectedness) stores survive.
Net count: C*, ball, turns, continuity in time, oddness/energy are replaced by Q, Rec, CU, N. Not fewer sentences in every counting, but no symmetry premise is left.

## World violating only (CU)
Qubits with private signs z=+-1, contacts CNOT (sign-free, records work) and exp(-i t z1z2 YxY). Pair laws: one SU(4) for each value of z1z2, so a law that looks like nothing is nothing. |00> with known z1z2=+1 has both cells sharp but isn't a product: z1z2 Z Z is 1 instead of 0. Turns move hidden numbers. Neither real nor complex.
Also violating CU: quaternionic pair with qubit cells, |0>(|0>+j|1>).
Whether this sign world meets "a pair stays a pair" for n cells I checked only for pairs.

## Known? (memory)
That real theory's extra number J x J flips under a one-cell reflection is known (L cites 2602.16280, Ex. 3). "Pure cell => product" is a standard lemma under local tomography, and a purity/no-correlation property elsewhere. The parity argument "odd number of parameters => local tomography" and the derivation of C* from records are not known to me. Search before claiming novelty.

## Most serious objection
Everything rests on Rec with an "off" position that is off for the WHOLE pair, hidden numbers included, and on CU cutting H right after a record. Together they say that hidden pair numbers are destroyed by a record of one cell and spared when no record is made: a coherent-measurement picture written for hidden numbers too. Consistent, testable in part, not derived from OI. Labels: 1.25, 1.26 sufficiency (theorems about what follows); 1.27 conditional uniqueness. No enforcement.

## Exact wording
"Suppose, besides exact and recordable questions, that a cell in a sharp state is linked to nothing. Then hidden pair numbers change sign under every half turn of one cell, so no turn changes them; what we earlier had to assume is now a conclusion. If in addition a procedure that looks like nothing does nothing, then cells with an odd number of parameters hide nothing: joint local readings fix the pair. With an even number, only numbers that change sign with a cell's orientation can remain.
With recording contacts that are reversible, a connected network with fresh partners, pairs that stay ordinary pairs whatever is read elsewhere, and states made from products, three or more cells are exactly real or exactly complex quantum bits. Neither local tomography nor roundness, turnability or a number of parameters is assumed; three sharp questions on one cell, pairwise agreeing with probability strictly between 1/4 and 3/4, single out the complex case. The exclusion of all other dimensions rests on result 18."
