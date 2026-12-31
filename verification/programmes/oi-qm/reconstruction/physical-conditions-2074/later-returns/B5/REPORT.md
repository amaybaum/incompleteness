# B5. When can somebody inside undo a record?
**Answer.** Undoing works if the contact is sealed in, one-to-one on a finite (or compact) set, and repeated by a switch that doesn't look. It fails, for every law including random and irreversible ones, in exact proportion to what is known elsewhere: V ≤ Σ√(P_kQ_k). A Bell value obeys a similar bound, S²+4D²≤8. Neither needs quantum theory.

Main premise of the bounds: the carrier's accessible states form a ball or disc, also given remote readings, and preparations that look alike stay alike for joint readings.

## Results
1. **Bound on undoing.** *NECESSITY; proved; sharp.* a1,a2 restored exactly, x± with length V. For any reading k elsewhere with probabilities P_k, Q_k for a1, a2: V≤Σ√(P_kQ_k), hence V²+D²≤1. Independent copies multiply: n copies of strength η give V≤(1−η²)^(n/2). With 100 copies of strength 0.2, V≤0.13. An error version is proved.
2. **Escaping copies.** *NECESSITY; proved, cone lemma in Lean for any local law with noise.* A perfect copy moving one site per step gives V=0 for every inside strategy. UNEXPECTED: noise that spoils the copy after half the elapsed time doesn't help.
3. **The controller ends ignorant.** *NECESSITY; proved.* Perfect undoing leaves no trace of the value in the controller or anywhere else readable. It can know that a record was undone, not which one.
4. **Sufficient conditions.** *SUFFICIENCY; proved.* (S1) sealed block, walls in place before the contact; (S2) a switch whose schedule doesn't depend on the block; (S3) one-to-one on finitely many states, or compact and onto, or an available operation that reverses the contact. Then a preset number of repetitions undoes the record for every value.
5. **UNEXPECTED: Bell value against knowledge elsewhere.** *NECESSITY; proved; sharp.* If a third party can guess any one reading of A with strength D, then A's CHSH value with any partner obeys **S²+4D²≤8**. No record, undoing, reversibility or partner property is used. With C4: 2√(1+V²) ≤ S_max ≤ 2√(2−D²); both sides coincide when V²+D²=1.
6. **What has escaped.** After restoration to length V, A's Bell value with anything else is ≤2√(2−V²) in the x± runs: none left at V=1.

## Counterexamples
- **"Nobody outside knows" is not sufficient.** Key split: outside holds the key, inside holds the locked value; both alone know nothing, yet V=0. In quantum theory the converse holds for pure global states; in hidden-state worlds it fails.
- **A switch can't be one of A2's cells.** "Contact on if x_c=1" is one-to-one but not affine, so A2's hiding rule excludes it. There, the schedule must come from geometry or a carrier without a hidden partner quantity. This weakens the route "hiding ⇒ undoable" further.
- A classical bit and the square state space obey no bound of type 1; bit cells obey V≤1−D.

## Attack
- The ball does the work in 1, 5 and 6. For other shapes the trade-off has another form or none.
- Result 1 needs a1, a2 restored too. Returning only x± is not bounded by it.
- "Given a remote reading, A is still in its ball" is an assumption (C4's W).
- S1 and S2 are conditions, not consequences. Perfect sealing is an idealisation; result 1 gives the price of a leak. "Blind" is a one-way influence, and in quantum-like worlds it needs a switch in a definite state.
- Finite one-to-one blocks may need enormously many repetitions; no useful bound on their number.
- Known (memory): V²+D²≤1 (duality), the fidelity form in quantum theory, Bell monogamy S²+S'²≤8: known. The derivation from the ball alone and S²+4D²≤8 for an arbitrary partner: probably partly known; don't know.
- Lean covers only the deterministic-given-noise cone lemma and the concavity step over the rationals. The 40000-trial attack on S²+4D²≤8 is floating point (largest value 8.0000).

## Failures
Full two-partner form S_AB²+S_AE²≤8: only S_AB²+S_AE²/2≤8 proved. Necessary AND sufficient condition for undoing in general worlds: found only for finite deterministic ones.

## Most valuable next step
Prove the converse: which principle excludes the key split, so that "nobody elsewhere knows" implies "can be undone"? In quantum theory that is purity of the whole. A world principle of this type would turn undoability from an assumption into a consequence.
