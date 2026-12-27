# C6 - report
1. **C1p does not imply C*** (COUNTEREXAMPLE, proved): the label world satisfies C1p.
2. **C2p excludes the label world** (proved; exact witness: correlation matrix I/2, every outcome at least 1/8, yet the product (x,-x) is excluded).
3. **UNEXPECTED (NECESSITY, proved):** for disc or ball cells C2p can't hold if all pair states are mixtures of products. "No other certainty" for pairs forces entangled states.
4. **C\* in terms of knowledge (equivalence, proved):** N: *a turn of one cell alone that no joint local reading notices changes nothing.* This is a restatement, not a derivation.
5. **Open:** whether C1, C2 (complete for all devices), C1p and C2p imply C*. With incomplete cells they don't (complex pair read only in discs).

## Shortest premise list for the chain (nothing in "assumed" is derived)
| Step | Assumed | Follows |
|---|---|---|
| cell | T2 one law, T3 lasting sharpness, C1, C2, T4 (no frozen bit); states complete for every device | disc (C5; under review) |
| or cell | C1, C2, compact connected group of turns, finite dimension | ball (C5 Theorem 2) |
| pair | products and joint local readings; each cell turnable alone while linked; mixtures respected; N (= C*) | hidden pair numbers belong to the relation only |
| contact | one reversible non-local pair law; laws compose; finite-dimensional pair | disc: real pair; ball: complex pair (A5) |

External: for balls the last step uses the theorem of Masanes, Mueller, Perez-Garcia, Augusiak (from memory), with full turn group SO(d). A5 not re-checked here.
Not derived anywhere: C1, C2, N, reversibility of the contact, its existence, separate turnability. C2p would supply entangled states but not the law.

## Attack
C2p mentions "after allowed laws", so it already depends on which laws exist. N and C* have the same content. ENFORCEMENT by a hidden law: none shown.
Literature (memory): C2p is close to self-duality/"no restriction" axioms; its use here: don't know.
Standing: paper; witness exact in check.py; no Lean.

## Next step
Decide point 5: classify pair sets with complete disc cells satisfying C1p and C2p. A strong hint would be a proof that C2p makes the state cone self-dual with one orbit of extreme states; then Jordan-algebra classification applies.
