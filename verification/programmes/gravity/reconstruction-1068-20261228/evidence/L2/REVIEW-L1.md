# Statement review of L1 (statements read, not recompiled)
**Verdict: the Lean statements say what the docstrings say. No vacuity in the main results, no hidden axiom. No theorem needs withdrawing.** Some care when quoting:

## GravityPatternCount against D-P1, D-P2
- **Definitions have the plain meaning.** `density` integrates over the plane's offset; `column_average` ties it to real counting, for normals with n₁ = 1. The floor's proof needs only these.
- **P1: faithful.** f is any real function, W any upper bound. `range_floor` takes any bounds m, M instead of min and max; m > 0 as in the paper.
- **P2, main limit (L1 says it).** `countChange` is *defined* as the patch integral of the plane density. "Real count of a large bump → this integral" is not proved.
- **P2, not mentioned by L1.** `bump_response` doesn't ask that p is measurable or the patch finite. If the integral doesn't exist, Lean sets it to 0 and the statement is empty. `response_dichotomy` and `no_area_response` have the right hypotheses. Quote those.
- `axis_cone`: linear along each ray, not linear in (q₁,q₂). The docstring should say so.

## GravityPriceGap against A-P1
- **(a), (b): faithful.** d₀, a₀ depend on the terms, window and move extent, not on the body. `price_gap` ignores charge; for charged moves use `charged_law_fails`.
- Modelling choice: the cell set Λ and `kind` stay fixed during a move. A moving boundary must be encoded in the cell states.
- Abelian groups only, not all bounded-degree graphs (L1 says it).
- **(c): "false as written" depends on the reading.**
  - Transfer = local move: (c) is true, but empty once Kκa₀ < d₀.
  - Transfer of any extent, as "~R contacts" suggests: false; the counterexample is right.

  Better: "(c) fails for transfers of any extent".
- The counterexample gives *some* κ below every ε, not every κ, and uses incommensurable energies (√2, 1). Its construction changes just one cell with area, so counting changed contacts doesn't rescue (c). The theorem itself states only net |dA| = 1.
- `contacts_lower_bound`: correct, for the net area change.

## Suggested changes
1. Add measurability and finite measure to `bump_response`, or a warning.
2. Reword the verdict on (c).
3. Add the remarks on fixed Λ and on `axis_cone`.
