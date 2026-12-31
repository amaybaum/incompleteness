# K1, third verdict: A's rule "every recorder can fail" (NUR)
| | Verdict | Layer | Known (memory)? |
|---|---|---|---|
| 3.1 d | CONFIRMED; not new: it is Theorem C of Round 3 (B1-recorders) read backwards | paper, own proof by another route | Round 3 |
| 3.1 m odd | CONFIRMED, new | paper, own proof by another route; A's is shorter and better | not to me |
| 3.2 | CONFIRMED; the end of the proof can be shortened, see below | paper, then Lean of Round 2 | - |
| 3.3 | CONFIRMED | paper | controlled reversal in real bits; no universal NOT for quantum bits: known |
| 3.4 | CONFIRMED | paper (3.1) + Lean (PD => 4, PD.lean) | - |
| A's worlds T2+, T4+ | CONFIRMED (T2+ found by me independently; T4+: argument read, right; programs not rerun) | paper + A's exact check | - |

## Corrected wording
"Assume 1 (more than one state is enough), 3, 5, and for every sharp question a contact with b, c, e, f. Count as contacts also: contacts in either role, inverses, sequences, limits, and contacts helped by fresh cells that end sharp and unlinked. If **none of these** records perfectly from every sharp start, then every question has a contact with a blank sharp start, and m is odd. With principle 4, or with PD, all six principles hold, so the cells are quantum bits."

## Points pressed
- **"None of these" is essential.** Real quantum bits whose elementary contacts are the controlled reflections: each of them has a blank start, all requirements hold, m = 2, LT fails. Only the composite of two contacts never fails. So the short sentence "every recorder can fail" is too weak if it is read as being about the basic recorder.
- **Helpers.** Right. A helper in sharp a meets the recorder and comes back in a; by 3 it is unlinked, by f and 5 this holds for a linked recorder. What remains is a one-to-one law of the pair. For turns the partners end sharp, unlinked and always in the same state, so they can be discarded.
- **Limits.** Right. Undoable laws of a system lie in a compact group; take a subsequence for each linked system. b, e, 5 pass to the limit. Limits are really needed when V has a turn by an irrational angle.
- **Step 1** (group T0 x Z_M). Right. The order of J0 is even because V reverses r; both cases give +1 and -1 together, or V = -1.
- **Step 3** (even m). Right. J.tJt^-1 is -1 on the plane (e,f) and 1 elsewhere: checked on e, f and the rest. All contacts used keep the same question. m = 2 and m = 4 need no extra care.
- **c for every question** is used in step 2 (half turn about every axis). Whether c for one question suffices: not shown.
- **Results 39, 40 are not needed.** m odd makes each half turn a square of a turn, so principle 6 holds; d and 4 give the rest; `six_principles` (Lean) then gives LT, m = 3 and the states of n quantum bits. The laws on more cells (not covered by Lean) still rest on the paper proof of Round 2.
- A's "NUR <=> NU <=> LT and m >= 2, given H and 4": right. Without 4 the converse (d and m odd => NUR) isn't shown.

## Is it one plain sentence, or d and "odd" in other words?
Both. It excludes world T (step 1), real quantum bits (step 3) and classical bits, at visible places in the proof; no other candidate of this round does that alone. But the first half is d for composed contacts (Theorem C, already labelled a reformulation), and the second half says that the reversal of a cell isn't a turn, that is m odd. It is not weaker than d + 6: it implies them.

## Six tests
1 plain: yes, with the clause on composed contacts. 2 independent reason: **no**. Observers in classical bits, real bits and T work well and break it; one can refute it by finding a universal recorder, never confirm it. A reason would have to say why a universal recorder is impossible, and classical copying by flipping is one. 3 not equivalent: neither LT nor NUR gives the other alone (classical bits have LT only), but given H and 4 they are equivalent for m >= 2. 4 not circular: right. 5 can fail: yes. 6 excludes both rivals: **yes**, as far as the premises go; LT still needs 4 or PD.
**Label: reformulation of d + 6 in one operational sentence; for LT a sufficient assumption together with principle 4 or PD. Not a derivation, not a weaker assumption.** Useful as the shortest list so far.

## Most serious objection
NUR says nothing about hidden numbers. LT comes from principle 4 or PD, as in Round 2. So NUR explains why a cell is right (d, odd), not why single-cell readings are enough.

## Correction of my own VERDICT1 (R3, world T without free turns)
I wrote "D >= 3". My proof and exact check cover D = 3. A's world T4+ (D = 4, vectors turned by unit quaternions from one side only) **meets NC**. Read: "World T with D = 3, or with all proper turns allowed and D >= 3, violates NC. With D = 2 and proper turns only, or D = 4 and one-sided quaternion turns only, it meets NC." By A's argument (list of transitive groups, quoted, not checked by me) these are the only exceptions if contacts run both ways. Both exceptions have m even, so "NC and halving of the free half turn 2D - 1" still excludes the family.
