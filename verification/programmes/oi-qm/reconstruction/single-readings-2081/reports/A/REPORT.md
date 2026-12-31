# A: report
**Main answer.** The conjecture is false as worded. One plain fact repairs it, and it replaces the halving principle too: **"every recorder can fail"** (NUR).

## Results
| | Statement | Proposed label | Standing |
|---|---|---|---|
| 1 | Conjecture (1, 3, 5, b, c, P, NC, 6' => LT) is false: real quantum bits meet all of it, because V = half turn of the disc = quarter turn twice | counterexample | paper, elementary |
| 2 | It stays false if halving is demanded of every contact and every one-cell law and NC is taken in its widest sense: world T2+ (world T, m = 2, proper turns only). Skeleton (iii) fails there. Same with m = 4 (T4+, quaternions) for V and NC. **UNEXPECTED** | counterexample | paper + exact checks |
| 3 | With "m odd" added the conjecture holds | sufficient, parity put in by hand | paper; uses T1 of B2 |
| 4 | **1, 3, 5; b, c, e, f for every question; NUR => every question has a contact with a blank start, and m is odd.** Halving, principle 4 and "not a segment" aren't used. **UNEXPECTED** | theorem | paper, complete |
| 5 | **The same + principle 4 => LT for every group of cells**, then (quoted results 39, 40) quantum bits | sufficient assumption that takes the place of 2(d) and 6; not weaker than them | paper, complete up to LT |

**NUR:** for every contact of a cell and a recorder there is a sharp start of the recorder from which the record isn't perfect. A slightly stronger form, NU: no procedure turns every state of a cell into its opposite.
**Laws counted:** contacts in both roles, inverses, limits, fresh or returned helpers. One-cell turns are derived in 4 and 5, allowed in the worlds.

## Heart of the proof
A recorder that works from every start reverses all its directions. If none exists, some power (or limit) of each contact both records from one start and is blank from another: d. Blank starts give all turns of a cell. If m is even, m copies of the contact, with the recorder turned in between, reverse the recorder plane by plane, and give a recorder that never fails. So m is odd. Then m half turns do nothing to a free cell but reverse everything hidden: nothing is hidden.

## NUR in the test worlds
| World | NUR | LT |
|---|---|---|
| quantum bits | true | true |
| real quantum bits | **false** (controlled J) | false |
| world T, all D; T2+, T4+; world Y | **false** (every contact) | false |
| classical bits | false (copying by flipping) | true |
| world R | false for readings (real quantum statistics); its contacts can't be undone anyway | false |

## Six tests for NUR
1. Plain: yes. No quantum words, no symmetry of the state space.
2. Independent reason: **weak.** An inside observer can refute it by finding one recorder that never fails, and can't confirm it by finitely many trials. It doesn't follow from being part of the world: classical bits, real bits and T have working observers and violate it.
3. Not equivalent to LT alone: classical bits have LT, not NUR. But given ALL the rest (principle 4 included), NUR, NU and "LT and m >= 2" are equivalent. This must happen to every true premise that singles out quantum bits, but strictly the test isn't passed.
4. Not circular: d, turns, roundness, parity and LT all come after it.
5. It can fail: table.
6. **It excludes both rivals**, and at visible places: T in step 1, real bits in step 3.
**Strength:** given 1, 3, 5, b, c, e, f, NUR implies d and principle 6 (the half turn is a quarter turn twice). With principle 4 the converse holds too. So NUR isn't logically weaker than d + 6: it is one plain sentence in place of two technical ones. It is neither weaker nor stronger than LT without the rest.
My verdict: a better-worded sufficient assumption, close to a reformulation once principle 4 is there; **not** an explanation from being inside.

## Attack on my own result
- Which hypothesis works? NUR gives d and "m odd"; both are what the quantum reversal's determinant −1 says. So NUR is orientation in operational words. LT itself still needs principle 4 ("nothing covert"), which I didn't derive.
- NUR speaks of ALL contacts, composite ones included. For the bare contact of principle 2 alone it would be too weak: real bits with the controlled reflection meet it and fail only for the composite of two contacts.
- "For every sharp question a contact" is a strong premise and is used in step 2 (all turns).
- "Works from every start" means: for every known start. The reading depends on the start.
- Results 39, 40 and T1 are quoted, not rechecked. No Lean.

## Failed or left open
- Excluding universal recorders by NC (skeleton iii): impossible for m = 2, 4. In the T family with contacts in both roles it works for all other m >= 3. In general, m = 3 is open.
- A halving principle without blank starts can't do the work: in T2+ every reversible one-cell law is something done twice.
- Is principle 4 needed next to NUR? THEOREM.md says that for m odd it follows if states which nothing ever tells apart are counted as one. If that holds, NUR alone replaces LT there. I didn't check that proof (not in READ).

## Known before (from memory)
No universal NOT for quantum bits (Buzek, Hillery, Werner; Gisin and Popescu, about 1999). Real quantum theory lacks LT (Wootters). Transitive groups on spheres (Montgomery and Samelson, Borel). I don't know a published derivation of LT from the missing universal NOT; not searched.

## Next step
1. Critic: steps 1 and 3 of Theorem 1, and NC in T2+. 2. Lean: the plane-by-plane step and (iii), (iv) are short. 3. Look for a world with NUR, without principle 4 and without LT for m = 3, or a proof that there is none.

Files: BFS.md, PROOFS.md, chk.py, chk4.py (exact, fractions; under 1 s together).
