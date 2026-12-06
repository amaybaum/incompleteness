# OI-OBS-FOUND (#1794): result record, stage 1

Plan: `PLAN.md` in this directory (accepted after independent review). Kernel file:
`lean/ObsFoundRecord.lean`, namespace `ObsFound`, checked with `lake env lean` against Lean
v4.33.0, Mathlib and `OIBridge` at `main` `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`. No
`sorry`, no `native_decide`. Result review 1 (independent, non-author) of the first push:
ACCEPT WITH NITS; its findings are applied here.

***

## 1. Labels

Every name below is PROVED in the sense of plan §7: checked, no `sorry`, and `#print axioms`
lists only `propext`, `Classical.choice` and `Quot.sound` (section 2).

| Item | Names | Label |
| --- | --- | --- |
| REC-CHAR (OF-1, principal) | `rec_char`, `rec_char_necessary`, `rec_char_sufficient` | PROVED |
| OF-1.6 corollary | `unprepared_full_record_iff` | PROVED |
| REC-CHAR-E | `rec_char_env`, `rec_char_env_necessary`, general form `rec_char_gen`, `rec_char_gen_necessary` | PROVED |
| OF-1.3 and bridge | `holdsRecord_iff_fibre`, `holdsRecord_record_iff` | PROVED |
| OF-1.1 | `formsRecord_iff_exists_record`, `exists_formsRecord_iff_not_autonomous`, `exists_formsRecord_iff_step_one` | PROVED |
| OF-2.1 | `not_formsRecord_at_period`, `no_eternal_record` | PROVED |
| OF-1 controls | `delayed_record`, `otp_not_autonomous`, `otp_registers_odd`, `otp_no_record`, `swap_formsRecord`, `decoupled_no_record` | PROVED |
| OF-2.1 controls | `copy_eternal`, `conveyor_eternal` | PROVED |
| REC-CHAR controls | `control_swap_direct` (independent), `control_three_no_unprepared_bit`, `control_two_unprepared_bit`, `control_three_prepared_bit` | PROVED |
| REC-CHAR-E controls | `control_swapEnv_direct` (independent), `control_env_prepared_bit`, `control_env_unprepared_bit` | PROVED |
| LIN-REC (OF-6.3) | `lin_rec`, `lin_holder`, `lin_rec_dynamics` | PROVED |
| LIN-REC controls | `control_lin_otp`, `control_lin_copy` (countercontrol) | PROVED |
| OF-1.4 and path lemma | `region_formsRecord_iff`, `eq_of_not_reads`, `dependsOnlyOn_of_not_reads` | PROVED |
| OF-1.4 instance, conditional on ledger item (xiii) | `wave_reads`, `torus_boundary`, `wave_region_registers` | PROVED |
| OF-1.4 control (`L = 2`) | `waveF_L2_eq_zero`, `wave_L2_no_register` | PROVED |
| OF-1.5 | `card_autonomous`, via `autonomousEquiv` | PROVED |
| OF-2 rung target | `persist_lt_lcm`, `persist_quadratic`, `persist_construction` (section 6) | PROVED |
| OF-2.2 | not built | OPEN |
| OF-3 to OF-6 (other than LIN-REC) | not built | OPEN |

`delayedPerm` is built from an explicit function and its explicit inverse, as review 2 required,
in place of the plan's `Equiv.ofBijective` form. In place of the plan's direct
`OIBridge.RegionTower` import, the file imports `OIBridge.SubstratumInterfaceAudit` (for `waveRule`,
`dir` and, through it, `leap` and `RegionTower.DependsOnlyOn`). The (→) half of OF-1.4 is proved by
direct induction on time from the path lemma, not through `iterate_dependsOnlyOn_ball`. Plan §5
registers OF-1.4 by its definitions and content, not by an exact signature; the statements are
recorded in the kernel file.

