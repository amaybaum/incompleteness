# REV-IV (#1741): result of the reassessment of posit (iii), before review

**Standing.** A research record on branch `research/rev-iv-1741-20261207`, cut from REV-III's head `fe4e53e90633245e411da68fa297e9e3676cbf92` and not merged. It executes the frozen unit plan `PLAN.md` (freeze record #1741 comment 7484850186; execution authorized at #914 comment 7484828933). No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed. **Work in progress, unverified:** the premise review and the result review of plan §12 have not been made, and the controls T5 and P need them. Under plan §8 no outcome is rendered until every control is green; `comp/rev4_decide.out` renders none, and §6 below states what blocks it.

**Goal link (§A.47).** Serves #1741 and §A.29's rule that a substratum posit is kept only where observation forces it or a stated result needs it. The unit decides whether any non-circular result of the corpus needs bijectivity of the update (G) as a global commitment. It does not decide whether item (iii) is retired; that is an owner decision (§A.50 items 2 and 6).

## 1. Recipe

Lean environment: toolchain `leanprover/lean4:v4.33.0` with the pinned Mathlib build of the repository's `verification/lean-mathlib/` package and `OIBridge` at `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`, as `lake env` supplies it. The four predecessor modules are compiled first, into a directory `$OUT`, from this branch's tree: REV-FR `ForwardRootedReturn.lean`, REV-MIN `ForwardChannel.lean` and `ForwardOrder.lean`, REV-OBS `InterventionNecessity.lean` (each with `lean -o`). Then, from the record directory:

```
lake env sh -c "LEAN_PATH=\$LEAN_PATH:$OUT lean -R . lean/RevIV.lean"
python3 -I comp/trace_hits.py <repository checkout>
python3 -I comp/rev4_decide.py
```

Expected: exit status 0 for each; output equal to `lean/RevIV.out` (two linter warnings, 22 `#print axioms` lines), `comp/trace_hits.out` and `comp/rev4_decide.out`. The decision script reads the record's files and the predecessor outputs with `git show` at `HEAD` (the checkout at this record's commit; a sparse checkout suffices) and REV-DEP's result at `6555041d15499d4b73f5cf20cab097211e95c652`.

SHA-256 of the record files:

```
11fefd3185fc21bca25a132ef7b618e410326cdd0183ebd817676e9195491a3e  PLAN.md
414c9d15381fc1caf623758e26d7b741439748a67bd7ded2b4f06206c8483f03  TRACE.md
a306a435664d372ca0716a7d97c26a9f606a2030e05697b4941e65f1d7c63f57  RECOMMENDATION.md
654905bf8a17bd25450a88d30bc002efa2ccbcdbd834b4fd887d4201989219f1  lean/RevIV.lean
3e76d771501cbe3756f00e5cb1c8758c52d7f0c254cc11f1ece4c4d7d3923c95  lean/RevIV.out
9c0a20d3aa4702ca7d07105e6eae33eccffd72824a804601a23e87ef79a48c84  comp/trace_hits.py
46575f8792d11df24ba89594d8de8a79a379ac4dfce667281a3425d89ab0676e  comp/trace_hits.out
9e8af6d9f39b73f2a4498dd6ecbd7142410ec814b0e983db04656dc9d9480a17  comp/trace_assign.tsv
2b8913618f7c820a67da69f74dac04d749b6528a40b483750b38dec74e7709c1  comp/rows.tsv
8587055d028833c568c286afdea7fe6764bb108435f91cfa295df8d1c131e4b0  comp/census_map.tsv
b37d5ab23790bb254d7763c88d2def5f7e76556ea5d15e7f94df6d503d3c9cd7  comp/revdep_map.tsv
a79313c2a60a937ddd0f21c20fb51aaed02c801a15ae7e73fdccfe34cea48196  comp/rev4_decide.py
3b3193c8b12c0dd9a5371e6cc181126072ba159dc05214fdfec08c414ce5f8ed  comp/rev4_decide.out
```

**Cited set.** REV-III's `comp/cited_list.py`, run on the text base `3bc7a92607d793196d4be94d2a38f09d34bff0d4`, reproduces REV-III's `lean/cited.txt` byte for byte: 669 identifiers, SHA-256 `1187854d0e1a93c7a3778df43218c3e0e760877cdbb6ef4203b54cc4e0b21b16`. The cited set is unchanged by MAIN12-CORR, and REV-III's census output is reused without a re-run (plan §2).

