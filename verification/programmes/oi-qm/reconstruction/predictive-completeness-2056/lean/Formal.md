# Five-setting finite no-signalling proofs

These six standalone modules were written after disclosure. They use Lean 4.33.0 and Std. The formal objects are integer counts for finite ensembles. A common denominator gives the interpretation for rational laws.

## Challenges and proof strategy

A bound on the mass of fully certain branches leaves partly predictable branches uncontrolled. The first challenge was to minimize each Bob column separately against the same ternary Alice vector. The number of nonzero entries alone does not determine that cost. For example, three positive entries give a different column pattern from two positive and one negative. The proof keeps both multiplicities until the final finite check. It then removes one signed unit at a time, proving additive splitting even across zero and for negative diagonal signs.

The initial arithmetic tactic left function applications unreduced. Explicit simplification fixed this. Nested conditional splitting also stalled, so the integer lift uses sign and absolute-value case lemmas. The final proofs use ordinary kernel reduction, arithmetic and induction. The development failures are preserved separately from the successful rebuild.

## Assumptions and units

A `Predict.Branch` gives four nonnegative counts (++,+−,−+,−−) in each cell. Cell mass is constant across choices. Alice and Bob signed marginal sums depend only on their respective settings. The Boolean guess depends on the branch and Alice setting. A list indexes record values with their masses already included. Zero-mass padding contributes nothing. Use one entry per distinguishable value for support bounds.

For positive total mass N, write O and A for pooled off-diagonal and diagonal product sums. Then o = O/(20N), d = A/(5N), L = (5O−8A)/N and S = (2O−3A)/N. Write p = fixedMass/N and g = hits/(5N), using pooled counts. Interpreting these as trial probabilities requires independent uniform inputs after the record, pre-outcome guesses and full retention. `hits_independent` allows any fixed Bob column.

## Statements and scope

| File | Main theorem types in mathematical units |
|---|---|
| SignCut | `cut_bound` and `attain` give the exact minimum weighted cut costs 0,28,56,76,80,80 at Alice weights 0 through 5. `integer_bound` proves cost ≥ 16 times Alice absolute sum for any two integer vectors bounded by a common natural number. |
| Predict | `all_fixed` characterizes saturation of total Alice bias. `score_guess` and `score_fixed` imply L + 160g ≤ 220 and L + 80p ≤ 140. `local_bound` gives 5o−2d ≤ 3 whenever all Alice settings are certain. |
| Flags | `chsh_average` sums 60 ordered one-minus-diagonal CHSH tests. `population` and `population_checked` aggregate finite mixtures. `endpoint_bounds` at t = 5/11 gives g ≤ 43/44 and p ≤ 21/22, strengthened to p ≤ 8/11 under the conditional CHSH controls on remaining branches or p ≤ 3/11 under the separate modified-score ceiling. `half_bounds` at t = 1/2 gives g ≤ 15/16 and p ≤ 7/8. |
| Witnesses | `*_cells` reconstitute all four counts at every input pair. `*_values` supply mass, fixed mass and the relevant success or score counts. |
| Controls | `ch_safe` and `extra_safe` cover all ordered row and column pairs and both CHSH signs. `safe_checked` supplies the controls for the bound. `ns_not_safe` exhibits failure for the unrestricted optimum. |
| Cardinality | `reconstruct_totals` connects full cells to scores. `mixed_column` finds opposite oriented signs using just rows a,b and columns a,c. `per_value` uses two rare cells in that column to bound any fully predicting value by 3/11. `small_bounds` and `small_witnesses` give sharp maxima 0,3/11,6/11 for support limits 1,2,3. The positive natural parameter of `full` scales the denominator 22, with visibility fixed at 5/11. |

For arbitrary pre-input tags let f be the flagged fraction, D_F the joint probability of a flag and matched-setting agreement on a uniformly chosen common label, and e the joint probability of a flag and a wrong guess on uniform Alice input. `matched` counts twice the agreements. Divide by 10N for D_F and divide `errors` by 5N for e. `imperfect_gain` gives ΔS ≥ 2(f−D_F)−64e when flagged outputs are replaced by identical constant reports. `imperfect_chsh` gives 3o−d+(2/5)(f−D_F) ≤ 2+(24/5)e if unflagged records pass the controls. At the endpoint `imperfect_endpoint` gives f ≤ 3/11+32e with the modified ceiling 25, or f ≤ 8/11+12e with the controls. Sharpness of error coefficients is open here.

## Positive examples

| Witness | N | Fixed mass | Further checked quantity |
|---|---:|---:|---|
| ns | 88 | 84 | 430 hits out of 440 |
| half | 32 | 28 | 150 hits out of 160 |
| ch | 44 | 32 | All CHSH orientations |
| extra | 44 | 28 | All CHSH orientations |
| flag | 44 | 12 | Modified score 25 |
| small_witnesses | 22 | 0,6,12 | Respectively 1,2,3 values |

In `noisy_example`, both tags occur. N = 44, flagged mass = 22, D_F = 60/440 and e = 55/220. The modified ceiling and unflagged CHSH controls both hold.

## Replay and limits

In a fresh directory with these sources and only that directory on LEAN_PATH, rebuild in table order using `lean -j1 -o Module.olean Module.lean` and `leanchecker Module` for each actual module name. The pinned runner recorded `sc_build_*` and `sc_check_*` with zero exits. Build logs contain literal theorem types and axiom reports. All printed dependencies lie within propext, Classical.choice and Quot.sound. No new axioms, admissions or native decision procedures were used.

The formalization does not establish a measure-theoretic lift to arbitrary real laws, confidence bounds, quantum rigidity, adaptive closure, access to a physical tag, non-disturbance, or an independent reason for the modified ceiling. These scores are exact population quantities. Sampling and the interpretation of physical operations require separate arguments.