**Rung verdicts.**
- OF-1: the core propositions (REC-CHAR with REC-CHAR-E, OF-1.1, OF-1.3, OF-1.4, OF-1.5) and every
  named control (`delayed_record`, the one-time pad, the `L = 2` control) are PROVED. Verdict:
  ESTABLISHED at the following scope. Finite holder and target; necessity for every fixed
  bijection at every time; sufficiency by an arbitrary bijection of the carrier, not a local or
  native update; OF-1.4 for finitely many sites and any update, its `waveRule` instance
  conditional on ledger item (xiii) with alphabet `ZMod 2`, `α = 1` and `L ≥ 3`.
- OF-2: the registered target statements and the named controls (`copy_eternal`,
  `conveyor_eternal`) are PROVED. The target is settled for a bit (`k = 2`, `Θ(N²)`, section 6);
  the least carrier for `k ≥ 3` beyond the upper bound, and OF-2.2, are OPEN. No rung verdict is
  recorded for OF-2.
- No other rung verdict is recorded.

The controls `control_three_*`, `control_two_*`, `control_env_prepared_bit` and
`control_env_unprepared_bit` are computed through the theorems; they are non-vacuity checks
showing that the conditions take both truth values at equal sizes. `control_swap_direct` and
`control_swapEnv_direct` are checked from the definition alone and agree with the theorems.
`control_lin_otp` and `control_lin_copy` show that LIN-REC answers both no and yes for a
nonconstant `f`.

## 2. Axiom output

The file ends with one `#print axioms` line for each of the 44 propositions listed below. 42 print
"depends on axioms"; the other two, `formsRecord_iff_exists_record` and `swap_formsRecord`, print
"does not depend on any axioms".

    'ObsFound.rec_char' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.rec_char_necessary' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.rec_char_sufficient' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.unprepared_full_record_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.rec_char_gen' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.rec_char_gen_necessary' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.rec_char_env' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.rec_char_env_necessary' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_rec' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_holder' depends on axioms: [propext, Quot.sound]
    'ObsFound.lin_rec_dynamics' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.holdsRecord_iff_fibre' depends on axioms: [Classical.choice]
    'ObsFound.holdsRecord_record_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.formsRecord_iff_exists_record' does not depend on any axioms
    'ObsFound.exists_formsRecord_iff_not_autonomous' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.exists_formsRecord_iff_step_one' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.not_formsRecord_at_period' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.no_eternal_record' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.delayed_record' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.otp_not_autonomous' depends on axioms: [Quot.sound]
    'ObsFound.otp_registers_odd' depends on axioms: [propext, Quot.sound]
    'ObsFound.otp_no_record' depends on axioms: [propext, Quot.sound]
    'ObsFound.copy_eternal' depends on axioms: [propext, Quot.sound]
    'ObsFound.conveyor_eternal' depends on axioms: [propext, Quot.sound]
    'ObsFound.swap_formsRecord' does not depend on any axioms
    'ObsFound.decoupled_no_record' depends on axioms: [propext, Quot.sound]
    'ObsFound.control_swap_direct' depends on axioms: [Quot.sound]
    'ObsFound.control_three_no_unprepared_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_two_unprepared_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_three_prepared_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_lin_otp' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_lin_copy' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_env_prepared_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_env_unprepared_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_swapEnv_direct' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.persist_lt_lcm' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.persist_quadratic' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.persist_construction' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.eq_of_not_reads' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.region_formsRecord_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_reads' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_region_registers' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_L2_no_register' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.card_autonomous' depends on axioms: [propext, Classical.choice, Quot.sound]

## 3. Deviation from the stage gate

First wave: REC-CHAR (`rec_char`, `rec_char_necessary`) and `unprepared_full_record_iff` were
PROVED in the first push. The supporting lemmas and controls of plan §5 were not attempted in that
commit and were OPEN. LIN-REC (`lin_rec`, `lin_holder`, `lin_rec_dynamics`), registered in plan
§5 as second wave, was proved before the first-wave report: a deviation from plan §9 stop 6,
recorded here. The coordinator's later instruction to continue with the second wave authorizes the
second wave only; it does not authorize the earlier construction of LIN-REC retroactively. The
first-wave lemmas and controls were built before OF-1.4.