## 2. Kernel results (`lean/RevIV.lean`)

Exit status 0, no error. Two linter warnings (an unused `simp` argument; an unused hypothesis name). No `sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `implemented_by` or `extern`. Every one of the 22 `#print axioms` lines reads `[propext, Classical.choice, Quot.sound]`. Lean lines: 805, of which 6 form the W-T block (not counted, plan §10), so 799 counted against the cap of 800. Finite carriers throughout; a kernel theorem certifies the stated implication, not the physical standing of any hypothesis.

| Target | Statement | Kernel theorem |
|-|-|-|
| K-C4, control (S) | the forward routed-readback predicates specialize, through `toForward`, to the bijective ones (definitional) | `fwdRouted_toForward`, `fwdRoutedAtStorage_toForward` |
| K-C4, forward ladder | an overlap of two rooted rows at `s` and any identity return at `n > s` give C4r and P-indivisibility within `n`, for every forward realization | `fwd_overlap_forces_return_indivisibility`, `fwd_routed_forces_return_indivisibility`, `fwd_routedAtStorage_forces_return_indivisibility` |
| K-C4, W2s | a return on the prepared support gives a return after every `s`; with routed readback, P-indivisibility within some horizon | `fwd_return_after_of_W2s`, `fwd_overlap_return_after`, `fwd_routed_forces_indivisible_somewhere`, `fwd_routedAtStorage_forces_indivisible_somewhere` |
| K-C4, control (S) | I1 and I2, the bijective originals, each in one line | `spec_I1`, `spec_I2` |
| K-C4, sharpness | `rr` on `Fin 2 × (Fin 2 × Fin 8)`: both routed-readback predicates, W4 (return at 1), FI∞, and P-divisible within every horizon | `kc4_countermodel` |
| K-W (M2), sufficiency | a non-permutation `Γ_1` forces hidden-to-visible influence at step one under a full-support prior with W4, and under one-step double stochasticity | `kw_influence_of_full_support_w4`, `kw_influence_of_ds` |
| K-W, countermodels | the swap with prior `δ_0`: W4, deterministic non-permutation `Γ_1`, no influence; the collapse: 0/1 non-permutation, no influence | `kw_swap_countermodel`, `kw_collapse_countermodel` |
| K-EQ (M13), first direction | with a full-support visible prior, P-indivisibility within `n` forces a readback gap at some order below `n`; no condition on the update | `keq_gap_of_indivisible` |
| K-EQ, second direction | a gap at order `k` forces a non-permutation `Γ_s` with `1 ≤ s ≤ k`; with a return after `k`, P-indivisibility within it | `keq_nonperm_of_gap`, `keq_indivisible_of_gap_return` |
| K-EQ, sharpness | `rr` has a gap at order 2 and W4 and no P-indivisibility | `keq_countermodel` |
| P1 | REV-OBS's six-state map satisfies FI∞ and W4 | `p1_six_fiInfty_w4` |
| W-T (I3) | on a finite type, `T ∘ f ∘ T ∘ f = id` with `T` involutive makes `f` bijective | `wt_bijective` |

K-C2 was not attempted: the M7 passage states C2-structural retention "in every bijective realization", a conditional, so plan §10's trigger (an unconditional premise) is not met.

Discovery answer for K-C4 (plan §10): routed readback does not force P-indivisibility within any horizon without a return after the routed index. `rr` has both readback predicates and a return at `1 ≤ s`, and is P-divisible within every horizon. The weakest condition found for I1 and I2 stays "a TV revival of the overlapping rows after `s`" (off-menu; `tv_revives_of_nearReturn`, `c4r_implies_pIndivisible` on `main`), with W4>s and W2s as menu-side sufficient conditions.

Discovery answer for K-EQ: the direction from indivisibility to a memory obstruction needs no condition on the update once the recurrence order `L` of Main is replaced by the indivisibility horizon `n`. The converse needs a return after the gap order, and `rr` shows it fails without one.

## 3. Controls

From `comp/rev4_decide.out`:

