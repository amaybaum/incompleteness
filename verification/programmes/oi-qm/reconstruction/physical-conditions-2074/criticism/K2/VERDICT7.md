# VERDICT7 K2 (own work OWN7.md; checks chk10.py, chk12.py; A5 read line by line)
| No. | Verdict | Reason / corrected wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K2.40 | **REFUTED for "any closed group"; CONFIRMED for a CONNECTED one** | Counterexample below. Correct: "...for laws reachable continuously from doing nothing (closed connected group)". Then reproved by own symmetry-type argument, d>=3. | paper; last inequality Lean | don't know |
| K2.41 | CONFIRMED WITH CHANGE | Same change. Own argument agrees with Theorem A (types (0,1),(1,0); one common number). A single DISCRETE non-local law isn't enough: T="store/recall" after a non-local law gives more than one number. | paper | related to Hardy-Wootters; this form don't know |
| K2.42 | CONFIRMED WITH CHANGE | The theorem (memory) also assumes a **connected (continuous) group** and equal d-balls; its result is d=3 only. d=2 comes from K2.41, not from it. | literature + paper | yes |
| K2.43 | CONFIRMED WITH CHANGE | Needs A5's clause, missing on the sheet: **"a read cell is replaced by a fresh one with a new label"**. If read cells are used again with their label: read 3 in z and 1,2 in x on the chain 1-3-2, the record gives z1 z2 with certainty; prepare 1,2 again, new spare cell 4: CHSH=2sqrt2 (all 8 records). With the clause: mixtures of products, own proof (label = reflection of the angle, averaging leaves cosines). | paper + computed; C in Lean | don't know |

## The counterexample (store/recall)
Pair state = (rho seen, rho' stored) with weights p, 1-p. Products: seen a x b, nothing stored. T exchanges the two. Turns act on what is seen. Reversible, T^2=1, group compact; d-balls, all turns, sharp readings; products pure and the ONLY states with M=a x b; no further number changes under a turn: C* holds. Yet all numbers of rho' influence M through T.
Where the proofs break: Theorem B treats generators only. "A single discrete law gives a connected non-local group unless it normalises the turns" (also A3 step 1): here T K T^-1 is not K, but acts on the register only. The new generators are invisible on M. Adding "every law can be run continuously from nothing" repairs all of it: a continuous version of T passes through correlations of seen and stored, which a turn does change.

## Judge: C*
- Content: "whatever reacts to turning one cell alone is locally readable". Weaker than local tomography; weaker than "one further number" for connected turns (one number can't turn). It does the decisive work: it fixes the symmetry type of what is hidden. The rest is positivity.
- Not equivalent to limited holism in general; with the other premises it yields it (d=2) or local tomography (d=3).
- Testable: take two histories with equal local statistics and different later statistics; a local turn must leave the difference unchanged. Only for laws one has. Refutable, never fully confirmed.
- Not derived from being inside.
**Summary wording:** "Equal d-ball cells (d>=2, all turns SO(d), usable while linked, sharp reading in every direction), product preparations and joint readings, finite-dimensional convex closed pair body, a compact group of reversible pair laws **connected to the identity**, closed under composition, and C*. Then no further number (d>=3) or, if a non-local law exists, exactly one (d=2) influences local statistics."
Labels: 2.40, 2.41 necessity/uniqueness; 2.43 counterexample. Enforcement: none.
