# L: Lean for investigation 1
Lean 4.33.0 core. L1–L5 pass; standard axioms only (propext, Classical.choice, Quot.sound). 49.5 of 90 CPU s. Unreviewed. Follows critic E's corrected wording.

## Theorems
| File: theorem | Hypotheses and content | Supports |
|---|---|---|
| L5 `gen_divE`, `gen_divB`, `gen_faraday`, `gen_fourth`, `gen_fourth_third` | Z³, values in any commutative ring, any start. div E = 0, div B = 0, B′−B = −curl E for *any* slices. Law with coefficient α: E(t+1)−E(t) = α curl B − (6α−2) curl w; last term zero if 3α = 1 | A5 equations: **whole** |
| L1 `net_maxwell`, `fourth_mod` | Same for whole numbers, factor 3; and mod q | A5: whole |
| L5 `hidden_stays_hidden` | Added term reads w only through curls: equal curls at two ticks stay equal for ever | A5 closure: **part** (no matter variable) |
| L2 `cubes_readable_iff` | Z³, any alphabet, *all* states, range r, calm density 0. Every cube's total is a function of cells near its surface ⟺ every finite disturbance has total 0 | A1: **whole**, both directions |
| L2 `positive_cubes_zero` | Also density ≥ 0: zero everywhere | A1: whole |
| L2 `positive_zero_after_T` | Asked only on states occurring after T ticks of a local law, merging or not, that keeps the calm state: still zero | E's extension: whole, each finite T |
| L3 `charge_eq_flux`, `energy_floor` | Finite region, any net, whole numbers: charge = outflow; \|outflow\| ≤ energy if cellwise energy ≥ \|charge\| | A6 identity, floor: **whole** |
| L3 `hop_swaps` | Link step exchanges the two end charges only | A6: **part** |
| L3 `charged_never_restored` | Closed net, total charge ≠ 0: no link field fulfils outflow = charge | E on B6: whole |
| L5 `gen_kept_charge` | Invariance *already differentiated* ⇒ charge kept | B1: **part** |
| L4 `mismatch_diffuses` | Z³, leak μ: R′−R = μΔR, whatever matter does | B6: **part** (no convergence) |
| L4 `ring4_restores`, `ring4_merges` | Ring of 4, neutral, mismatches −1, 0, 1: exact after 2 ticks; two starts merge | B6: **example** |
| L4 `one_to_one_never_enters`, `frozen_never_restored` | One-to-one law never enters a *finite* kept class; frozen violations never heal | B5: whole for finite classes |
| L4 `recurring_iff` | Violation never rises, later falls; law one-to-one on the finite violation-free class: recurring states = that class | B7: **whole**, abstract |
| L4 `invariant_law_constrained` | Finite world, same fall: every invariant law gives violating states weight 0 | E on C2: whole |

**Controls pass:** coefficient 1 breaks the fourth equation; a general field has divergence; non-zero solutions exist.

## Not said
- *Light:* no waves, speed or polarisation. "Reads only curls" is assumed. Calling fields curls already contains div = 0; the fourth equation and closure carry the content.
- *No-go:* nothing on recurrence after unlimited time, or energy that isn't a located sum.
- *Floor:* nearly the triangle inequality.
- *Restoration:* the leak contains the wanted relation; on infinite nets thinning out isn't healing.
- *Recurrence:* counting only recurring states is an extra assumption.

## Investigators' files: replayed, all pass
- **A:** `positive_readable_constant` matches finding 1's positive half; the equivalence was missing, now in L2. In `planted_le_error` and `bounded_flux_no_volume` the planted state is a hypothesis.
- **B:** `recurring_obeys` gives one inclusion; L4 gives equality. `odd_nonneg` matches. `steady_flow` is a whole-number analogue of T3's last step, no evidence for its bracket argument.
- **C:** `many_states` matches "p values given everything else", micro configurations only. `flux_grows`: growth step only. `doubled_kept`: only that the class is kept.

Wording: sentences marked "Lean" are covered, except A3's "fails for large regions": Lean has the inequality, the size comparison is on paper.

## Not done
- *Maximum entropy (C1):* "the uniform law's support is its set" is true by definition; Lean adds nothing. The real step needs logarithms.
- "Symmetry ⇒ differentiated invariance" (T1), T3, T6b, T8; C's binomial count; A's tails (P3a).