| Control | Status |
|-|-|
| (K) | green: exit 0, no forbidden token, 22 permitted axiom lines, 799 counted lines |
| (S) | green: `fwdRouted_toForward`, `fwdRoutedAtStorage_toForward`, `spec_I1`, `spec_I2` |
| (X) | green: `kc4_countermodel`, `kw_swap_countermodel`, `kw_collapse_countermodel`, `keq_countermodel`, `p1_six_fiInfty_w4` |
| witnesses | 103 references in `comp/rows.tsv` checked: each RevIV, REV-III, REV-MIN, REV-OBS and REV-RED witness has a permitted axiom line in its output; each REV-FR witness is a theorem of its module, whose result states permitted axioms for every line (REV-FR records no output file); each `main` witness is a declaration of the REV-III census |
| T1 | green: 1,456 hit paragraphs in 45 files, each assigned once |
| T2 | green: 195 of 195 census identifiers mapped |
| T3 | green: 54 of 54 REV-DEP §2 rows mapped |
| T4 | green |
| T5 | pending: reviewer re-check of 72 sampled N assignments |
| P | pending: the writer found no contradicted predecessor verdict and no contradicted Main statement; the reviewer's confirmation is absent |

## 4. Rows

`comp/rows.tsv` holds one line per row and direction (258 lines): class, need, sufficiency witness, a model with the need and not G, sharpness witnesses, layer, source and pending item. The writer entered the classes; the result reviewer checks that each witness proves its row (plan §8). Counts: A 0, A_X 0, B 38, C 15, D 176, O 2, U 27. B rows with source (xiii): 13 (R3-xiii, I3, II5, SB-arrow, GR-R17, seven Group V rows on the (xiii) update, `ruleDynamics`).

**REV-III's carried rows (15).** Carried with their classes and witnesses, not re-proved: Nat-2, Nat-3, S⇔D⇔Q_fb, the census rows `invariance_does_not_select`, `D_imp_Qfb`, `isDiag_Phi` and the 13 lift rows D; Lemma 3 on the whole carrier, C5, `permMatrix_mem_unitaryGroup` B; the 7 Quasilocal/SecondOrderDrive rows B with source (xiii); the DS marginal C at E1; CP-indivisibility C at W4 with FI∞; recurrence-scale P-indivisibility C at W4; `rootedMap_periodic` C at W2s (sharpness shown at W4, open at FI∞).

**Group I.**

| Row | Class | Need | Witnesses |
|-|-|-|-|
| I1 `routed_forces_indivisible_somewhere` | C | W4>s; W2s sufficient | sufficiency `fwd_routed_forces_return_indivisibility`, `fwd_routed_forces_indivisible_somewhere`; not G: REV-FR `c3_support_return_not_bijective` with `fwd_return_after_of_W2s`; sharp at W4 and FI∞: `kc4_countermodel`; (S) `spec_I1` |
| I2 `routedAtStorage_forces_indivisible_somewhere` | C | as I1 | as I1, storage-time forms; (S) `spec_I2` |
| I3 `Reciprocity.theorem_19` | B | G, entailed by the hypothesis `φ⁻¹ = TφT` | `wt_bijective`; the consumer is asserted of the (xiii) update (SM Thm 17), source (xiii) |
| I4 `bijectiveOperator_conjTranspose` | B | G | reading: the permutation is taken as a substratum intervention (GR substratum-source form) |
| I5 `correlationExtension_preservesDiag` | B | G | reading: the completion of a substratum bijection is the hypothesis |
| I6, I7, I8 | D | none | reading: relabelling of energy levels or of a spectrum; operator-repertoire permutations |