## 4. Scope

LIN-REC is proved for additive maps `AddMonoid.End (V × (A × E))` of abelian groups; bijectivity
and finiteness are not used. It is not yet applied to the native update: `ruleDynamics` is an
`Equiv` on `ι → V × V`, and applying LIN-REC needs (i) additivity of `leap` for additive `F`
(true for `waveF`) and (ii) an `AddEquiv` splitting the sites into holder, target and
environment regions. Both are second-wave work with §7(ii).

OF-1.4's equivalence holds for any update on finitely many sites; `Reads` is Main §3.3's edge
relation of `G_φ`, unsymmetrized. Its `waveRule` instance uses the second-order form of ledger
item (xiii), a posit of the selected lattice model, and holds conditionally on it; it says that
every proper nonempty region of the torus is coupled to its complement in one step, not that the
region holds a record of any particular quantity. At `L = 2` with alphabet `ZMod 2` the wave rule
vanishes, so that update is site-local.

REC-CHAR's sufficiency witness is an arbitrary bijection of `V × A`; it shows which carriers
admit recording, not that a local or native update realizes it. Its necessity half constrains
every fixed bijection, the native update included. The same holds for REC-CHAR-E and its general
form.

**Physical scope (plan §8).** No OF result is physical measurement sourcing or physical
preparation sourcing. Physical measurement sourcing remains NOT PASSED, OBS-EMPIRICAL remains
INCONCLUSIVE, QX-4a remains blocked, and H-OBS remains a research question. OF-3 and OF-4 concern
the existence of bijections on a declared carrier. They do not address the physical preparation
questions of #866 or the readiness records.

## 5. Classification (§A.31)

- **REC-CHAR: NEW at corpus level, with no literature novelty.** It makes the holder-preparation
  convention quantitative, and its corollary shows that a ready state is unnecessary for recording
  the whole target exactly when `|A|` divides `|V|`. Its necessity half is the standard
  injectivity count of reversible maps (Landauer 1961; Bennett 1973, 1982), the same count as
  `reversible-readiness-914-20261202/A-THEOREM-RESULT.md` in the dual direction: CONFIRMING.
- **REC-CHAR-E:** part of the same result. With `P = V × E` its condition reduces to REC-CHAR's
  at `PV = V`, so an unprepared environment neither helps nor hinders; preparing the environment
  jointly with the holder lowers the demand (`control_env_prepared_bit` against
  `control_env_unprepared_bit`). The one-time pad is one dynamics that fails, not a capacity
  obstruction.
- **LIN-REC: ELABORATING.** It is the standard unknown-input observability fact for linear
  channels; its use here is instrumental for §7(ii).
- OF-1.1, OF-1.3 and OF-2.1: ELABORATING, as the plan expected.
- OF-2 target (`persist_*`), OF-1.4 and OF-1.5: their classification is left to the result
  review.

## 6. OF-2: registered signatures and evidence

Plan §5 requires OF-2 signatures in a stage report before they are built. They were registered
here before any proof attempt, approved at the stage gate as registered, and then proved without
change to the statements; all three are PROVED. `W` is the length of a recording window `[1, W]` from the
ready state `v₀`.

```lean
-- upper bound: two target values in different classes force W below the lcm of their periods
theorem persist_lt_lcm [Finite V] [Finite A] (φ : Equiv.Perm (V × A)) (v₀ : V) (q : A → Q)
    (W : ℕ) (h : ∀ t, 1 ≤ t → t ≤ W →
      HoldsRecord (⇑φ) Prod.fst {s | s.1 = v₀} t (q ∘ Prod.snd))
    (a b : A) (hab : q a ≠ q b) :
    W < Nat.lcm (Function.minimalPeriod (⇑φ) (v₀, a)) (Function.minimalPeriod (⇑φ) (v₀, b))
-- quadratic bound for every k ≥ 2
theorem persist_quadratic [Fintype V] [Fintype A] (φ : Equiv.Perm (V × A)) (v₀ : V)
    (q : A → Q) (W : ℕ) (h : ∀ t, 1 ≤ t → t ≤ W →
      HoldsRecord (⇑φ) Prod.fst {s | s.1 = v₀} t (q ∘ Prod.snd))
    (hq : ∃ a b, q a ≠ q b) :
    4 * W < (Fintype.card V * Fintype.card A) ^ 2
-- construction: a bit held from a ready state on a carrier of size 2(h₀ + h₁ + 1)
theorem persist_construction (h₀ h₁ : ℕ) :
    ∃ φ : Equiv.Perm (Option (Fin h₀ ⊕ Fin h₁) × Bool), ∀ t,
      FormsRecord (⇑φ) none t ↔ ¬ (2 * h₀ + 1 ∣ t ∧ 2 * h₁ + 1 ∣ t)
```

