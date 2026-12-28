# Check of strand B, by E
28 December 2026. Paper only. Statements and proofs were in one file, so my derivations are independent, not blind.

| Item | Verdict |
|---|---|
| B1, B3, B5 | right |
| B2 | right with a change |
| B4 | right with a change; shorter proof below |
| B6 | right with a change; partly known |

**B1.** Holds without undoing. The mismatch chance is affine, ≥ 0, zero at a and a′, so zero everywhere. r₁ is sharp because its reading is maximal; r₁′ is its opposite by symmetry.

**B2.** *Change 1:* B1 gives a linked z_x for some state x; R4 asks for a *sharp* x. Add: x is a mixture of sharp states; if all of these looked separate, so would z_x. *Change 2:* 3⇒2 needs `natural` for both cells. Say so.

**B3.** r′ is a perfect start too, with yes and no exchanged. Bn ≠ 0 because g is one-to-one, so undoing is needed here.

**B4.**
- *det V = 1:* each law of the path and its inverse keep e_a, so a⊗y goes to a⊗U_t y with U_t a symmetry of K; likewise U′_t. V_t is orthogonal for an invariant scalar product and starts at 1. No ball is needed.
- *Shorter test for even m:* by B3's formula, two blank axes w, v of one contact would give Bn⊗(w−c) = B₂n⊗(v−c), impossible. So there is at most one. Let m be even and V keep w. On the other m−1 directions, an odd number, V has det 1, so it keeps a second axis: contradiction. So gradual + blind start ⇒ m odd, hence m ≥ 3.
- *Real quantum bits:* the controlled turn by iσ_y has V = −1, det 1, no blind start. No counterexample.
- *Steps 5 to 7* need one question with a blank start and undoable records for the others. Repetition keeps w; limits stay one-to-one. Used within their hypotheses, as the account states them.
- *R5:* K is a ball, so perpendicular questions give exactly 1/2.
- *Change:* path and blind start must belong to the *same* contact. State this.
- *Objection:* "m odd" with "not a segment" already means m ≥ 3, all that R5 supplies. That version explains only R4. The blind-start version is the real gain.

**B5.** One gap to fill: the correlation (a,m) must depend only on the chance of a. It does: in a ball, an affine function between 0 and e_a is a multiple of e_a. Right also for m = 2.

**B6.** The inequality is right. *Changes:*
- The recorder's question must be *sharp*. For a reading with errors ≤ ε at both ends, use 2ε/(1−2ε) and 4ε/(1−2ε).
- "Equal P" isn't needed.
- "Best possible" is shown for separable *states*, not for outputs of nearly undoable contacts.
- For one pair of questions, 2ε is already in CX/recording/BOUNDS.md (T ≤ 2 min(e,1−e)). New is the sum over i.

The one-cell bound and 4√ε+2ε are right (the latter checked only in outline).

**Not decided:** gradual contacts alone for even m ≥ 4.
