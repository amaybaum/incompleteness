# REV-IV (#1741): result of the reassessment of posit (iii)

**Standing.** A research record on branch `research/rev-iv-1741-20261207`, cut from REV-III's head `fe4e53e90633245e411da68fa297e9e3676cbf92` and landed on `main` with its predecessor and successor records by the REV-INTEG integration (#1741). It executes the frozen unit plan `PLAN.md` (freeze record #1741 comment 7484850186; execution authorized at #914 comment 7484828933). No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed. **Work in progress, unverified.** The premise review and the result reviews of plan §12 have been made. T5 failed at its first sample and again at the result reviewer's second sample (§12); after the corrections the reviewer re-recorded the check, and every control is green. The reviewer accepted the classes (`comp/review_result.tsv`). Under plan §8 `comp/rev4_decide.out` renders the outcome INCOMPLETE (§6). The three U rows and the Layer-0 parts that the outcome names are completed by REV-IV-C; `RECOMMENDATION.md` keeps its INCOMPLETE state as rendered at `c9db9687c1398a37bf44222075cdf6e8b1502bf3`, and for the outcome it is superseded by REV-IV-C's rendering; the review texts are `REVIEW-PREMISE.md` and `REVIEW.md` (provenance in `REVIEW-PROVENANCE.md`).

**Goal link (§A.47).** Serves #1741 and §A.29's rule that a substratum posit is kept only where observation forces it or a stated result needs it. The unit decides whether any non-circular result of the corpus needs bijectivity of the update (G) as a global commitment. It does not decide whether item (iii) is retired; that is an owner decision (§A.50 items 2 and 6).

## 1. Recipe

Lean environment: toolchain `leanprover/lean4:v4.33.0` with the pinned Mathlib build of the repository's `verification/lean-mathlib/` package and `OIBridge` at `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`, as `lake env` supplies it. The four predecessor modules are compiled first, into a directory `$OUT`, from this branch's tree: REV-FR `ForwardRootedReturn.lean`, REV-MIN `ForwardChannel.lean` and `ForwardOrder.lean`, REV-OBS `InterventionNecessity.lean` (each with `lean -o`). Then, from the record directory:

```
lake env sh -c "LEAN_PATH=\$LEAN_PATH:$OUT lean -R . lean/RevIV.lean"
python3 -I comp/trace_hits.py <repository checkout>
python3 -I comp/rev4_decide.py
python3 -I comp/rev4_decide_test.py
```

Expected: exit status 0 for each; output equal to `lean/RevIV.out` (two linter warnings, 22 `#print axioms` lines), `comp/trace_hits.out`, `comp/rev4_decide.out` and `comp/rev4_decide_test.out`. The decision script reads the record's files and the predecessor outputs with `git show` at `HEAD` (the checkout at this record's commit; a sparse checkout suffices) and REV-DEP's result at `6555041d15499d4b73f5cf20cab097211e95c652`.

SHA-256 of the record files:

