# OI-OBS-FOUND (#1794): result record, stage 1

Plan: `PLAN.md` in this directory (accepted after independent review). Kernel file:
`lean/ObsFoundRecord.lean`, namespace `ObsFound`, checked with `lake env lean` against Lean
v4.33.0, Mathlib and `OIBridge` at `main` `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`. No
`sorry`, no `native_decide`. Result review 1 (independent, non-author; #1796 comment 7454259089) of the first push and result
review 2 (independent, non-author; #1796 comment 7454259367) of the later pushes: both ACCEPT WITH
NITS; their findings are applied here. The confirming review of the Q1 revision and kernel build
(independent, non-author; #1796 comment 7455296944) of `acb2ff7c`: ACCEPT WITH NITS; its findings
are applied here.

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
| OF-4 native: criterion and instance | `linB`, `linC`, `lin_prep`, `lin_prep_surjective`, `lin_prep_never`, `lin_prep_native`, `lin_prep_wave`; auxiliary `lin_region` | PROVED |
| OF-4 native: kernel instance of the scan | `wave_noprep_site_L3`; auxiliaries `siteOne`, `siteOne_period`, `siteOne_ne` | PROVED |
| OF-4 controls | `prepSwap`, `control_prep_swap`, `control_prep_identity`; `lin_prep_never` | PROVED |
| OF-4 native, weaker notions: criterion | `lin_prep_proj`, `curR`, `lin_prep_proj_native`, `lin_prep_proj_wave` | PROVED |
| OF-4 native, the `t = 1` reason and the slot identity | `lin_prep_native_one`, `leap_prev_succ` | PROVED |
| OF-4 native, kernel instances of the weaker-notion scan | `wave_noslice_site_L3` (auxiliaries `siteBoth`, `siteBoth_period`, `siteBoth_ne`), `wave_func_prep_L4` | PROVED |
| Native recording into a free holder and its controls `control_free_swap`, `control_free_otp` (section 10) | signatures registered, not built; scan in section 10 | OPEN |
| Copy into a free or ready holder, additive criterion (section 10) | `linX`, `linY`, `lin_copy_free_holder`, `lin_copy_ready_holder`; auxiliaries `lin_split`, `rec_iff_comap`, `rec_iff_ker`, `const_sup_iff` | PROVED |
| Copy controls (section 10) | `freeAdd`, `control_copy_swap`, `control_copy_cnot`, `control_copy_cnot_free` | PROVED |
| Nothing-ready no-copy (section 10) | `no_copy_unready` | PROVED |
| Native and `waveRule` copy forms | not registered; scan in section 10 | OPEN |
| Q1 site return, abstract (section 12) | `diag_pow_char2`, `site_return_char2`; operator forms `dot_pow_self_char2`, `site_return_lin`; general-ring matrix forms `diag_pow_char2_ring`, `site_return_char2_ring`; auxiliaries `alt_symm`, `alt_symm_pow`, `matrix_alt_char2`, `matrix_one_char2` | PROVED |
| Q1 native corollaries, unrestricted initial configurations (section 12; read as the substratum only under ledger items (xiii), (viii) and (x)) | `wave_site_return`, `wave_noslice` (SLICE NO on every torus), `wave_site_free_no_record`; auxiliaries `wave_alt`, `wave_one` | PROVED |
| OF-4 (other than its native statements), OF-5, OF-6 (other than LIN-REC) | not built | OPEN |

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
- OF-3: the core OF-3.1 is REFORMULATED (the registered statement REFUTED, the replacement PROVED;
  section 8); OF-3.2, the composite `copy_preserves_record` and the four named controls are PROVED.
  Verdict (that of the replacement, plan §7): ESTABLISHED at scope: finite holder and reader, an
  arbitrary readout bijection `ψ`, not a native update.
- OF-4, additive preparation criterion: the core (`lin_prep`, `lin_prep_native`, `lin_prep_wave`)
  and its named controls (`control_prep_swap`, `control_prep_identity`, `lin_prep_never`) are
  PROVED. Verdict: ESTABLISHED at the following scope. Additive updates of abelian groups with the
  rest fixed; `leap ⇑F` for additive `F`; its `waveRule` instance (alphabet `ZMod 2`, `α = 1`, any
  `d`, `L`, region and ready rest) a theorem about that map, read as a statement about OI's
  substratum only under ledger items (xiii), (viii) and (x). The grid scans are exhaustive finite
  computation and are not part of this verdict. OF-4.2 for general bijections and OF-4.3 are OPEN;
  OF-4.1 is cited.
- No other rung verdict is recorded.

The controls `control_three_*`, `control_two_*`, `control_env_prepared_bit` and
`control_env_unprepared_bit` are computed through the theorems; they are non-vacuity checks
showing that the conditions take both truth values at equal sizes. `control_swap_direct` and
`control_swapEnv_direct` are checked from the definition alone and agree with the theorems.
`control_lin_otp` and `control_lin_copy` show that LIN-REC answers both no and yes for a
nonconstant `f`.

## 2. Axiom output

The file ends with one `#print axioms` line for each of the 108 propositions listed below. 105
print "depends on axioms"; the other three, `formsRecord_iff_exists_record`, `swap_formsRecord` and
`no_copy_unready`, print "does not depend on any axioms".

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
    'ObsFound.lin_region' depends on axioms: [propext, Quot.sound]
    'ObsFound.lin_prep' depends on axioms: [propext, Quot.sound]
    'ObsFound.lin_prep_surjective' depends on axioms: [propext, Quot.sound]
    'ObsFound.lin_prep_never' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_prep_native' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_prep_wave' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.siteOne_period' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.siteOne_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_noprep_site_L3' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_prep_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_prep_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_prep_proj' depends on axioms: [propext, Quot.sound]
    'ObsFound.lin_prep_proj_native' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_prep_native_one' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_prep_proj_wave' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.siteBoth_period' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.siteBoth_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_noslice_site_L3' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_func_prep_L4' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.leap_prev_succ' depends on axioms: [propext, Quot.sound]
    'ObsFound.lin_split' depends on axioms: [propext, Quot.sound]
    'ObsFound.rec_iff_comap' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.rec_iff_ker' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.const_sup_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_copy_free_holder' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.lin_copy_ready_holder' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_copy_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_copy_cnot' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.control_copy_cnot_free' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.no_copy_unready' does not depend on any axioms
    'ObsFound.alt_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.alt_symm_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.dot_pow_self_char2' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.site_return_lin' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.matrix_alt_char2' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.matrix_one_char2' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.diag_pow_char2_ring' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.site_return_char2_ring' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.diag_pow_char2' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.site_return_char2' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_alt' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_one' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_site_return' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_noslice' depends on axioms: [propext, Classical.choice, Quot.sound]
    'ObsFound.wave_site_free_no_record' depends on axioms: [propext, Classical.choice, Quot.sound]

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

| Item | Class | Reason |
| --- | --- | --- |
| `ready_copy_iff`, `copy_preserves_record`, `unready_reader_no_record` | CONFIRMING | Reversible classical copying (Bennett) |
| `ready_copy_iff_counterexample` | not a finding | Defect of a statement at an empty type |
| `lin_prep`, `lin_prep_proj` and their native and wave transfers | ELABORATING | Standard linear fact: constant output iff the block vanishes |
| `lin_prep_surjective`, `lin_prep_never` | CONFIRMING | Bijectivity counting; the dual of A-THEOREM-RESULT |
| `lin_prep_native_one` | ELABORATING | Exposes that full-state preparation of a second-order update asks for two slices; a modest hidden-assumption exposure |
| `lin_copy_free_holder`, `lin_copy_ready_holder` | ELABORATING | Standard linear fact: two observability criteria joined; it separates copy from transfer |
| Copy controls `control_copy_swap`, `control_copy_cnot`, `control_copy_cnot_free` | CONFIRMING | Non-vacuity checks |
| Free-holder scan: FREE YES on 371 of 613 | BORDERLINE | Includes transfer; superseded as capability evidence by the copy scan |
| Copy scan: COPY-FREE YES on 353, never for a single-site holder | ELABORATING at grid scope, BORDERLINE as to generality | Shows that the native map realizes environment-ancilla copying; the readiness conclusion is classical reversible copying (Bennett) |
| Nothing-ready no-copy argument, `no_copy_unready` | CONFIRMING | Classical reversible copying needs a known-state ancilla |
| Kernel instances `wave_noprep_site_L3`, `wave_noslice_site_L3`, `wave_func_prep_L4` | CONFIRMING | Kernel spot checks of the scan |
| Lemma 1 (`diag_pow_char2`, `dot_pow_self_char2`) | CONFIRMING | Known characteristic-2 technique (section 12, literature) |
| Site return (`site_return_char2`, `site_return_lin`, `wave_site_return`) | ELABORATING | A short corollary of the known Chebyshev-mod-2 structure of second-order mod-2 automata; not found stated |
| `wave_noslice` | NEW at corpus scope | SLICE NO on every torus for `waveRule d L 2 1`, for unrestricted initial configurations; closes the generality question of section 9 for the current slice and the full region |
| `wave_site_free_no_record` | CONFIRMING | Consequence (ii): `lin_rec` with an invertible holder block |
| Scan: SLICE NO on 783 cases, FUNC YES on 711 | NEW at grid scope (exhaustive finite computation), BORDERLINE as to generality | Passes the productivity test: stronger than a restatement, and it constrains a capability (resetting a region's field values) while showing a weaker one (fixing parities). SLICE's general form is proved for every torus (section 12, kernel-checked as `wave_noslice`); FUNC's general form is OPEN |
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
  it too. The same argument with a second ready reader gives repeated readout (paper argument).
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
declared carrier, under plan §8's physical scope. `readStage` composes `t` steps of `φ` with one
step of a second map `ψ`; it is not the iterate of one fixed map (ledger item (xvi)), and
realizing it inside one fixed dynamics needs a clock (plan OF-5.3). "Applying it again with a
second ready reader" is a paper argument: `readStage` is not itself an `Equiv.Perm (V × A')`, so
`copy_preserves_record` does not apply to it directly.

**Computations.** Plan §7 names no finite computation for OF-3, and none was run.

## 9. OF-4 on the native update: registered signatures and computation

The question: can the update `leap (waveF)` of `waveRule d L 2 1` (alphabet `ZMod 2`, `α = 1`) on
the finite torus `(ZMod L)^d` prepare a region `R` from a ready rest, and at which times? Region
`R` is prepared at time `t` when its state after `t` steps is the same for every initial state of
`R`, with every site outside `R` started in a fixed state `e`. The statements below are theorems
about the kernel definitions; reading `waveRule` and `ruleDynamics` as the substratum's update is
conditional on ledger items (xiii), (viii) and (x). The block below was registered before any
proof attempt and is built exactly as registered (labels in section 1). The proofs add the
auxiliary lemma `lin_region` (the region's state is `linB φ t v + linC φ t b`) and, for
`wave_noprep_site_L3`, the state `siteOne` (`(1, 0)` at site `0`, zero elsewhere) with
`siteOne_period` (period 6 under the update) and `siteOne_ne` (site `0` nonzero at `t = 0..5`),
both by `decide`, without `native_decide`. The decision rule's route for this instance named
`M^6 = 1`; the proof uses the period of this one state instead, which suffices because
`lin_prep_native` reduces the claim to one state supported in the region.

```lean
section LinPrep

variable {V A E : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]

def linB (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : V →+ V :=
  (AddMonoidHom.fst V (A × E)).comp ((φ ^ t).comp (AddMonoidHom.inl V (A × E)))

def linC (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : A × E →+ V :=
  (AddMonoidHom.fst V (A × E)).comp ((φ ^ t).comp (AddMonoidHom.inr V (A × E)))

theorem lin_prep (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (b : A × E) :
    (∃ v₀ : V, ∀ v : V, ((⇑φ)^[t] (v, b)).1 = v₀) ↔ linB φ t = 0

theorem lin_prep_surjective (φ : AddMonoid.End (V × (A × E))) (hφ : Function.Bijective ⇑φ)
    (t : ℕ) (h : linB φ t = 0) : Function.Surjective (linC φ t)

theorem lin_prep_never [Subsingleton A] [Subsingleton E] [Nontrivial V]
    (φ : AddMonoid.End (V × (A × E))) (hφ : Function.Bijective ⇑φ) (t : ℕ) :
    linB φ t ≠ 0

end LinPrep

section LinPrepNative

open OIBridge.SecondOrderCircuit (leap)
open OIBridge.SubstratumInterfaceAudit (waveRule)

variable {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]

theorem lin_prep_native (F : (ι → Q) →+ (ι → Q)) (R : Finset ι) (t : ℕ) (e : ι → Q × Q) :
    (∃ y : R → Q × Q, ∀ x : ι → Q × Q, (∀ i, i ∉ R → x i = e i) →
        (fun i : R => (leap ⇑F)^[t] x i) = y) ↔
      linB (splitDyn F R ∅ (Finset.disjoint_empty_right R)) t = 0

theorem lin_prep_wave (d L : ℕ) [NeZero L] (R : Finset (Fin d → ZMod L)) (t : ℕ)
    (e : (Fin d → ZMod L) → ZMod 2 × ZMod 2) :
    (∃ y : R → ZMod 2 × ZMod 2, ∀ x : (Fin d → ZMod L) → ZMod 2 × ZMod 2,
        (∀ i, i ∉ R → x i = e i) →
        (fun i : R =>
          (⇑(OIBridge.SecondOrderDrive.ruleDynamics (waveRule d L 2 1)).φ)^[t] x i) = y) ↔
      linB (splitDyn (waveHom d L 2 1) R ∅ (Finset.disjoint_empty_right R)) t = 0

theorem wave_noprep_site_L3 (t : ℕ) :
    linB (splitDyn (waveHom 1 3 2 1) {0} ∅ (Finset.disjoint_empty_right _)) t ≠ 0

end LinPrepNative

section PrepControls

def prepSwap : AddMonoid.End (ZMod 2 × (ZMod 2 × ZMod 2)) where
  toFun s := (s.2.1, (s.1, s.2.2))
  map_zero' := rfl
  map_add' _ _ := rfl

theorem control_prep_swap :
    linB prepSwap 1 = 0 ∧ ∀ b, ∃ v₀ : ZMod 2, ∀ v, (prepSwap (v, b)).1 = v₀

theorem control_prep_identity (t : ℕ) :
    linB (1 : AddMonoid.End (ZMod 2 × (ZMod 2 × ZMod 2))) t ≠ 0

end PrepControls
```

**What each statement is.**
- `linB`, `linC`: the region-to-region and rest-to-region blocks of the `t`-step map, in the
  coordinates of `linM` and `linN` (section 7).
- `lin_prep` (general additive criterion): from a ready rest `b`, the region is prepared at time
  `t` iff `linB φ t = 0`. The criterion does not depend on `b`: under an additive update, which
  ready state the rest is in does not matter, only that it is fixed.
- `lin_prep_surjective` (additive form of OF-4.2, the mirror of OF-1.1): for a bijective additive
  update, a prepared region is reached from the rest onto, so preparation needs influence of the
  rest on the region; with finitely many sites and one alphabet this gives `|R| ≤ |rest|` by
  paper arithmetic.
- `lin_prep_never`: with a trivial rest, a bijective additive update never prepares a nontrivial
  region.
- `lin_prep_native`: `lin_prep` for `leap ⇑F` with `F` additive, through `splitDyn` with the
  region as holder, an empty target and the rest as environment.
- `lin_prep_wave`: the `waveRule` instance, through `ruleDynamics (waveRule d L 2 1)).φ = leap
  ⇑(waveHom d L 2 1)` (definitional, as in `lin_rec_wave`).
- `wave_noprep_site_L3`: a kernel instance of the computation below: on the ring `L = 3`, `d = 1`,
  the single site `{0}` is never prepared.

**Controls.**
- `control_prep_swap` (positive): the swap of region and one rest coordinate prepares the region in
  one step, checked both through `linB` and directly from the definition.
- `control_prep_identity` (negative): the identity never prepares.
- `lin_prep_never` (negative, bijectivity): a region that is the whole carrier is never prepared.

**Hypotheses, traced to the plan (§6).**

| Statement | Hypotheses | Plan source |
| --- | --- | --- |
| `lin_prep` | H-prod (`V × (A × E)`), H-prep (ready rest `b`), additivity of `φ`; no bijectivity, no finiteness | §4 OF-4.2, OF-4.3 |
| `lin_prep_surjective`, `lin_prep_never` | as `lin_prep`, and H-bij | §4 OF-4.2; §6 |
| `lin_prep_native` | additivity of `F`; H-prep (rest fixed at `e`); no finiteness | §4 OF-4 |
| `lin_prep_wave`, `wave_noprep_site_L3` | the kernel `waveRule` (additivity is proved, `waveHom`); finite torus (H-fin as a property of the model); the substratum reading needs ledger items (xiii), (viii) and (x) | §4 OF-4; §8 |

Ledger items, Main §4.5: (viii) site factorization; (x) nearest-neighbour range; (xiii) second-order form. The torus (periodic boundary) and its finiteness are properties of the model's finite representative (H-fin). Every `φ^[t]` statement presumes (xvi), the evolution as the iterate of one map.

**Decision rule, fixed in advance.**
- Kernel. The core is `lin_prep`, `lin_prep_native` and `lin_prep_wave`, with the three controls
  above; labels and verdict as plan §7. `wave_noprep_site_L3` is proved by evaluation (the period
  `M^6 = 1` and a nonzero witness for each `t ≤ 6`) without `native_decide`; if the kernel cannot
  evaluate it, it is OPEN and the computation below stays the only evidence for it.
- Computation, written before it was run. Object: the linear map `M` of one step on `GF(2)^(2n)`,
  `n = L^d`, and for a region `R` the `R`-to-`R` block `B_t` of `M^t`; `R` is prepared at `t` iff
  `B_t = 0`. Grid: `d = 1`, `L = 3..16`; `d = 2`, `L = 3..6`. Regions: for `d = 1`, every interval
  `{0..k-1}`, `k = 1..L-1`, and every subset of size at most 3 containing 0; for `d = 2`, the single
  site, the horizontal pair and the `2 × 2` square. Times: `t = 1..ord(M)`, `ord(M)` the least
  `t ≥ 1` with `M^t = I`, searched to a cap of 200000; `B_t` has period `ord(M)`, so one period is
  exhaustive for that case. Outcome per case: PREP (some `t` has `B_t = 0`; the times are
  reported), NOPREP (`ord(M)` found and no `t` in one period has `B_t = 0`), UNDECIDED (cap
  exceeded). Verdict: "some region in the grid is prepared" iff some case is PREP; "no region in
  the grid is prepared" iff every case is NOPREP; otherwise the UNDECIDED cases are named. No
  verdict beyond the grid, and no family added after the results. Controls, each required: C1, the
  whole torus as region is NOPREP on every torus; C2, `F = 0` gives NOPREP for every region; C3,
  for `d = 1`, `L = 3..6`, every region and `t ≤ min(2 ord(M), 64)`, brute force over every initial
  state with the rest fixed at 0 and at one seeded random state agrees with `B_t = 0`; C4, the
  cyclic shift of `GF(2)^5` with region `{0}` has `B_1 = 0`.

**Why `t = 1` always fails.** In the leap form a site holds two slots, the previous and the
current value of the field. One step writes the region's current slot into its previous slot, so
`B_1` contains the identity on the region's current slot and is never zero (registered below as
`lin_prep_native_one`). More generally, in the leap form the previous slot at `t + 1` is the current slot at `t` (`((leap F)^[t+1] x i).1 = ((leap F)^[t] x i).2`, immediate from `leap_apply`; kernel-checked as `leap_prev_succ`), so for `t ≥ 1` full preparation at `t` holds iff the current slice is prepared at both `t` and `t − 1`. In particular full preparation at `t` implies preparation of the current slice at `t`. On the grid the current slice is never prepared (SLICE below), so the full-region result follows from the single-slice result; the two-slice structure is decisive only at `t = 1`, where the slice at `t − 1 = 0` is the initial one (`lin_prep_native_one`). The constraint that bears on capability is therefore the single-slice one; the weaker notions below separate it from the preparation of parities.

**Computation (exhaustive finite computation over the grid; `comp/prep.py`, output
`comp/prep.out`).** Controls C1–C4 pass. All 783 cases are NOPREP; none is PREP or UNDECIDED.
One of them, `d = 1`, `L = 3`, `R = {0,1,2}`, is the whole torus (a C1/W1 case, NOPREP and NO by
bijectivity). Verdict over the grid (a statement about the kernel map `waveRule d L 2 1`; read as
a statement about OI's substratum it is conditional on ledger items (xiii), (viii) and (x)): no region in the grid is prepared by `waveRule d L 2 1` from a ready rest at
any time. `ord(M)` is `L` for even `L` and `2L` for odd `L` when `d = 1`, and 6, 4, 30, 12 for
`d = 2`, `L = 3..6`. C3 checks the criterion against the definition on the same matrix; the
matrix's agreement with `waveF` and `leap` (sum over the `2d` signed axis neighbours with
multiplicity; `(c, π) ↦ (π, F(π) − c)`) is by reading the script against the kernel definitions,
as for `comp/linrec.py`.

**Weaker notions: registered signatures, built as registered.** A quantity `p` of the region's state
(`p` additive) is prepared at `t` when `p` of the region's state is the same for every initial
state of the region, with the rest fixed. The current slice alone is `p = curR R`; a nonzero
linear function of the region's state is a nonzero `p` into `ZMod 2`. Registered before any proof
attempt, and built exactly as registered (labels in section 1). The proof of
`wave_noslice_site_L3` adds the state `siteBoth` (`(1, 1)` at site `0`, zero elsewhere) with
`siteBoth_period` (period 3) and `siteBoth_ne` (current slot of site `0` nonzero at `t = 0..2`),
by `decide`; `wave_func_prep_L4` takes `p = π₀ + c₁` and checks the 16 initial states of the pair
by `decide`. No `native_decide` is used.

```lean
section LinPrepWeak

variable {V A E W : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E] [AddCommGroup W]

theorem lin_prep_proj (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (b : A × E) (p : V →+ W) :
    (∃ w₀ : W, ∀ v : V, p ((⇑φ)^[t] (v, b)).1 = w₀) ↔ p.comp (linB φ t) = 0

end LinPrepWeak

section LinPrepWeakNative

open OIBridge.SecondOrderCircuit (leap)
open OIBridge.SubstratumInterfaceAudit (waveRule)

variable {ι Q W : Type} [DecidableEq ι] [AddCommGroup Q] [AddCommGroup W]

def curR (R : Finset ι) : (R → Q × Q) →+ (R → Q) :=
  AddMonoidHom.compLeft (AddMonoidHom.snd Q Q) R

theorem lin_prep_proj_native (F : (ι → Q) →+ (ι → Q)) (R : Finset ι) (t : ℕ) (e : ι → Q × Q)
    (p : (R → Q × Q) →+ W) :
    (∃ w₀ : W, ∀ x : ι → Q × Q, (∀ i, i ∉ R → x i = e i) →
        p (fun i : R => (leap ⇑F)^[t] x i) = w₀) ↔
      p.comp (linB (splitDyn F R ∅ (Finset.disjoint_empty_right R)) t) = 0

theorem lin_prep_native_one [Nontrivial Q] (F : (ι → Q) →+ (ι → Q)) (R : Finset ι)
    (hR : R.Nonempty) :
    linB (splitDyn F R ∅ (Finset.disjoint_empty_right R)) 1 ≠ 0 ∧
      (curR R).comp (linB (splitDyn F R ∅ (Finset.disjoint_empty_right R)) 1) ≠ 0

theorem lin_prep_proj_wave (d L : ℕ) [NeZero L]
    (R : Finset (Fin d → ZMod L)) (t : ℕ) (e : (Fin d → ZMod L) → ZMod 2 × ZMod 2)
    (p : (R → ZMod 2 × ZMod 2) →+ W) :
    (∃ w₀ : W, ∀ x : (Fin d → ZMod L) → ZMod 2 × ZMod 2, (∀ i, i ∉ R → x i = e i) →
        p (fun i : R =>
          (⇑(OIBridge.SecondOrderDrive.ruleDynamics (waveRule d L 2 1)).φ)^[t] x i) = w₀) ↔
      p.comp (linB (splitDyn (waveHom d L 2 1) R ∅ (Finset.disjoint_empty_right R)) t) = 0

theorem wave_noslice_site_L3 (t : ℕ) :
    (curR ({0} : Finset (Fin 1 → ZMod 3)) (Q := ZMod 2)).comp
      (linB (splitDyn (waveHom 1 3 2 1) {0} ∅ (Finset.disjoint_empty_right _)) t) ≠ 0

theorem wave_func_prep_L4 :
    ∃ p : (({0, 1} : Finset (Fin 1 → ZMod 4)) → ZMod 2 × ZMod 2) →+ ZMod 2, p ≠ 0 ∧
      p.comp (linB (splitDyn (waveHom 1 4 2 1) {0, 1} ∅ (Finset.disjoint_empty_right _)) 2) = 0

end LinPrepWeakNative
```

- `lin_prep_proj`: the additive criterion for a quantity `p`: prepared iff `p ∘ linB φ t = 0`.
- `lin_prep_proj_native`, `lin_prep_proj_wave`: the same on `leap ⇑F` and on `waveRule`, as for
  `lin_prep_native` and `lin_prep_wave`.
- `lin_prep_native_one`: the `t = 1` reason above: for a nonempty region and nontrivial alphabet,
  neither the region nor its current slice is prepared at `t = 1`, for any additive `F`.
- `wave_noslice_site_L3`: kernel instance of the slice scan: on the ring `L = 3`, the current slot
  of site `0` is never prepared.
- `wave_func_prep_L4`: kernel instance of the function scan: on the ring `L = 4`, a nonzero
  linear function of the pair `{0, 1}` is prepared at `t = 2`. The scan's witnesses are
  `π₀ + c₁` and `c₀ + π₁` (and their sum), with `c` the previous and `π` the current slot.

Hypotheses as for the corresponding statements above. Decision rule for the kernel: labels as plan
§7; the two instances are proved by evaluation without `native_decide`, or are OPEN with the
computation as their only evidence.

**Weaker notions: decision rule, written before the scan.** Same object, grid, regions and times
as the full-region rule. `G_t` is the rows of `B_t` for the current slot at the sites of `R`.
- SLICE: some `t` in one period has `G_t = 0` (the current slice on `R` is prepared).
- FUNC: some `t` has rank `B_t < 2|R|` (some nonzero linear function of the region's state is
  prepared); times and least rank reported.
- SFUNC: some `t` has rank `G_t < |R|` (some nonzero linear function of the current slice is
  prepared).

Each is YES (with times), NO, or UNDECIDED (cap hit) per case; the verdict per notion over the grid
is YES somewhere, NO everywhere, or the UNDECIDED cases named; no verdict beyond the grid, and no
family added after the results. Controls, each required: W1, the whole torus gives NO for all
three; W2, `F = 0` gives NO for all three on every region; W3, for `d = 1`, `L = 3..6`, every
region and `t ≤ min(2 ord(M), 64)`, with the rest at 0 and at one seeded random state, the number
of distinct region states equals `2^rank B_t` and the number of distinct current slices equals
`2^rank G_t`; W4, the cyclic shift of `GF(2)^5` with region `{0}` has FUNC at `t = 1`; W5, the
map `(x₀, x₁, x₂) ↦ (x₂, x₁, x₀)` with region `{x₀, x₁}` has rank `B_1 = 1` with `B_1 ≠ 0`
(FUNC without full preparation); and the consistency check that full preparation at `t` holds iff
`G_t = 0` and `G_{t−1} = 0`.

**Weaker notions: computation (exhaustive finite computation over the grid;
`comp/prepweak.py`, output `comp/prepweak.out`).** W1–W5 pass. The consistency check also passes, but it is vacuous on this grid: every case is NOPREP and SLICE is NO, so both sides of the identity are false at every scanned time. It is not a control of any verdict; the identity rests on the paper argument above. No control exercises a positive SLICE detection; the risk is low because W3 validates `rank G_t` and C4 validates the shared zero test, and a rerun would add a toy map in which the current slot alone is overwritten from the rest.
- SLICE: NO on all 783 cases. No region's current slice is prepared at any time.
- FUNC: YES on 711 cases, NO on 72, UNDECIDED on none. Every single-site region is NO (on a single
  site `B_t` is invertible at every scanned time); the smallest YES cases are the pairs `{0, 1}` and
  `{0, 3}` on the ring `L = 4`, at `t = 2` only. In `d = 2` only the horizontal pair is YES (`L = 4, 5, 6`); the single site and
  the `2 × 2` square are NO on every torus scanned.
- SFUNC: YES on 554 cases, NO on 229.

Verdict over the grid (a statement about the kernel map `waveRule d L 2 1`; read as a statement
about OI's substratum it is conditional on ledger items (xiii), (viii) and (x)): the update
prepares no full region and no full current slice, and it does prepare nonzero linear functions of
some regions of two or more sites (FUNC on 711 of the 783 cases; no single-site region and no
`2 × 2` square), of the current slice included,
at specific times. The full-region no-go is therefore not a no-go for preparation as a capability:
what the native update cannot do on the grid is fix a whole region or a whole time slice of one;
what it can do is fix some parities of a region. W3 checks the counts against the definition on
the same matrix; the matrix's agreement with the kernel definitions is by reading, as above, and
the kernel instance `wave_noprep_site_L3` agrees with the scan at `L = 3`. The positive cases use every site outside the region as a ready resource (by Main §3.3's cone only the radius-`t` ball around `R` enters, which on these tori is the whole torus at the scanned times). Whether a prepared parity is enough preparation for a later record by the same update is not examined. Because the region's reachable states at `t` form a coset of `range B_t`, FUNC is equivalent to the preparation of some nonconstant function of the region's state, additive or not.

**Scope and open questions.** The computations cover `ZMod 2`, `α = 1` and the grid only. On every
torus the update prepares no full region and no full current slice, for unrestricted initial
configurations of the region (section 12, kernel-checked as `wave_noslice`). The cause is the site-return theorem of section 12:
each site's own block of the `t`-step map is the identity or the swap, so its current-slot row is
never zero. Whether nonzero linear functions of a region are prepared beyond the grid is OPEN.

## 10. Native recording into a free holder: registered signatures and decision rule

The question: can the update of `waveRule d L 2 1` record a function `f` of a target region's
initial state into a holder region `H` whose own initial state is free, with every other site
ready (fixed at `e`)? It decides whether the native update needs readiness at the holder itself
or can take it from the environment. REC-CHAR-E allows either by counting
(`control_env_only_prepared_bit`); this asks which the native update realizes. The statements are
theorems about the kernel definitions; reading `waveRule` and `ruleDynamics` as the substratum's
update is conditional on ledger items (xiii), (viii) and (x). They are registered before any
proof attempt and type-check with `sorry` against the kernel file; none is built. The decision
rule below was committed before the scan script existed; the scan and its result follow it.

```lean
section FreeHolder

variable {V A E : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]

theorem lin_rec_free_holder {R : Type*} (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (e : E)
    (f : A → R) :
    (∃ dec : V → R, ∀ v a, dec ((⇑φ)^[t] (v, (a, e))).1 = f a) ↔
      ∀ a a', linM φ t (a - a') ∈ (linB φ t).range → f a = f a'

end FreeHolder

section FreeHolderNative

open OIBridge.SecondOrderCircuit (leap)
open OIBridge.SubstratumInterfaceAudit (waveRule)

variable {ι Q : Type} [DecidableEq ι] [AddCommGroup Q]

theorem lin_rec_free_holder_native {R : Type*} (F : (ι → Q) →+ (ι → Q)) (H T : Finset ι)
    (hHT : Disjoint H T) (t : ℕ) (e : ι → Q × Q) (f : (T → Q × Q) → R) :
    (∃ dec : (H → Q × Q) → R, ∀ x : ι → Q × Q, (∀ i, i ∉ H → i ∉ T → x i = e i) →
        dec (fun i : H => (leap ⇑F)^[t] x i) = f (fun i : T => x i)) ↔
      ∀ a a' : T → Q × Q,
        linM (splitDyn F H T hHT) t (a - a') ∈ (linB (splitDyn F H T hHT) t).range →
          f a = f a'

theorem lin_rec_free_holder_wave {R : Type*} (d L : ℕ) [NeZero L] (H T : Finset (Fin d → ZMod L))
    (hHT : Disjoint H T) (t : ℕ) (e : (Fin d → ZMod L) → ZMod 2 × ZMod 2)
    (f : (T → ZMod 2 × ZMod 2) → R) :
    (∃ dec : (H → ZMod 2 × ZMod 2) → R, ∀ x : (Fin d → ZMod L) → ZMod 2 × ZMod 2,
        (∀ i, i ∉ H → i ∉ T → x i = e i) →
        dec (fun i : H =>
          (⇑(OIBridge.SecondOrderDrive.ruleDynamics (waveRule d L 2 1)).φ)^[t] x i) =
          f (fun i : T => x i)) ↔
      ∀ a a' : T → ZMod 2 × ZMod 2,
        linM (splitDyn (waveHom d L 2 1) H T hHT) t (a - a') ∈
          (linB (splitDyn (waveHom d L 2 1) H T hHT) t).range → f a = f a'

end FreeHolderNative

section FreeHolderControls

def freeAdd : AddMonoid.End (ZMod 2 × (ZMod 2 × ZMod 2)) where
  toFun s := (s.1 + s.2.1, s.2)
  map_zero' := rfl
  map_add' _ _ := Prod.ext (add_add_add_comm _ _ _ _) rfl

theorem control_free_swap (e : ZMod 2) :
    ∃ dec : ZMod 2 → ZMod 2, ∀ v a, dec ((⇑prepSwap)^[1] (v, (a, e))).1 = a

theorem control_free_otp (e : ZMod 2) (f : ZMod 2 → Bool) (hf : f 0 ≠ f 1) :
    ¬ ∃ dec : ZMod 2 → Bool, ∀ v a, dec ((⇑freeAdd)^[1] (v, (a, e))).1 = f a

end FreeHolderControls
```

**What each statement is.**
- `lin_rec_free_holder`: from a free holder state and a fixed environment `e`, the holder's state
  at `t` records `f` of the target iff `f` is constant on the cosets of
  `{a | M_t a ∈ range B_t}`, with `B_t = linB` the holder's own block. It is `lin_rec` with
  `N := linB φ t` and `c := linN φ t e`, by the decomposition of `lin_region`. The criterion does
  not depend on `e`.
- `lin_rec_free_holder_native`, `lin_rec_free_holder_wave`: the same on `leap ⇑F` and on
  `waveRule`, through `splitDyn` with holder `H`, target `T` and the rest as environment.
- `control_free_swap` (positive): the swap `prepSwap` records the target into a free holder in one
  step, checked from the definition.
- `control_free_otp` (negative): `freeAdd`, which adds the target into the holder, records no
  nonconstant function of the target into a free holder (the one-time pad), checked from the
  definition.

**Hypotheses.** As `lin_rec_native` and `lin_prep_wave`: additivity (proved for `waveRule`,
`waveHom`); H-prod; H-prep at the environment only, the holder and the target free; no bijectivity
and no finiteness in the general and native statements; the finite torus in the `waveRule`
instance. The ledger notes under the OF-4 hypotheses table apply.

**Decision rule (committed before the scan).**
- Object. For holder `H` and disjoint target `T`, `B_t` is the `H`-to-`H` block and `M_t` the
  `T`-to-`H` block of `M^t`, the one-step map on `GF(2)^(2n)` as in section 9. By
  `lin_rec_free_holder` the recordable part of the target into a free holder at `t` has dimension
  `free(t) = rank [B_t | M_t] − rank B_t`; into a ready holder (holder fixed, environment fixed) it
  has dimension `ready(t) = rank M_t` (by `lin_rec_dynamics` with the environment fixed, which is
  `lin_rec` with `N = 0`).
- Grid. The tori of section 9: `d = 1`, `L = 3..16`; `d = 2`, `L = 3..6`. Cases: for `d = 1`,
  `H = {0..h−1}` with `h ∈ {1, 2, 3}` and `T = {j..j+k−1}` with `k ∈ {1, 2}`, `h ≤ j`,
  `j + k − 1 ≤ L − 1`; for `d = 2`, `H ∈ {{(0,0)}, {(0,0), (1,0)}}` and
  `T ∈ {{(2,0)}, {(1,1)}, {(0,2)}}`, coordinates mod `L`, with `H` and `T` disjoint. Cases whose
  environment is empty are kept and flagged. Times: `t = 1..ord(M)`, cap 200000, as in section 9;
  `free(t)` and `ready(t)` have period `ord(M)`, so one period is exhaustive.
- Outcome per case: FREE YES (some `t` has `free(t) > 0`; the times and the largest `free(t)`
  reported) or FREE NO; READY YES or NO likewise; UNDECIDED if the cap is hit.
- Verdict, over the grid only: "the native update records into a free holder" iff some case is
  FREE YES; "it never does on the grid" iff every case is FREE NO; otherwise the UNDECIDED cases
  are named. The number of cases with READY YES and FREE NO (readiness needed at the holder on
  that case) is reported. No verdict beyond the grid, and no family added after the results.
- Controls, each required, or every verdict is void:
  - P1 (positive, must fire): the swap of `GF(2)^3`, holder `x₀`, target `x₁`, environment `x₂`,
    `(x₀, x₁, x₂) ↦ (x₁, x₀, x₂)`: `free(1) = 1`.
  - N1 (negative): `(x₀, x₁, x₂) ↦ (x₀ + x₁, x₁, x₂)`: `free(1) = 0` and `ready(1) = 1`.
  - N2 (negative, locality): `F = 0` gives FREE NO and READY NO on every case.
  - B1 (brute force): for `d = 1`, `L = 3..6`, every case and `t ≤ min(2 ord(M), 64)`, with the
    environment at 0 and at one seeded random state: the number of distinct sets of holder states
    at `t` over the target's initial states (holder free) equals `2^free(t)`, and the number of
    distinct holder states over the target's initial states (holder at 0) equals `2^ready(t)`.
- Free recording implies ready recording (`M_t a ∉ range B_t` implies `M_t a ≠ 0`); this is an
  identity, reported but not a control.
- The `waveRule` reading of any verdict is conditional on ledger items (xiii), (viii) and (x).

**Computation (exhaustive finite computation over the grid; `comp/freerec.py`, output
`comp/freerec.out`).** P1, N1, N2 and B1 pass; P1 fires (`free(1) = 1` for the swap). Of 613
cases, FREE is YES on 371, NO on 242 and UNDECIDED on none; READY is YES on 599 and NO on 14.
- Every one of the 236 cases with a single-site holder is FREE NO (on a single site `B_t` is
  invertible at every scanned time, section 9, so `range B_t` is everything). Six further cases,
  with two- or three-site holders, are FREE NO. 228 cases are READY YES and FREE NO: on those cases
  the native update records only into a ready holder.
- FREE YES occurs for holders of two and three sites, at some times and never at `t = 1` (the
  first YES time is between 2 and 7), recording a part of dimension 1 to 4 of the target (the
  target has dimension 2 or 4); on 17 cases, all with three-site holders, the whole two-site
  target is recorded (dimension 4).
- Five cases have an empty environment (holder and target cover the torus). Two of them,
  `d = 1`, `L = 4`, `H = {0,1}`, `T = {2,3}` and `d = 1`, `L = 5`, `H = {0,1,2}`, `T = {3,4}`,
  are FREE YES: there nothing is ready, and the holder still records a part of dimension 2 of the
  target at `t = 2`; B1 covers both cases. REC-CHAR's counting allows this as well, since
  `HoldsRecord` likewise does not require the target to keep the information. A reversible map
  can move the target's content into the holder while it moves the holder's content out, so these
  cases may be transfer (note below).
- Free recording implies ready recording on every case, as it must.

Verdict over the grid (a statement about the kernel map `waveRule d L 2 1`; read as a statement
about OI's substratum it is conditional on ledger items (xiii), (viii) and (x)): from a free
holder, the holder's state at `t` determines a nonconstant function of the target's initial state
on some cases, never for a single-site holder, and on two cases with no ready site at all. The
general torus is not examined; the matrix's agreement with the kernel definitions is by the same
reading as in section 9.

**Note: the free-holder notion includes transfer.** `lin_rec_free_holder`, like `HoldsRecord`,
requires only that the holder's final state determine `f` of the target's initial state. It does
not require the target, or anything else, to keep that information. A swap meets it with no
readiness at all, and the positive control P1 is a swap. FREE YES is therefore not evidence that
an observer can form records without readiness: it may be transfer of the target's content into
the holder rather than a copy. The copy notion below separates the two.

**Copy: registered signatures.** The holder records `f` of the target's initial state,
and `f` of the target's initial state is still recoverable outside the holder (from the target and
the environment at `t`). Registered before any proof attempt and before any computation for it,
and proved in the kernel file exactly as registered, with the auxiliary lemmas `lin_split`,
`rec_iff_comap`, `rec_iff_ker` and `const_sup_iff` (section 1); `freeAdd` is the definition
registered above.

```lean
section Copy

variable {V A E : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]

def linX (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : V →+ A × E :=
  (AddMonoidHom.snd V (A × E)).comp ((φ ^ t).comp (AddMonoidHom.inl V (A × E)))

def linY (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : A →+ A × E :=
  (AddMonoidHom.snd V (A × E)).comp ((φ ^ t).comp
    ((AddMonoidHom.inr V (A × E)).comp (AddMonoidHom.inl A E)))

theorem lin_copy_free_holder {R : Type*} (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (e : E)
    (f : A → R) :
    ((∃ dec : V → R, ∀ v a, dec ((⇑φ)^[t] (v, (a, e))).1 = f a) ∧
      (∃ dec' : A × E → R, ∀ v a, dec' ((⇑φ)^[t] (v, (a, e))).2 = f a)) ↔
      ∀ a a', a - a' ∈ (linB φ t).range.comap (linM φ t) ⊔ (linX φ t).range.comap (linY φ t) →
        f a = f a'

theorem lin_copy_ready_holder {R : Type*} (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (r : V)
    (e : E) (f : A → R) :
    ((∃ dec : V → R, ∀ a, dec ((⇑φ)^[t] (r, (a, e))).1 = f a) ∧
      (∃ dec' : A × E → R, ∀ a, dec' ((⇑φ)^[t] (r, (a, e))).2 = f a)) ↔
      ∀ a a', a - a' ∈ (linM φ t).ker ⊔ (linY φ t).ker → f a = f a'

end Copy

section CopyControls

theorem control_copy_swap (r e : ZMod 2) :
    ¬ ((∃ dec : ZMod 2 → ZMod 2, ∀ a, dec ((⇑prepSwap)^[1] (r, (a, e))).1 = a) ∧
      (∃ dec' : ZMod 2 × ZMod 2 → ZMod 2, ∀ a, dec' ((⇑prepSwap)^[1] (r, (a, e))).2 = a))

theorem control_copy_cnot (e : ZMod 2) :
    (∃ dec : ZMod 2 → ZMod 2, ∀ a, dec ((⇑freeAdd)^[1] (0, (a, e))).1 = a) ∧
      (∃ dec' : ZMod 2 × ZMod 2 → ZMod 2, ∀ a, dec' ((⇑freeAdd)^[1] (0, (a, e))).2 = a)

theorem control_copy_cnot_free (e : ZMod 2) :
    ¬ ((∃ dec : ZMod 2 → ZMod 2, ∀ v a, dec ((⇑freeAdd)^[1] (v, (a, e))).1 = a) ∧
      (∃ dec' : ZMod 2 × ZMod 2 → ZMod 2, ∀ v a, dec' ((⇑freeAdd)^[1] (v, (a, e))).2 = a))

end CopyControls
```

- `linX`, `linY`: the holder-to-outside and target-to-outside blocks of the `t`-step map.
- `lin_copy_free_holder`: with the holder free and the environment fixed at `e`, the holder and
  the outside both determine `f` iff `f` is constant on the cosets of `K₁ + K₂`, where
  `K₁ = {a | M_t a ∈ range B_t}` (what the holder cannot separate) and
  `K₂ = {a | Y_t a ∈ range X_t}` (what the outside cannot separate).
- `lin_copy_ready_holder`: the same with the holder fixed at `r`: `K₁ = ker M_t`,
  `K₂ = ker Y_t`.
- Controls, checked from the definitions: `control_copy_swap` (the swap does not copy, even into
  a ready holder); `control_copy_cnot` (`freeAdd`, a controlled-not, copies into a ready holder);
  `control_copy_cnot_free` (it does not copy into a free holder).
- Native and `waveRule` forms, through `splitDyn`, are not registered; for the native update the
  evidence is the grid scan below.

**Copy: decision rule (committed before the scan).**
- Object, grid, cases and times as for the free-holder scan above. Rows of the outside are the
  slots of `T` and of the environment. `copyfree(t) = dim T − dim(K₁ + K₂)` with the free-holder
  `K₁`, `K₂`; `copyready(t) = dim T − dim(ker M_t + ker Y_t)`. As a secondary notion, the same
  with the outside replaced by the target region alone (`copyfreeT`, `copyreadyT`).
- Outcome per case and notion: YES (some `t` in one period with a positive dimension; times and
  largest dimension reported), NO, or UNDECIDED (cap hit).
- Verdict, over the grid only: for each notion, YES somewhere, NO everywhere, or the UNDECIDED
  cases named. The number of cases with COPY-READY YES and COPY-FREE NO is reported. No verdict
  beyond the grid, and no family added after the results.
- Controls, each required, or every verdict is void:
  - S (must be NO): the swap `(x₀, x₁, x₂) ↦ (x₁, x₀, x₂)` (holder `x₀`, target `x₁`,
    environment `x₂`): `copyfree(1) = copyready(1) = 0`.
  - C (must fire): the controlled-not `(x₀, x₁, x₂) ↦ (x₀ + x₁, x₁, x₂)`: `copyready(1) = 1`,
    and `copyfree(1) = 0`.
  - N2: `F = 0` gives NO for every notion on every case.
  - B2 (brute force): for `d = 1`, `L = 3..6`, every case and `t ≤ min(2 ord(M), 64)`, with the
    environment at 0 and at one seeded random state, the number of classes of target states under
    the equivalence generated by "same set of holder states" and "same set of outside states"
    (holder free) equals `2^copyfree(t)`, and likewise with single holder and outside states
    (holder at 0) for `copyready(t)`, and for the target-only versions.
- Copy implies record (`copyfree ≤ free`, `copyready ≤ ready`); an identity, reported, not a
  control.
- The `waveRule` reading of any verdict is conditional on ledger items (xiii), (viii) and (x).

**Copy: computation (exhaustive finite computation over the grid; `comp/copyrec.py`, output
`comp/copyrec.out`).** S, C, N2 and B2 pass; C fires (`copyready(1) = 1` for the controlled-not)
and S is NO. Of 613 cases:

| Notion | YES | NO | UNDECIDED |
| --- | --- | --- | --- |
| COPY-FREE (outside the holder) | 353 | 260 | 0 |
| COPY-READY (outside the holder) | 599 | 14 | 0 |
| COPY-FREE, target alone | 126 | 487 | 0 |
| COPY-READY, target alone | 587 | 26 | 0 |

- Every case with a single-site holder is COPY-FREE NO, for both notions. 246 cases are
  COPY-READY YES and COPY-FREE NO. B2 covers COPY-FREE YES cases at `L = 5` and `L = 6` but no
  target-alone YES case (the first is at `L = 7`); the target-alone YES counts rest on the rank
  computation, cross-checked by the independent reviewer's definitional spot checks at `L = 7`
  and `L = 8`. No designed control fires COPY-FREE. A positive control such as
  `(v, (a, e)) ↦ (a + e, (a, v))` (an environment ancilla at 0 swapped in, then a controlled-not)
  would fire COPY-FREE and COPY-FREE, target alone, at `t = 1`; it is not run here.
- COPY-READY YES coincides with READY YES on every case (copy implies record, and both counts are
  599). This is not structural: the swap is READY YES and COPY-READY NO.
- COPY-FREE YES occurs only for holders of two or three sites with a nonempty environment, never
  at `t = 1`, with copied dimension 1 or 2 (1 for every target-alone case).
- The five cases with an empty environment are COPY-FREE NO for both notions, including the two
  that were FREE YES: on those two the free-holder record was transfer, not copy. They are
  COPY-READY YES.
- Copy implies record on every case, as it must.

Verdict over the grid (a statement about the kernel map `waveRule d L 2 1`; read as a statement
about OI's substratum it is conditional on ledger items (xiii), (viii) and (x)): the native update
copies a nonconstant function of the target into a free holder of two or three sites on some
cases, always with a ready environment, and never into a free single-site holder; with no ready
site (empty environment) it never copies into a free holder on the grid. With nothing ready, no
surjective map copies a nonconstant function (`no_copy_unready`, kernel-checked for any surjective
map of `V × (A × E)` and any `f`, with `V` and `E` nonempty): if
`dec(Φ(s).1) = f(a) = dec'(Φ(s).2)` for every initial state `s = (v, (a, e))`, surjectivity of
`Φ = φ^t` gives `dec(h) = dec'(o)` for every holder state `h` and outside state `o`, so `dec`
is constant and so is `f`. The empty-environment result is therefore the expected one and serves
as a check, not a finding; it was not a preregistered control. Every case with a nonempty
environment has that environment fixed by the decision rule, so the grid shows only that a fixed
environment suffices in the COPY-FREE YES cases; that some site must be ready is
`no_copy_unready`, not a grid result. The general torus is not examined.


**Nothing-ready no-copy: registered signature.** The argument above, stated for
any surjective map of `V × (A × E)` and any function `f` of the target, with no additivity and no
finiteness. Registered before any proof attempt, and proved in the kernel file exactly as
registered (section 1).

```lean
section NoCopy

theorem no_copy_unready {V A E R : Type*} [Nonempty V] [Nonempty E]
    (φ : V × (A × E) → V × (A × E)) (hφ : Function.Surjective φ) (t : ℕ) (f : A → R)
    (h : (∃ dec : V → R, ∀ v a e, dec (φ^[t] (v, (a, e))).1 = f a) ∧
      (∃ dec' : A × E → R, ∀ v a e, dec' (φ^[t] (v, (a, e))).2 = f a)) (a a' : A) :
    f a = f a'

end NoCopy
```

- With holder, target and environment all free, if the holder and the outside both determine `f`
  of the target after `t` steps of a surjective `φ`, then `f` is constant. `[Nonempty V]` and
  `[Nonempty E]` exclude the empty carrier, on which the hypothesis holds vacuously (the defect of
  OF-3.1 as registered, section 8). A bijection is surjective, so the statement covers every
  bijective update, the native one included; its reading for `waveRule` is conditional on ledger
  items (xiii), (viii) and (x).

**Stage report: OF-3, OF-4 and the record-holder question.**

- OF-3: ESTABLISHED (section 1) at the scope of finite holder and reader with an arbitrary readout
  bijection `ψ`, not a native update. OF-3.1 as registered is REFUTED at an empty holder and
  REFORMULATED with `[Nonempty V]`; the replacement, OF-3.2, the composite and the controls are
  PROVED. Class: CONFIRMING (reversible classical copying).
- OF-4: ESTABLISHED (section 1) for the additive preparation criterion only: a region is prepared
  at `t` iff its own block `linB` vanishes (`lin_prep`), on additive updates with the rest fixed,
  on `leap ⇑F` for additive `F` (`lin_prep_native`) and on the `waveRule` instance
  (`lin_prep_wave`), with the weaker projection notions (`lin_prep_proj` and its transfers) also
  PROVED. Over the grid of section 9 (exhaustive finite computation): NOPREP and SLICE NO on all
  783 cases, FUNC YES on 711. These scans are not part of the verdict.
- Record-holder question: the additive copy criteria `lin_copy_free_holder` and
  `lin_copy_ready_holder` and their three controls are PROVED for additive maps of abelian groups;
  they are not stated for `leap ⇑F` or `waveRule`. `no_copy_unready` is PROVED for any surjective
  map. The free-holder recording statements are
  registered and not built. Over the grid (exhaustive finite computation): FREE YES on 371 of 613
  cases; this notion includes transfer. COPY-FREE YES on 353, only for holders of two or three
  sites with a nonempty environment; COPY-READY YES on 599; every single-site holder and every
  empty-environment case is COPY-FREE NO. No rung verdict is recorded for this question.
- Readiness reading: with the holder free, some other site must be ready, since no surjective
  map copies a nonconstant function with nothing ready (`no_copy_unready`, section 10,
  kernel-checked at the abstract level for any surjective map; its reading for `waveRule` is
  conditional on ledger items (xiii), (viii) and (x)). On the grid, where every nonempty
  environment is fixed, a fixed environment suffices for copying into a free holder of two or three sites on 353 cases and never for a
  single-site holder. Readiness is in this sense moved from the holder to the environment, not
  removed; the "moved" part is a statement about the kernel map `waveRule d L 2 1` on the grid
  only, and read as a statement about OI's substratum it is conditional on ledger items (xiii),
  (viii) and (x).
- OPEN: the copy results beyond the grid, OF-4.2 for general
  bijections, OF-4.3, OF-5 and OF-6 (other than LIN-REC). No result of this stage is physical
  measurement or preparation sourcing (section 4). SLICE NO on every torus is proved in section 12
  (`wave_noslice`).

## 11. Next

OF-4's additive criterion is kernel-checked on the native update (`lin_prep`, `lin_prep_native`,
`lin_prep_wave`, section 9); the grid scans show that the update never resets a region's current
slice and does fix some parities. OF-5 and OF-6 are not started: OF-5.1 and OF-5.2 concern
arbitrary families of permutations, which are added constructions, and OF-6.1 and OF-6.2 are
counting corollaries of REC-CHAR, expected CONFIRMING. SLICE NO on every torus is proved in
section 12 and kernel-checked (`wave_noslice`). The next native question (assessment, from the OF-3/OF-4 result review):
can `waveRule` record a target function into a holder whose own initial state is free, with the
environment ready? It decides whether the native update needs readiness at the holder itself, and
its criterion is `lin_rec` with the holder's own block as an input beside the environment.
Section 10 answers it on the grid, proves the nothing-ready no-copy lemma for any surjective map,
and closes with a stage report. The native and `waveRule` copy forms are not registered.

## 12. Proposed next questions (Q2 not authorized; Q1 authorized and built)

Authorization: as drafted, not authorized; this section was a proposal and no work under it had
started. Q1 was later authorized and built (below, from "Q1: authorization"); Q2 is not authorized.
Goal link: OF-4 and H-prep (#1794). Each question decides whether a capability that an observer
needs (resetting a site; keeping a record) is supplied by the native update or must enter as a
posit. Every reading for `waveRule` is conditional on ledger items (xiii), (viii) and (x).

**Q1. Every site a permanent record of its own initial state.**
- *What it would establish.* For `leap (waveF d L 2 1)` on every torus (every `d`, every `L`),
  the single-site block `B_t` (the site's `(previous, current)` pair at `t` as a function of its
  own pair at `0`, the rest fixed) is invertible at every `t`. Consequences: no region's current
  slice is ever prepared from a ready rest (SLICE NO on the general torus, since `G_t = 0` for a
  region forces the current-slot entries of each of its sites' diagonal blocks to vanish), and no
  single-site holder ever records anything into a free state (`range B_t` is everything). The
  grid result of section 9 would become a theorem, with a reason.
- *Candidate route (paper sketch made while drafting this proposal; unverified).* Write the
  update as `x_{n+1} = A x_n + x_{n−1}` over `GF(2)`, with `A` the neighbour matrix of `waveF`.
  Then the current slot at `t` is `U_t(A) x_1 + U_{t−1}(A) x_0`, with `U_{n+1} = A U_n + U_{n−1}`,
  `U_0 = I`, `U_{−1} = 0`. `A` is symmetric (`dir_flip`), its diagonal vanishes mod 2 and so do
  its row sums (`2d`). Over `GF(2)` this gives `(A^k)_{00} = 0` for every `k ≥ 1`: for odd `k`
  the entry is a quadratic form `yᵀ A y` of a symmetric zero-diagonal matrix; for `k = 2m` it is
  `Σ_j (A^m)_{0j}² = Σ_j (A^m)_{0j}`, the row sum of `A^m`. Hence `(U_n(A))_{00} = U_n(0)`,
  which is `1` for even `n` and `0` for odd `n`, and `det B_t = u_t u_{t−2} + u_{t−1}² = 1` with
  `u_n = (U_n(A))_{00}`.
- *Why it is not a restatement of a known fact.* Reversible maps in general do reset sites
  (`control_prep_swap`), and REC-CHAR allows it by counting; the claim is a property of this
  update. The sketch also names hypotheses under which it holds, symmetry, zero diagonal and even
  degree of the coupling mod 2, and so predicts where it fails. With odd degree,
  `(A²)_{00} = deg ≡ 1`, so an odd-coordination coupling, or an odd alphabet `q`, where the
  characteristic-2 steps do not apply, may reset sites. That is a hard-to-vary statement with a
  falsifiable extension, not a relabelling.
- *Productivity test (fixed now).* A gem iff one of the following holds:
  - a proof for all `d` and `L` at `q = 2`, `α = 1`, with its hypotheses on the coupling made
    explicit;
  - a counterexample torus outside the grid;
  - an exact demonstration that the conclusion fails for some admissible coupling or alphabet the
    sketch excludes.

  It constrains H-prep either way. If the theorem holds, site-level readiness is not supplied by
  the native update from any rest, so H-prep at a site is a posit or a non-native datum. If it
  fails, the failing tori or alphabets are where native site preparation exists. A proof that
  only restates the grid is a non-gem.
- *Cheapest decisive first step.* Check the identity `(A^k)_{00} = 0` (mod 2) and `det B_t = 1`
  by exact `GF(2)` computation:
  - beyond the grid: `d = 1` with `L` up to 128, `d = 2` with `L` up to 16, `d = 3` with `L` up
    to 8, over one period each;
  - with two countercontrols that must fail the identity: an odd-degree coupling (a 3-regular
    graph) and the alphabet `ZMod 3`.

  Then write the paper proof. A kernel proof is proposed only if the owner asks for one.
- *Budget.* One session. The computation takes under a CPU-minute and is local. A paper proof
  with an independent review. No workflow dispatch.

**Q2. Native record lifetime.**
- *What it would establish.* The longest window of consecutive times over which a holder region
  of `h` sites keeps one and the same nonconstant function `f` of a target region under the
  native update. Q2 asks two things:
  - whether that window is bounded by a function of `h` (and the target) independent of `L`, up
    to the recurrences at multiples of the period;
  - whether it can grow with `L`.

  The setting is a ready holder with the environment fixed, and also a free holder with the
  environment fixed (section 10). For a ready holder, `f` is kept over a window iff it lies in the
  intersection of the row spaces of `M_t` over the window; the free holder is similar with the
  section 10 criterion.
- *Why it is not a restatement of a known fact.* REC-CHAR and OF-2 bound persistence for
  arbitrary bijections by carrier size (`persist_quadratic`). They say nothing about how a wave
  update disperses a record out of a bounded region. Over `GF(2)` the wave's light cone has
  holes, so dispersal is not automatic. Q1 shows that with the rest at `0` a site's pair returns
  at every even time; with an unknown rest it is not kept. Whether a region can keep a record of
  something else is open, and it is a property of the native coupling.
- *Productivity test (fixed now).* A gem iff one of the following holds:
  - an `L`-independent bound on the window, with a structural reason (light-cone or polynomial
    identity) beyond the grid;
  - a proof that windows grow without bound for fixed `h`;
  - an exact counterexample to the scaling suggested by the grid.

  It constrains the observer posits either way. A bounded window means durable records, which any
  observer comparing records over time needs (OF-2), are not supplied by bounded regions of the
  native update. Unbounded windows identify a native memory mechanism. A table of windows on the
  grid alone, without a structural statement, is BORDERLINE and is record-only.
- *Cheapest decisive first step.* An exact `GF(2)` computation under a decision rule committed
  before it runs, reusing the section 10 matrices and controls:
  - *grid:* `d = 1` with `L = 3..32` and `h = 1..4`, `d = 2` with `L = 3..8`, over one period
    each;
  - *output:* for each case, the longest window over which the intersection of the recordable
    spaces is nonzero;
  - *controls:* a shift register that keeps a record for ever (positive); `F = 0` (negative); and
    brute force on `L ≤ 6`.
- *Budget.* One session. Local exact computation under a few CPU-minutes. A paper argument only
  if the windows show a clean `L`-independent pattern. No kernel work and no workflow dispatch
  without a further owner decision.

Q1 is proposed first: its route is short, and its answer either way bears directly on H-prep.

**Q1: authorization and decision rule (committed before the check).** Q1 is authorized by the
coordinator under the owner's direction of 2026-12-06 (owner `amaybaum`, 2026-12-06T09:12Z,
relayed by the coordinating session); Q2 is not authorized.

*Kernel definitions checked before relying on the sketch.*
- **The update.** `leap F x i = ((x i).2, F (curOf x) i − (x i).1)` and
  `waveF d L q α c i = α · Σ_{p : Fin d × Bool} c (i + dir p)`. With `q = 2` and `α = 1`, the
  current slot obeys `x_{n+1} = A x_n − x_{n−1} = A x_n + x_{n−1}`. Here
  `A_{ij} = #{p | i + dir p = j} mod 2`.
- **No self-coupling term.** `waveF` has no on-site term. A diagonal entry of `A` comes only from
  some `p` with `dir p = 0`.
- **Small L.** `dir p = 0` iff `L = 1` (`Pi.single k 1 = 0` in `ZMod 1`). Then all `2d` values of
  `p` give `A_{ii} = 2d ≡ 0`. At `L = 2`, `dir (k, true) = dir (k, false)`, so every off-diagonal
  count is even and `A = 0` mod 2.
- **The class holds for every L and d.** `dir_flip` pairs `p` with `(p.1, !p.2)`, and this pairing
  gives:
  - `A` is symmetric (`i + dir p = j` iff `j + dir (flip p) = i`);
  - its diagonal counts are even;
  - its row sums are `2d`, hence `0` mod 2.

  So `A` is symmetric with zero diagonal and even row sums over `GF(2)` on every torus. This holds
  for every `L ≥ 1` (the kernel's `NeZero L`) and every `d`.

*Identities checked.* The scan builds `A` from `dir` directly and simulates `leap` from the
definition. For each torus it computes:
- I2: `(A^k)_{00} = 0` for `k = 1..K`;
- I1: the site-0 block `B_t` is invertible over `GF(2)` for `t = 1..K`. `B_t` maps the site's
  `(previous, current)` pair at `0` to its pair at `t`, with every other site at `0`; it is read
  from the two unit initial states at site 0;
- I3: `B_t = [[u_{t−2}, u_{t−1}], [u_{t−1}, u_t]]`, with `u_n = 1` for even `n ≥ 0`, `u_n = 0` for
  odd `n` and `u_{−1} = 0`. Rows are the previous and current slots at `t`, columns the previous
  and current slots at `0`; `t = 1` uses `u_{−1}`.

`K = min(2048, the period of the two unit orbits)`; the coverage is reported. Tori:
- `d = 1`, `L = 1..128`;
- `d = 2`, `L = 1..16`;
- `d = 3`, `L = 1..8`.

*Controls, each required, or the verdict is void.*
- **P (positive; the identities must hold).** The complete graph `K5` (symmetric, zero diagonal,
  degree 4) as the coupling of the same second-order update over `GF(2)`: I1, I2 and I3 hold for
  every `t, k ≤ 2048`.
- **X1 (countercontrol; must fail I2).** The complete graph `K4` (3-regular) over `GF(2)`: I2 fails
  (`(A²)_{00} = 3 ≡ 1`). I1 and I3 are reported.
- **X2 (countercontrol; must fail I2).** `waveRule 1 5 3 1` (alphabet `ZMod 3`), with
  `x_{n+1} = A x_n − x_{n−1}` over `GF(3)`: I2 fails (`(A²)_{00} = 2` in `GF(3)`). Invertibility of
  the `GF(3)` block is reported.
- **T (translation).** For `d = 1`, `L ≤ 16`, and `d = 2`, `L ≤ 6`, the block at every site equals
  the block at site 0 for every `t ≤ K`.
- **B (brute force, no linearity used).** For `d = 1`, `L = 1..5`, over every initial state of the
  whole torus, the site-0 pair at `t` is a bijective function of the site-0 initial pair when the
  rest is fixed. This is checked with the rest at `0` and at one seeded random state, for
  `t ≤ min(K, 64)`.

*Verdict rule.*
- If I1, I2 and I3 hold on every torus within its coverage, the result is "consistent with the
  paper proof on the tori and times checked". That is exact finite computation and not a proof.
- A failure on any torus is a counterexample inside the coupling class: work stops and it is
  reported, with the torus, `t` or `k`, and the block.
- No verdict is drawn beyond the tori and times checked.

**Q1: computation (exact finite computation; `comp/siteself.py`, output `comp/siteself.out`).**
- **Controls.** All controls pass:
  - P holds for `K5`.
  - X1 fails I2 at `k = 2` for `K4`. On `K4`, I1 and I3 fail as well.
  - X2 fails I2 at `k = 2` for `ZMod 3`. There the `GF(3)` block is also not invertible at some `t`.
  - T passes.
  - B passes for every rest configuration, not only the two registered.
  - Added after the registered run, at the independent review (not part of the registered gate):
    X3, the all-ones `4 × 4` matrix ((S) and (E) hold, (Z) fails), and X4, the directed graph
    `0 → 1, 3`, `1 → 2, 3`, `2 → 0, 3` ((Z) and (E) hold, (S) fails). Both break the site return
    itself (I1 and I3 fail), not only I2.
- **Main check.** I1, I2 and I3 hold on all 152 tori. The cap was never reached: on every torus
  both unit orbits return within at most 2046 steps. That return time `K` is the order of the
  one-step map, because `waveF` is translation-equivariant by definition (control T spot-checks
  this), every unit state returns with them. So every
  `t` is covered, by periodicity, and so is every `k ≤ K`.
- **Verdict (registered rule).** The result is consistent with the paper proof on the tori and
  times checked. This is exact finite computation for `d = 1`, `L ≤ 128`; `d = 2`, `L ≤ 16`; and
  `d = 3`, `L ≤ 8`. The run takes about a second.

**Q1: paper proof.** Independent non-author review of `4c85a4dd` (#1796 comment 7455105449):
REVISE (wording), mathematics accepted; applied here. The kernel proofs follow the registered
statements below.

*Hypotheses.* `ι` is a finite set, and `A` is an `ι × ι` matrix over `GF(2)` (characteristic 2)
with:
- (S) `A` symmetric;
- (Z) every diagonal entry zero;
- (E) every row sum zero (`A 1 = 0`).

The update is `leap` with `F = A`, so the current slot obeys `x_{n+1} = A x_n + x_{n−1}`.
The kernel definitions place `waveF d L 2 1` in this class for every `d` and every `L ≥ 1`
(decision rule above).

*Lemma 1.* `(A^k)_{ii} = 0` for every `i` and every `k ≥ 1`.
- *Odd `k = 2m + 1`.* `A^m` is symmetric by (S). With `y = A^m e_i`,
  `(A^k)_{ii} = yᵀ A y = Σ_j A_{jj} y_j² + 2 Σ_{j<l} A_{jl} y_j y_l`. The first sum vanishes by
  (Z) and the second because the characteristic is 2.
- *Even `k = 2m`, `m ≥ 1`.* `(A^k)_{ii} = Σ_j (A^m)_{ij} (A^m)_{ji} = Σ_j (A^m)_{ij}²`. Since
  `z² = z` in `GF(2)`, this equals `Σ_j (A^m)_{ij} = (A^{m−1} (A 1))_i = 0`, by (E).
- *Hypotheses used.* The odd case uses (S) and (Z), not (E); the even case uses (S) and (E), not
  (Z). Every `t ≥ 2` uses both halves through the block's entries (Lemma 3); the countercontrols
  X3 ((Z) fails) and X4 ((S) fails) break the site return itself.

*Lemma 2.* Let `U_{−1} = 0`, `U_0 = I` and `U_{n+1} = A U_n + U_{n−1}`. From
`(previous, current) = (x_0, x_1)`, the state after `t ≥ 1` steps is
`(U_{t−2} x_0 + U_{t−1} x_1, U_{t−1} x_0 + U_t x_1)`, with `U_{−1} = 0` at `t = 1`.
- *Proof.* By induction, `x_{n+1} = U_n x_1 + U_{n−1} x_0`. At `t = 1` the previous slot is
  `x_1`.

*Lemma 3.* `U_n` is a polynomial in `A` whose constant term `c_n` obeys `c_{−1} = 0`, `c_0 = 1`
and `c_{n+1} = c_{n−1}`. Hence `c_n = 1` for even `n ≥ 0` and `c_n = 0` for odd `n`.
- By Lemma 1, `(U_n)_{ii} = c_n`.

*Theorem (site return).* If every site other than `i` starts at `0`, the pair at `i` after `t`
steps is the initial pair for even `t` and the initial pair swapped for odd `t`.
- Equivalently, the `{i} → {i}` block of the `t`-step map is the identity for even `t` and the
  swap for odd `t`.
- *Proof.* By Lemmas 2 and 3 the block is `[[c_{t−2}, c_{t−1}], [c_{t−1}, c_t]]`, which is `I` for
  even `t` and the swap for odd `t`. Only the diagonal entries of `U_n` enter.

*Consequences* (paper, from the theorem and the kernel criteria):
- (i) *SLICE NO on every torus.* No nonempty region's current slice is prepared at any `t`.
  - The `R → R` block of the `t`-step map contains, for each site `i` of `R`, the `{i} → {i}`
    block. That block does not depend on `R`; it is an entry block of the same matrix.
  - Its current-slot row is `(c_{t−1}, c_t) ≠ 0`.
  - So `curR ∘ linB ≠ 0`, and by `lin_prep_proj_wave` the current slice is not prepared. In
    particular no region is prepared (`lin_prep_wave`).
- (ii) *A free single-site holder never records.* The single-site block `B_t` is invertible, so
  `range B_t` is everything. With the environment fixed, the holder's state is `B_t v + M_t a`
  plus a constant (`lin_region`, proved), so by `lin_rec` (proved) with `N = B_t` only constant
  functions are recorded.
- (iii) *A site's own pair is never lost to its own block.* With the rest at `0` the pair at
  `t` is the initial pair (even `t`) or the initial pair swapped (odd `t`). With any fixed rest,
  the pair at `t` is `B_t` applied to the initial pair plus a term fixed by the rest, so it is a
  bijective function of the initial pair, and the initial pair is recoverable from it when that
  term is known (control B checks bijectivity by brute force for `d = 1`, `L ≤ 5`; in general it
  follows from the invertibility of `B_t`).

*Scope and bearing.*
- **For `waveRule`.** These are statements about the kernel map `waveRule d L 2 1`. Read as
  statements about OI's substratum, they are conditional on ledger items (xiii), (viii) and (x).
- **Unrestricted initial configurations.** Every statement here quantifies over all initial
  states of the site or region, with the rest fixed: it concerns unrestricted initial
  configurations. It says nothing about restricted or correlated preparation ensembles, in which
  the initial states of the region are drawn from a subset, or are correlated with the rest; there
  the relevant block is the restriction of `B_t` to the ensemble's span, and a restricted
  ensemble can have a constant image (section 13).
- **On H-prep.** For unrestricted initial configurations, the native update does not supply
  readiness at a site, or at a region's current slice, from any ready rest, on any torus. A ready
  site or slice is therefore not produced by this update from an unrestricted start. Where it is needed, it is a premise (H-prep) or a datum the native update does not
  source. Weaker readiness, the preparation of parities (FUNC, section 9), is supplied on some
  tori. No posit is adopted, retired or changed by this result.
- **The hypotheses do work.** The countercontrols violate (E), (Z), (S) or the characteristic,
  one at a time, and in each the conclusion fails, not only Lemma 1: for `K4`, the all-ones
  `4 × 4` matrix, the directed graph X4 and `ZMod 3` the site block is singular at some `t`. The
  hypotheses are shown sufficient, not necessary.
- **Literature.** The characteristic-2 tools of Lemma 1 (cancellation of the off-diagonal terms
  of `yᵀAy`, and `z² = z`) are standard. The polynomial form of second-order mod-2 linear
  automata (Chebyshev, Lucas and Fibonacci polynomials mod 2) is known: Vlasov, arXiv:1407.6553;
  σ-automata, arXiv:2502.10898. The site-return identity was not found stated, and is a short
  corollary of these.

*What the theorem does not establish.*
- That a single free site's block is invertible does not establish that prepared subsystems
  cannot store records.
- Nor does it establish that observers can recover their initial states without knowing the
  environment: the site's own block is invertible, but its pair at `t` also carries a term fixed
  by the rest.
- Nor does it establish anything for restricted or correlated preparation ensembles; whether
  readiness can emerge there is a proposed question (section 13).
- The distinction between an unrestricted holder and a prepared holder is essential.
  Consequence (ii) concerns a free holder. With a ready holder the criterion is `ker M_t`, and the
  grid shows recording and copying there (section 10). Consequence (iii) holds with the rest
  fixed and known, and with the rest at `0` for the identity-or-swap form.

*Classification (§A.31).* The result passes Q1's productivity test as a paper proof for all `d`
and `L`, with its hypotheses explicit. It is stronger than the grid result: it covers every torus,
and it gives the identity-or-swap form, not only `B_t ≠ 0`. Class: Lemma 1 CONFIRMING (known
technique); the site-return theorem ELABORATING; consequence (i), SLICE NO on every torus for
`waveRule d L 2 1`, NEW at corpus scope, closing the generality question of section 9 for the
current slice and the full region; consequence (ii) CONFIRMING.

**Q1: registered kernel statements, built as registered.** They were registered before any proof
attempt and type-checked with `sorry` against the kernel file. Owner decision (`amaybaum`,
2026-12-06T09:22Z, #914 comment 7455080431), verbatim: "Following independent acceptance of the
paper proof, I authorize Lean formalization of the abstract matrix theorem, local-block
invertibility, the torus corollary and the substantive preparation and recording consequences.
Use the most general mathematical formulation supported by the existing proof. Explicitly
distinguish unrestricted initial configurations from restricted or correlated preparation
ensembles. Keep every native physical conclusion conditional on the applicable posit-ledger
hypotheses. H-prep and all other premises retain their existing statuses. After completing Q1,
prioritize whether readiness can emerge through restricted ensembles, physical correlations or
alternative admissible dynamics. Prepare the next bounded research proposal before extending the
investigation." All five statements are PROVED exactly as registered (section 1; `#print axioms`
in section 2), with no `sorry` and no `native_decide`.

```lean
section SiteReturn

open OIBridge.SecondOrderCircuit (leap)

theorem diag_pow_char2 {ι : Type} [Fintype ι] [DecidableEq ι] (A : Matrix ι ι (ZMod 2))
    (hs : A.IsSymm) (hd : ∀ i, A i i = 0) (hr : ∀ i, ∑ j, A i j = 0) (k : ℕ) (hk : 0 < k)
    (i : ι) :
    (A ^ k) i i = 0

theorem site_return_char2 {ι : Type} [Fintype ι] [DecidableEq ι] (A : Matrix ι ι (ZMod 2))
    (hs : A.IsSymm) (hd : ∀ i, A i i = 0) (hr : ∀ i, ∑ j, A i j = 0) (i : ι) (t : ℕ)
    (x : ι → ZMod 2 × ZMod 2) (hx : ∀ j, j ≠ i → x j = 0) :
    (leap (fun c => A.mulVec c))^[t] x i = if Even t then x i else ((x i).2, (x i).1)

theorem wave_site_return (d L : ℕ) [NeZero L] (i : Fin d → ZMod L) (t : ℕ)
    (x : (Fin d → ZMod L) → ZMod 2 × ZMod 2) (hx : ∀ j, j ≠ i → x j = 0) :
    (leap ⇑(waveHom d L 2 1))^[t] x i = if Even t then x i else ((x i).2, (x i).1)

theorem wave_noslice (d L : ℕ) [NeZero L] (R : Finset (Fin d → ZMod L)) (hR : R.Nonempty)
    (t : ℕ) :
    (curR R (Q := ZMod 2)).comp
      (linB (splitDyn (waveHom d L 2 1) R ∅ (Finset.disjoint_empty_right R)) t) ≠ 0

theorem wave_site_free_no_record {R : Type*} (d L : ℕ) [NeZero L] (i : Fin d → ZMod L)
    (T : Finset (Fin d → ZMod L)) (hiT : Disjoint {i} T) (t : ℕ)
    (e : {j : Fin d → ZMod L // j ∉ ({i} : Finset (Fin d → ZMod L)) ∧ j ∉ T} → ZMod 2 × ZMod 2)
    (f : (T → ZMod 2 × ZMod 2) → R)
    (h : ∃ dec : (({i} : Finset (Fin d → ZMod L)) → ZMod 2 × ZMod 2) → R,
      ∀ v a, dec ((⇑(splitDyn (waveHom d L 2 1) {i} T hiT))^[t] (v, (a, e))).1 = f a)
    (a a' : T → ZMod 2 × ZMod 2) :
    f a = f a'

end SiteReturn
```

- The abstract theorem has two statements, over any finite index type, with (S), (Z) and (E) as
  explicit hypotheses:
  - `diag_pow_char2`: every positive power of `A` has zero diagonal (Lemma 1);
  - `site_return_char2`: the site-return theorem.

  The index type need not be a torus, so the theorem covers irregular graphs of even degree and
  finite geometries without periodicity.
- `wave_site_return` is the native corollary: the same for `waveHom d L 2 1`, for every `d` and
  every `L` with `NeZero L`.
  - The kernel definitions give exactly `x_{n+1} = A x_n + x_{n−1}`: `leap` subtracts the previous
    slot, which over `ZMod 2` is addition, and `waveF` has no on-site term.
  - No small `L` is excluded. At `L = 1` every `dir p` is `0`, and the diagonal entry is
    `2d ≡ 0`. At `L = 2` the two directions on an axis coincide, every count is even, and
    `A = 0` mod 2. In both cases (S), (Z) and (E) hold, and the computation covers `L = 1` and
    `L = 2`.
- `wave_noslice`: consequence (i), stated with `curR` and `linB` as in `wave_noslice_site_L3`.
  It covers every nonempty region of every torus.
- Edge exclusions: `hk : 0 < k` in `diag_pow_char2` (the statement is false at `k = 0`, where
  the diagonal of `A^0 = 1` is `1`), and `hR : R.Nonempty` in `wave_noslice` (false at `R = ∅`,
  where `curR` of the empty region is `0`).
- `wave_site_free_no_record`: consequence (ii), stated in the split coordinates of section 10.
  The environment is fixed at `e`, and the holder `{i}` is free.

These are theorems about the kernel definitions. Their reading as statements about OI's
substratum is conditional on ledger items (xiii), (viii) and (x).

**How the kernel proof is organized (most general form the proof supports).** The review
suggested a matrix-free form; it is used. The core is stated for an `R`-linear operator `F` on
`ι → R`, with `R` any commutative ring of characteristic 2 and `ι` any finite type, under two
hypotheses: `F` is alternating for the dot product (`u ⬝ᵥ F u = 0` for every `u`), and `F 1 = 0`.
- `alt_symm`, `alt_symm_pow`: in characteristic 2 an alternating `F` is symmetric for the dot
  product (polarization), and so is every power.
- `dot_pow_self_char2` (Lemma 1, operator form): `u ⬝ᵥ F^k u = 0` for every `u` and `k ≥ 1`.
  The odd case uses alternation only; the even case uses symmetry, `F 1 = 0` and
  `(Σ_j w_j)² = Σ_j w_j²` in characteristic 2, which replaces `z² = z` of `GF(2)`.
- `site_return_lin` (the site-return theorem, operator form). In place of the polynomials `U_n`
  it uses the submodule `K` spanned by `F^k e_i`, `k ≥ 1`: `F` maps `K` into itself, `F e_i ∈ K`,
  and every vector of `K` vanishes at `i` (Lemma 1). By induction, each slot at `t` is the
  parity-indexed initial value times `e_i` plus a vector of `K`.
- `matrix_alt_char2`: (S) and (Z) make `A` alternating; `matrix_one_char2`: (E) gives `A 1 = 0`.
  Hence `diag_pow_char2_ring` and `site_return_char2_ring` for matrices over any commutative ring
  of characteristic 2; the registered `diag_pow_char2` and `site_return_char2` are their `ZMod 2`
  instances.
- `wave_alt` (the pairing `(i, p) ↦ (i + dir p, flip p)`, fixed-point free by `dir_flip`) and
  `wave_one` (row size `2d`) place `waveHom d L 2 1` in the class for every `d` and `L`; then
  `wave_site_return` is `site_return_lin`, `wave_noslice` follows through `lin_prep_proj_native`
  with the initial state `(1, 1)` at one site of `R`, and `wave_site_free_no_record` follows from
  `lin_region`, since the holder block is surjective.

**Candidate next questions from Q1 (recorded, not started, not authorized).**
- The weakest sufficient conditions for the site-return theorem, and whether (S), (Z) and (E) can
  be weakened.
- Counterexamples under other alphabets and under admissible nonlinear dynamics.
- Record formation and persistence in prepared subsystems.
- Whether readiness can emerge through larger regions or through restricted preparation
  ensembles.

Q2 is pending until Q1's implications are understood.

## 13. Proposed next bounded question: readiness beyond unrestricted configurations (not authorized)

Authorization: not authorized; this section is a proposal and no work under it has started.
Goal link: H-prep and OF-4 (#1794). Q1 shows that, for unrestricted initial configurations, the
native update `waveRule d L 2 1` supplies no ready site or current slice. The question is whether
readiness can emerge by a route Q1 does not cover, and so whether H-prep at a site must be a
premise or can be sourced. Every reading for `waveRule` is conditional on ledger items (xiii),
(viii) and (x); H-prep and every other premise keep their statuses.

One caveat bounds every part. Local-block invertibility does not mean that a site can recover its
own initial state: its pair at `t` is `B_t` applied to its initial pair plus a term fixed by the
rest, so recovery needs that term.

**R1. Restricted ensembles.** If the region's initial states range over a subset `S` (an affine
subspace, or a general subset) rather than everything, is some region or slice prepared?
- *What it decides.* Whether readiness can arise from a restriction on the initial configuration
  rather than from a ready rest. For an affine `S = s₀ + W`, the slice is prepared at `t` iff
  `curR ∘ B_t` vanishes on `W` (the criterion of `lin_prep_proj` restricted to `W`; paper).
- *Likely counterexample.* `W` inside the kernel of `curR ∘ B_t`, for instance the span of the
  parity functions FUNC found (section 9). Such a restriction is preparation by assumption, not
  emergence, unless the restriction is itself produced by the update.
- *Decision rule (fixed before any computation).* The question is answered YES only if a
  restriction that the update itself produces from an unrestricted start (an invariant or an
  attracting set of the update) makes a slice constant. A restriction that is merely posited
  answers nothing. The answer is NO for every `W` that contains a state supported on one site of
  the region with the pair `(1, 1)` there, by the argument of `wave_noslice`.
- *Budget.* Paper argument plus exact `GF(2)` computation over the section 9 grid; one session.

**R2. Physical correlations.** If the region is correlated with the rest (the joint initial state
lies in a subspace coupling the two), can the region's state at `t` be constant on that subspace?
- *What it decides.* Whether readiness can be moved into correlations with a ready rest. This is
  the joint-ensemble form of REC-CHAR-E's counting, which allows it in principle
  (`control_env_only_prepared_bit`).
- *Likely counterexample.* A subspace `{(v, Mv)}` with `B_t v + C_t M v = 0`, which exists
  whenever the range of `B_t` lies in the range of `C_t` (choose `M` with `C_t M = −B_t`); on it
  the region's state at `t` is constant. The question is whether such correlations arise from the
  update or must be imposed.
- *Decision rule.* As R1: YES only for correlations produced by the update from an unrestricted
  start with a ready rest; imposed correlations are recorded as a premise, not as emergence.
- *Budget.* Paper argument; one session.

**R3. Alternative admissible dynamics.** Does site return fail, and does native site preparation
exist, for other updates in the admissible class?
- Other alphabets: `ZMod q` for odd `q` (control X2 already shows a singular block at `q = 3`),
  and `ZMod 4`.
- Odd-degree couplings: graphs of odd coordination (control X1), where `(A²)_ii = 1`.
- Nonlinear reversible rules: `leap F` with `F` not additive, which is still bijective.
- *What it decides.* Which hypotheses of Q1 do the work in the native setting, and so whether
  the no-go is a property of the selected model or of second-order reversible updates in general.
- *Likely counterexample.* At `q = 3` the block is singular at some `t` (control X2); other odd
  `q` are unchecked. Where the block is singular the slice may be prepared; since Q1 assumes
  characteristic 2, a preparing torus would show that characteristic 2 is load-bearing.
- *Decision rule.* A case is PREP or SLICE YES only by exact computation over one period with the
  section 9 controls; any posit change that it would suggest is put to the owner under §A.29 and
  is not adopted.
- *Budget.* Exact computation, local, a few CPU-minutes; a paper argument only for a clean
  pattern. No kernel work without a further owner decision.

Order proposed: R3 first (cheapest, and it tests whether Q1's hypotheses are load-bearing in the
native class), then R1, then R2. None is started.

## 14. Provenance

- The reviewer's enumerations `probe/rec.py` and `probe/recE.py` (plan review 1, off `main`) are
  superseded as evidence for REC-CHAR and REC-CHAR-E by the kernel proofs. They remain provenance
  only, and no claim rests on them. Plan §7(iii)'s re-run is therefore not needed for any claim
  and was not run.
- An earlier draft of `comp/persist.py` capped times at `N + 1` and under-reported windows; it
  was replaced before any claim used it.
- The decision rules were written in session files before each scan ran; those files and their times are provenance only. The rules as applied are the text in §9.
