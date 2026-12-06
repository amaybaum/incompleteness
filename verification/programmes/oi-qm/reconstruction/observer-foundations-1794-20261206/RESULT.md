# OI-OBS-FOUND (#1794): result record, stage 1

Plan: `PLAN.md` in this directory (accepted after independent review). Kernel file:
`lean/ObsFoundRecord.lean`, namespace `ObsFound`, checked with `lake env lean` against Lean
v4.33.0, Mathlib and `OIBridge` at `main` `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`. No
`sorry`, no `native_decide`. Result review 1 (independent, non-author; #1796 comment 7454259089) of the first push and result
review 2 (independent, non-author; #1796 comment 7454259367) of the later pushes: both ACCEPT WITH
NITS; their findings are applied here. The confirming review of the Q1 revision and kernel build
(independent, non-author; #1796 comment 7455296944) of `acb2ff7c`: ACCEPT WITH NITS; its findings
are applied here. Section 14 (R3): independent non-author review of `e192c23a` (#1800 comment
7455586933): REVISE; mathematics accepted; applied here.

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
| R3, kernel statements (section 14.10; review #1800 comment 7457175112) | `leap_cheb`, `slice_prep_iff_cheb`, `region_prep_iff_cheb`, `cheb_add_inv`, `ring_half_turn`, `ring_region_prep`, `ring_site_prep`, `wave_noslice_even`, `ring_slice_iff`, `ring_half_turn_swap`, `ring_copy_cur`, `ring_copy_cur_only`, `ring_window_fwd`, `ring_window_bwd`, `ring_memory_reuse`, `torus_copy_three`; controls in 14.10 | PROVED |
| R3, other paper statements (section 14) | G, T, R3-5 to R3-10, Rec-0 and the rungs of 14.8 not in 14.10 | paper proofs; reviewed, accepted (#1800 comment 7456202326) |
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

The file ends with one `#print axioms` line for each of the 108 propositions listed below, followed by
the 33 lines of the R3 declarations (section 14.10). Of the 108, 105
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
readiness at all, and the positive control P1 is a swap. A swap is a destructive measurement
(14.8, rung (L2)), which needs no readiness. FREE YES is therefore not evidence of a copy
(14.8, rung (L3)) without readiness: it may be transfer of the target's content into the holder.
The copy notion below separates the two.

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

## 13. Proposed next bounded question: readiness beyond unrestricted configurations (R3 authorized and carried out in section 14; R1 and R2 pending)

Authorization: as drafted, not authorized; this section was a proposal and no work under it had
started. R3 was later authorized, for paper derivations and then a kernel stage, and is carried out in
section 14; R1 and R2 are
pending.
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
native class), then R1, then R2. As drafted, none was started; R3 is carried out in section 14.

## 14. R3: preparation under alternative admissible dynamics (paper derivations; kernel statements in 14.10)

Authorization. Owner decision (`amaybaum`, 2026-12-06T09:40Z; #914 comment 7455288469),
verbatim: "I approve the proposed research order R3, R1, R2. Authorize the bounded paper-only R3
investigation first. Prioritize determining whether the native preparation obstruction is
specific to the tested wave rule or extends to more general dynamics permitted by OI. Explicitly
distinguish: Global reversibility and its general restrictions. Local preparation with a fixed
environment. Transfer of initial information into the environment. Preparation of entire regions
versus collective observables. Readiness supplied by initial conditions versus readiness
physically produced through evolution. Investigate odd alphabets, odd-degree couplings and
nonlinear reversible dynamics without adopting new physical premises. Positive constructions and
general impossibility theorems are equally valuable. Keep R1 and R2 pending until R3 concludes.
Preserve H-prep and all other existing premise statuses. Prioritize substantive mathematical
results suitable for Lean-driven discovery and apply minimum-sufficient verification."

Owner decision (`amaybaum`, 2026-12-06T10:00Z; #914 comment 7455557074), operative parts, verbatim:
"Preserve the distinction between preparation being dynamically possible and readiness being
physically produced without initially supplied resources. Prioritize the outstanding recording
question. Determine whether the positive preparation constructions enable subsequent reliable
recording using the same native dynamics, accounting for every supplied environmental resource.
Record the deviation from the registered computational confirmation procedure explicitly. The
independent scratch checks may provide the missing evidence if authorized, but do not
retrospectively treat the original procedure as having been followed. Distinguish results within
the current posit ledger from mathematical counterexamples outside its conditions, particularly
odd-degree couplings outside item (x). After review, recommend only the scientifically substantive
statements for Lean formalization. Coordinate the findings with the readiness-budget investigation
under #1794. Keep R1 and R2 pending, and leave H-prep and every other premise unchanged."

Goal link: H-prep and OF-4 (#1794). R3 decides whether Q1's no-go (section 12) is a property of
the selected rule `waveRule d L 2 1` or of reversible second-order updates in general, and so
whether site readiness can be produced by an admissible update from a ready environment. R1 and
R2 stay pending.

Status of this section: paper derivations, except the statements listed in 14.10, which are
proved in the kernel. The first version had an independent
non-author review of `e192c23a` (#1800 comment 7455586933): REVISE; mathematics accepted; applied
here. The revision was reviewed at #1800 comments 7456201846 (REVISE) and 7456202100 (two
defects), and accepted at `290e5a13` (#1800 comment 7456202326). No computation is committed.
The statements listed in 14.10 are kernel-checked there.

**Deviation from §13's decision rule.** §13's registered confirmation procedure (exact computation
over one period for each PREP or SLICE YES) was not followed; the YES claims rest on paper proofs.
The full record is in 14.9.

### 14.1 Setting and admissibility

- **The update.** Ledger item (xiii) (Main §4.5): each site carries a previous and a current value
  in a finite abelian group `Q`, and one step is `(p, c) ↦ (c, F(c) − p)`, each `F_i` reading the
  current values at finitely many sites. This is `leap F` in the kernel. It is a bijection for
  every `F`, additive or not.
- **The selected rule.** `waveRule d L q α`: `F = waveF`, `α` times the sum over the `2d` axis
  neighbours, alphabet `ZMod q`. Main §3.2 displays the instance `q = 2`. The kernel's
  `waveSubstratum` takes any `q`, so odd alphabets `ZMod q` with the nearest-neighbour sum are the
  selected rule's form with another alphabet, within (xiii), (x) and (xi). They are the native rule
  in the sense of this section; `α = 1` throughout.
- **Odd-degree couplings.** A coupling graph with odd degree is not the cubic lattice, whose
  coordination is `2d`. It is outside (x). It is studied here as mathematics only.
- **Nonlinear `F`.** A nonlinear nearest-neighbour `F` with no on-site term is within the form of
  (xiii), (x) and (xi). It is not the selected sum rule. The example below is studied as
  mathematics; nothing here adopts it.
- **Preparation notions,** as in section 9. The rest (every site outside `R`) is fixed at `e`, and
  the region's initial pair ranges over everything (unrestricted initial configurations of `R`).
  - *Region prepared at `t`:* `R`'s pairs at `t` do not depend on `R`'s initial pairs.
  - *Slice prepared at `t`:* `R`'s current values at `t` do not depend on them.
  - *Observable prepared at `t`:* a given function `p` of `R`'s pairs at `t` does not depend on
    them.

  A prepared region implies a prepared slice; a prepared slice implies that every function of the
  slice is prepared.

### 14.2 The five distinctions

**(D1) Global reversibility.** This restriction holds for every bijection.

*Statement G.* Let `φ` be a surjection of a set `X`, `g : X → Y` and `t ≥ 0`. If `g ∘ φ^t` is
constant, then `g` is constant. For finite `X` and bijective `φ`, the fibres of `g ∘ φ^t` and of
`g` have the same sizes, so under the uniform law on `X` the variable `g ∘ φ^t` has the law of `g`.

*Proof.* `φ^t` is surjective, so every value of `g` is a value of `g ∘ φ^t`. A bijection maps
the fibre of `g ∘ φ^t` over `y` onto the fibre of `g` over `y`.

So no local variable becomes constant over all global initial configurations, for any
reversible update. G is elementary and holds for every bijection. It says nothing about a fixed
environment, which is a restriction on the initial configurations.

**(D2) Local preparation with a fixed environment.** This is the setting of Q1 and of everything
below. The environment's initial configuration is fixed at `e`; the region's is free. G does not
forbid preparation here, because the ensemble is not all of `X`. Q1's `wave_noslice` is the
stronger, model-specific statement: for `waveRule d L 2 1` no nonempty region's current slice is
prepared from any fixed `e` at any `t`.

**(D3) Transfer of initial information into the environment.**

*Statement T.* Let `φ` be an injection of `V × E`, `e ∈ E` and `t ≥ 0`. If the `V`-part of
`φ^t(v, e)` is the same for every `v`, then `v ↦` (the `E`-part of `φ^t(v, e)`) is injective. For
finite carriers, `|V| ≤ |E|`.

*Proof.* `φ^t` is injective, and the two images agree in the `V`-part.

Every fixed-environment preparation by a reversible update is therefore a transfer: the region's
initial state is recoverable from the environment at `t`. The additive case is
`lin_prep_surjective` (section 9); T is its form for any injection, and the dual of
A-THEOREM-RESULT's count. Every positive construction below is a transfer. In the half-turn of
14.4 the transfer is explicit: the region's pairs reappear, translated, in the environment.

**(D4) Regions versus collective observables.**
- In characteristic 2 a single site prepares nothing, not even an observable (14.6).
- On the odd ring with `q = 3`, a nonconstant observable of a single site is prepared while no
  slice ever is (14.6).
- Section 9 found FUNC YES on two-site regions in characteristic 2 on the grid.

The three notions are distinct, and the no-go results below are each stated for the notion they
cover.

**(D5) Readiness supplied by initial conditions versus produced by evolution.**
- In every positive construction below, the region's readiness at `t` is produced by the update.
  It is produced only from the environment's readiness at `0`, which the initial conditions supply.
- By T the environment then carries the region's former state. By G the number of configurations
  in the ensemble is conserved, so the update moves readiness and never creates it.
- *Additive updates.* The criterion does not depend on `e` (`lin_prep`). Any fixed environment
  serves, and readiness is needed only as fixedness.
- *Nonlinear updates.* The criterion can depend on `e` (14.7). There preparation needs a suitably
  chosen environment configuration: readiness supplied by the initial conditions in a stronger
  sense.

### 14.3 The second-order blocks over any commutative ring

Let `𝕜` be a commutative ring, `ι` finite and `A` an `ι × ι` matrix over `𝕜`, and take `F = A`.
Put `U_{−1} = 0`, `U_0 = 1` and `U_{n+1} = A U_n − U_{n−1}`, so that `U_{−2} = −1`.

*Lemma C.* From `(previous, current) = (x_0, x_1)`, the state after `t ≥ 0` steps is
`(U_{t−1} x_1 − U_{t−2} x_0, U_t x_1 − U_{t−1} x_0)`. This is Lemma 2 of section 12 without
characteristic 2. *Proof.* By induction, `x_{n+1} = U_n x_1 − U_{n−1} x_0`.

*Criterion P.* With the rest fixed, the dependence of `R`'s pairs at `t` on `R`'s initial pairs is
given by the `R × R` blocks of `U_{t−2}`, `U_{t−1}` and `U_t`; the rest contributes a constant. So:
- the slice of `R` is prepared at `t ≥ 1` iff `(U_t)_{RR} = 0` and `(U_{t−1})_{RR} = 0`;
- `R` is prepared at `t ≥ 1` iff, in addition, `(U_{t−2})_{RR} = 0`.

In particular a nonempty region's slice is prepared only if, for each of its sites `i`,
`(U_t)_{ii} = (U_{t−1})_{ii} = 0`. The diagonal of `U_n`, the site's own block, decides every
no-go below, as in Q1.

*Short times.* `U_1 = A`, `U_2 = A² − 1` and `U_3 = A³ − 2A`. So:
- the slice of `R` is prepared at `t = 2` iff `A_{RR} = 0` and `(A²)_{RR} = 1`;
- `R` is prepared at `t = 3` iff, in addition, `(A³)_{RR} = 0`.

For a single site `i` with no self-coupling, slice preparation at `t = 2` means
`Σ_j A_{ij} A_{ji} = 1`: for a symmetric 0/1 coupling, degree `≡ 1` in `𝕜`. Q1's hypothesis (E)
makes the degree even in characteristic 2, the opposite case.

### 14.4 Odd alphabets on the ring (`d = 1`): complete answer

`waveF 1 L q 1` is `(A c)_i = c_{i+1} + c_{i−1}`, that is `A = S + S^{−1}` with `S` the cyclic shift
of `ZMod L`. This holds for every `L ≥ 1`: at `L = 2` it is `2S`, at `L = 1` it is `2`.

*Lemma D.* `U_n(S + S^{−1}) = Σ_{k=0}^{n} S^{n−2k}`. Hence
`(U_n)_{ij} = N_L(n, j − i) · 1`, where `N_L(n, δ) = #{k ∈ [0, n] : n − 2k ≡ δ (mod L)}`.
*Proof.* Induction: `(S + S^{−1}) Σ_{k=0}^{n} S^{n−2k} − Σ_{k=0}^{n−1} S^{n−1−2k} = Σ_{k=0}^{n+1} S^{n+1−2k}`.
This is the standard identity `U_n(z + z^{−1}) = Σ z^{n−2k}`, applied to an invertible `S`.

*Lemma E (diagonal counts).* Put `u_n = N_L(n, 0)`, `m = ⌊n/L⌋` and `r = n mod L`.
- `L` even: `u_n = 0` for odd `n`, and `u_n = 2m + 1` for even `n`.
- `L` odd: `u_n = m + [r even]`, and `|u_{n+1} − u_n| = 1` for every `n ≥ 0`.

*Proof.* `n − 2k` runs over `{−n, −n + 2, …, n}`. A multiple `sL` of `L` lies in this set iff
`|s| ≤ m` and `sL ≡ n (mod 2)`.
- For `L` even, every multiple is even, so there is none for odd `n` and `2m + 1` for even `n`.
- For `L` odd, `sL ≡ s (mod 2)`. Since `n ≡ m + r (mod 2)`, the count is `m + 1` when `r` is even
  and `m` when `r` is odd.
- Successive `n` in one block change `[r even]`. At a block boundary (`r = L − 1`, even) the value
  goes from `m + 1` to `m + 2`.

**Theorem R3-1 (ring, any alphabet).** Let `q ≥ 2` and `L ≥ 1`. For `waveRule 1 L q 1` the
following are equivalent:
- (a) some nonempty region's current slice is prepared from some fixed rest at some `t`;
- (b) every single site is prepared (both slots) from every fixed rest at some `t`;
- (c) `L` is even and `q` is odd.

*Proof.*
- (b) ⇒ (a) is immediate.
- (a) ⇒ (c). By criterion P, some `t ≥ 1` has `u_t ≡ u_{t−1} ≡ 0 (mod q)`; `t = 0` is excluded
  because the slice at `0` is the free initial one.
  - For `L` odd these are two integers differing by 1, impossible for `q ≥ 2`.
  - For `L` even, the even one of `t − 1`, `t` has an odd count `2m + 1`, impossible for even `q`.
- (c) ⇒ (b) is the half-turn below.

The same proof gives the statement over any nontrivial commutative ring `𝕜`, with "`q` odd"
replaced by "`𝕜` has odd positive characteristic".

**Theorem R3-2 (half-turn).** Let `L` be even and `q` odd. For every state `x` and site `i`,
`(leap (waveF 1 L q 1))^[qL/2] x i = x (i + L/2)`. That is, `qL/2` steps translate the whole
configuration by half the ring, previous and current slots alike.

*Proof.* Put `t = qL/2`. Modulo `L`, an arithmetic progression with difference 2 runs through
`L/2` residues of one parity and repeats with period `L/2`.
- *`U_{t−1}`.* Its `t = q · L/2` exponents cover each residue of their class `q` times, so by
  Lemma D `U_{t−1} = q · (…) = 0`.
- *`U_t`.* Its first `t` exponents give `0` in the same way. The last is `−t`, and
  `S^{−t} = S^{L/2}`, because `qL/2 ≡ L/2 (mod L)` for odd `q`. So `U_t = S^{L/2}`.
- *`U_{t−2}`.* Adjoining the exponent `−t` gives a full run of `t` exponents, so
  `U_{t−2} = −S^{L/2}`.

By Lemma C the state at `t` is `(S^{L/2} x_0, S^{L/2} x_1)`.

*Corollary R3-3.* Under the hypotheses of R3-2, every region `R` with `R ∩ (R + L/2) = ∅` is
prepared at `t = qL/2` from every fixed rest. Its initial pairs appear at `R + L/2`, in the
environment.
- Such regions reach `L/2` sites (`R = {0, …, L/2 − 1}`), the bound `|R| ≤ |rest|` of T.
- Example: `L = 4`, `q = 3`. `M^6` is the translation by 2, and the pair `{0, 1}` is prepared at
  `t = 6`. The single site `0` is prepared at `t = 5, 6, 7` (`u_3 = … = u_7 = 0` in `ZMod 3`).

*Cross-check with section 9.* For `q = 2` the same count gives `U_{L−1} = 0`, `U_L = 1` and
`U_{L−2} = −1`, so `M^L = 1`. This is the order `L` that section 9 reports for `d = 1` and even
`L`.

### 14.5 Every dimension: even alphabets cannot, short-time preparation can

**Theorem R3-4 (even alphabets).** Let `q` be even. For every `d`, every `L ≥ 1`, every nonempty
region `R` and every `t`, `waveRule d L q 1` does not prepare `R`'s current slice from any fixed
rest.

*Proof.*
- The coupling is the integer matrix `A` (axis-neighbour counts), so `U_n(A)` has integer entries,
  and over `ZMod q` the diagonal entries are their images.
- The reduction `ZMod q → ZMod 2` is a ring map for even `q`. It carries the blocks to those of
  `waveRule d L 2 1`.
- There the current row of a site's block is `(c_{t−1}, c_t) ≠ 0` (Q1, `wave_site_return`), so the
  integers `u_{t−1}`, `u_t` are not both even, and not both divisible by `q`.
- By criterion P the slice is not prepared.

The same argument covers any coupling with integer entries whose reduction mod 2 satisfies (S),
(Z) and (E), and any commutative ring of even characteristic.

**Theorem R3-5 (short-time preparation on the torus).** Let `q ≥ 2`, `d ≥ 1` and `L ≥ 3`. For
`waveRule d L q 1`:
- (a) a single site's current slice is prepared at `t = 2` from every fixed rest iff
  `q ∣ 2d − 1`;
- (b) if `q ∣ 2d − 1` and `L ≥ 4`, every site is prepared (both slots) at `t = 3` from every
  fixed rest;
- (c) under (b), every region whose sites are pairwise at torus graph distance at least 4 is
  prepared at `t = 3`.

*Proof.* Apply the short-time criterion of 14.3.
- For `L ≥ 3` the `2d` neighbours are distinct, so `A_{ii} = 0` and `(A²)_{ii} = 2d`. This gives
  (a).
- A closed walk of length 3 needs an odd cycle in the torus graph. Its shortest one has length
  `L`, so for `L ≥ 4`, `(A³)_{ii} = 0`, and (b) follows.
- At `L = 3`, `(A³)_{ii} = 2d ≡ 1 (mod q)`, so (b) fails there.
- For (c), every entry of `A`, `A²` and `A³` between two sites at distance at least 4 is zero.

Instances:
- `d = 2`, `q = 3`: every site of every torus with `L ≥ 4` is prepared at `t = 3`.
- `d = 3`, `q = 5`, likewise.
- `d = 1` would need `q ∣ 1`, so on the ring short-time preparation never occurs, in agreement
  with R3-1, whose first slice preparation time is `(q − 1)L/2` and first full single-site
  preparation time `(q − 1)L/2 + 1`.
- The 1D obstruction at odd `L` does not extend: `d = 2`, `q = 3`, `L = 5` prepares a slice at
  `t = 2`.

**`t = 4`.** For `L ≥ 5`:
- `(U_3)_{ii} = (A³)_{ii} = 0`.
- `(U_4)_{ii} = (A⁴)_{ii} − 3(A²)_{ii} + 1`, since `U_4 = A⁴ − 3A² + 1`.
- Closed walks of length 4 either stay on one axis (6 per axis) or use two axes, one back-and-forth
  pair on each (24 per pair of axes). So `(A⁴)_{ii} = 6d + 12d(d − 1) = 12d² − 6d`.
- Hence `(U_4)_{ii} = 12d² − 12d + 1`, and a single site's slice is prepared at `t = 4` iff
  `q ∣ 12d² − 12d + 1`.

Instances: 25 at `d = 2`, so `q = 5`; 73 at `d = 3`. The number is odd and `≡ 1 (mod 3)`, so the
criterion never holds for `q = 2` or `q = 3`. This is a paper result.

**What is not settled.** For `d ≥ 2` and odd `q` dividing neither `2d − 1` nor `12d² − 12d + 1`,
whether `waveRule d L q 1` prepares any slice is OPEN. Examples are `d = 3` with `q = 7` or
`q = 3`.
- The review's exact checks (review checks only, not evidence here) found a slice at `d = 3`,
  `q = 7`, `L = 4` (first at `t = 24`), and none within the orbit period at `L = 3, 5`, nor for
  `d = 3`, `q = 3`, `L = 3, 4, 5`.
- *Frobenius lead.* The one-step map satisfies `M + M^{−1} = A` on both slots, since
  `M^{−1}(p, c) = (Ap − c, p)`. In prime characteristic `q`, Frobenius on the commutative algebra
  generated by `M` and the shifts gives `M^q + M^{−q} = A^q = Σ_a (S_a^q + S_a^{−q})`. This is a lead,
  not a proof.
- *The precise gap.* The diagonal entries of `U_n(Σ_a (S_a + S_a^{−1}))` modulo `q` for `d ≥ 2`
  at times beyond 4.

### 14.6 Odd-degree couplings in characteristic 2, and collective observables

**Theorem R3-6 (odd degree, the mirror of Q1).** Let `𝕜` be a nontrivial commutative ring of
characteristic 2. Let `A` be symmetric (S) with zero diagonal (Z), and let every row sum be 1 (O).
Then:
- (i) `(A^k)_{ii} = 1` for even `k ≥ 0` and `0` for odd `k`;
- (ii) `(U_n)_{ii} = c_n · 1`, with `c_n = 1` iff `n ≡ 0` or `4 (mod 6)`;
- (iii) site `i`'s current slice is prepared from a fixed rest exactly at the times
  `t ≡ 2, 3 (mod 6)`, and the site is prepared (both slots) exactly at `t ≡ 3 (mod 6)`.

*Proof.*
- (i) The odd case is section 12's Lemma 1, which uses only (S) and (Z). For even `k = 2m`,
  `(A^{2m})_{ii} = Σ_j (A^m)_{ij}² = (Σ_j (A^m)_{ij})² = ((A^m 1)_i)² = 1`, using additivity of
  squaring in characteristic 2 and `A 1 = 1`.
- (ii) Let `λ` be the functional `x^k ↦ [k even]`. Then `(U_n)_{ii} = λ(U_n)`. Over `GF(2)`,
  `Σ_n U_n s^n = 1/(1 + xs + s²)`, and applying `λ` termwise gives
  `Σ_n c_n s^n = (1 + s²)/(1 + s² + s⁴) = ((1 + s²)/(1 + s³))²`.
  - The coefficients of `(1 + s²)/(1 + s³)` are `1` exactly at `n ≢ 1 (mod 3)`.
  - Squaring places them at `2n`.
  - So `c_n = 1` iff `n` is even and `n/2 ≢ 1 (mod 3)`, that is `n ≡ 0, 4 (mod 6)`.
- (iii) Criterion P with (ii): the slice condition `c_t = c_{t−1} = 0` and the full condition
  `c_{t−2} = c_{t−1} = c_t = 0`.

Instances: `K2` (a single edge), `K4` (control X1 of Q1), the cube and the Petersen graph prepare
every site at `t = 3`. For `K2` and `K4`, `A² = 1`, so the general identity
`(leap A)^3 = −A` on both slots holds for any involutive coupling over any ring.

With Q1, R3-6 gives both pure parity cases in characteristic 2. With every degree even, no site is
ever prepared. With every degree odd, every site is prepared with period 6. A coupling with
degrees of both parities has `(A^{2m})_{ii} = (A^m 1)_i` for a 0/1 coupling over `GF(2)` (over a
general ring of characteristic 2, the square `((A^m 1)_i)²`), which depends on the graph; that case
is not treated. The cubic lattice has even coordination `2d` in every dimension, so in characteristic
2 the selected rule is always on the no-go side.

**Statement R3-7 (single sites in characteristic 2 prepare no observable).** For
`waveRule d L 2 1`, every `d` and `L`, every site `i`, every fixed rest, every `t` and every
function `p` of the site's pair: if `p` of the pair at `t` does not depend on the initial pair,
then `p` is constant.

*Proof.* By `wave_site_return`, the pair at `t` is `B_t` applied to the initial pair plus a
constant, with `B_t` the identity or the swap. So the reachable pairs are all of `Q × Q`.

R3-7 lifts section 9's grid observation (FUNC NO for every single-site region) to every torus.

**Example R3-8 (observable without slice).** For `waveRule 1 5 3 1`, Lemma E gives
`(u_4, u_5, u_6) = (1, 2, 1)`.
- The site block at `t = 6` is `[[−u_4, u_5], [−u_5, u_6]] = [[2, 2], [1, 1]]` over `ZMod 3`, with
  rows the previous and current slots.
- So `previous + current` of the site at `t = 6` does not depend on its initial pair.
- No slice is ever prepared on this ring (R3-1, `L` odd).
- So a collective observable of a single site is prepared on a ring where no region's slice ever
  is.

### 14.7 Nonlinear second-order rules

**Statement R3-9 (no preparation in one step, any `F`).** Let `Q` be a nontrivial abelian group,
`F` any map and `R` nonempty. Then `R`'s current slice is not prepared at `t = 1` from any fixed
rest.

*Proof.* The current value at `i ∈ R` after one step is `F(c_0)_i − p_0(i)`. With `c_0` fixed, it
runs over `Q` as `p_0(i)` does.

R3-9 is `lin_prep_native_one` without additivity.

**Example R3-10 (AND rule, preparation that depends on the environment's value).** Take
`Q = ZMod 2`, the ring with `L ≥ 5`, and `F_i(c) = c_{i−1} c_{i+1}`. This rule is nearest-neighbour,
translation-invariant and has no on-site term. Fix the rest. Write `e_±` for the current values of
sites `i ± 2` and `p_±` for the previous values of sites `i ± 1`.

Site `i`'s current slice is prepared at `t = 2` iff `(e_− + p_−)(e_+ + p_+) + p_− p_+ = 1`. This
holds for 6 of the 16 values of these four slots.

*Proof.* Let `(a, b)` be the site's initial pair.
- After one step the neighbours hold `c_1(i ± 1) = b e_± + p_±`.
- After two steps site `i` holds `h(b) + b`, with `h(b) = c_1(i − 1) c_1(i + 1)`; there is no
  dependence on `a`, since `F_i` does not read `i`.
- This is constant iff `h(1) + h(0) = 1`.
- Counting: for each `(p_−, p_+)`, `(e_− + p_−, e_+ + p_+)` runs over all four pairs. Three
  `(p_−, p_+)` need the product `1` (one case each), and `(1, 1)` needs it `0` (three cases).

So a nonlinear rule of the admissible form prepares a site in characteristic 2 at even
coordination, where the linear rule never does (Q1). It does so only from a suitably chosen
environment configuration: readiness supplied by the initial conditions in the strong sense of
(D5). By T it is again a transfer.

A general theory of which nonlinear `F` prepare is OPEN. R3-9 is the only obstruction proved for
every `F`.

### 14.8 Observational capabilities of the positive constructions

The owner's emphasis (`amaybaum`, 2026-12-06T09:43Z; #914 comment 7455331628), verbatim:
"Merely finding dynamics that escape Q1's obstruction is insufficient; we need to determine whether
they actually support preparation and recording."

The owner's decision (`amaybaum`, 2026-12-06T10:07Z, given in session), verbatim: "A swap transfers
information. A copy creates an additional record while preserving the original information. The
alternative native dynamics can apparently achieve the first. Whether they can achieve the second
remains open. However, we should not require every physical measurement to preserve its target.
Destructive measurements are also legitimate. The important question is which observational
capabilities each native mechanism supports. I would investigate progressively stronger
capabilities: Information transfer. Destructive measurement. Nondestructive recording. Persistent
memory. Repeated measurement and memory reuse."

The owner's decision (`amaybaum`, 2026-12-06, about 10:14Z; #914 comment 7455723609), verbatim: "An
ordinary physical subsystem that acquires information about another subsystem can already
constitute a minimal observer." "We should establish each capability separately and determine
precisely what additional physical resources it requires."

The decision of 10:00Z, quoted above, asks the same with every supplied environmental resource
accounted for. This subsection takes the five capabilities in order, as rungs. A swap is a
destructive measurement and is counted as one.

**Setting.**
- *Regions.* The target `T` is a region. Its initial pairs `a` are free (unrestricted). The holder
  `H` is disjoint from `T`.
- *Holder start.* The holder starts **free** (its initial pairs `v` unrestricted) unless it is said
  to start **ready** (`v` fixed).
- *Resources.* Every other site is fixed unless a case states otherwise. For each rung a case
  names the initial slot values its proof uses, with any specific values they must take; these are
  the supplied environmental resources, and every other site may then be free. A set is called
  *minimal* when the exact computation on the stated instances (14.9) shows that freeing any one of
  its values breaks the stated construction at its stated times (or, where that is the claim, the
  full-pair measurement); minimality is shown by that computation only, not proved. A set not
  called minimal is only shown to be enough.
- *Holder state.* For the linear rules the holder's pairs at `t` are `B_t v + M_t a + const`
  (`lin_region`, proved).

**The rungs (each implies the one before only where stated).**
- **(L1) Information transfer at `t`.** Some nonconstant function `f` of `a` is determined by the
  state at `t` of the sites outside `T`, whatever `v` is (for a free holder).
- **(L2) Destructive measurement at `t`.** The holder's state at `t` determines a nonconstant `f`
  of `a`, whatever `v` is (for a free holder), by a decoder fixed in advance. Nothing is required of
  what `T` keeps. A swap is an instance. (L2) implies (L1). For the linear rules, (L2) with a free
  holder is section 10's free-holder record: `f` is constant on the cosets of
  `{a | M_t a ∈ range B_t}`. That criterion is `lin_rec_free_holder`, registered and not built; its
  paper derivation is `lin_rec` (proved) applied to the decomposition above.
- **(L3) Nondestructive recording at `t`.** (L2) holds, and `f` is also determined by the state at
  `t` of the sites outside the holder (target and environment), whatever `v` is: a copy, section
  10's `lin_copy_free_holder` (proved). The stronger form, *retained at the target*, asks that
  `T`'s own state at `t` determine `f`.
- **(L4) Persistent memory over a window.** (L2) holds for the same `f` at every time of a window
  of consecutive times. The decoder may depend on the time.
- **(L5) Memory reuse.** The holder measures (L2) a nonconstant function of a target `T_1` at
  `t_1`. At some `t_2 > t_1` its state does not depend on any free initial value (it is prepared
  again). At `t_3 > t_2` it measures (L2) a nonconstant function of a second target `T_2`.
  *Repeated measurement* of one quantity by a holder reset in between is the same with `T_2 = T_1`.

**Rec-0 (vanishing holder block).** If `B_t = 0`, a free holder measures at `t` exactly what a
ready holder measures: the functions of `M_t a`.

*Proof.* The holder's pairs are `M_t a + const` whatever `v` is.

`B_t = 0` is the holder's own preparation condition (criterion P), and it does not depend on which
other sites are free. So each preparation time of a region is a time of (L2) for whatever its block
from the free sites carries.

**Case A: the half-turn (R3-1 to R3-3; within the ledger).** Let `L` be even and `q` odd, and put
`t_0 = qL/2`. Write `M(p, c) = (c, Ac − p)` and `M^{−1}(p, c) = (Ap − c, p)`, so `M + M^{−1} = A`
on both slots and `M^{−1} = J M J` with `J(p, c) = (c, p)`. By R3-2, `M^{t_0 + s} = S^{L/2} M^s`.

- **(L1), (L2) as a swap.** Take `H = R` with `R ∩ (R + L/2) = ∅`, and `T = R + L/2`.
  - At `t_0`, `R` holds `T`'s initial pairs. `T` holds `R`'s, and each other site holds a
    translated environment value; the environment is invariant under the translation.
  - So `R` measures `T`'s full state, and nothing outside `R` depends on `a`: a swap, with no copy.
  - *Resources:* none, for every such `R`. `M^{t_0}` is a translation, so every other site may be
    free. This agrees with `no_copy_unready` and with section 10's empty-environment cases.
    Confirmed by exact computation on the instances, with every other site free.
  - At `q = 2` a free single site measures nothing (`wave_site_free_no_record`).
- **(L3), dimension 1.** Take `L ≥ 4`, `H = {i}`, `T = {j}`, `j = i + L/2`, and every other site
  fixed.
  - At `t_0 + 1` the holder receives `(Mx)(j) = (c_j, c_{j−1} + c_{j+1} − p_j)`. Since `j ± 1 ≠ i`,
    this is `(c_j, −p_j) + const`, and the holder measures the full pair.
  - `c_j` also enters the second slot of `(Mx)(j ∓ 1)`, which the translation carries to the
    environment sites `i ∓ 1`; that slot is `c_{j∓2} + c_j − p_{j∓1}`.
    - For `L ≥ 6`, `j ∓ 2 ≠ i`, and the slot gives `c_j`.
    - For `L = 4`, `j ∓ 2 = i`. Then `c_i` is read from the target site, which receives
      `(Mx)(i) = (c_i, …)`.
  - `p_j` enters only `(Mx)(j)`. So the copies are exactly the functions of `c_j`.
  - At `t_0 − 1`, symmetrically, the holder receives `(M^{−1}x)(j)`, measures the full pair, and
    `p_j` is copied while `c_j` is not.
  - The retained value sits at the environment sites `i ± 1`, not at the target. The target-retained
    form is OPEN.
  - Exact computation on the instances, with every other site fixed, also finds full copies
    (dimension 2) at `t_0 ± s` for `2 ≤ s ≤ L/2 − 1`. This is computation only, not proved.
  - *Resources at `t_0 + 1`*, every other site free, confirmed by exact computation on the
    instances:
    - (L2) of the full pair: the current values `c_{j−1}` and `c_{j+1}`. Minimal.
    - (L3), the copy of `c_j`: `p_{j+1}` alone (or `p_{j−1}` alone). Minimal, at `L = 4` as
      well. The holder measures `c_j` from its first slot with nothing fixed, and site `i + 1`
      holds `(c_{j+1}, c_j + c_{j+2} − p_{j+1})`, with `c_{j+2}` read from site `i + 2`, which
      holds `(Mx)(j + 2) = (c_{j+2}, …)`.
    - The full-pair measurement together with that copy: `c_{j−1}`, `c_{j+1}` and `p_{j+1}` (or
      `p_{j−1}`). Minimal for that combination.
    - Decoding uses the initial values at `j ± 1` and `j ± 2`, which the translation carries to
      `i ± 1` and `i ± 2`.
- **(L4), a window of `L − 1` times.** Same `H` and `T`. For `|s| < L/2` the holder measures `T`'s
  full initial pair at `t_0 + s`.
  - *Proof.* The holder receives `(M^s x)(j)`. For `|s| < L/2 = dist(i, j)` this does not involve
    `x_i`, by the cone (`eq_of_not_reads`, OF-1.4; for `s < 0` through `M^{−1} = J M J`).
  - Its dependence on `x_j` is the site block of `M^{|s|}`, conjugated by `J` for `s < 0`. For
    `|s| < L`, Lemma E gives `u_n = [n even]`, so that block is the identity or the swap, up to
    sign. It is invertible.
  - *Resources:* every site other than `i` and `j`. Minimal for the whole window: by exact
    computation on the instances, freeing any one of their values breaks the full-pair
    measurement at some time of it.
  - The window grows with `L`. Whether this bears on Q2 is for Q2, which is not authorized; no Q2
    conclusion is drawn.
- **(L5), memory reuse.** Let `L ≥ 6`, holder `{i}` with `p_i` fixed and `c_i` free,
  `T_1 = {i + 1}` and `T_2 = {j + 1}` with `j = i + L/2`. Every other site is fixed, among them
  `i − 1`, `j` and `j − 1`.
  - At `t = 1` the holder's pair is `(c_i, c_{i−1} + c_{i+1} − p_i)`, so it measures `c_{T_1}`.
  - At `t_0` it holds `j`'s fixed initial pair, so it is prepared again.
  - At `t_0 + 1` it holds `(c_j, c_{j−1} + c_{j+1} − p_j)`, so it measures `c_{T_2}`.
  - The holder is reset and reused by the same update.
  - *Resources:* `x_i`, `c_{i−1}`, `x_j` and `c_{j−1}`; every other site may be free. Confirmed by
    exact computation on the instances. Enough, not minimal: the holder's current value `c_i` may
    be free, so the holder starts only partly ready, and `p_i`, `c_{i−1}`, `x_j`, `c_{j−1}` is
    minimal. The first readiness is the holder's own `p_i`, the second is `j`'s initial pair,
    carried to the holder by the half-turn. Each is supplied at time 0, and the reset consumes
    `j`'s.
  - More generally: if `T` is disjoint from `R ∪ R′`, with `R′ = R + L/2` fixed, then for
    `0 ≤ s < dist(R, R′)` the region `R` at `t_0 + s` measures exactly what the ready region `R′`
    measures at `s`. Beyond that bound it is OPEN.
  - Repeated measurement of one quantity by a reset holder is OPEN. The return `M^{qL} = 1` only
    restores the initial configuration.

**Case B: short-time preparation (R3-5; within the ledger).** Let `d ≥ 2`, `q` odd with
`q ∣ 2d − 1`, and `L ≥ 5`. Let `H = {i}`, `T = {j}` with `j = i + e`, and every other site fixed.

Site `s`'s pair at `t = 3` is `(−(U_1 x_0)_s + (U_2 x_1)_s, −(U_2 x_0)_s + (U_3 x_1)_s)`. For
`L ≥ 6` no walk of length at most 3 wraps, and `(U_1, U_2, U_3)` is:
- `≡ (0, 0, 0)` on the diagonal;
- `(1, 0, −2)` between neighbours. A walk of length 3 between neighbours takes the connecting step
  and a back-and-forth pair, in `6(d − 1) + 3 = 3(2d − 1) ≡ 0` ways;
- `(0, 1, 0)` from `i` to `k = j + e`.

So:
- the holder holds `(−p_j, −2c_j) + const`;
- site `j` holds `(−p_i, −2c_i) + const`;
- site `k` holds `(c_i − p_j, −p_i − 2c_j) + const`.

At `L = 5`, `k = i + 2e = i − 3e`, so one walk of length 3 from `i` to `k` wraps: `(U_3)_{ki} = 1`,
and site `k` holds `(c_i − p_j, −p_i + c_i − 2c_j) + const`. The other entries used are unchanged.
Site `j` determines `x_i`, which removes the extra `c_i`.

The rungs:
- **(L1), (L2), (L3):** at `t = 3` the holder measures the full pair, and the outside (`j` and `k`)
  determines it too: a full copy (dimension 2), for `L ≥ 5`. The value is retained at the
  environment site `k`, not at `j`; the target-retained form is OPEN. At `L = 4` the full copy is
  checked only, by exact computation at `(d, q, L) = (2, 3, 4)` and `(3, 5, 4)`; it is not proved.
- **(L4):** the holder's previous slot at `t = 4` is its current slot at `t = 3` (`leap_prev_succ`),
  so `c_j` is measured at `t = 3` and `t = 4`. Longer windows are OPEN.
- **(L5):** OPEN.
- *Resources:* for (L2), the sites within distance 3 of `i`, other than `i` and `j`; for (L3), in
  addition those within distance 3 of `j` and `k`; every other site may be free. Shown to be
  enough, by the cone of radius 3 and by exact computation at `(d, q, L) = (2, 3, 5)`, `(2, 3, 6)`,
  `(2, 3, 7)` and `(3, 5, 5)`; not shown minimal.

**Case C: odd degree (R3-6; outside (x)).** Let `A² = 1` over a commutative ring, with zero
diagonal. Then `M³ x = (−A x_0, −A x_1)` and `M⁶ = 1`. Let `H = {i}`, `T = {j}`, with `A_{ij}` and
`A_{ji}` units and every other site fixed.
- **(L1), (L2):** at `t = 3` the holder holds `−A_{ij} x_j + const` and measures the full pair.
- **(L3):** if some `k ∉ {i, j}` has `A_{kj}` a unit, then site `j` holds `−A_{ji} x_i + const`
  and site `k` holds `−A_{ki} x_i − A_{kj} x_j + const`, so this is a full copy. Over a field,
  without such a `k` it is a swap; over a general ring that case is not treated, since nonzero
  nonunit entries can leave information outside the holder.
  - Over `GF(2)`, `K4` and the cube satisfy `A² = 1` and copy; `K2` swaps.
  - For a general odd-degree coupling, the holder's first slot at `t = 3` is
    `p_j + (A²)_{ij} c_j + const`, so (L2) holds; (L3) is not treated.
- **(L4):** `c_j` at `t = 3, 4` (previous slot). Longer windows are OPEN.
- **(L5):** OPEN.
- *Resources:* for `A² = 1`, (L2) needs the neighbours of `i` other than `j`, and (L3) in addition
  the neighbours of `j` and `k` other than `i` and `j`; every other site may be free. Shown to be
  enough, from `M³ x = (−A x_0, −A x_1)` and by exact computation over `GF(2)` for `K4` and the
  cube; not shown minimal. For the general odd-degree statement every other site is fixed.

**Case D: the AND rule (R3-10; not the selected rule).** Let `L ≥ 5`. Fix `c_0(i − 2) = 0`,
`p_0(i − 1) = 1` and `c_0(i + 2) = 1`; every other site may be free. Let `H = {i}` and
`T = {i + 1}`, both free.
- **(L1), (L2):** site `i`'s current value at `t = 2` is `p_0(i + 1)`.
  - *Proof.* `c_1(i − 1) = 1` and `c_1(i + 1) = b + p_0(i + 1)`, so
    `c_2(i) = (b + p_0(i + 1)) + b`.
  - The specific values are part of the resource.
  - *Resources:* exactly the three slot values. Minimal: by exact computation over every
    configuration at `L = 5, 6, 7, 8`, the record holds with every other value free, and freeing
    any one of the three leaves no nonconstant function of the target's pair determined by the
    holder at `t = 2`.
- **(L3):** OPEN.
- **(L4):** `p_0(i + 1)` at `t = 2, 3` (previous slot). Longer windows are OPEN.
- **(L5):** OPEN.

**Contrast, `q = 2` (Q1).** A free single-site holder never reaches (L2)
(`wave_site_free_no_record`). Section 10's grid shows (L2) and (L3) for holders of two
or three sites with a fixed environment.

### 14.9 Verdict, scope and classification

**Deviation from the registered procedure.**
- §13 registered for R3 a confirmation procedure: exact computation over one period, with the
  section 9 controls, for every PREP or SLICE YES. That procedure was not followed.
- Every YES and every recording claim in this section rests on a paper proof, except the
  statements 14.8 marks as computation only: the minimality of resource sets, the further Case A
  copies at `t_0 ± s`, and Case B at `L = 4`.
- The writer's uncommitted evaluations are checks of the paper arguments only. They covered:
  - the 1D formulas at `L = 1..12`, `q ∈ {2, …, 9}`;
  - the `t = 2, 3` criterion at `(d, L, q) =` (2, 3, 3), (2, 4, 3), (2, 5, 3), (2, 4, 5), (3, 4, 5),
    (3, 3, 5), (2, 6, 3) and (3, 4, 3);
  - the odd-degree graphs;
  - the AND rule at `L = 6, 7`;
  - the rung claims of 14.8 at small sizes (record and copy dimensions, the (L4) window at
    `L = 6, 8, 10`, the (L5) construction, and the AND record at `L = 7`);
  - the resource sets of 14.8, with every other site free, and their minimality: Case A at
    `q ∈ {3, 5, 7}`, `L ∈ {4, 6, 8, 10}` ((L5) at `L ∈ {6, 8, 10}`); Case B at the
    instances stated there; Case C for `K4` and the cube; Case D over every configuration at
    `L = 5, 6, 7, 8`.
- The independent review ran its own exact checks (independent non-author review of `e192c23a`,
  #1800 comment 7455586933).
  They are review checks only; the owner has not authorized them as the registered evidence.
- The registered procedure is not satisfied, and nothing here treats it as satisfied.

**Within the posit ledger versus outside it.**
- *Within (xiii), (viii), (x) and (xi), with the alphabet `ZMod q` that (xiii) admits.* Main §3.2
  displays `q = 2`. The results here are R3-1 to R3-5 (with the `t = 4` criterion), R3-7, R3-8,
  Rec-0, Cases A and B of 14.8, and R3-9 for every `F`.
- *Outside (x).* R3-6 and Case C: odd-degree couplings, which the cubic lattice's coordination `2d`
  excludes. They are mathematical counterexamples to the generality of Q1's argument, not results
  about the substratum model.
- *Within the form of (xiii), (x) and (xi), but not the rule Main §3.2 selects.* R3-10 and Case D.
  They show that the second-order form alone does not carry Q1's obstruction.

**Per-case verdict (paper proofs; rungs of 14.8; kernel-checked rungs in 14.10).** "yes" means proved on paper here.

| Case | Ledger | Preparation | (L1) transfer, (L2) destructive measurement | (L3) nondestructive recording | (L4) persistent memory | (L5) reuse |
| --- | --- | --- | --- | --- | --- | --- |
| A: R3-1 to R3-3, ring, odd `q`, even `L` | within | yes | yes; full pairs of `R + L/2` at `qL/2` as a swap | yes, dimension 1 at `qL/2 ± 1`, retained in the environment; target-retained OPEN | yes, full pair over `L − 1` consecutive times | yes, holder reset by a fixed environment site; repeated measurement of one quantity OPEN |
| B: R3-5, `q ∣ 2d − 1` | within | yes | yes, a neighbour's full pair at `t = 3` | yes, full pair (`L ≥ 5`), retained in the environment | `c_j` over two times; longer OPEN | OPEN |
| C: R3-6, odd degree | outside (x) | yes | yes; full pair for involutive `A` | yes for involutive `A` with a third neighbour of `j`; `K2` a swap | two times; longer OPEN | OPEN |
| D: R3-10, AND rule | form of (xiii), not the selected rule | yes, for 6 of 16 local environment values | yes, for a specific environment value | OPEN | two times; longer OPEN | OPEN |
| `q = 2` (Q1, contrast) | within | never | section 10 grid: free-holder records for two- and three-site holders; (L2) never for a single-site free holder | section 10 grid: two- and three-site holders | not examined | not examined |

- *The §13 question.* Q1's obstruction is not a property of second-order reversible updates in
  general.
- *Where the obstruction extends.*
  - Every even alphabet in every dimension (R3-4).
  - Every alphabet on odd rings (R3-1).
  - Every `F` at `t = 1` (R3-9).
- *Within the ledger.* With odd alphabets the selected sum rule reaches (L1) to (L3) on the ring
  and in Case B, and (L4) and (L5) on the ring.
- *Readiness.* Every one of these except the swap of Case A uses readiness supplied by a fixed
  environment at time 0.
- *Posits.* No posit change is suggested under §A.29, and none is proposed.

**Readiness budget (for the readiness-budget investigation under #1794).** R3 contributes the
following:
- every positive preparation case moves readiness from the environment and creates none (D5, G);
- preparing a region `V` from a fixed environment `E` needs `|V| ≤ |E|`, and leaves `V`'s initial
  state recoverable from `E` (T);
- (L1) and (L2) as a swap need no ready site (Case A at `qL/2`, for every `R` with
  `R ∩ (R + L/2) = ∅`, with every other site free);
- (L3) needs a ready site (`no_copy_unready`). In Cases A, B and C the retained value is stored in
  environment sites whose initial values were fixed, and decoding uses those values; in Case A
  the single fixed value `p_{j+1}` (or `p_{j−1}`) suffices;
- (L4) in Case A uses every site other than holder and target, fixed, and each is needed (minimal
  on the instances);
- (L5) in Case A consumes one supplied readiness per reset: the holder's own `p_i`, then a fixed
  environment site's pair moved to the holder by the half-turn;
- for the AND rule the needed resource is three specific slot values, not mere fixedness, and
  nothing else need be fixed.

**Scope.**
- These are statements about the kernel definitions `leap` and `waveF`, and, for R3-6, R3-10 and
  Cases C and D, about couplings and rules other than the selected one.
- Read as statements about OI's substratum, the `waveRule` results are conditional on ledger items
  (xiii), (viii) and (x).
- No physical applicability beyond the native model is claimed.
- Every statement concerns unrestricted initial configurations of the free regions, with a fixed
  environment. Restricted and correlated ensembles are R1 and R2, which stay pending.
- H-prep and every other premise keep their statuses.
- That preparation and recording are dynamically possible from a supplied ready environment is
  what is shown. It does not show readiness physically produced without initially supplied
  resources; G and T exclude that for every reversible update.
- These results concern preparation and recording, not visible transition probabilities. They do
  not test Main's alphabet-size hypothesis (§1.2 Remark).

**Classification (§A.31), with the literature.**

| Statement | Class | Note |
| --- | --- | --- |
| G (global reversibility) | CONFIRMING | Landauer 1961; Bennett 1973 |
| T (fixed environment forces transfer) | CONFIRMING | Counting, the injective form of `lin_prep_surjective`; A-THEOREM-RESULT's dual |
| Lemma C, criterion P, short-time criterion | ELABORATING | Standard second-order (Fredkin) solution by Chebyshev polynomials |
| Lemma D, Lemma E | ELABORATING | `U_n(z + z⁻¹) = Σ z^{n−2k}` is standard; in 1D it is the exact discrete d'Alembert solution `f(i + t) + g(i − t)` of the lattice wave equation; the counts are elementary |
| R3-1 (ring iff) | NEW at corpus scope | A complete characterization; the known structure behind it is the discrete d'Alembert solution; not found stated |
| R3-2, R3-3 (half-turn) | NEW at corpus scope | The d'Alembert solution with the mod-`q` cancellation of the winding term; periods of additive automata are classical (Martin, Odlyzko and Wolfram 1984); the identity was not found stated |
| R3-4 (even alphabets) | ELABORATING | A corollary of `wave_site_return` by a ring map, like R3-7 |
| R3-5, and the `t = 4` criterion | ELABORATING | Elementary walk counts |
| R3-6 (odd degree, period 6) | NEW at corpus scope | The mirror of Q1; outside (x); not found stated |
| R3-7 | ELABORATING | A corollary of `wave_site_return` |
| R3-8 | ELABORATING | An instance separating observable from slice |
| R3-9 | ELABORATING | `lin_prep_native_one` without additivity |
| R3-10 | ELABORATING | Shows that the environment's value matters for nonlinear rules |
| Rec-0 | ELABORATING | Immediate from section 10's decomposition |
| Case A (L1), (L2); Case C | ELABORATING | Swap and copy read off a translation or an involution |
| Case A (L3), (L4) | NEW at corpus scope | Copies into a free single-site holder and a memory window growing with `L`, by the selected rule's form |
| Case A (L5); Case B (L3) | ELABORATING | Case A (L5) is the (L2) of the ready region at `s`, translated by the half-turn; Case B's copy is an elementary walk count, like R3-5 |
| Case D | ELABORATING | An instance |

"NEW at corpus scope" claims no literature novelty.

*Literature queries.* The following were run, with standard web search:
- "second-order reversible cellular automaton Fredkin linear mod p Chebyshev polynomial period";
- "Martin Odlyzko Wolfram algebraic properties of cellular automata 1984 additive cycle lengths";
- "Chebyshev polynomials of the second kind modulo p sum of powers z^(n-2k) discrete wave
  equation finite field period".

*What was found.*
- Fredkin's second-order construction (Toffoli and Margolus 1987).
- Polynomial forms of second-order mod-2 automata: Vlasov, arXiv:1407.6553.
- Periods of additive automata: Martin, Odlyzko and Wolfram, Commun. Math. Phys. 93 (1984) 219;
  σ-automata, arXiv:2502.10898.
- Periods of Chebyshev maps over finite fields.

No source was found stating the preparation or recording questions, the half-turn identity, the
odd/even alphabet dichotomy or the period-6 pattern. The search was not exhaustive.

**Productivity test (§A.31, as fixed for Q1 in section 12).** R3 passes. It yields:
- an exact dichotomy for the ring (R3-1);
- a lifting of the no-go to every even alphabet (R3-4);
- positive constructions of preparation and of the rungs (L1) to (L5);

each strictly stronger than a restatement. For the selected sum rule with a fixed environment, site
readiness is available as follows:
- on the ring, exactly when `q` is odd and `L` is even;
- in every dimension, never for even `q`;
- for odd `q` and `d ≥ 2`, at least where `q ∣ 2d − 1` (at `t = 2, 3`) or
  `q ∣ 12d² − 12d + 1` (slice at `t = 4`), and otherwise OPEN.

It is never available for `q = 2`, Main §3.2's instance.

**OPEN.**
- The remaining `d ≥ 2`, odd `q` instances (14.5).
- The exact family of prepared regions on even rings beyond `R ∩ (R + L/2) = ∅`.
- Mixed-parity couplings in characteristic 2.
- Which nonlinear `F` prepare or record.
- The rungs marked OPEN in 14.8.
- FUNC for multi-site regions beyond the grid (section 9).

### 14.10 Kernel statements

The statements below are registered in `LEAN-PLAN.md` §3 and §5 of this directory (plan accepted
at `56e983ea`) and proved in `lean/ObsFoundRecord.lean`, namespace `ObsFound`, section `R3`, at
`10e4c12d6c6479ea1211d7cca40dea0fb972a3a6`. Recipe: plan §9, against Lean v4.33.0, the pinned
Mathlib and `OIBridge` at `main` `a9aa5ae3408c2ebd3c4e33a4457b15e654d92a2a`. The file has no
`sorry`, `admit` or `native_decide`. Independent non-author result review of `10e4c12d` (#1800
comment 7457175112): ACCEPT WITH CHANGES; its changes are applied here.

**Labels (plan §6).** Each statement is in the file as registered, and each `#print axioms` line
is `[propext, Classical.choice, Quot.sound]`. Every output is CONFIRMING: no statement is refuted,
and no proof needs a hypothesis absent from the paper statement. Each paper statement keeps its
class in 14.9; its evidence layer becomes a kernel-checked proof.

| Plan §3 item | Names | Paper statement | Class in 14.9 | Label | §A.31 output |
| --- | --- | --- | --- | --- | --- |
| 1 | `leap_cheb`, `slice_prep_iff_cheb`, `region_prep_iff_cheb`, `cheb_add_inv` | Lemma C, criterion P, Lemma D | ELABORATING | PROVED | CONFIRMING |
| 2 | `ring_half_turn`, `ring_region_prep`, `ring_site_prep` | R3-2, R3-3 | NEW at corpus scope | PROVED | CONFIRMING |
| 3 | `wave_noslice_even` | R3-4 | ELABORATING | PROVED | CONFIRMING |
| 4 | `ring_slice_iff` | R3-1 | NEW at corpus scope | PROVED | CONFIRMING |
| 5a | `ring_half_turn_swap` | Case A (L1), (L2) | ELABORATING | PROVED | CONFIRMING |
| 5b | `ring_copy_cur`, `ring_copy_cur_only` | Case A (L3) | NEW at corpus scope | PROVED | CONFIRMING |
| 5c | `ring_window_fwd`, `ring_window_bwd` | Case A (L4) | NEW at corpus scope | PROVED | CONFIRMING |
| 5d | `ring_memory_reuse` | Case A (L5) | ELABORATING | PROVED | CONFIRMING |
| 5e | `torus_copy_three` | Case B (L3) | ELABORATING | PROVED | CONFIRMING |

The `waveHom` statements concern the update `leap` with `waveHom d L q 1` on `ZMod q`. Read as
statements about OI's substratum they carry ledger items (xiii), (viii) and (x), as in 14.9.

**Controls (plan §5).** Each control below was proved, with its `#print axioms` line
`[propext, Classical.choice, Quot.sound]`, at `708778b76`, the commit that registered the
statements, before any label; it is unchanged at `10e4c12d`.

| Control | Name | Covers (plan §3 item) |
| --- | --- | --- |
| C-idx | `control_cheb_index` | 1 |
| K-inst | `control_half_turn_L4_q3` | 2, 4, 5a to 5d |
| CC-even | `countercontrol_half_turn_q2` | 2, 4 |
| CC-shift | `countercontrol_half_turn_shift` | 2 |
| CC-odd | `countercontrol_noslice_odd` | 3 |
| CC-window | `countercontrol_window_bound` | 5c |
| CC-copy | `countercontrol_copy_unfixed` | 5b |
| CC-div | `countercontrol_torus_div` | 5e |

The coordinate lemmas the controls use (`ringStep`, `waveHom_one_apply`, `iterate_leap_wave_one`,
`torusStep2`, `pt2`, `pt2_eta`, `waveHom_two_apply`, `iterate_leap_wave_two`) print subsets of the
same three axioms. `control_noslice_even_two` is a statement-fidelity check, not a control, and
covers no label: it is `wave_noslice_even` at `q = 2`, with the type of Q1's `wave_noslice`. Its
axiom line contained `sorryAx` through `wave_noslice_even` at `708778b76` and is
`[propext, Classical.choice, Quot.sound]` from `16f1fc4c`, where that theorem is proved.

**Unused hypotheses.** Two registered hypotheses are not used by the proofs.
- `0 < s` in `ring_window_bwd`. At `s = 0` the conclusion is the half-turn swap read at the holder,
  which is `ring_window_fwd` at `s = 0`; the hypothesis separates the two halves of the window.
- `6 ≤ L` in `ring_memory_reuse`. At `L = 4`, `j − 1 = i + 1` and `j + 1 = i − 1`, so the fixed
  values `x_j` and `c_{j−1}` fix both reused targets `c_{i+1}` and `c_{j+1}`: the statement holds
  there with decoders that recover fixed values. For `L ≥ 6` both targets lie outside the fixed
  set. The bound excludes this degenerate case and is not a necessary condition.

The proved statements are therefore formally stronger than registered. No weaker-hypothesis
variant is stated or claimed (plan §6).

**Resources used by the proofs.**

| Statement | Fixed sites | Other hypotheses |
| --- | --- | --- |
| `ring_half_turn_swap` | none | `L` even, `q` odd |
| `ring_copy_cur`, `ring_copy_cur_only` | `p_{j+1}` only | `L` even, `q` odd, `L ≥ 4`; the proof uses it as `L ≥ 3` (a description of the proof, not a necessity result) |
| `ring_window_fwd`, `ring_window_bwd` | every site other than `i` and `j` | `L` even, `q` odd, `s < L/2` |
| `ring_memory_reuse` | exactly `p_i`, `c_{i−1}`, `x_j`, `c_{j−1}`; each is used by a decoder in the proof (a description of the proof, not a necessity result) | `L` even, `q` odd; `L ≥ 6` unused |
| `torus_copy_three` | every site other than `i` and `i + e_k` | `L ≥ 5`, `q ∣ 2d − 1` |

CC-copy, CC-window and CC-div show that the fixed `p_{j+1}`, the window bound and the divisibility
hypothesis are each used at one instance; CC-even and CC-odd do the same for the parity
hypotheses. No control establishes that any other fixed value or bound is needed. The minimality
of the resource sets of 14.8 is exhaustive finite computation, not proof.

**Budget (plan §7, §8).** Two writer sessions, one designated writer, no helper agent, no CI
dispatch. Peak resident memory and time of each file check, against the imports-only baseline of
6.32 GB (limit: baseline plus 2 GB):

| Check | Commit | Time | Peak memory |
| --- | --- | --- | --- |
| Registration (16 `sorry` bodies) | `708778b76` | 17.3 s | 7.15 GB |
| Session 1, items 1 to 4 (#1800 comment 7456850520) | `16f1fc4c` | 18.1 s | 7.29 GB |
| Session 2, item 5 (#1800 comment 7457124162) | `10e4c12d` | 35.3 s | 7.24 GB |
| Result review (#1800 comment 7457175112), baseline 6.41 GB | `10e4c12d` | 22.5 s | 7.37 GB |

**Not registered.** The paper statements of section 14 outside the table above (G, T, R3-5 to
R3-10, Rec-0 and the remaining rungs of 14.8) keep their paper status. R3-6 is not registered
because no registered proof uses it.

## 15. Provenance

- The reviewer's enumerations `probe/rec.py` and `probe/recE.py` (plan review 1, off `main`) are
  superseded as evidence for REC-CHAR and REC-CHAR-E by the kernel proofs. They remain provenance
  only, and no claim rests on them. Plan §7(iii)'s re-run is therefore not needed for any claim
  and was not run.
- An earlier draft of `comp/persist.py` capped times at `N + 1` and under-reported windows; it
  was replaced before any claim used it.
- The decision rules were written in session files before each scan ran; those files and their times are provenance only. The rules as applied are the text in §9.
