# B: does "single-cell readings are enough" come from how the world is built?
**Answer: no.** A hidden list of local parts doesn't give LT. The plain conditions found that repair it also exclude quantum bits; the exact condition is LT itself.

| # | Result | Hypotheses | Standing | Proposed label |
|---|---|---|---|---|
| B1 | LT doesn't pass from the list to what is visible. Smallest cell: 3 hidden configurations (0,a,b), one contact aa<->0a, bb<->0b. "Both a or b, equal" and "both, independent" look the same cell by cell; after one contact the answer "0" has chance 1 against 1/2. Pair: 5 visible numbers, 4 seen by single cells. Two configurations are not enough | like cells, one-to-one law, a and b are only prepared mixed | paper + exact program | counterexample |
| B2 | If every configuration of a part can be prepared alone, LT holds. But then every group state is visibly a mixture of separate cells | finitely many numbers per cell; other cells allowed as helpers | paper, complete; core for finite parts in Lean (Fill.lean) | sufficient condition; not an explanation: false for quantum bits |
| B3 | "Readings reveal the whole part" gives LT, but for classical cells only. The exact condition ("group states are visibly combinations of separate cells") is LT in other words | frame | paper | reformulation |
| B4 | **UNEXPECTED in this strength.** World T is exactly a world of local parts WITHOUT signals, for every number of cells, contacts and later choices. The parts need shared memory: a contact writes both records into both cells | T as in D-worldT, D >= 2; unlimited memory; chance allowed | paper + 60 random circuits exactly | counterexample |
| B5 | Real quantum bits aren't such a world, not even approximately (14/5 instead of at most 2). With signals the list imitates every world, LT or not | Bell/CHSH; questions chosen freely | paper, exact number | limits |

## What follows
- "The whole is only its parts, no signals" is **true in T** (LT false) and **false in quantum bits** (LT true). It points the wrong way in both cases, so it can't be the reason for LT. It is false in real quantum bits, but for a reason that hits complex quantum bits too.
- "List of parts, signals allowed" is true of every world: empty.
- Failure of LT needs a piece of the part that can neither be prepared alone nor read alone, yet acts in contacts. In B1 it is "a or b", in T the vector n_11.
- For D: absence of Bell violation doesn't give LT. T's Bell-type statistics are classical for all networks of its contacts, not just for pairs. So Bell experiments exclude T.

## Six tests
| | F: every configuration can be prepared alone | No signals between parts |
|---|---|---|
| 1 plain | yes | yes |
| 2 independent reason | no: speaks of hidden things, no observer can test it | partly (distance) |
| 3 not equivalent to LT | yes: quantum bits have LT, not F | yes |
| 4 not circular | yes | yes |
| 5 can fail | B1's world, T | real and complex quantum bits |
| 6 excludes rivals | both, **but quantum bits too** | real only, and quantum bits too |
Neither is an explanation.

## Attack on my own results
- B1's world is poor: principle 3 fails and it is a classical bit with a hidden pair number. T repairs this (1, 3, 5, recording and undoing hold), at the price of infinitely many configurations. A finite example with principle 3 for all numbers of cells: open.
- B2: the helper is the other cell. The work is done by "every single configuration"; if only mixtures can be prepared, the proof stops, and B1 shows that it must. For finite parts it is enough that preparations span.
- B4: T* draws chances and its records grow. Undoing a contact restores the visible state, not the hidden record. I don't claim a one-to-one world with finite memory. T itself is taken from D-worldT (confirmed by K-worldT); its rule (1) is used, not rederived.
- B5 with signals is trivial on purpose. It covers any list world only as a possibility, not all of them.
- The programs test; the proofs are on paper. Lean covers only the linear core of B2 for finite parts.

## Failed or weak
- I looked for a condition on the hidden list that gives LT and leaves room for quantum bits. Found only LT's other face. By B5 a statement on the shape of the hidden machinery alone can't do it; one that also mentions visible states isn't excluded: open.
- "No shared memory at all" makes everything unlinked: useless.

## Known from memory as published
Bell and CHSH; hidden infinity needed for a quantum bit (Hardy, "excess baggage"; only the short finite argument is used); LT failing through a missing shared reference or a superselection rule (B1 is of this kind); classical models with shared reference data. I don't know T* from the literature. **Added after the literature check:** the main statement of B1 is published (Centeno and others, arXiv 2407.21688), and a Bell-local theory without LT with a full hidden model too (Soltani and others, arXiv 2511.19266). See LITERATURE.md.

## Next step
Drop the hidden-list route as a reason for LT. For A: T has no signals and only classical statistics, so a premise that removes T must speak about what contacts do (blank recorder, nothing covert), or demand Bell violation. Bell violation alone doesn't remove real quantum bits.
