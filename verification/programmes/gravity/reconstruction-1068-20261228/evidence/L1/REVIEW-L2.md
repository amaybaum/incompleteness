# Statement review of L2 (statements and definitions read; proofs not recompiled)
**Verdict: the Lean statements say what the text and docstrings say. No vacuity found.** Hashes match `L2/REPORT.md`; no `sorry`, no own axioms; axioms as printed in `AXIOMS*.txt`.

## The three questions
1. **Is `tot` the real total change?** Yes, wherever it is used. `tot h c c' = ∑ᶠ n, (h n c' − h n c)` falls back to 0 only if infinitely many terms are non-zero. `supp_fin` proves finite support from `FinDiff c c'` and `LocalOn R h`. In the hypothesis the sum is also taken after a step. There `F_mem`/`finDiff_iff` (and `step_finDiff`) show that the changed states again differ at finitely many cells. So all sums in `hcons` and in the conclusion are true finite sums.
2. **Is conservation satisfiable without being trivial?** Yes. `linear_rule_conserves_energy` meets the same three hypotheses for the unrounded rule with a total change of 1 for one unit step of p₀. Always quote it with the theorem.
3. **Is `LocalOn` honest?** Yes. h n may differ from cell to cell and may read p and y at n+v, v ∈ R, R any finite set. No bound on values, no polynomial form.

## Against `PROOFS.md`, section 1
- `Cons`/`hcons` is the paper's definition. It is weaker than "the total is constant in time", so the theorem is stronger.
- `step` is the paper's rule: true floor of a rational, sum over 2d neighbours, C and r integers. d=3, C=3, r=1 is the OI rule.
- C ≥ 2 instead of c ≥ 3: a real improvement.
- The slip L2 reports (pre-images are Δ+e1 apart, not Δ+2e1) is real and harmless: ℓ(Δ+e1) > ℓ(δ) still holds.
- 1b, 1c and sections 2–6 are not covered.

## Time-dependent version
Faithful: one window R for all ticks; `h (t+1)` after the step against `h t` before it. The warning about growing windows is correct. In the k-step version k ≥ 1 is fixed.

## When quoting
- "Conserved" is required on **all** integer states. For the finite rule mod q the theorem gives nothing by itself.
- The conclusion concerns finite changes. A quantity that differs only between infinitely different states is not excluded.
- Densities with decaying tails are not covered: R must be finite.
- The old docstring of `rounded_rule_no_conserved_quantity` says "nothing about time-dependent ones". Add a pointer to `Theorem1Time.lean`.