```
11fefd3185fc21bca25a132ef7b618e410326cdd0183ebd817676e9195491a3e  PLAN.md
4f2603d67aaf24920a755d07eec66e19bcf8978b6f6234c201a43dec6d23ba34  TRACE.md
c72a5dbb70f1810b779fee374962ae07a251b0224448bac1f4072951348e0705  RECOMMENDATION.md
654905bf8a17bd25450a88d30bc002efa2ccbcdbd834b4fd887d4201989219f1  lean/RevIV.lean
3e76d771501cbe3756f00e5cb1c8758c52d7f0c254cc11f1ece4c4d7d3923c95  lean/RevIV.out
9c0a20d3aa4702ca7d07105e6eae33eccffd72824a804601a23e87ef79a48c84  comp/trace_hits.py
46575f8792d11df24ba89594d8de8a79a379ac4dfce667281a3425d89ab0676e  comp/trace_hits.out
70b97e61167a26c840164613037057f32d2a6aa9169137bc757f621dd3cf6c13  comp/trace_assign.tsv
e4c99c0fd373c017d94e34ee936b817fa5d6ed22948a0792942754a33b0212fa  comp/rows.tsv
8587055d028833c568c286afdea7fe6764bb108435f91cfa295df8d1c131e4b0  comp/census_map.tsv
b37d5ab23790bb254d7763c88d2def5f7e76556ea5d15e7f94df6d503d3c9cd7  comp/revdep_map.tsv
5bf9c11e9460268b131e2bb7a6239e147058fd32a658674e225eae6675971db1  comp/review_premise.tsv
16f6c27383492f818f2b920018b92635323446d7367434bcaa5622ee78e66cf0  comp/review_result.tsv
501d60decb962a829a8cce0391bb465b35b3aff73fda03411bcb6cce56aa4625  comp/review_T5.tsv
0ce3e4bd03dbbd67fe9e4c36ccdfc0e3c8d91acf8fda26ca38e6a0e5b8a9bef8  comp/rev4_decide.py
d71895b40e67a509c37cfa4be49edd50d89104876f39ae0952b056a5118324ba  comp/rev4_decide.out
8d9d73f9771fc0cfd42e89e86a567280930f2a3cf212d7b95ac8ce4c75ca898b  comp/rev4_decide_test.py
6e366d5e597d674c425bce7c2aa14a17e983ac14d91edd7375d3b04f45aa2a54  comp/rev4_decide_test.out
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

Discovery answer for K-EQ: the direction from indivisibility to a memory obstruction needs no condition on the update once the recurrence order `L` of Main is replaced by the indivisibility horizon `n`. A return after the gap order suffices for the converse, and `rr`, whose hidden prior is not of full support, shows that the converse can fail with a return only before the gap order. Under a full-support hidden prior no such countermodel is known; the exhaustive search of the review (|V| = 2, |H| ≤ 3, uniform priors, horizons up to 8) found none.

## 3. Controls

From `comp/rev4_decide.out`:

| Control | Status |
|-|-|
| (K) | green: exit 0, no forbidden token, 22 permitted axiom lines, 799 counted lines |
| (S) | green: `fwdRouted_toForward`, `fwdRoutedAtStorage_toForward`, `spec_I1`, `spec_I2` |
| (X) | green: `kc4_countermodel`, `kw_swap_countermodel`, `kw_collapse_countermodel`, `keq_countermodel`, `p1_six_fiInfty_w4` |
| witnesses | 151 references in `comp/rows.tsv` checked: each RevIV, REV-III, REV-MIN, REV-OBS and REV-RED witness has a permitted axiom line in its output; each REV-FR witness is a theorem of its module, whose result states permitted axioms for every line (REV-FR records no output file); each `main` witness is a declaration of the REV-III census; each `premise:` witness has the verdict VALIDATED or VALIDATED-NARROWER in `comp/review_premise.tsv`. The six implications between menu conditions that the decision rule uses (G ⇒ W2s ⇒ FI∞, W4; G ⇒ NR ⇒ FI∞, W4) are checked the same way |
| T1 | green: 1,456 hit paragraphs in 45 files, each assigned once |
| T2 | green: 195 of 195 census identifiers mapped |
| T3 | green: 54 of 54 REV-DEP §2 rows mapped |
| T4 | green |
| T5 | failed at the first sample (4 of 72 misassigned) and at the second (1 of 69, and 6 more in the file re-checks); green after the corrections: 7 misassignments recorded and corrected, sample offset 4 pinned to `0c0530a4`, 68 of 68 sampled and 511 of 511 re-check assignments checked (§12) |
| P | green: no predecessor verdict and no Main statement contradicted (result review) |

## 4. Rows

`comp/rows.tsv` holds one line per row and direction (264 lines): class, need, sufficiency witness, a model with the need and not G, sharpness witnesses, layer, source and pending item. The writer entered the classes; the result reviewer checks that each witness proves its row (plan §8). Counts: A 0, A_X 0, B 41, C 26, D 192, O 2, U 3. B rows with source (xiii): 14 (R3-xiii, I3, II5, SB-arrow, GR-R17, M10, seven Group V rows on the (xiii) update, `ruleDynamics`).

The rows that waited for the premise review are classed from its verdicts (`comp/review_premise.tsv`, a transcription of the verdict column). A premise validated only in a narrower scope supports its row only in that scope: the M4 no-gap clause (R19b), DEP-R24-RIGID (R24-RIGID) and GR-R25 (R25). The premise reviewer also compiled, in a scratch copy of `OIBridge/HiddenMemory.lean` with the update typed as an arbitrary map, the H6 results for every deterministic completion. That kernel check is review evidence only and is not reproduced in this record: reproducing it would add Lean lines beyond the cap (799 of 800 counted). No row relies on it; the rows that use H6 (M7's memory-bearing retention, DEP-R21 and the Group VI `HiddenMemory.*` rows) rest on the validated paper premise and on reading.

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
| M2, return clause | C | W4 | REV-MIN `fwd_pIndivisible_of_return_nonperm`; not G: REV-III `k0_lemma3_literal_countermodel`; sharp: REV-MIN `m3_facts` (m3: full support, FI∞, not W4, P-divisible) |
| M3 | D | none | premise R22 (validated): read sets, propagation and the Bell corollary use no inverse |
| M4, no-gap clause | D in the narrowed scope | none on the eventual image or under an invariant law (the setting of (IL)) | premise R19b side claim (validated narrower): on the whole carrier of a non-injective map the clause fails (constant map on {a, b}), so the whole-carrier wording needs G or W2s-type support and is an edit target |
| M4, unitarity clause | B | G | REV-MIN `pushMat_mem_unitaryGroup_iff` |
| M5 | D | none | `isPermMatrix_of_stochastic_inverse` |
| M6 | D | none | premise H5 (validated): the readback bound reads only the visible law |
| M7, maximal retention (disjoint posteriors, every law) | C | W1 | premise R14 (i); not G: premise H9's map (φ(0) = φ(1) = 0, support {0}); W1 not necessary, sharpness open |
| M7, retention required for memory-bearing laws | D | none | premise R14 (ii) through H6(b): every deterministic completion |
| M8 | C | FI∞ ∧ NR (both stated hypotheses of Main) | premise H12-6m; not G: REV-FR `c3_support_return_not_bijective` with REV-MIN `fiInfty_of_returnsOnSupport`, (NR) there by exact return (paper); sharpness open |
| M9 | D | none | premise R26: the characterization and (iv) concern the operational carrier; the no-supply clause is the B row `V-substratumGen_not_control` |
| M10 | B, source (xiii) | G | premise R29: the displayed update is the (xiii) form with an explicit inverse |
| M11, past recoverable (H9) | C | W1 | premise H9: sufficient at W1, fails with no condition; W1 not necessary, sharpness open |
| M11, global information preservation (H10) | B | G | premise H10: entails G on a finite carrier |
| M12, all integer times | C | W2s (finite carrier) | premise H13′-at; not G: REV-FR `c3_support_return_not_bijective`; sharpness at W4 or FI∞ not addressed |
| M12, finite horizon | D | none | `S_imp_D` |
| M13, indivisible ⇒ gap | D | none (full-support visible prior; horizon `n` in place of `L`) | `keq_gap_of_indivisible` |
| M13, gap ⇒ indivisible | C | W4>k | `keq_indivisible_of_gap_return`, `keq_nonperm_of_gap`; sharp: `keq_countermodel` |
| M13, gap at k ⇒ non-permutation `Γ_s`, `1 ≤ s ≤ k` | D | none | `keq_nonperm_of_gap` |
| M13, indivisible within n ⇒ non-permutation `Γ_s`, `s < n` | D | none (full-support visible prior) | `keq_gap_of_indivisible`, `keq_nonperm_of_gap` |
| M13, non-permutation `Γ_s` ⇒ indivisible | C | W4>s | REV-MIN `fwd_pIndivisible_of_return_nonperm`; not G: `c3_support_return_not_bijective` with `fwd_return_after_of_W2s` |
| M13, non-permutation `Γ_s` ⇒ gap below n | C | W4>s (full-support visible prior) | as the previous row with `keq_gap_of_indivisible`; without a return the direction fails (exhaustive: 14,994 maps on |V| = 2, |H| = 3 with a non-permutation `Γ_s` and no gap at any order ≤ 8); kernel sharpness open |
| M14 | C | W2s | REV-FR `forwardReturnRealizable_iff_pper`; sharp at W4 `c4_return_not_periodic`; with no condition only targets that are not eventually periodic are excluded (REV-DEP §5, paper) |
| M15 | O | forces G0 under reading (b) (§5) | under reading (a), a conditional theorem: REV-OBS `nr_of_bijective`, `fiInfty_w4_of_nr`; REV-RED `fr_reduced_agreement`; REV-III `k0_fwd_equivalence` |

**Group IV (S rows from the trace).** D: MX1 (reverse lemma, bijection constructed in the conclusion), MX2 (`fwd_overlap_forces_return_indivisibility`), MX5, MX5b, SB-branch, SM-1a, SM-d3, GR-scr. B with G as a stated hypothesis or entailed by one: SB-24.4, SB-24.5, SM-rec, SM-prep, SM-ready, GR-GSL, GR-A, IN-bh, CO-gate, BK-rec. B with source (xiii): SB-arrow, GR-R17 (`wt_bijective`: microreversibility entails G). D from the premise review: GR-R25 (R25, validated narrower: GR App. A.8/A.9 as stated hold for every deterministic map, vacuously or trivially; G is used by the proof route only). U: GR-BD (C at W1 by reading, no sufficiency witness) and MX-sel (Main §3.3, Remark (selection of the identification): the argument uses `βφ` as an identification, a bijection S → ∏S_i only if φ is bijective; G suffices on paper, need = G is not established, provisional B; consumer: ledger item (viii)). O: MT-rung6 (Methodology's injectivity rung, offered as support; its forcing is M15's).

**REV-DEP rows with no other REV-IV row (15).** Entered as rows `DEP-*` and classed from the premise verdicts. D: H1, H11″, R21, R23, R24-GLUE, R30, R31, R32. B: H11 (return of every state of a finite carrier entails G). C: H8 at W5 (G neither necessary nor sufficient; no corpus statement), H11′ at W2s (finite carrier; W1 also sufficient), H12-4 at NR, R20a at W5 (injectivity on pairs carrying distinct records), R24-HIST at IL (REV-DEP's W3: an invariant law). U: R24-RIGID, validated only for the sufficiency of G; no countermodel shows that G is needed, and the reading indicates that a measure-preserving map with compact orbit closure suffices, which a kernel generalization beyond the Lean line cap would decide.

**Group V (111 identifiers).** The mechanical screen (statement forms of plan §6.4 and the named definitions) flags 23 statements: unitary matrices of operational or emergent carriers (`Wᴴ * W = 1`, `U ∈ unitaryGroup` of a `Q_fb` realization), algebra isomorphisms of the quasilocal characterization, a parallel-composition equivalence, and the (xiii) layers. Read by statement and use: 7 rows built on the (xiii) update (`leap_leap_symm`, `driveQ_*`, `layerQ_*`, `swapQ_*`) B with source (xiii); 6 `StructuralClosure`/`LiftSource` rows on the substratum class B, since the class contains the operator of the autonomous update (`bijectiveOperator`: 'autonomous evolution or a selectable permutation … A2'), which is monomial exactly when the update is bijective; the selectable permutations are bijective by stipulation; the kernel statements hold of monomial operators; 98 rows D (operational hierarchy, completion and reachability theorems, `Qfb_imp_S`, quasilocal isomorphisms and their uniqueness). Each of the 13 `iff` statements is split; both directions are D.

**Group VI (34 identifiers).** The screen of each statement and value for the named forms and constants flags 24; every row was read. `C3.*` and `HiddenMemory.*` (8): D, by the proofs, which apply `R.step` forward only (`capacity_floor_of_fun` is general in the readout). This supports at reading level, not in the kernel, Main's paper premise that the data-processing step holds for non-injective completions (plan §6.4); the premise review validated that premise (H6) on paper. `routed_forces_return_indivisibility`, `routedAtStorage_forces_return_indivisibility` and the two `RecurrenceHorizon` rows: C at W4>s by their forward forms (`fwd_*_forces_return_indivisibility`), sharp by `kc4_countermodel`; for the two `RecurrenceHorizon` rows the original is a one-line use of a `RecurrenceHorizon` lemma over any row-stochastic family, and control (S) as checked covers the routed predicates only. `ruleDynamics`: B with source (xiii). `readWriteOperator_supplied`, `bijectiveOperator_monomial`: B (identification as in Group V). The other 22: D (symmetry groups, operator repertoire, matrix algebra, non-implications, forward `rootedMap_zero`); `ohInvariant_iff` is split.

## 5. The observational row M15

The cited input (Main §1.2 "observed near-unitarity"; the Liouville, information-paradox and no-hiding support after Lemma 3; Substratum (A2)'s matter-wave frontier) is class O. Its forcing depends on the scope of the observation, which plan §4 requires to be fixed (carrier, experiment family, prior and instrument identification). The cited text does not fix it, and the result review referred the question to the owner, who ruled at #914 comment 7487438236 (`amaybaum`, 2026-12-07): "Use the finite-observation interpretation as the empirical input. Exact agreement with a reversible description at every horizon is a substantially stronger mathematical assumption than anything established by finite experimental observations." The ruling's table: finite accessible observational evidence is the empirical input; exact agreement at every horizon is an additional mathematical hypothesis; FI∞ ∧ W4 is a conditional consequence under the stronger hypothesis.

- **Reading (b), the empirical input.** Finite accessible observational evidence: agreement over finitely many horizons, at finite precision, with a reversible description that, as in REV-OBS's E1 form or under Main §3.4's comb, chooses its own prior and instruments. Under this reading M15 forces G0 and no menu condition (REV-OBS §5.1 and §6; REV-III K0: unitary emergent descriptions arise from forward realizations). MT-rung6 forces the same.
- **Reading (a), a conditional theorem.** If the observed agreement is taken to hold exactly at every horizon with a reversible description that carries the uniform prior and applies the same visible maps, in `𝔈_perm`, `𝔈_reset` or the passive family, then FI∞ ∧ W4 follows, and no stronger menu condition (REV-OBS §5.3, with one paper step reviewed in REV-OBS's result review; REV-RED L1–L2: Red does not raise it to G). Exact agreement at every horizon is an additional mathematical hypothesis, not an empirical input, so this result is a conditional theorem and is not entered as a commitment.

The rows record reading (b): M15 and MT-rung6 force G0. Neither the hypothesis of reading (a) nor its conclusion is promoted to a commitment. Whether some other substantive result needs a global commitment is decided by the rows, not by M15: no row of this record is A or A_X (§6).

## 6. Outcome

Every control is green (§3). `comp/rev4_decide.out` renders:

```
OUTCOME: INCOMPLETE (U row MX-sel; U row GR-BD; U row DEP-R24-RIGID; Layer-0 a not passed; Layer-0 b not passed; Layer-0 c not passed)
```

No row is class A or A_X, and the observational rows force G0. The outcome is INCOMPLETE for the items it names. Each is resolved as follows:

- **MX-sel** (Main §3.3, Remark on the selection of the identification): a countermodel showing that the non-selection conclusion holds at a condition weaker than G, which would class the row C or D, or a derivation that it needs G, which would class it by the consumer test of plan §4 with ledger item (viii) as its consumer.
- **GR-BD** (GR boundary-only lemma): a paper derivation or kernel lemma that W1 suffices, with a model satisfying W1 and not G (class C), or a countermodel showing that G is needed.
- **DEP-R24-RIGID** (`ObservableRigidity`): a kernel generalization to a measure-preserving map with compact orbit closure (class C or D), or a countermodel showing that G is needed; the generalization exceeds this unit's Lean line cap.
- **Layer-0 (a)**: the reviewer's assessment that every control of plan §9(a) is preserved with at most its row's need added (§7(a)), recorded as `layer0-a` in `comp/review_result.tsv`.
- **Layer-0 (b)**: the completed empirical-content accounting of plan §9(b) under both readings of (iii) (§7(b)), complete only once the three U rows are classed, recorded as `layer0-b`.
- **Layer-0 (c)**: the hard-to-vary assessment of plan §9(c), whose parts (c2), (c3) and (c6) depend on the outcome (§7(c)), recorded as `layer0-c`.

The decision script was corrected to implement plan §8 exactly (owner approval at #914 comment 7487438236, item 2: "This is an implementation correction, not a change to the scientific criteria"). The corrected branches, against the text of §8:

- **void**: any failed control (K, S, X, T1–T5, P, witnesses) voids the verdict; none is rendered.
- **not rendered**: any control pending.
- **KEEP** iff some row has class A or some class O row forces G. U rows do not block it.
- **INCOMPLETE** if no KEEP condition holds and some row is U or some Layer-0 part has not passed; each U row and failed part is named.
- **RETIRE** iff, beyond that, no row is A_X and no class O row forces a condition other than G0.
- **WEAKEN-TO-X**: X is taken from the needs of the A_X rows and the conditions forced by O rows. X is selected as the strongest only if it is established to imply each of the others, through the kernel-witnessed implications G ⇒ W2s ⇒ FI∞, W4 and G ⇒ NR ⇒ FI∞, W4 (REV-MIN `returnsOnSupport_of_bijective`, `fiInfty_of_returnsOnSupport`, `w4_of_returnsOnSupport`; REV-OBS `nr_of_bijective`, `fiInfty_w4_of_nr`) or an implication the result reviewer accepts. If no candidate implies the others, the outcome is INCOMPLETE and the incomparable conditions are named; no ordering is manufactured. If G ⇒ X follows from those implications, X is a strict logical weakening and Layer-0 (b) is the empirical-content accounting of §9(b). If X is not shown implied by G, the outcome is WEAKEN only with a qualifying P2 candidate accepted by the reviewer, and INCOMPLETE otherwise.
- **T5**: the reviewer's sample (every tenth N assignment from an offset the reviewer records, in the trace at the commit the reviewer names, or at the commit checked when none is named) and, for every file sent to re-check, every N assignment in it need an OK line; a FULL paragraph is covered by its chapter mirror; a misassignment still N at the commit checked fails T5, and one since reassigned counts as corrected, with its file in the re-check set.
- **P**: ACCEPT green; REJECT fails the control (a contradicted Main statement is a stop under plan §10); otherwise pending.
- **Limit of the implication lookup.** An accepted implication with a conjunction on the left is looked up under the sorted conjunction as its key, so a conjunction spelled with its atoms in another order, or one that implies the target only through a proper subset of its atoms, is not matched. The lookup therefore fails safe: it can render INCOMPLETE where WEAKEN may be due, and never the reverse.

`comp/rev4_decide_test.py` holds a case for each branch (29 cases: void, pending, three KEEP cases, two INCOMPLETE cases for U rows and Layer-0, RETIRE, two strict WEAKEN cases, INCOMPLETE for incomparable conditions, INCOMPLETE for an independent X without P2, WEAKEN for an independent X with P2, INCOMPLETE and WEAKEN for a pair separated only by an accepted conjunctive implication, eleven T5 cases including a corrected misassignment and a pinned sample, and three P cases). All 29 pass (`comp/rev4_decide_test.out`).

## 7. Layer-0 accounting as measured (plan §9)

**(a) Preserved controls.** Each control of plan §9(a) is preserved with its row's need as an explicit hypothesis, as far as its row is classed: S⇔D⇔Q_fb (D); Lemma 3 on the eventual image (D) and on the whole carrier under G (B); the stochastic-inverse lemma (D); recurrence-scale P-indivisibility (C, W4) and the routed discharge (C, W4>s); CP-indivisibility (C, W4 with FI∞) and the doubly stochastic marginal (C, E1); the non-permutation witness (C); C5 (B); hidden memory and C3 (D); the continuous path (B, source (xiii)); the consolidation no-go (C, W2s). From the premise review: the readback lemma (M6, D), the cone and Bell corollary (M3, D), §4.6 (M4: the no-gap clause D on the eventual image or under an invariant law, the unitarity clause B), the one-step coherence theorem (M10, B with source (xiii)). The predecessor results are unchanged: this record edits none of them. The consolidation no-go changes content if it is used without a hypothesis: without W2s it excludes only targets that are not eventually periodic (M14).

**(b) Empirical content.** Under the representation-choice reading of (iii) (ruling 2):
- unchanged: every D row;
- conditional on a local hypothesis: every B row (G, or (xiii) as its source) and C row (W4, W4>s, W2s, W1, W5, NR, IL, E1, FI∞, FI∞ ∧ NR);
- newly admissible: the P1 signature (a hidden merge at one visible root, invisible to passive statistics at every horizon and separated by the intervened step orders of `𝔈_perm` and `𝔈_reset` from every reversible description with the uniform prior and the same visible maps; no separation under `𝔈_comb`); the six-state map satisfies FI∞ ∧ W4 (`p1_six_fiInfty_w4`) and fails W2s and G (REV-OBS); and all-time families that are eventually periodic but not periodic (M14);
- lost falsifiers: none under this reading, since (iii) excludes no observation as a representation choice.

Under the commitment reading, or with (REV) adopted, OI excludes the P1 signature, and retiring (iii) removes that falsifier; it also removes the exclusion of eventually periodic non-periodic all-time families. P2a and P2b are reported as candidates only; neither is shown to follow from the revised premises and not under (iii), and neither is matched to a datum, so neither counts (plan §9(b)). This accounting is complete only when the three U rows are classed.

**(c) Hard to vary.** (c1) Every C row names its need with a sufficiency witness and, where claimed weakest, a sharpness countermodel from the menu. (c4) No class was changed after its witness was read except by a kernel result of this record (I1, I2, M2, M13). (c5) Every row is read by its mathematics. (c2), (c3) and (c6) depend on the outcome and are not assessed.

## 8. Findings (§A.31)

- **NEW.** I1 and I2 need neither G nor W2s: a return of the rooted map after the routed index suffices, and the kernel countermodel `rr` shows that W4 and FI∞ together do not, for a hidden prior that is not of full support; under the uniform hidden prior their sufficiency is open.
- **NEW.** Main's §2.3 memory obstruction (M13): indivisibility forces a readback gap below the indivisibility horizon with no condition on the update; the bound "below the recurrence order L" is the bijective special case.
- **ELABORATING.** M2's C1 clause holds under a full-support prior with W4, and under one-step double stochasticity; each condition is needed (swap, collapse).
- **NEW.** The observational support for (iii) (M15) has no fixed scope in the text, and its forcing (FI∞ ∧ W4 or G0) depends on the scope. Under the owner's ruling, finite accessible observation is the empirical input and forces G0; FI∞ ∧ W4 is a conditional consequence of exact agreement at every horizon. Assumption-watch marker: a statement that observation supports reversibility names the prior and the instruments the reversible description is allowed.
- **NEW (cross-document, §A.25).** `papers/Introduction.md` states the OI hypothesis as a larger world "that evolves deterministically and reversibly [Main §1.2]", while Main §1.2 states that reversibility of nature's dynamics is not adopted as a postulate; `book/ch02-substratum.md` attributes reversibility of the whole carrier to Lemma 3, which gives bijectivity on the eventual image only. Both, with their FULL mirrors, go to a separate correction plan; this record edits no manuscript.
- **NEW.** Main §3.3's Remark on the selection of the identification uses `βφ` as an identification, which needs φ bijective; the non-selection conclusion that ledger item (viii) cites consumes G at least on paper (row MX-sel, U).
- **ELABORATING (premise review).** The M4 no-gap clause holds for every finite map only on the eventual image or under an invariant law; GR App. A.8/A.9 as stated hold for every deterministic map; R24-RIGID's need for G is unsupported.
- **ELABORATING (trace).** Both T5 samples showed that N assignments understated statements of classified rows, chiefly restatements of recurrence-scale P-indivisibility, of OI's own unitary realization, of the reversible construction and of the (xiii) update's automorphism (GR); §12 records the corrections. Two are stronger mirrors: `papers/Structure.md#494@L1081` attributes the exact fixed-basis representation to a reversible substratum (R3-SDQ is D), and `book/ch01-observation.md#123@L275` lists bijective dynamics among the conditions that produce the revival (R3-PI is C at W4).
- **CONFIRMING.** Every mention of reversibility in the book's FULL file has a chapter mirror with the same text.