Proofs. The holder states of the ready states `(v₀, a)` and `(v₀, b)` coincide at every common
multiple of their periods, which gives `persist_lt_lcm`. In `persist_quadratic` a window with
`W ≥ 1` forces `|V| ≥ 2` and `|A| ≥ 2`, so `N = |V||A| ≥ 4`, and `W = 0` is immediate; the case
`|V| = 1` therefore needs no separate hypothesis. If `(v₀, b)` lies on the cycle of `(v₀, a)`,
the lcm is that cycle's length, at most `N`, and `4W < 4N ≤ N²`. Otherwise the two cycles are
disjoint, their lengths satisfy `ℓ_a + ℓ_b ≤ N`, and `lcm ≤ ℓ_a ℓ_b ≤ N²/4`.
`persist_construction` conjugates the rotation of two cycles of lengths `ℓ_i = 2h_i + 1` through
the two ready states; it is stated with divisibility and needs no coprimality hypothesis.

Reading, paper arithmetic on the kernel statements: for coprime `ℓ₀, ℓ₁` the construction holds a
bit on `[1, ℓ₀ℓ₁ − 1]` on a carrier of size `N = ℓ₀ + ℓ₁`. For even `N = 2n ≥ 6`, the odd lengths
`n ± 1` (`n` even) or `n ± 2` (`n` odd) are coprime and give a window of at least `N²/4 − 5`.
With `persist_quadratic`, the longest window for a bit from a ready state is `Θ(N²)` in the
carrier size, with recurrence as the obstruction. Only this reading uses coprimality. The upper
bound holds for every `k ≥ 2`; the least carrier for a `k`-valued record with `k ≥ 3` is not
addressed beyond it, and is OPEN.

**Exhaustive finite computation (plan §7(i)).** `comp/persist.py` enumerates every bijection of
`V × A` at the four registered sizes, every partition of `A` with `k ≥ 2` classes and the ready
state `0` (every other ready state is the same up to relabelling `V`), over one full period.
Output (`comp/persist.out`), the longest window from `t = 1` and the longest run anywhere, by `k`:

    2 2 from t=1: {2: 2} any window: {2: 2}
    3 2 from t=1: {2: 5} any window: {2: 5}
    2 3 from t=1: {2: 3, 3: 0} any window: {2: 3, 3: 0}
    3 3 from t=1: {2: 8, 3: 3} any window: {2: 11, 3: 5}

Reproduce with `python3 -I comp/persist.py`. At these sizes the windows from `t = 1` are at most
`N − 1`; a run starting later can be longer (`(3,3)`, `k = 2`: 11). All lie below the registered
upper bounds. The construction first exceeds `N − 1` at `N = 8` (`ℓ = 3, 5`, window 14), outside
the registered sizes. This is exhaustive finite computation, not proof.

## 7. Provenance

- The reviewer's enumerations `probe/rec.py` and `probe/recE.py` (review 1, off `main`) are
  superseded as evidence for REC-CHAR and REC-CHAR-E by the kernel proofs. They remain provenance
  only, and no claim rests on them. Plan §7(iii)'s re-run is therefore not needed for any claim
  and was not run.
- An earlier draft of `comp/persist.py` capped times at `N + 1` and under-reported windows; it
  was replaced before any claim used it.