**Group II.** II1 (→) C at W2s by its forward form (REV-FR `forwardReturnRealizable_iff_pper`, not G `c3_support_return_not_bijective`, sharp at W4 `c4_return_not_periodic`); II1 (←) D (`pper_has_responseRealization`, construction). II2 split into S ⇒ D (`S_imp_D`), D ⇒ Q_fb (REV-III `k0_fwd_equivalence`) and Q_fb ⇒ S (`Qfb_imp_S`, unitarity of `U`, not of the update), each D. II3, II4 D (constructions; II4's permutation extends an injection inside II3). II5 B with source (xiii). II6–II15 D by reading (corner, state-symmetry, relabelling, layer and operator-repertoire permutations).

**Group III (Main).**

| Row | Class | Need or pending item | Witnesses or provisional reading |
|-|-|-|-|
| M1 | B | G (whole carrier); D on the eventual image | REV-III `k1_specialization`, `k1_unif_invariant`, `k0_lemma3_literal_countermodel`, `k1_eventual_image` |
| M2, C1 clause | C | W4 under a full-support prior, or one-step double stochasticity (off-menu) | `kw_influence_of_full_support_w4`, `kw_influence_of_ds`; not G: hidden merge; sharp: `kw_swap_countermodel`, `kw_collapse_countermodel` |
| M2, return clause | C | W4 | REV-MIN `fwd_pIndivisible_of_return_nonperm`, `m3_facts` |
| M3 | U | premise REV-DEP R22 | provisional D |
| M4, no-gap clause | U | premise REV-DEP R19a | provisional D |
| M4, unitarity clause | B | G | REV-MIN `pushMat_mem_unitaryGroup_iff` |
| M5 | D | none | `isPermMatrix_of_stochastic_inverse` |
| M6 | U | premise REV-DEP H5 | provisional D |
| M7 | U | premise REV-DEP R14 | provisional C at W1 (W2s), sharpness open |
| M8 | U | premise REV-DEP H12-6m | provisional C |
| M9 | U | premise REV-DEP R26 | provisional D |
| M10 | U | premise REV-DEP R29 | provisional B with source (xiii) |
| M11 (H9, H10) | U | premises REV-DEP H9, H10 | provisional C at W1; B |
| M12, all integer times | U | premise REV-DEP H13′-at | provisional C at W2s |
| M12, finite horizon | D | none | `S_imp_D` |
| M13, indivisible ⇒ gap | D | none (full-support visible prior; horizon `n` in place of `L`) | `keq_gap_of_indivisible` |
| M13, gap ⇒ indivisible | C | W4>k | `keq_indivisible_of_gap_return`, `keq_nonperm_of_gap`; sharp: `keq_countermodel` |
| M14 | C | W2s | REV-FR `forwardReturnRealizable_iff_pper`; sharp at W4 `c4_return_not_periodic`; with no condition only targets that are not eventually periodic are excluded (REV-DEP §5, paper) |
| M15 | O | forcing undetermined (§5) | REV-OBS `nr_of_bijective`, `fiInfty_w4_of_nr`; REV-RED `fr_reduced_agreement`; REV-III `k0_fwd_equivalence` |

**Group IV (S rows from the trace).** D: MX1 (reverse lemma, bijection constructed in the conclusion), MX2 (`fwd_overlap_forces_return_indivisibility`), MX5, MX5b, SB-branch, SM-1a, SM-d3, GR-scr. B with G as a stated hypothesis or entailed by one: SB-24.4, SB-24.5, SM-rec, SM-prep, SM-ready, GR-GSL, GR-A, IN-bh, CO-gate, BK-rec. B with source (xiii): SB-arrow, GR-R17 (`wt_bijective`: microreversibility entails G). U: GR-BD (C at W1 by reading, no sufficiency witness), GR-R25 (premise REV-DEP R25). O: MT-rung6 (Methodology's injectivity rung, offered as support; its forcing is M15's).

**REV-DEP rows with no other REV-IV row (15).** H1, H8, H11, H11′, H11″, H12-4, R20a, R21, R23, R24-RIGID, R24-HIST, R24-GLUE, R30, R31, R32: entered as rows `DEP-*`, class U until the premise review, each with REV-DEP's class as the provisional reading.

**Group V (111 identifiers).** The mechanical screen (statement forms of plan §6.4 and the named definitions) flags 23 statements: unitary matrices of operational or emergent carriers (`Wᴴ * W = 1`, `U ∈ unitaryGroup` of a `Q_fb` realization), algebra isomorphisms of the quasilocal characterization, a parallel-composition equivalence, and the (xiii) layers. Read by statement and use: 7 rows built on the (xiii) update (`leap_leap_symm`, `driveQ_*`, `layerQ_*`, `swapQ_*`) B with source (xiii); 6 `StructuralClosure`/`LiftSource` rows on the substratum class B, since the class of monomial operators is identified with the substratum's interventions and that identification carries G, while the kernel statements hold of monomial operators; 98 rows D (operational hierarchy, completion and reachability theorems, `Qfb_imp_S`, quasilocal isomorphisms and their uniqueness). Each of the 13 `iff` statements is split; both directions are D.

**Group VI (34 identifiers).** The screen of each statement and value for the named forms and constants flags 24; every row was read. `C3.*` and `HiddenMemory.*` (8): D, by the proofs, which apply `R.step` forward only (`capacity_floor_of_fun` is general in the readout). This supports at reading level, not in the kernel, Main's paper premise that the data-processing step holds for non-injective completions (plan §6.4). `routed_forces_return_indivisibility`, `routedAtStorage_forces_return_indivisibility` and the two `RecurrenceHorizon` rows: C at W4>s by their forward forms (`fwd_*_forces_return_indivisibility`), sharp by `kc4_countermodel`. `ruleDynamics`: B with source (xiii). `readWriteOperator_supplied`, `bijectiveOperator_monomial`: B (identification as in Group V). The other 22: D (symmetry groups, operator repertoire, matrix algebra, non-implications, forward `rootedMap_zero`); `ohInvariant_iff` is split.

## 5. The observational row M15

The cited input (Main §1.2 "observed near-unitarity"; the Liouville, information-paradox and no-hiding support after Lemma 3; Substratum (A2)'s matter-wave frontier) is class O. Its forcing depends on the scope of the observation, which plan §4 requires to be fixed (carrier, experiment family, prior and instrument identification), and the cited text does not fix it:

- Read as agreement, at every horizon, with a reversible description that carries the uniform prior and applies the same visible maps, in `𝔈_perm`, `𝔈_reset` or the passive family, the input forces FI∞ ∧ W4 and no stronger menu condition (REV-OBS §5.3, with one paper step reviewed in REV-OBS's result review; REV-RED L1–L2: Red does not raise it to G).
- Read in REV-OBS's E1 form, or under Main §3.4's comb, where the reversible description chooses its own prior and instruments, it forces G0 (REV-OBS §5.1 and §6; REV-III K0: unitary emergent descriptions arise from forward realizations).
- Finite-precision agreement over finitely many horizons is not covered by the first reading.

Under plan §8 this decides between RECOMMEND-RETIRE and RECOMMEND-WEAKEN-TO-(FI∞ ∧ W4), if no unresolved row is A. FI∞ ∧ W4 is implied by G, so it would be a strict logical weakening with the empirical-content accounting of §9(b). MT-rung6 inherits the same question. The record names the question and does not answer it; the result reviewer, or the owner where a scope ruling is needed, fixes the scope.

## 6. Outcome

Not rendered. `comp/rev4_decide.out` ends "controls pending". What blocks it:

1. 27 U rows: 25 wait for the premise review of the REV-DEP derivations they use (M3, M4 no-gap clause, M6–M12, GR-R25 and the 15 DEP rows); GR-BD needs a sufficiency witness; and the class of each depends on that review.
2. The scope of M15 and MT-rung6 (§5).
3. T5 and P, which need the result reviewer.
4. Layer-0 (a)–(c), which can be assessed only once the rows are classed (§7).

No row is class A or A_X. That is a statement about the rows classed so far, not a verdict: a U row may still turn out A when it is reviewed.

## 7. Layer-0 accounting as measured (plan §9)

**(a) Preserved controls.** Each control of plan §9(a) is preserved with its row's need as an explicit hypothesis, as far as its row is classed: S⇔D⇔Q_fb (D); Lemma 3 on the eventual image (D) and on the whole carrier under G (B); the stochastic-inverse lemma (D); recurrence-scale P-indivisibility (C, W4) and the routed discharge (C, W4>s); CP-indivisibility (C, W4 with FI∞) and the doubly stochastic marginal (C, E1); the non-permutation witness (C); C5 (B); hidden memory and C3 (D); the continuous path (B, source (xiii)); the consolidation no-go (C, W2s). Pending their rows: the readback lemma (M6), the cone and Bell corollary (M3), §4.6 (M4), the one-step coherence theorem (M10). The predecessor results are unchanged: this record edits none of them. The consolidation no-go changes content if it is used without a hypothesis: without W2s it excludes only targets that are not eventually periodic (M14).

**(b) Empirical content.** Under the representation-choice reading of (iii) (ruling 2):
- unchanged: every D row;
- conditional on a local hypothesis: every B row (G, or (xiii) as its source) and C row (W4, W4>s, W2s, E1, FI∞);
- newly admissible: the P1 signature (a hidden merge at one visible root, invisible to passive statistics at every horizon and separated by the intervened step orders of `𝔈_perm` and `𝔈_reset` from every reversible description with the uniform prior and the same visible maps; no separation under `𝔈_comb`); the six-state map satisfies FI∞ ∧ W4 (`p1_six_fiInfty_w4`) and fails W2s and G (REV-OBS); and all-time families that are eventually periodic but not periodic (M14);
- lost falsifiers: none under this reading, since (iii) excludes no observation as a representation choice.

Under the commitment reading, or with (REV) adopted, OI excludes the P1 signature, and retiring (iii) removes that falsifier; it also removes the exclusion of eventually periodic non-periodic all-time families. P2a and P2b are reported as candidates only; neither is shown to follow from the revised premises and not under (iii), and neither is matched to a datum, so neither counts (plan §9(b)). This accounting is complete only when the U rows are classed.

**(c) Hard to vary.** (c1) Every C row names its need with a sufficiency witness and, where claimed weakest, a sharpness countermodel from the menu. (c4) No class was changed after its witness was read except by a kernel result of this record (I1, I2, M2, M13). (c5) Every row is read by its mathematics. (c2), (c3) and (c6) depend on the outcome and are not assessed.

## 8. Findings (§A.31)

- **NEW.** I1 and I2 need neither G nor W2s: a return of the rooted map after the routed index suffices, and the kernel countermodel `rr` shows that W4 and FI∞ together do not.
- **NEW.** Main's §2.3 memory obstruction (M13): indivisibility forces a readback gap below the indivisibility horizon with no condition on the update; the bound "below the recurrence order L" is the bijective special case.
- **ELABORATING.** M2's C1 clause holds under a full-support prior with W4, and under one-step double stochasticity; each condition is needed (swap, collapse).
- **NEW.** The observational support for (iii) (M15) has no fixed scope in the text, and its forcing (FI∞ ∧ W4 or G0) depends on the scope. Assumption-watch marker: a statement that observation supports reversibility names the prior and the instruments the reversible description is allowed.
- **CONFIRMING.** Every mention of reversibility in the book's FULL file has a chapter mirror with the same text.

## 9. Deviations from the plan

- `RevIV.lean` writes two small matrix and vector literals (`rrP`, and a history in the K-EQ countermodel) with `Matrix.vecCons` and `Matrix.vecEmpty` in place of Mathlib's matrix and vector literal notations, whose bang sequences the repository's text check rejects; the mathematics is unchanged.
- Two blank lines and one `#print axioms` line were changed after the first compile, to bring the counted lines within 800 and to record the axioms of `fwd_overlap_forces_return_indivisibility`, the witness of MX2. Recompiled; 14 Lean invocations in all.
- The Group VI value screen reads the declaration's source text in the `OIBridge` tree at `4a2c1d9b`, not the elaborated constants; a constant reached only through elaboration (for example an instance) is not seen. Every flagged and unflagged row was read, so the screen only orders the reading.
- REV-DEP rows with no other REV-IV row are entered as U rows (`DEP-*`), so that T3 maps them to rows rather than leaving them unmapped.

## 10. §A.42 item 8 trace

| Reference | Claim it supports | Class |
|-|-|-|
| `origin/main` `3bc7a92607d793196d4be94d2a38f09d34bff0d4` | the text traced; the cited-set recheck | support on `main` |
| `4a2c1d9bbffd72e13936fa194c1f607e90854a0e` | the `OIBridge` declarations read and cited (`main:` witnesses) | support on `main` |
| REV-DEP at `6555041d15499d4b73f5cf20cab097211e95c652` | the provisional readings of the U rows; T3 | support on `main` (paper; used as a premise only after the premise review) |
| REV-FR `6944afc7d96158f105254bc2f5eb9b2617385b59` | `ForwardRootedRealization`, `toForward`, FR-1, C3, C4; witnesses of I1, I2, II1, M13, M14 | support off `main` (gap) |
| REV-MIN `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f` | `FIInfty`, `W4`, `fwd_pIndivisible_of_return_nonperm`, `m3_facts`, `PhiF_*`, `pushMat_mem_unitaryGroup_iff` | support off `main` (gap) |
| REV-OBS `cc82efdcbcba86034b88e9763451846feceb9b76` | `six`, `uniformReal`, `nr_of_bijective`, `fiInfty_w4_of_nr`; M15 | support off `main` (gap) |
| REV-RED `2ac7986f765d852fc538364405b8f24c578d58f9` | `fr_reduced_agreement`; M15 | support off `main` (gap) |
| REV-III `fe4e53e90633245e411da68fa297e9e3676cbf92` | the census output, K0, K1, K3, the carried rows | support off `main` (gap) |
| #914 comments 7483443612, 7484157532, 7484392683, 7484828933; #1741 comment 7484850186 | owner direction, rulings, execution authority, freeze | provenance |

The gaps close only by landing: this record lands no earlier than the five predecessor records.

## 11. Resources

Lean: 14 invocations (6 for the predecessor modules, 8 for `RevIV.lean`), the longest about 200 s, peak resident memory about 4.3 GB, one process at a time under the lock. Python under `nice`. Free disk on the session's filesystem stayed near 1.9 GB.
