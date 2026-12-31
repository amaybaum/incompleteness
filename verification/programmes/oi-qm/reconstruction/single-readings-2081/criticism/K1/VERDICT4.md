# K1, fourth verdict: does "every recorder can fail" replace single-cell readings being enough?
| | Verdict | Layer |
|---|---|---|
| 4.1 | CONFIRMED WITH CHANGE (wording: two rules carry content) | paper; two proofs (A's; mine in OWN4 with the same frame, other arguments for recording contacts); sign check rerun, exact. No Lean |
| 4.2 | CONFIRMED WITH CHANGE | paper; uses T1 of Round 3 (B2, with the critic's repair), which I didn't re-prove |
| 4.3 | Rules are not LT in disguise, but not harmless | paper |
| 4.4 | CONFIRMED WITH CHANGE | paper |

## 4.1, corrected wording
"Assume 1 (more than one state is enough), 3, and 5 for every contact; for every sharp question a contact with b, c, e, f; and
- **NUR:** no contact, composed ones and limits included, records perfectly from every sharp start of the recorder;
- **Undo:** every contact of two cells in the world can be undone, or is made of such contacts with fresh cells that may be thrown away; all laws are made of contacts and one-cell laws;
- **Count:** two states that no reading of SINGLE CELLS tells apart, after any laws and with any further cells, are the same state.

Then single-cell readings fix the state of every group of cells. Blank starts, principles 4 and 6 and the round cell are conclusions; so are the states of n quantum bits (Lean theorem of Round 2, once all six principles hold)."

**A's proof, line by line: no gap found.**
- Step 1 (generators): right. The mixing part, taken out with s, is a sum of V_i x H_i because turns do nothing to the hidden part and V1, V2, V12 are different and irreducible for m >= 3 (m odd and J with both signs give m >= 3). Half a turn flips exactly one of a, b, ab: chance -1/2. The four sign patterns are complete.
- Step 2: both formulas rederived. J neither 1 nor -1 is what is used. It replaces the published classification.
- Step 3: right, for every undoable law h, recording or not. If h sent the visible part into the hidden one, h^-1 s h would be a law with (-a,-b,-ab).
- Step 4: right. Needs principle 5 for ALL contacts, not only recorders. Discarding is covered.
- Six-line proof for contacts with a blank start: right; elementary; the best candidate for Lean.
- My attack (m = 3, NUR, a hidden number that a contact shows): fails for undoable contacts at step 3. For contacts that can't be undone A's pair example shows why Undo is asked; it isn't a full world, so it isn't shown that Undo is necessary.

**What is new.** Round 2 already had "4 follows from 1, 2, 3, 5, 6 with Undo and Count", on paper, with an unpublished lemma and a published classification. New: a complete proof from textbook facts, and NUR in place of d and 6.

## 4.2, corrected
"It is enough to ask NUR for ONE sharp question, if composed contacts for it are included (repetitions, inverses, limits, the recorder turned in between). Contacts with b, c, e, f are still needed for EVERY sharp question."

## 4.3 The two rules
- **Not LT:** real quantum bits and world T meet both and break LT. In real bits one contact turns the hidden YY into the visible XX. In T a contact brings the hidden direction to a cell.
- **Not harmless:**
  - Count speaks of single-cell readings. It contains: *there is no special joint reading; whatever can be read of a group is read by contacts and single cells.* A world with a hidden number and a special reading for it isn't excluded by the proof. This is a mild, one-sided form of what is to be shown ("a group is reached only through its cells"). It must be printed as a premise.
  - Undo speaks of all contacts. The three-condition theorem of Round 3 needs undoing only for recorders and neither rule.
- Against Round 2: the frame of its paper has no Count and allows contacts that can't be undone; there principle 4 is assumed. "With principle 4 in place neither rule is needed" is right.

## 4.4 Given the rest, NUR <=> LT
- World T (every D >= 2) and real quantum bits with all contacts undoable meet everything except NUR. Classical bits too, but they HAVE LT.
- **Corrected:** "Given the rest and a cell that isn't a classical bit (m >= 2), NUR <=> LT." LT => NUR is short: with LT each recorder with b, c, e has a blank start (Theorem B of Round 3; core in Lean), so none works from every start. That direction uses only 1, 3 and LT.
- NUR enters the proof only through d and "m odd" (A's step 2 uses J with both signs, which is d). Right.

## Six tests for NUR with the two rules
1 plain: yes. 2 independent reason: **no**; classical bits, real bits and T have good observers and break it. 3 not equivalent given the rest: **fails** (m >= 2). By itself it differs from LT (classical bits). 4 not circular: right; it speaks of one recorder, LT of all groups. 5 can fail: yes. 6 excludes both rivals: **yes**, T by d, real bits by odd m.
**Label: sufficient condition in place of LT; given the rest a reformulation of it. Not a physical derivation, and not shown to be a weaker assumption.** Its worth: a statement about ONE cell and its recorder decides a question about ALL groups, and it can be refuted by a single experiment. That is a real gain in clarity.

## Most serious objection
"NUR alone replaces LT" is too strong. The exchange is: LT against NUR + Undo + Count. And the question moves, it isn't answered: why can no recorder work from every start?

## Known? (from memory)
Impossible universal NOT for quantum bits: known (about 1999). Deriving LT from it: not known to me; no search made.
