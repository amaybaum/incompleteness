# K2 verdict, sheet 4
OWN4.md was fixed first (sha256 ad8fd4bd...), then D/REPORT3.md, D3.lean.

| No. | Verdict | Reason / exact change | Layer | Known? (memory) |
|---|---|---|---|---|
| 2.18 | **CONFIRMED** | Same idea found independently (y x y has both signs on every 3-dimensional subspace). Only pure states: (1+-yy)/4 agree locally. False cases right: 00+-j11; 0+-i1 in discs | paper; **Lean `pure_real`, rational entries, whole algebraic content** | elementary; as a lemma for real pairs don't know |
| 2.19 | **CONFIRMED WITH CHANGE** | My induction is the same as D's. **Group: SO(2^n) only.** det(g x 1)=det(g)^(2^(n-2))=1 for n>=3, so a reflecting pair law (exchange) never gives determinant -1. Strike "or O(2^n)" | paper; Lean: induction in abstract form (P4 and "model state is pure" are inputs) | use don't know |
| 2.20 | **CONFIRMED WITH CHANGE** | Follows from 2.12 + 2.19 (real) or 2.9/2.16 (complex). Add the entries below | paper, on T18 | don't know |
| 2.21 | **CONFIRMED WITH CHANGE** | Geometry right (60-degree argument, strictness needed). **Not tolerant to unsharp questions**: disc, visibility 0.9, directions at 60 degrees agree with 0.725<3/4 | paper | elementary |
| 2.22 | five worlds below | | paper | |

## 2.20: entries to add
Cells of one kind, d>=2; finite dimension; products; no influence elsewhere. NC0 holds for all compositions, inverses and limits of pair laws, both clauses. Only one- and two-cell laws. P4 at every time, one-cell laws act likewise on linked cells. (c) is load-bearing in the real case: the induction starts from pure products; other preparations aren't covered.
Mixed graphs: impossible, d is common. Determinant -1 in the real case: harmless. Antiunitary contacts and frustrated orientation in the complex case: excluded for n>=3 (-1/2). n=2: both stay.
"Local tomography nowhere assumed" is right. NC0 is nevertheless its neighbour: its clause 2 is C*. Don't extend clause 2 to three cells: by 2.8 that is local tomography for pairs and kills the real branch.

## 2.21: tolerant form
Each question, repeated, must give the same answer with error <=e, for both answers; then the state after answer "yes" lies within cos >= 1-2e/(1-2e) of the question's direction. The margin below 3/4 (above 1/4) must exceed a quantity of order sqrt(e). Without this check, blurred questions in a disc imitate the third dimension. Roundness is also a premise. Failure to find three such questions proves nothing. It is a measured value for "d isn't 2"; it explains nothing.

## 2.22: one world violating only each
| Dropped | World |
|---|---|
| balls with all turns | stabiliser bits: octahedron cells, only quarter-turn laws, CNOT, sharp X, Y, Z; states = mixtures of stabiliser states |
| NC0 | qubit cells, each pair with a private unread bit s, contact exp(-i s t Z1Z2). Turns move the s-odd numbers. "Pair state" = every state of pair and s that occurs, also after results elsewhere; with that P4 holds |
| reversible contact | qubit cells, no contact (any d>=3) |
| P4 | qubits whose pair contact, beside a third cell, also acts by D's exp(-it YYY z1z2z3): exact on a lone pair. If (c) is dropped too: (rho,nu) |
| three questions | n real bits |
Paper only; the NC0 world depends on that reading of "allowed pair state".

## Wording for the main summary (12 lines)
1. Frame: finite dimension; affine probabilities; like cells, separately preparable; nothing done to some cells changes the statistics of others; only one- and two-cell laws; all states come from pure products by laws and mixing.
2. (A) A cell is a ball of dimension at least two, with all its turns, also while linked.
3. (B) A pair law that looks like nothing in all joint local readings is nothing; a turn of one cell changes no number those readings miss.
4. (C) Each contact in a connected graph has a reversible law not made of turns, reflections and exchange.
5. (D) At every time, whatever is read elsewhere, a pair in contact is in an allowed pair state, and its law acts on it in the ordinary way.
6. Then three or more cells are exactly n real or exactly n complex quantum bits: density matrices, trace rule for available readings, all SO(2^n) or all SU(2^n) up to limits.
7. Neither local tomography nor the dimension nor continuity of the contact is assumed; in the complex case local tomography is a result.
8. (E) One finding about a single cell chooses the complex theory: three sharp questions whose answers pairwise agree with probability strictly between 1/4 and 3/4. In a disc this is impossible.
9. (E) says that the cell has a third independent question; it doesn't explain why. Sharpness must be checked, or blur imitates it.
10. For each of A-E there is a world violating only that one (paper).
11. Conditional uniqueness theorem. It rests on result 18; Lean covers the pure-state lemma and the abstract induction, not the whole.
12. None of A-E is derived from the observer being inside, and no law is shown to enforce them.

## Most serious objection
(D) carries the step from pairs to n cells, (B) the step inside a pair, and (E) states the dimension choice. The gain over known reconstructions is real but limited: local tomography is replaced by a weaker pair condition plus context independence plus a one-cell fact. "Fewer principles" isn't shown; "weaker and more testable principles" is.
Lean: D3.lean recompiled, clean, standard axioms, no sorry. `step`/`words` have P4 and the purity of the model's conditional states as hypotheses; the report says so correctly.
