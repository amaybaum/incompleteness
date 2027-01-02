# Lean task 2: Theorem 1 of stream B
**Result: the full theorem is proved in Lean 4.33 with Mathlib, in every dimension d ≥ 1. No gap, no counterexample.** It is slightly stronger than on paper: c ≥ 2 is enough, not c ≥ 3.

File: `L2/Theorem1.lean` (987 lines, sha256 ebff841189fef634…; docstring pointers added in task 2c, proofs unchanged, earlier sha256 c47acfa60b5dc4a3…). It compiles without errors and has no `sorry`. Axioms of all main theorems: propext, Classical.choice, Quot.sound (standard). Output: `L2/AXIOMS.txt`.
Rerun: `run.sh L2 60 lean L2/Theorem1.lean` (19 s).

## What is proved
1. `rounded_rule_no_conserved_quantity`. Rule x' = ⌊(S x + r)/C⌋ − x_before on Z^d, whole-number values, d ≥ 1, C ≥ 2, any r. The floor is the true floor of a fraction. Densities h_n: any functions of the values in a finite window n+R (same R for all n), values in any abelian group. If the total change of Σ h_n is the same before and after one step, for all pairs of states differing at finitely many cells, then this total change is always zero.
   Translation invariance and polynomial form are not assumed.
2. `OI_rule_no_conserved_quantity`: the case d = 3, c = 3, r = 1.
3. `no_conserved_general`: any non-decreasing G with G(s+C) = G(s)+1, C ≥ 2, and any finite neighbour set in an ordered abelian group with a dominating largest member e and smallest member −e.
4. `linear_rule_conserves_energy` (contrast). Without rounding, Σ(p² + y² − p·S y) meets exactly the same hypotheses, and its total change is not always zero. So theorem 1 is not vacuous.
5. `step_one_zero`: the rounded rule with C = 1, r = 0 is the unrounded rule. So C ≥ 2 can't be weakened to C ≥ 1.

## The paper proof
Checked by hand first (`L2/HANDCHECK.md`), all steps hold. One harmless slip in step 3: the pre-images are Δ+e1 apart, not Δ+2e1.
The Lean proof keeps the paper's idea (extreme pair, transport one cell per step, a flat rounding step kills it) but is shorter:
- The second change is taken as c·b. Then it passes through the rounding exactly, and the separate case Δ = e1 disappears.
- Once the y-y interactions are gone, the same transport law also removes all p-y interactions. The bilinear part of step 5 isn't needed.
- The linear rest falls by comparing one flat and one crossing step at a single cell.
- Only the order of cells is used (lexicographic), no generic linear function.

## What it does NOT say
- Nothing about values mod q. Statements 1b and 1c of the paper are not formalised.
- Nothing about quantities of unbounded range, non-additive ones, or ones conserved only on some states, only on average, or only every k-th step.
- The hypothesis is conservation for all integer states, including arbitrarily large values.
- Single h_n need not be constant: Σ h_n may be a pure divergence. "Constant" means: no finite change alters the total.
- Uniqueness of the energy in the unrounded rule is not claimed.
- The other theorems in PROOFS.md (sections 2 to 6) were not touched.

## Cost
110 of 260 processor-seconds. About 15 minutes.

## Task 2b, A: time-dependent quantities
**Proved.** `Theorem1Time.lean` (sha256 4262469dd2c45774…, imports `leanout/Theorem1.olean`), no `sorry`, standard axioms (`AXIOMS-TIME.txt`), 11 s.
- `rounded_rule_no_time_dependent_quantity` (ticks ℕ; `_int`: ticks ℤ): one window for all ticks; every E_t has zero total change.
- `rounded_rule_no_quantity_kept_by_k_steps`: any fixed k ≥ 1.
- `rounded_rule_no_alternating_quantity`.

All for c ≥ 2. On ℕ, early ticks lack a past: interactions vanish from some tick on, then conservation carries the result back. A growing window isn't covered.