## 9. Deviations from the plan

- `RevIV.lean` writes two small matrix and vector literals (`rrP`, and a history in the K-EQ countermodel) with `Matrix.vecCons` and `Matrix.vecEmpty` in place of Mathlib's matrix and vector literal notations, whose bang sequences the repository's text check rejects; the mathematics is unchanged.
- Two blank lines and one `#print axioms` line were changed after the first compile, to bring the counted lines within 800 and to record the axioms of `fwd_overlap_forces_return_indivisibility`, the witness of MX2. Recompiled; 14 Lean invocations in all.
- The Group VI value screen reads the declaration's source text in the `OIBridge` tree at `4a2c1d9b`, not the elaborated constants; a constant reached only through elaboration (for example an instance) is not seen. Every flagged and unflagged row was read, so the screen only orders the reading.
- REV-DEP rows with no other REV-IV row are entered as U rows (`DEP-*`), so that T3 maps them to rows rather than leaving them unmapped.
- After the reviews: `comp/rev4_decide.py` was corrected to implement plan §8 (§6), with the owner's approval of an implementation correction; the premise verdicts and the accepted result-review items are transcribed by the writer into `comp/review_premise.tsv` and `comp/review_result.tsv`, each stating its source; a row resting on a premise names it as a witness `premise:<id>`; M7 is split into its two contents and M13 carries four further directions; the H6 kernel check of the premise review is not reproduced (Lean line cap). After the second result review: the T5 check reads a sample pinned to a named commit and counts corrected misassignments as corrected (§12), and P REJECT fails the control; both are implementation corrections under the owner's item 2. DEP-H8 and DEP-R20a keep class C, read as "X sufficient, independent of G", since W5 is not weaker than G; neither has a G consumer.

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
| #914 comment 7487438236 (`amaybaum`, 2026-12-07) | the M15 reading (b) and the resumption; quoted in §5 | provenance (the ruling's text used is quoted here) |
| #1741 comment 7486922361 | the stop report of the first run | provenance |
| the premise review and the result reviews of the record at `728e5eba` and `0c0530a4` (the second review's T5 record is `comp/review_T5.tsv`) | the classes from premise verdicts (`comp/review_premise.tsv`) and P (`comp/review_result.tsv`) | support off `main` (gap): the review texts are not in this record; the gap closes by landing them, or the classes resting on them stay unreviewed |

The gaps close only by landing: this record lands no earlier than the five predecessor records.

## 11. Resources

Lean: 14 invocations (6 for the predecessor modules, 8 for `RevIV.lean`), the longest about 200 s, peak resident memory about 4.3 GB, one process at a time under the lock; none after the reviews. Python under `nice`. Free disk on the session's filesystem stayed near 1.9 GB.

## 12. T5: the first sample and the corrective procedure (2026-12-07)

**First sample, preserved.** The result reviewer read the 72 N assignments of the sample `nlist[9::10]` (every tenth effective N assignment in file order, 72 of 724, as `comp/rev4_decide.out` listed it at `728e5eba`). 68 were correct and four misassigned: `book/The-Incompleteness-of-Observation-FULL.md#2272@L4934` (mirror `book/ch18-beyond.md#89@L190`), N-mention, should be `Mi:R3-PI`; `book/ch02-substratum.md#17@L36`, N-mention, should be `Mi:R3-L3` with a stronger-mirror finding; `papers/Introduction.md#14@L32`, N-mention, should be `W0:1` with a cross-document finding; `papers/Structure.md#284@L616`, N-obj, should be `Mi:M4`. T5 therefore failed, and under plan §8 the failure voided any verdict. By T5's rule every N assignment in `papers/Main.md`, `papers/Introduction.md`, `papers/Structure.md`, `book/ch02-substratum.md`, `book/ch18-beyond.md` and the FULL file went to re-check; a FULL paragraph takes its chapter mirror's assignment, so every book file that FULL mirrors went to re-check.

**The reviewer's file re-checks** (Introduction 9, ch02 14, ch18 9, Main 23 N assignments) found eight more: `papers/Introduction.md#15@L34` (`Mi:M15`), `#25@L56` (`Mi:R3-SDQ`), `#51@L113` (`Mi:R3-CP`), `#82@L179` (`Mi:SM-prep`); `book/ch18-beyond.md#79@L166` (`Mi:R3-PI`); `book/ch02-substratum.md#18@L38` (`W0:4`); `papers/Main.md#178@L382` (`S:MX-sel`, a new row). The reviewer also rejected the W0 candidate `papers/Structure.md#120@L260` and assigned it `Mi:M15` (TRACE §3).

**The writer's re-check.** Every N assignment in `papers/Structure.md` and in every book file that FULL mirrors was re-read:

| File | N assignments re-read | Reassigned by the writer |
|-|-|-|
| `papers/Structure.md` | 84 | 10: `#131@L282`, `#273@L589`, `#290@L629` → `Mi:R3-C5` (the permutation unitary of φ, as Substratum Theorem 24(iii) is assigned); `#334@L725`, `#571@L1246` → `Mi:M4` (OI's own unitary realization, as `#284`); `#445@L983`, `#520@L1138`, `#525@L1148`, `#555@L1214` → `Mi:R3-PI`; `#564@L1232` → `Mi:M12` |
| `book/ch02-substratum.md` | 14 | 1: `#106@L216` → `W0:4` candidate, rejected by the reviewer (N-mention) |
| `book/ch07-gravity.md` | 6 | 1: `#49@L110` → `Mi:IN-bh` ("information is never lost … because φ is bijective") |
| `book/ch14-quantum-computing.md` | 11 | 1: `#44@L90` → `Mi:CO-gate` (the finite-imitation bound of Computation §4.7) |
| `book/ch18-beyond.md` | 9 | 1: `#16@L34` → `Mi:R3-SDQ` (states S ⇔ D ⇔ Q_fb) |
| `book/glossary.md` | 10 | 2: `#6@L13`, `#76@L153` → `Mi:R3-SDQ` (the reversible construction and its permutation unitary) |
| `book/bibliography.md` | 3 | 1: `#4@L9` → `Mi:R3-SDQ` |
| `book/appendix-b-derivations.md` | 21 | 0 |
| `book/ch19-open-problems.md` | 21 | 0 |
| `book/ch09-universality.md` | 32 | 0 |
| `book/ch03-structural-realism.md` | 12 | 0 |
| `book/ch04-methodology.md`, `ch05-gauge-structure.md`, `ch06-matter-content.md` | 11 each | 0 |
| `book/ch01-observation.md` | 10 | 0 |
| `book/appendix-c-objections.md` | 8 | 0 |
| `book/ch08-juno.md` | 4 | 0 |
| `book/ch16-medicine.md` | 3 | 0 |
| `book/ch10-chemistry.md`, `ch11-origin-of-life.md` | 2 each | 0 |
| `book/appendix-a-prediction-status.md`, `ch00-introduction.md` | 1 each | 0 |

In all, 287 N assignments re-read (84 in Structure, 203 in the FULL-mirrored book files, which equals FULL's effective N count); with the reviewer's corrections, 29 paragraphs change assignment, and 11 FULL paragraphs follow through their mirrors. Every file in which the writer found a misassignment is a FULL-mirrored book file or Structure, so already re-read in full; no further file is triggered. Effective N assignments: 685 (724 before).

**Second sample.** At `0c0530a4` the result reviewer drew `nlist[4::10]` (69 of 685 effective N assignments; offset fixed before reading; disjoint from the first sample). 68 were correct; `papers/GR.md#134@L281` (N-obj) should be `Mi:R3-xiii`. T5 therefore failed again and `papers/GR.md` went to re-check. The reviewer read every N assignment in GR (33), Structure (73) and the FULL-mirrored book files (175), relying on the first review's re-check for Main, Introduction, ch02 and ch18. The checks found six more: GR `#135@L284` and `#138@L290` (`Mi:R3-xiii`) and `#36@L84` (`Mi:M12`); `papers/Structure.md#494@L1081` (`Mi:R3-SDQ`, stronger mirror); `book/ch01-observation.md#123@L275` and its FULL mirror `#283@L608` (`Mi:R3-PI`, stronger mirror). The reviewer rejected the W0 candidate `book/ch02-substratum.md#106@L216`, which with its FULL mirror is N-mention. The record is `comp/review_T5.tsv`.

**Corrections after the second sample.** The seven misassignments are reassigned as the reviewer found, and `book/ch02-substratum.md#106@L216` with its FULL mirror is N-mention. Effective N assignments: 680 (685 before). `comp/review_T5.tsv` is committed as the reviewer wrote it. Its MISASSIGNED lines stay in it as the record of the second failure, and its offset line names no commit.

**An implementation correction of the T5 check.** As first corrected, `comp/rev4_decide.py` recomputed the sample from the trace at the commit checked, so a corrected assignment shifted the sample, and it treated a recorded misassignment as a permanent failure. Plan §7's T5 procedure sends a misassigned file to re-check; it does not make a corrected misassignment a permanent failure. The script now reads the sample from the trace at the commit the reviewer's offset line names, when it names one, and counts a MISASSIGNED paragraph that is no longer N at the commit checked as corrected, with its file in the re-check set; a misassignment still N fails T5. This implements plan §7 as preregistered, under the owner's approval of implementation corrections (#914 comment 7487438236, item 2); the criterion, every tenth N assignment checked and every N assignment of a misassigned file re-checked, is unchanged. With the review file as written (no commit named), the sample is recomputed from the corrected trace and some sampled paragraphs carry no OK line, so T5 is pending until the reviewer re-records the check against the corrected head.

**Third check.** The result reviewer re-recorded `comp/review_T5.tsv` against `ab1b1393` with the sample's offset pinned to `0c0530a4`, the commit it was drawn at, and with OK lines for `book/ch02-substratum.md#106@L216` and its FULL mirror. The script reads 7 misassignments recorded and corrected, 68 of 68 sampled assignments and 511 of 511 re-check assignments checked: T5 green.
