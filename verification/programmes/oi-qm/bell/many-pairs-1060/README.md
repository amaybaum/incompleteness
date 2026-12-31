# Three conditions on Bell-type correlations

Files behind two remarks and one theorem of `papers/Main.md`, §3.3. Accountable Issue: #1060. Each is a conditional mathematical restriction. None is derived from the substratum dynamics, and none changes a premise.

| Statement | Proof in the paper | Lean, in `verification/lean-mathlib/OIBridge/` |
|---|---|---|
| A retained record that disturbs nothing reveals the far setting to at least the degree $(S-2)/2$ in a comparison of two outcomes | yes | `RecordDisturbance.lean`: `undisturbed_record`, `disturb`; controls `single_answers_even`, `reached_signal`, `reached_disturb` |
| CHSH values of many pairs: bounds for finite $N$ and for the mean | yes | `ManyPairCeiling.lean`: `parity_bound`, `two_pairs_le_six`, `at_most_eight_pairs`, `few_pairs`, `mean_value_le` |
| The least of these bounds is reached for every $N$ | yes | `ManyPairAttained.lean`: `attained`, `attained_least`, `attained_max` |
| GHZ-type parities of $N$ parties need an outcome that depends on at least $\sqrt{(N-3)/12}$ settings | statement only, the proof is the Lean file | `QuestionReach.lean`: `reach`; control `one_reader` |

`attained.py` concerns the second statement and uses exact fractions only. It does three things:

1. For $N=2,\dots,6$ it builds the tables of all runs for every list of far settings and tests every condition of the theorem literally.
2. For $N=2,\dots,16$ and $N=50$ it tests the conditions reduced by the symmetry of the tables. All values equal the least of the bounds.
3. It shows by three examples with two pairs that both can have the value 4 without preservation or without silence, and that both can have the value 4 when the far settings on the other pair are held fixed.

Run `python3 attained.py`. Expected last line: `all as expected`.

**What is formally proved and what is computed.** The upper bounds and their attainment for every $N$ are Lean theorems. The tables in `attained.py` are a second, independent check with exact fractions.

**To check the Lean part,** run `lake build OIBridge.ManyPairCeiling OIBridge.ManyPairAttained OIBridge.RecordDisturbance OIBridge.QuestionReach` in `verification/lean-mathlib` (Lean 4.33.0, Mathlib v4.33.0). The modules contain 17 `#print axioms` lines. Each must list only `propext`, `Classical.choice` and `Quot.sound`. Continuous integration builds the modules with the bridge library.

AI agents wrote and checked the statements and proofs. No human specialist has reviewed them.
