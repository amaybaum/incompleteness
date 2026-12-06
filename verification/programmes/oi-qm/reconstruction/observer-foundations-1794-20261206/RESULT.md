# OI-OBS-FOUND (#1794): result record, stage 1

Plan: `PLAN.md` in this directory (accepted after independent review). Kernel file:
`lean/ObsFoundRecord.lean`, namespace `ObsFound`, checked with `lake env lean` against Lean
v4.33.0, Mathlib and `OIBridge` at `main` `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`. No
`sorry`, no `native_decide`. Result review 1 (independent, non-author; #1796 comment 7454259089) of the first push and result
review 2 (independent, non-author; #1796 comment 7454259367) of the later pushes: both ACCEPT WITH
NITS; their findings are applied here.

***

## 1. Labels

Every name below is PROVED in the sense of plan §7: checked, no `sorry`, and `#print axioms`
lists only `propext`, `Classical.choice` and `Quot.sound` (section 2). The one exception is OF-3.1
as registered, which is REFUTED and REFORMULATED (section 8).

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
| REC-CHAR-E controls | `control_swapEnv_direct` (independent), `control_env_prepared_bit`, `control_env_unprepared_bit`, `control_env_only_prepared_bit` | PROVED |
| LIN-REC (OF-6.3) | `lin_rec`, `lin_holder`, `lin_rec_dynamics` | PROVED |
| LIN-REC controls | `control_lin_otp`, `control_lin_copy` (countercontrol) | PROVED |
| OF-1.4 and path lemma | `region_formsRecord_iff`, `eq_of_not_reads`, `dependsOnlyOn_of_not_reads` | PROVED |
| OF-1.4 instance (read as a statement about OI's substratum only under ledger items (xiii), (viii) and (x)) | `wave_reads`, `torus_boundary`, `wave_region_registers` | PROVED |
| OF-1.4 control (`L = 2`) | `waveF_L2_eq_zero`, `wave_L2_no_register` | PROVED |
| OF-1.5 | `card_autonomous`, via `autonomousEquiv`; independent control `control_card_autonomous_direct` | PROVED |
| OF-2 rung target | `persist_lt_lcm`, `persist_quadratic`, `persist_construction` (section 6) | PROVED |
| OF-2.2 | not built | OPEN |
| LIN-REC native application | `leapHom`, `coe_leapHom`, `regionSplit`, `regionSplit_apply`, `splitDyn`, `splitDyn_iterate`, `lin_rec_native` | PROVED |
| LIN-REC, `waveRule` instance (reading as the substratum's update conditional on ledger items (xiii), (viii) and (x)) | `waveHom`, `coe_waveHom`, `lin_rec_wave` | PROVED |
| OF-3.1, as registered (without `[Nonempty V]`) | refuted by `ready_copy_iff_counterexample` (PROVED) | REFUTED |
| OF-3.1, replacement (with `[Nonempty V]`) | `ready_copy_iff` | REFORMULATED; the replacement is PROVED |
| OF-3.1 composite | `readStage`, `copy_preserves_record` | PROVED |
| OF-3.2 | `unready_reader_no_record` | PROVED |
| OF-3 controls | `cnot`, `control_cnot_copies`, `control_reader_too_small`, `control_cnot_unready`, `control_reader_swap` | PROVED |
| OF-4 to OF-6 (other than LIN-REC) | not built | OPEN |

The ready corollary and the balanced-bit corollary of plan §4 follow from `rec_char` by paper
arithmetic (`⌈m_c/|A|⌉ = 1`; `2⌈|V|/2⌉ ≤ |V|` iff `|V|` is even) and are not stated in the kernel.

`delayedPerm` is built from an explicit function and its explicit inverse, as plan review 2 required,
in place of the plan's `Equiv.ofBijective` form. In place of the plan's direct
`OIBridge.RegionTower` import, the file imports `OIBridge.SubstratumInterfaceAudit` (for `waveRule`,
`dir` and, through it, `leap` and `RegionTower.DependsOnlyOn`). The (→) half of OF-1.4 is proved by
direct induction on time from the path lemma, not through `iterate_dependsOnlyOn_ball`. Plan §5
registers OF-1.4 by its definitions and content, not by an exact signature; the statements are
recorded in the kernel file.

**Rung verdicts.**
- OF-1: the core propositions (REC-CHAR with REC-CHAR-E, OF-1.1, OF-1.3, OF-1.4, OF-1.5) and every
  named control (`delayed_record`, the one-time pad, the `L = 2` control) are PROVED. Verdict:
  ESTABLISHED at the following scope. Finite holder and target; bijectivity (H-bij, Main's representation choice) and finiteness (H-fin, open as a physical claim) as hypotheses of the results that use them; necessity for every fixed
  bijection at every time; sufficiency by an arbitrary bijection of the carrier, not a local or
  native update; OF-1.4 for finitely many sites and any update, its `waveRule` instance (alphabet `ZMod 2`, `α = 1`, `L ≥ 3`) a theorem about that map, read as a statement about OI's substratum only under ledger items (xiii), (viii) and (x).
- OF-2: the registered target statements and the named controls (`copy_eternal`,
  `conveyor_eternal`) are PROVED. For a bit (`k = 2`), the least carrier size is determined up to an additive constant: a window of length `W` needs `N > 2√W` (`persist_quadratic`), and the construction attains `W ≥ N²/4 − 5` on carriers `V × Bool` of every even size `N ≥ 6` (paper arithmetic on `persist_construction`, section 6). The exact least carrier, the least `|V|`, the least carrier for `k ≥ 3` beyond the upper bound, and OF-2.2 are OPEN. No rung verdict is
  recorded for OF-2.
- No other rung verdict is recorded.

The controls `control_three_*`, `control_two_*`, `control_env_prepared_bit` and
`control_env_unprepared_bit` are computed through the theorems; they are non-vacuity checks
showing that the conditions take both truth values at equal sizes. `control_swap_direct` and
`control_swapEnv_direct` are checked from the definition alone and agree with the theorems.
`control_lin_otp` and `control_lin_copy` show that LIN-REC answers both no and yes for a
nonconstant `f`.

## 2. Axiom output

The file ends with one `#print axioms` line for each of the 63 propositions listed below. 61 print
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
    'ObsFound.coe_leapHom' depends on axioms: [propext, Quot.sound]
    'ObsFound.regionSplit_apply' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.splitDyn_iterate' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_rec_native' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.coe_waveHom' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_rec_wave' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.dependsOnlyOn_of_not_reads' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.torus_boundary' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.waveF_L2_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_env_only_prepared_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_card_autonomous_direct' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.ready_copy_iff_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.ready_copy_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.copy_preserves_record' depends on axioms: [Quot.sound]
    'ObsFound.unready_reader_no_record' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_cnot_copies' depends on axioms: [Quot.sound]
    'ObsFound.control_reader_too_small' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_cnot_unready' depends on axioms: [Quot.sound]
    'ObsFound.control_reader_swap' depends on axioms: [Quot.sound]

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
and finiteness are not used. It is applied to the second-order update by `lin_rec_native`: for
additive `F`, `leap ⇑F` is additive (`leapHom`), the sites split additively into holder, target
and environment regions (`regionSplit`), and the record criterion holds in the native
coordinates of `ι → Q × Q` (section 7). `lin_rec_wave` states it for
`(ruleDynamics (waveRule d L 2 1)).φ`. That is a theorem about the kernel's `waveRule`
definition; its reading as the substratum's own update is conditional on ledger items (xiii), (viii) (the site split) and (x) (the nearest-neighbour form).

OF-1.4's equivalence holds for any update on finitely many sites; `Reads` is Main §3.3's edge
relation of `G_φ`, unsymmetrized. Its `waveRule` instance uses the second-order form of ledger
item (xiii), a posit of the selected lattice model. The kernel statement is unconditional for that map; it applies to OI's substratum only under (xiii), site factorization (viii) and the nearest-neighbour range (x). It says that
every proper nonempty region of the torus is coupled to its complement in one step, not that the
region holds a record of any particular quantity. At `L = 2` with alphabet `ZMod 2` the wave rule
vanishes, so that update is site-local.

`card_autonomous` kernel-checks Main §2.3's count of holder-autonomous (shear) bijections. Main's
further statement, that `T` is a permutation matrix exactly for these bijections, is not
checked here.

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
  at `PV = V`, so an unprepared environment neither helps nor hinders; preparation enters only through `|P|`, so preparing the holder, the environment or both lowers the demand (holder prepared: `control_env_prepared_bit` against `control_env_unprepared_bit`; environment prepared, holder free: `control_env_only_prepared_bit`). The one-time pad is one dynamics that fails, not a capacity
  obstruction.
- **LIN-REC: ELABORATING.** It is the standard unknown-input observability fact for linear
  channels; its use here is instrumental for §7(ii).
- OF-1.1 and OF-1.3: ELABORATING, as the plan expected.
- OF-2 target (`persist_*`): NEW at corpus level, with no literature novelty (finite recurrence
  and the maximization of `lcm(ℓ₁, ℓ₂)` under `ℓ₁ + ℓ₂ ≤ N`, a two-part case of Landau's
  function). OF-2.1: CONFIRMING.
- OF-1.4 and the `waveRule` instance: ELABORATING. The path lemma: CONFIRMING (a kernel check of
  Main §3.3's finiteness step).
- OF-1.5: CONFIRMING (a kernel check of Main §2.3's count; the order of a wreath product).
- The native application of LIN-REC (`leapHom`, `regionSplit`, `splitDyn`, `lin_rec_native`,
  `lin_rec_wave`): ELABORATING.
- OF-3 (`ready_copy_iff`, `copy_preserves_record`, `unready_reader_no_record`): CONFIRMING
  (reversible classical copying; Bennett 1973, 1982). The refutation of OF-3.1 as registered is a
  defect of the registered statement at an empty holder, not a finding about readout.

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
With `persist_quadratic`, the longest window for a bit from a ready state is `Θ(N²)` along carriers `V × Bool` of even size `N`, with recurrence as the obstruction. Reading `persist_construction` as recording the bit uses `formsRecord_bool_iff` and the injectivity of a nonconstant two-valued `q`; this step is not stated in the kernel. Only this reading uses coprimality. The upper
bound holds for every `k ≥ 2`; the least carrier for a `k`-valued record with `k ≥ 3` is not
addressed beyond it, and is OPEN.

**Exhaustive finite computation (plan §7(i)).** `comp/persist.py` enumerates every bijection of
`V × A` at the four registered sizes, every partition of `A` with `k ≥ 2` classes and the ready
state `0` (every other ready state is the same up to relabelling `V`), over one full period. Registering windows in the sense of `FormsRecord`, where the recorded
function may change with `t`, were not computed; the windows reported are for a fixed partition
`q`, which includes the full record.
Output (`comp/persist.out`), the longest window from `t = 1` and the longest run anywhere, by `k`:

    2 2 from t=1: {2: 2} any window: {2: 2}
    3 2 from t=1: {2: 5} any window: {2: 5}
    2 3 from t=1: {2: 3, 3: 0} any window: {2: 3, 3: 0}
    3 3 from t=1: {2: 8, 3: 3} any window: {2: 11, 3: 5}

Reproduce with `python3 -I comp/persist.py`. At these sizes the windows from `t = 1` are at most
`N − 1`; a run starting later can be longer (`(3,3)`, `k = 2`: 11). All lie below the registered
upper bounds. The construction first exceeds `N − 1` at `N = 8` (`ℓ = 3, 5`, window 14), outside
the registered sizes. This is exhaustive finite computation, not proof.

## 7. LIN-REC applied to the native update: signatures and evidence

The stage gate requires signatures before proofs. The following were registered here before any
proof attempt, approved at the stage gate as registered, and then proved without change to the
statements; all are PROVED (section 1). `leapHom` makes `leap` additive, `regionSplit` splits
the sites, and `lin_rec_native` states the criterion in the native
coordinates, for the update `leap ⇑F` on `ι → Q × Q` itself. `lin_rec_wave` is its instance for the selected model's update `(ruleDynamics (waveRule d L 2 1)).φ`: it is a theorem about the kernel's `waveRule` definition, and its reading as the substratum's own update is conditional on ledger items (xiii), (viii) (the site split) and (x) (the nearest-neighbour form). The holder `H` starts in the configuration
`r`; the target `T` and the environment, every other site, are free. The kernel file imports
`OIBridge.SecondOrderDrive` for `ruleDynamics`.

```lean
open OIBridge.SecondOrderCircuit (leap)
open OIBridge.SubstratumInterfaceAudit (waveRule)

variable {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]

def leapHom (F : (ι → Q) →+ (ι → Q)) : (ι → Q × Q) →+ (ι → Q × Q)
theorem coe_leapHom (F : (ι → Q) →+ (ι → Q)) : ⇑(leapHom F) = leap ⇑F

def regionSplit {X : Type} [AddCommGroup X] (H T : Finset ι) (hHT : Disjoint H T) :
    (ι → X) ≃+ ((H → X) × ((T → X) × ({i : ι // i ∉ H ∧ i ∉ T} → X)))
theorem regionSplit_apply {X : Type} [AddCommGroup X] (H T : Finset ι) (hHT : Disjoint H T)
    (x : ι → X) :
    regionSplit H T hHT x =
      (fun i : H => x i, fun i : T => x i, fun i : {i : ι // i ∉ H ∧ i ∉ T} => x i)

def splitDyn (F : (ι → Q) →+ (ι → Q)) (H T : Finset ι) (hHT : Disjoint H T) :
    AddMonoid.End ((H → Q × Q) × ((T → Q × Q) × ({i : ι // i ∉ H ∧ i ∉ T} → Q × Q))) :=
  (regionSplit H T hHT).toAddMonoidHom.comp
    ((leapHom F).comp (regionSplit H T hHT).symm.toAddMonoidHom)

theorem lin_rec_native {R : Type*} (F : (ι → Q) →+ (ι → Q)) (H T : Finset ι)
    (hHT : Disjoint H T) (t : ℕ) (r : H → Q × Q) (f : (T → Q × Q) → R) :
    (∃ dec : (H → Q × Q) → R, ∀ x : ι → Q × Q, (∀ i (hi : i ∈ H), x i = r ⟨i, hi⟩) →
        dec (fun i : H => (leap ⇑F)^[t] x i) = f (fun i : T => x i)) ↔
      ∀ a a' : T → Q × Q,
        linM (splitDyn F H T hHT) t (a - a') ∈ (linN (splitDyn F H T hHT) t).range →
          f a = f a'

def waveHom (d L q : ℕ) (α : ZMod q) :
    ((Fin d → ZMod L) → ZMod q) →+ ((Fin d → ZMod L) → ZMod q)
theorem coe_waveHom (d L q : ℕ) (α : ZMod q) : ⇑(waveHom d L q α) = (waveRule d L q α).F

theorem lin_rec_wave {R : Type*} (d L : ℕ) [NeZero L] (H T : Finset (Fin d → ZMod L))
    (hHT : Disjoint H T) (t : ℕ) (r : H → ZMod 2 × ZMod 2) (f : (T → ZMod 2 × ZMod 2) → R) :
    (∃ dec : (H → ZMod 2 × ZMod 2) → R, ∀ x : (Fin d → ZMod L) → ZMod 2 × ZMod 2,
        (∀ i (hi : i ∈ H), x i = r ⟨i, hi⟩) →
        dec (fun i : H =>
          (⇑(OIBridge.SecondOrderDrive.ruleDynamics (waveRule d L 2 1)).φ)^[t] x i) =
          f (fun i : T => x i)) ↔
      ∀ a a' : T → ZMod 2 × ZMod 2,
        linM (splitDyn (waveHom d L 2 1) H T hHT) t (a - a') ∈
          (linN (splitDyn (waveHom d L 2 1) H T hHT) t).range → f a = f a'
```

**Exact finite computation (plan §7(ii)).** `comp/linrec.py` builds the one-step matrix of the
wave rule over `ZMod 2` with `α = 1` on `(ZMod L)^d` in phase-space form, for `d ∈ {1, 2}` and
`L ∈ {2, 3, 4}` (`L = 2` the degenerate control), and computes, for `t ≤ 2 · period`, the exact
ranks over `ZMod 2` of `M_t` and `N_t` and `r_t = rank [M_t | N_t] − rank N_t`, the dimension of
the part of the target that LIN-REC says the holder records robustly. `period` is the order of the
one-step matrix. Regions: `H = {0}` with `T` the neighbour `e₀` or, where distinct, the site
`(⌊L/2⌋, 0, …)`; and, as a positive control, `T = {e₀}` with `H` every other site (no
environment), where `r_t = rank M_t`. A second, independent control simulates the update on every
initial state with the holder ready and counts the target classes the holder state can separate;
it agrees with `r_t` at every listed case except `(d, L) = (2, 4)`, where it was not run (state
space too large). Output (`comp/linrec.out`; each entry `t:rank M_t,rank N_t,r_t`):

    d=1 L=2 H={0}, T={e0} (neighbour) period=2
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:0,0,0 2:0,0,0 3:0,0,0 4:0,0,0
      control (direct simulation, class count): agrees [0, 0, 0, 0, 0]
    d=1 L=2 H=all sites but e0, T={e0} (no environment) period=2
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:0,0,0 2:0,0,0 3:0,0,0 4:0,0,0
      control (direct simulation, class count): agrees [0, 0, 0, 0, 0]
    d=1 L=3 H={0}, T={e0} (neighbour) period=6
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:1,1,0 2:2,2,0 3:1,1,0 4:2,2,0 5:1,1,0 6:0,0,0 7:1,1,0 8:2,2,0 9:1,1,0 10:2,2,0 11:1,1,0 12:0,0,0
      control (direct simulation, class count): agrees [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
    d=1 L=3 H=all sites but e0, T={e0} (no environment) period=6
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:1,0,1 2:2,0,2 3:1,0,1 4:2,0,2 5:1,0,1 6:0,0,0 7:1,0,1 8:2,0,2 9:1,0,1 10:2,0,2 11:1,0,1 12:0,0,0
      control (direct simulation, class count): agrees [0, 1, 2, 1, 2, 1, 0, 1, 2, 1, 2, 1, 0]
    d=1 L=4 H={0}, T={e0} (neighbour) period=4
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:1,1,0 2:2,2,0 3:1,1,0 4:0,0,0 5:1,1,0 6:2,2,0 7:1,1,0 8:0,0,0
      control (direct simulation, class count): agrees [0, 0, 0, 0, 0, 0, 0, 0, 0]
    d=1 L=4 H={0}, T={far} period=4
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:0,1,0 2:0,2,0 3:0,1,0 4:0,0,0 5:0,1,0 6:0,2,0 7:0,1,0 8:0,0,0
      control (direct simulation, class count): agrees [0, 0, 0, 0, 0, 0, 0, 0, 0]
    d=1 L=4 H=all sites but e0, T={e0} (no environment) period=4
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:1,0,1 2:2,0,2 3:1,0,1 4:0,0,0 5:1,0,1 6:2,0,2 7:1,0,1 8:0,0,0
      control (direct simulation, class count): agrees [0, 1, 2, 1, 0, 1, 2, 1, 0]
    d=2 L=2 H={0}, T={e0} (neighbour) period=2
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:0,0,0 2:0,0,0 3:0,0,0 4:0,0,0
      control (direct simulation, class count): agrees [0, 0, 0, 0, 0]
    d=2 L=2 H=all sites but e0, T={e0} (no environment) period=2
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:0,0,0 2:0,0,0 3:0,0,0 4:0,0,0
      control (direct simulation, class count): agrees [0, 0, 0, 0, 0]
    d=2 L=3 H={0}, T={e0} (neighbour) period=6
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:1,1,0 2:2,2,0 3:1,1,0 4:2,2,0 5:1,1,0 6:0,0,0 7:1,1,0 8:2,2,0 9:1,1,0 10:2,2,0 11:1,1,0 12:0,0,0
      control (direct simulation, class count): agrees [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
    d=2 L=3 H=all sites but e0, T={e0} (no environment) period=6
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:1,0,1 2:2,0,2 3:1,0,1 4:2,0,2 5:1,0,1 6:0,0,0 7:1,0,1 8:2,0,2 9:1,0,1 10:2,0,2 11:1,0,1 12:0,0,0
      control (direct simulation, class count): agrees [0, 1, 2, 1, 2, 1, 0, 1, 2, 1, 2, 1, 0]
    d=2 L=4 H={0}, T={e0} (neighbour) period=4
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:1,1,0 2:2,2,0 3:1,1,0 4:0,0,0 5:1,1,0 6:2,2,0 7:1,1,0 8:0,0,0
    d=2 L=4 H={0}, T={far} period=4
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:0,1,0 2:0,2,0 3:0,1,0 4:0,0,0 5:0,1,0 6:0,2,0 7:0,1,0 8:0,0,0
    d=2 L=4 H=all sites but e0, T={e0} (no environment) period=4
      t: rank M_t, rank N_t, r_t
      0:0,0,0 1:1,0,1 2:2,0,2 3:1,0,1 4:0,0,0 5:1,0,1 6:2,0,2 7:1,0,1 8:0,0,0

Reproduce with `python3 -I comp/linrec.py`.

**Correspondence with the kernel.** The script's coordinate `2k` is `(x k).1` and `2k + 1` is
`(x k).2` at site `k`. Its one-step rows set the new first component to the old second and the
new second to the sum of the second components over the `2d` axis neighbours, with multiplicity,
plus the old first. That is `leap (waveF d L 2 1)`: `waveF` with `α = 1` sums `c (i + dir p)`
over `p : Fin d × Bool`, `dir (k, true)` and `dir (k, false)` are the steps `+e_k` and `−e_k`,
and `−x = x` in `ZMod 2`. `splitDyn` conjugates that map by `regionSplit`, which only restricts
coordinates to `H`, `T` and the rest, so the script's `M_t` and `N_t` (holder rows and target or
environment columns of the `t`-th power) are the matrices of `linM (splitDyn (waveHom d L 2 1) H T
hHT) t` and `linN … t` in the coordinate bases, and `r_t` is the dimension of the quotient of
the target by the `K_t` of `lin_rec_wave`. The direct-simulation control codes the step
separately and agrees with `r_t` wherever it was run. This correspondence is stated, not
kernel-checked.

**Reading, conditional on ledger items (xiii), (viii) and (x).** At these sizes, for the holder `{0}` and the single-site targets computed (the neighbour `e₀`, and at `L = 4` the site `(⌊L/2⌋, 0, …)`), the holder with the environment free records no part of the target at any `t ≤ 2 · period` (`r_t = 0`), while with no environment the holder records up to both components; at `L = 2`
nothing reaches the holder. This is exact finite computation at the listed sizes only. No general
statement about single-site holders is made.

## 8. OF-3: registered signatures and evidence

Plan §5 requires OF-3's signatures in a stage report before they are built. They are registered
here as registered before any proof attempt; their labels are in section 1. The holder `V` carries the record, the reader `W` reads it
by one bijection `ψ` of `V × W`, and `w₀` is the reader's ready state. `HoldsRecord` is the kernel
file's definition.

```lean
variable {V A W Q : Type*}

-- OF-3.1
theorem ready_copy_iff [Fintype V] [Fintype W] [DecidableEq V] [DecidableEq W] (w₀ : W) :
    (∃ ψ : Equiv.Perm (V × W), (∀ v, (ψ (v, w₀)).1 = v) ∧
        HoldsRecord (⇑ψ) Prod.snd {s | s.2 = w₀} 1 Prod.fst) ↔
      Fintype.card V ≤ Fintype.card W

def readStage (φ : Equiv.Perm (V × A)) (t : ℕ) (ψ : Equiv.Perm (V × W)) :
    (V × A) × W → (V × A) × W :=
  fun s => (((ψ (((⇑φ)^[t] s.1).1, s.2)).1, ((⇑φ)^[t] s.1).2), (ψ (((⇑φ)^[t] s.1).1, s.2)).2)

-- OF-3.1, composite: the holder keeps its record and the reader acquires it
theorem copy_preserves_record (φ : Equiv.Perm (V × A)) (ψ : Equiv.Perm (V × W))
    (P : Set (V × A)) (t : ℕ) (q : V × A → Q) (w₀ : W)
    (hrec : HoldsRecord (⇑φ) Prod.fst P t q) (hkeep : ∀ v, (ψ (v, w₀)).1 = v)
    (hread : HoldsRecord (⇑ψ) Prod.snd {s | s.2 = w₀} 1 Prod.fst) :
    HoldsRecord (readStage φ t ψ) (fun s => s.1.1) {s | s.1 ∈ P ∧ s.2 = w₀} 1 (fun s => q s.1) ∧
      HoldsRecord (readStage φ t ψ) Prod.snd {s | s.1 ∈ P ∧ s.2 = w₀} 1 (fun s => q s.1)

-- OF-3.2
theorem unready_reader_no_record [Nonempty W] (ψ : Equiv.Perm (V × W))
    (hV : ∀ v w, (ψ (v, w)).1 = v) (t : ℕ) (q : V → Q) (hq : ∃ v v', q v ≠ q v') :
    ¬ HoldsRecord (⇑ψ) Prod.snd Set.univ t (q ∘ Prod.fst)

-- controls
def cnot : Equiv.Perm (Bool × Bool) :=
  ⟨fun s => (s.1, xor s.1 s.2), fun s => (s.1, xor s.1 s.2),
   by rintro ⟨v, w⟩; cases v <;> cases w <;> rfl, by rintro ⟨v, w⟩; cases v <;> cases w <;> rfl⟩

theorem control_cnot_copies :
    (∀ v, (cnot (v, false)).1 = v) ∧ HoldsRecord (⇑cnot) Prod.snd {s | s.2 = false} 1 Prod.fst

theorem control_reader_too_small (w₀ : Bool) :
    ¬ ∃ ψ : Equiv.Perm (Fin 3 × Bool), (∀ v, (ψ (v, w₀)).1 = v) ∧
        HoldsRecord (⇑ψ) Prod.snd {s | s.2 = w₀} 1 Prod.fst

theorem control_cnot_unready : ¬ HoldsRecord (⇑cnot) Prod.snd Set.univ 1 Prod.fst

theorem control_reader_swap :
    HoldsRecord (⇑(Equiv.prodComm Bool Bool)) Prod.snd Set.univ 1 Prod.fst
```

**Reformulation of OF-3.1 (plan §7, REFORMULATED).**
- Original: `ready_copy_iff` as registered above, without `[Nonempty V]`. REFUTED by the kernel
  counterexample `ready_copy_iff_counterexample` (PROVED):

  ```lean
  theorem ready_copy_iff_counterexample :
      Fintype.card Empty ≤ Fintype.card Unit ∧
        ¬ ∃ ψ : Equiv.Perm (Empty × Unit), (∀ v, (ψ (v, ())).1 = v) ∧
          HoldsRecord (⇑ψ) Prod.snd {s | s.2 = ()} 1 Prod.fst
  ```

  At `V = Empty`, `W = Unit` the right side `0 ≤ 1` holds, and the left side fails because a
  record needs a decoder `W → V` and no map `Unit → Empty` exists. The (→) direction holds for
  every `V`; only (←) fails, and only at an empty holder.
- Replacement: the registered statement with the one added instance argument `[Nonempty V]`,
  PROVED under the name `ready_copy_iff`:

  ```lean
  theorem ready_copy_iff [Fintype V] [Fintype W] [DecidableEq V] [DecidableEq W] [Nonempty V]
      (w₀ : W) :
      (∃ ψ : Equiv.Perm (V × W), (∀ v, (ψ (v, w₀)).1 = v) ∧
          HoldsRecord (⇑ψ) Prod.snd {s | s.2 = w₀} 1 Prod.fst) ↔
        Fintype.card V ≤ Fintype.card W
  ```

- Reason: `W` contains `w₀`, so a decoder `W → V` exists only when `V` is nonempty. The defect
  was found when the build of the registered statement failed, before any other OF-3 statement
  was built. The coordinating session approved the replacement before it was built; its approval
  of the registered signatures had also missed this case. Every other OF-3 statement is built
  exactly as registered.

**What each statement is (plan §4, OF-3).**
- `ready_copy_iff` (OF-3.1, replacement): for a nonempty holder, a ready reader can copy the
  holder's state without changing it iff `|V| ≤ |W|`.
- `copy_preserves_record` (OF-3.1): if the holder records `q` after `t` steps of `φ` and a ready
  reader then copies it without disturbance, the holder still records `q` and the reader records
  it too. Applying it again with a second ready reader gives repeated readout.
- `unready_reader_no_record` (OF-3.2): if the interaction leaves `V` unchanged for every reader
  state, no reader whose initial state is unconstrained determines any nonconstant function of
  `V`, at any time.
- "Further readouts are bounded by REC-CHAR applied to each reader" (plan §4) is
  `rec_char_necessary` with the reader as holder and the record as target. No new statement is
  registered for it.

**Controls.**
- `control_cnot_copies`: the controlled-not copies a bit into a ready reader without
  disturbance, checked from the definition (an instance of `ready_copy_iff` (←)).
- `control_reader_too_small`: a two-state reader cannot copy a three-state holder (the (→)
  direction discriminates).
- `control_cnot_unready`: the same controlled-not with the reader unconstrained records nothing,
  checked directly (an instance of OF-3.2).
- `control_reader_swap`: the swap, which disturbs `V`, does let an unconstrained reader record the
  holder; it shows that OF-3.2's hypothesis `hV` is used.

**Hypotheses, traced to the plan (§6).**

| Statement | Hypotheses | Plan source |
| --- | --- | --- |
| `ready_copy_iff` | H-prod (`V × W`), H-prep (ready reader `w₀`), H-bij (`ψ` a bijection), H-fin (`Fintype V`, `Fintype W`), `Nonempty V` (added by the reformulation; it excludes the empty holder, for which no decoder `W → V` exists and the registered statement is false) | §4 OF-3.1; §6; §7 REFORMULATED |
| `copy_preserves_record` | H-prod, H-prep (preparation `P` for the holder, ready reader), H-bij; no finiteness | §4 OF-3.1; §6 |
| `unready_reader_no_record` | H-prod, H-bij (surjectivity of `ψ` makes each fibre map onto `W`), `Nonempty W`; no finiteness; `hV` is OF-3.2's "leaves `V` unchanged"; the unconstrained reader is the preparation `Set.univ` | §4 OF-3.2; §6 |

`Nonempty W` excludes the vacuous case in which no initial state exists. `hq` makes the recorded
quantity nonconstant; for a two-valued record this is plan §4's "a two-valued record", and the
statement covers every nonconstant `q`.

**Scope.** OF-3.1 is the classical fact that a ready reader copies a classical record and leaves
it in place; the plan's contrast with OI-N1 (`OIBridge/PassiveObservation.lean`) is a contrast of
settings and is not a kernel statement here. OF-3 concerns the existence of bijections on a
declared carrier, under plan §8's physical scope.

**Computations.** Plan §7 names no finite computation for OF-3, and none was run.

## 9. Next

OF-4 to OF-6 are not started; they wait for the result review of OF-3. Measured against the
priority of capabilities that follow from the native update (`ruleDynamics`, `waveRule`,
`lin_rec_wave`) rather than from added observer hypotheses, OF-4 fits best: preparation is the
dual of recording, and under an additive update a region is prepared from a ready environment at
time `t` exactly when the region-to-region block of the `t`-step map vanishes (a paper
argument by the linearity used in LIN-REC, not kernel-checked), a block that `splitDyn` already
exposes, so OF-4.2 and OF-4.3 can be posed for the `waveRule` instance itself
(conditional, as there, on ledger items (xiii), (viii) and (x)) rather than for an arbitrary
bijection. OF-5 fits worst: OF-5.1 and OF-5.2 concern arbitrary families of permutations, which
are added constructions, and only OF-5.3's cone bound is native, where `eq_of_not_reads` already
supplies it. OF-6.1 and OF-6.2 are counting corollaries of REC-CHAR and are likely CONFIRMING, and
OF-6.3 is done. The most likely NEW result is therefore OF-4 on the native update: whether the
reversible `waveRule` on a finite torus can prepare a region at all, and at which times, is not
fixed by counting or by any result on `main`. Posing it natively needs registered signatures and
approval, since plan §4 states OF-4.3 for one fixed but arbitrary `φ`. This is an assessment, not
a result.

## 10. Provenance

- The reviewer's enumerations `probe/rec.py` and `probe/recE.py` (plan review 1, off `main`) are
  superseded as evidence for REC-CHAR and REC-CHAR-E by the kernel proofs. They remain provenance
  only, and no claim rests on them. Plan §7(iii)'s re-run is therefore not needed for any claim
  and was not run.
- An earlier draft of `comp/persist.py` capped times at `N + 1` and under-reported windows; it
  was replaced before any claim used it.
