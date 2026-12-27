# Unit plan REV-IV: completion of the reversibility reassessment of posit (iii) and the retirement recommendation (#1741)

Planning only. Owner direction (`amaybaum`, 2026-12-07T13:25:17Z, #914 comment 7483443612): "This is strong evidence in favor of retiring reversibility as a general foundational commitment, but the remaining dependencies must be addressed first." Order: "Classify the eight unresolved results." "Examine the fifteen constructions and both directions of their equivalences." "Resolve the remaining Main passages." "Trace substantive dependencies through the companion papers and book." "Evaluate the Layer-0 requirements and prepare the retirement recommendation." "Reuse the existing REV-FR, REV-MIN, REV-OBS, REV-RED and REV-III results. Do not repeat established proofs or verification. Where an unresolved dependency presents a substantive mathematical question, use Lean-driven discovery to establish the weakest sufficient condition." "The objective is not to establish that reality is irreversible. It is to establish that OI does not need to assume otherwise." "Actual retirement, manuscript changes and merges still require separate approval."

## 1. Goal link (§A.47)

Serves #1741 (foundational, provisional tier) and §A.29's rule that a substratum posit is kept only where observation forces it or a stated result needs it. The unit decides whether any non-circular result of the corpus needs bijectivity of the substratum update (G) as a global commitment, and therefore which recommendation §8's rule returns for item (iii). It changes no ledger item, manuscript, kernel module or registry. Owner (`amaybaum`, 2026-12-07T13:52:28Z, #914 comment 7484157532): "The scientific objective is to determine whether reversibility is necessary, not to retire it regardless of the evidence." The rule of §8 does not predetermine the recommendation.

## 2. Authority, base and inputs

- **Authority.** The unit produces a recommendation. Because its outcome bears on the posit ledger, freezing and executing this plan need the owner's approval each time (§A.50 items 2 and 5). The owner's rulings on the pre-freeze questions are recorded in §14 and incorporated below. Freezing and executing REV-IV wait for the owner's explicit authorization under §A.50 items 2 and 5, recorded separately. No retirement, replacement posit, manuscript change or merge is authorized. Retiring or weakening item (iii) or item (iv), and every manuscript, `OIBridge`, registry or `AGENTS.md` change, are separate owner decisions (§A.50 items 2 and 6) with their own propagation unit (§A.25).
- **Text base.** `origin/main` at `3bc7a92607d793196d4be94d2a38f09d34bff0d4`. It postdates REV-III's base `2f8544bbd283031068d58b85402967915ad7ea9e` by MAIN12-CORR (`ab61ef577658818f8b4be23cb104a84d569ff5d5`), which rewrote Main §1.2's status Remark, ledger item (iii), Substratum (A2), book ch02 (A2) and its FULL mirror, and Methodology §4.4–§6.1, and touched no file under `verification/`. Every manuscript passage is read at `3bc7a926`; REV-III's passage readings made at `2f8544bb` are re-checked against it.
- **Kernel base.** `OIBridge` as in REV-III (`4a2c1d9bbffd72e13936fa194c1f607e90854a0e`, byte-identical to both bases). The REV-III census output is reused; the census is not re-run. REV-III's `comp/cited_list.py` run on `3bc7a926` reproduces its `lean/cited.txt` byte for byte (669 identifiers), so the cited set is unchanged by MAIN12-CORR; the record repeats this check and states its digest.
- **Predecessor records**, all in REV-III's ancestry: REV-FR `6944afc7d96158f105254bc2f5eb9b2617385b59`, REV-MIN `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f`, REV-OBS `cc82efdcbcba86034b88e9763451846feceb9b76`, REV-RED `2ac7986f765d852fc538364405b8f24c578d58f9`, REV-III at its head when execution starts (at drafting `fe4e53e90633245e411da68fa297e9e3676cbf92`, after the result-review fixes at `e8d72a113b2a59069f63e83478bceb7804e66131`). On `main`: the reversibility dependency audit REV-DEP, `verification/audits/foundations/reversibility-dependency-1741-20261203/` (last written at `6555041d15499d4b73f5cf20cab097211e95c652`; RESULT at `2184773937951c4a6e2b0470cbdc5214bd5ced48`, then the §A.46 item 8 preservation note). Its `PRESERVATION.md` §2 records the controls and the (b), (e) and (d1) rows as checked in independent review, and the (a), (c) and (c′) weakenings as reading-only.

## 3. Object and condition menu

Item (iii) of Main §4.5 at `3bc7a926`: bijectivity of the update holds by finiteness for registered states in the eventual image; outside that scope it is a representation choice, with (REV) as the alternative postulate. Following the ruling of §14, item (iii) is read as a representation choice, consistent with Main §1.2 at `3bc7a926`: "reversibility of nature's dynamics is not adopted as a postulate". The alternative reading of (iii) as a commitment is kept only in the empirical-content accounting of §9(b). Physical property: no two substratum states share a successor, and every state has a predecessor.

Even if item (iii) is retired, the selected second-order lattice dynamics under item (xiii) remains reversible by construction (`ruleDynamics`, `a2_every_substratum`); rows whose bijectivity comes from (xiii) are class B with source (xiii).

Menu, fixed now (definitions as in REV-FR, REV-MIN, REV-OBS and REV-III): G; W2s (return on the prepared support); FI∞ (fibrewise injectivity at every step); W4 (a return `Γ_n = 1`, `n ≥ 1`); W4>s (a return at some `n > s`, defined in §6); E1 (uniform visible marginal at every step); NR, IP, IL (Main §1.2 Remark); W1 and W5 (REV-DEP §1.1); G0 (no condition). Order as REV-MIN: G ⇒ W2s ⇒ FI∞, W4; FI∞ and W4 incomparable. A condition outside the menu enters only with its own sufficiency witness and a countermodel showing it strictly weaker than G, and is flagged as off-menu.

## 4. Classes and witnesses

Each row receives exactly one class, read from the mathematics of its proof and not from its wording. The wording of a row whose class is weaker than its text is an edit target (§9).

| Class | Meaning | Required witnesses |
|-|-|-|
| A | G needed as a global commitment | need = G (below); the row is non-circular (§5); and it has a consumer: a statement anywhere in the corpus (a Main root, a companion-paper result or a stated empirical comparison) asserted of nature and not itself a restatement of G, whose conclusion does not survive when G is carried as a local hypothesis of the row, beyond the added hypothesis. The dependency path to that consumer is recorded. A row asserted of the substratum with no such consumer is B. G supplied by item (xiii) makes the row B with source (xiii), and the consumer is recorded as well |
| A_X | X ∈ menu, strictly weaker than G, needed as a global commitment | need = X (sufficiency of X, and a countermodel at each next weaker menu condition); the consumer test of row A with X in place of G |
| B | G needed only as a local hypothesis | need = G, and the row is a conditional theorem about models satisfying G, or G follows from another stated hypothesis of the row or from a posit other than (iii) (for example item (xiii), `a2_every_substratum`) |
| C | a weaker condition X suffices | a sufficiency witness for X; a model satisfying X and not G; where X is claimed weakest, a countermodel for each next weaker menu condition. X and its witness are named. Without the last witness the row reads "C, X sufficient, sharpness open" |
| D | nothing needed | the conclusion holds with no information-preservation hypothesis (kernel statement over arbitrary maps or forward realizations, or a forward-only proof); or the bijective object is not the substratum update (an operator basis, a label set, a symmetry group of states), identified by reading the statement; or G occurs only in the conclusion as a constructed object and every other direction has its own witness |
| U | unclassified | none of the above is established |
| O | an observational claim offered as support for G or for a weaker condition | the claim's own argument read as a premise; its class is "forces X" only if a reviewed derivation, or a kernel or exact result, shows that the cited observations are inconsistent with every substratum satisfying the next weaker menu condition, under the scope of the observation (carrier, experiment family, prior and instrument identification); otherwise "forces nothing beyond Y", with Y the strongest condition so shown (REV-OBS, REV-RED) |

**need = G** requires sufficiency of G and either a proof that the row's hypotheses entail G, or, for each menu condition strictly weaker than G, a countermodel satisfying it on which the conclusion fails.

**Equivalences (§A.34).** Every equivalence, in a kernel statement or in manuscript text ("iff", "exactly when", "equivalent to", "coincide"), is split into its two directions. Each direction has its own row, its own class and its own witness. An `Iff` kernel theorem supplies both, cited as `.mp` and `.mpr`, and the record states which direction consumes G. Extension, uniqueness, density and characterization-relative-to-fixed-data theorems are never cited as converses.

**Support layers.** Kernel, exact algebra, exhaustive finite computation, reviewed paper derivation. A REV-DEP derivation is used as a premise only after the fresh premise reviewer of ruling 3 (§14, §12), an author of neither REV-DEP nor REV-IV, checks that specific premise (§A.46 item 7), citing `PRESERVATION.md` §2 for what an earlier review covered and checking anew what it did not; until then the row is U. A row takes its weakest link.

## 5. Circular rows

A passage is circular, and is excluded as a row, exactly when its whole content is the assertion that the substratum update is bijective or reversible, asserted of nature or postulated, with no derived conclusion. The test is applied by reading, before any need is computed. A passage that states a consequence (for example "the past is recoverable from the present") is not circular; the consequence is a row. The circular set W0 is fixed now:

1. ledger item (iii), including the (REV) alternative;
2. the opening sentence of Main §4.5 Falsifiability ("a deterministic bijection on a set whose cardinality is left open"; REV-III's Nat-1);
3. the motivating paragraph after Lemma 3 that presents (REV) as the information-conservation postulate, apart from consequences it asserts and the support it offers for (iii) (Liouville's theorem, the black-hole information paradox, the no-hiding theorem), which is row M15;
4. Substratum (A2), book ch02 (A2) and its FULL mirror, apart from the observational support they state (the matter-wave frontier), which is row M15;
5. Methodology §4.4, "Reversibility (surjectivity)".

A passage found later enters W0 only if the reviewer confirms that it restates one of the five. W0 members are edit targets in §9, not rows. Nat-2 is a row, classed by its mathematics (REV-III: D at law level). RECOMMEND-KEEP can never rest on a W0 member.

## 6. Item inventory and the strongest existing result for each

Counts: Group I 8 rows; Group II 15 rows; Group III 13 Main items; Group IV 1,250 matched lines outside Main in 39 files (the REV-III term list over every `.md` file under `papers/` and `book/`, subdirectories included, identical counts at `2f8544bb` and `3bc7a926`; 178 further lines in Main; REV-III's narrower scope gives 1,133 lines in 29 files) plus `verification/lean/` (five of six files with hits) and two named REV-DEP rows; Group V 111 rows. Group VI 34 rows. REV-III's 16 classified table rows, less Nat-1 (W0), are carried, 15 rows, with their witnesses and are not re-proved. Readings marked "provisional" come from the REV-III review or REV-DEP and are not results.

### 6.1 Step 1: Group I, the eight unadjudicated cited rows

| # | Row | Strongest existing result reused | Provisional reading | Work |
|-|-|-|-|-|
| I1 | `PhysicalC4Discharge.routed_forces_indivisible_somewhere` (Main §2.3) | `routed_forces_return_indivisibility`; REV-FR FR-1 (W2s gives periodicity); REV-MIN `fwd_pIndivisible_of_return_nonperm` (W4) | the proof uses `rootedMap_periodic` only to obtain a return after the routed index `s` | Lean K-C4 |
| I2 | `PhysicalC4StorageReadback.routedAtStorage_forces_indivisible_somewhere` (Main §2.3) | as I1, with `routedAtStorage_forces_return_indivisibility` | as I1 | Lean K-C4 |
| I3 | `Reciprocity.theorem_19` (SM Thm 19) | `count_reciprocity`; SM Thm 17 | B: the hypothesis `φ⁻¹ = TφT` with involutive `T` entails G | witness lemma W-T (exact algebra) |
| I4 | `StructuralClosure.bijectiveOperator_conjTranspose` | `permMatrix_conjTranspose` | D if the permutation is an operator of the operational carrier; B if a manuscript use makes it the update's matrix | read its manuscript citations |
| I5 | `LiftSource.correlationExtension_preservesDiag` (GR) | its own statement | as I4 | read |
| I6 | `ThermalOrientation.transported_gibbs` (GR) | its own statement | D: `τ` relabels energy levels | read |
| I7 | `PairIdentification.twoBranch_of_signed_spectral_classification` (GR) | its own statement | D: relabelling of a spectrum | read |
| I8 | `MinimalRepertoire.phaseFree_of_cyclic` | its own statement; REV-DEP §7(ii) on `hControl_perm` and `phaseFree_*` | D: a permutation in the operator repertoire | read |

### 6.2 Step 2: Group II, the fifteen cited constructions

| # | Row | Directions and strongest existing witness |
|-|-|-|
| II1 | `RootedClassification.finiteRootedRealizable_iff_pper` | (→) consumes the bijective carrier: REV-FR `forwardReturnRealizable_iff_pper` (`.mp` under W2s, from `fr1_support_return`), sharpness `c4_return_not_periodic` (W4 insufficient) and `c2_collapse` (W2s not necessary); provisional C at W2s. (←) `pper_has_responseRealization`, construction, D |
| II2 | `Equivalence.finite_horizon_equivalence` | S ⇒ D (`S_imp_D`, construction), D ⇒ Q_fb (`D_imp_Qfb`; REV-III `k0_fwd_equivalence`, REV-DEP H3a), Q_fb ⇒ S (`Qfb_imp_S`, unitarity of `U`, not of the update): each direction its own row; provisional D at law level |
| II3 | `Equivalence.S_imp_D` | construction; D |
| II4 | `Equivalence.exists_perm_extending` | extends an injection to a permutation; a lemma of the construction in II3; D if no manuscript use makes it the update |
| II5 | `SecondOrderDrive.driveQ_isContinuousPath` | bijectivity in the conclusion, supplied by (xiii) (`ruleDynamics`, `a2_every_substratum`); B with source (xiii) |
| II6 | `TasteBranching.theorem_8` (SM) | `Perm (Fin 4)` acts on corners; provisional D |
| II7 | `RegionTower.state_selection_audit` | uniqueness of a state invariant under all configuration permutations: a symmetry group of states, not the update; provisional D; not an equivalence |
| II8 | `ScopeTransfer.real_to_integer_surrogate` | relabelling permutations in a disjunctive conclusion; provisional D |
| II9 | `ExecSource.waveSubstratum_not_layerFlowExecutable_swap` | layer permutation; provisional D |
| II10–II13 | `LieRankSource.hControl_star`, `MinimalRepertoire.hControl_perm`, `not_hControl_evenCycle`, `not_hControl_two` | operator-repertoire permutations (REV-DEP §7(ii)); provisional D |
| II14–II15 | `ReadWriteControl.offDiagonal_interp_not_monomial`, `readWriteControl_independent` | monomial operators and their permutations; provisional D |

Each provisional D is confirmed by reading the statement and its manuscript citations. Each `↔` among the fifteen, and each equivalence the citing passage asserts, is split as §4 requires.

### 6.3 Step 3: Group III, the Main items

The six passages named in the REV-III review (M1–M6), seven further items found in REV-DEP's open or paper-only rows (M7–M13), and two further items (M14, M15). The 178 Main hit lines at `3bc7a926` are re-swept under §7, since MAIN12-CORR changed Main after REV-III's base.

| # | Passage (Main at `3bc7a926`) | Strongest existing result | Provisional reading | Work |
|-|-|-|-|-|
| M1 | §1.2, "the invariant counting measure, in the continuum limit, becomes the Liouville measure" | REV-III K1; REV-DEP R16b (counting measure invariant iff bijective) | B as a statement about Hamiltonian flows; D on the eventual image | read |
| M2 | §3.4 Lemma (non-permutation witness): "the common uniform prior makes T doubly stochastic" | REV-III `k3`, `unif_iff_E1`; REV-DEP R28a (d1), R28b (W4) | C: one-step double stochasticity for the C1 clause, W4 for the return clause | Lean K-W |
| M3 | §3.3 causal cone, local-rule cone and Bell corollary | REV-DEP R22 (a) | D: read sets and propagation use no inverse | read |
| M4 | §4.6 observer selection; exact Koopman operator "a permutation operator" | REV-DEP R19a, R19b; REV-III K2 (`f^{n+L} = f^n` for every finite map) | the no-gap clause D for every finite map; the unitarity clause B, or D on the eventual image | read |
| M5 | §2.3 Lemma (stochastic inverse) | `isPermMatrix_of_stochastic_inverse` | D: matrix algebra | read |
| M6 | §2.3 readback lemma | REV-DEP H5 (a, forward map only; paper) | D | reviewer checks H5 as a premise |
| M7 | Abstract, §1.3 and §3.4: (C2-structural) "holds by reversibility in every bijective realization" | `unavoidable_hidden_predictive_memory` (forward only, REV-DEP H6); REV-DEP R14 (W1, paper) | B as worded; C or D by the mathematics | read; Lean K-C2 only if the reading finds an unconditional use |
| M8 | §3.2 CP-indivisibility on a measurable carrier with its fibrewise hypothesis | REV-DEP H12-6m (c′); REV-MIN `PhiF_cpIndivisible` | C: Main already states a W1-type hypothesis and (NR) | read |
| M9 | operational completion and reversible control (iv) | REV-DEP R26 (d2); `MicroscopicReversibility` | D: operational reversibility of the carrier, not bijectivity of the update | read |
| M10 | §3.2 one-step coherence theorem, linear lattice | REV-DEP R29 (d2); REV-FR R29 follow-on | B with source (xiii) | read |
| M11 | consequences stated with (REV): the past recoverable from the present, global information preservation | REV-DEP H9 (W1), H10 (b) | H9 C at W1; H10 B | read |
| M12 | fixed-`Ĥ` form `U = e^{-iĤτ}`, all integer times | REV-DEP H13′-at (W2, paper), H13′-fh (D) | C at W2s | reviewer checks H13′-at |
| M13 | §2.3: with a full-support visible prior, indivisibility within the recurrence cycle is equivalent to a memory obstruction `M_k > 0` at some `k < L` (also in the Abstract) | REV-DEP H12-2; REV-MIN forward forms | (memory ⇒ indivisible) C at W4>s; (indivisible ⇒ memory below `L`) needs a return time in place of the order `L` | Lean K-EQ, one row per direction |
| M14 | §3.4 Remark (consolidation) and the §4.5 table entry: "a nonperiodic target admits no exact all-time realization by one fixed finite substratum" | REV-DEP R15→ and §5 (eventually-periodic analogue, checked in REV-DEP's result review per its PRESERVATION §2); `finiteRootedRealizable_iff_pper` | without G the no-go covers only targets that are not eventually periodic | read; the weakened form is reported under §9(a) |
| M15 | the observational support stated for (iii): §1.2 "a reconstruction choice motivated by observed near-unitarity" and "observed near-unitarity is the empirical input motivating the choice"; the Remark after Lemma 3 (Liouville, the black-hole information paradox, the no-hiding theorem); Substratum (A2)'s matter-wave frontier | REV-OBS §5–§7, REV-RED L1–L4 (observation in the three families forces at most FI∞ ∧ W4, under Red included); `k0_fwd_equivalence` (unitary emergent descriptions arise from forward realizations) | class O (§4) | read |

### 6.4 Step 4: Group IV and Group V

- **Group IV.** Companion papers, book chapters and appendices, FULL, and `verification/lean/` (including `OI_Time_Reversal.lean`), traced by §7. Three REV-DEP rows outside Main are named now: R17 (GR, the thermal rate ratio and `E_n = ħω_n + E_0` from microreversibility `Θφ Θ = φ^{-1}`; REV-DEP class (e)), traced, with I3, to whether microreversibility is a stated hypothesis, a consequence of item (xiii) (SM Thm 17), or asserted of nature; and the (d2) rows R24-RIGID (A1-REMAINDER M11) and R25 (GR App. A.8/A.9 cycle averages, B provisional: W1 and W2 coincide with G under full support).
- **Group V.** The 111 cited declarations whose proofs use an inverse-dependent constant and whose statements carry no bijective type or carrier (REV-III census `CITED-USES` with `typed=false`; 99 theorems, 12 definitions). Absence of a bijective type does not exclude an information-preservation hypothesis (a return `Γ n = 1`, `Involutive`, `LeftInverse`, `Set.BijOn`, an unfolded injectivity, `U ∈ unitaryGroup` for a pushforward matrix), nor a bijective object built inside a non-`Prop` definition (`layerQ`, `swapQ`, `driveQ`, `heisQ`, `leap` from the item (xiii) update). Every row is therefore read: first a mechanical screen of the statement for those forms and of the definitions it names for `Equiv`, `ReversibleDynamics`, `leapEquiv` and `ruleDynamics`, then a reading of the statement and, for a definition, of its manuscript uses. Each row is classed under §4; rows built on the (xiii) update are B with source (xiii), as II5; each equivalence is split as §4 requires.
- **Group VI.** The 34 cited declarations whose statements carry a bijective type or carrier and whose proofs use no constant of REV-III's inverse-dependent list (census `TYPED … cited=true … trans=false`), among them `unavoidable_hidden_predictive_memory`, `capacity_floor`, `c3_necessity_via_hidden`, `pushforward_identity`, `distinguishability_floor`, `isPermMatrix_of_stochastic_inverse`, `routed_forces_return_indivisibility` and `ruleDynamics`. The census list misses inverse-dependent Mathlib lemmas whose last component is not `injective`, `surjective` or `bijective` (for example `Fintype.sum_equiv`, `Finset.sum_bij`, `Finset.card_image_of_injective`), so "no use" is not a class. Each row is classed by reading its proof, after a mechanical screen of its value's constants for `equiv`, `bij`, `inj`, `surj`, `symm`, `inv`, `perm` and `orderOf` (case-insensitive, any component); a row whose forward form is used elsewhere in this record is classed by that form. Main's "the same data-processing step for non-injective and staged completions is proved on paper" (§3.4, variational remark) is a premise for `c3_necessity_via_hidden` and is checked under §4's support-layer rule.

## 7. Corpus-wide trace method (§A.19, §A.25)

1. **Terms, fixed now.** REV-III's C2 list, plus: *reversible realization*, *information conservation*, *(A2)*, *deterministic bijection*, *time-revers*, *T-invarian*, *unistochastic*, *permutation matrix*, *Poincaré recurrence*, *recurrence cycle*, and the inverse notations `\varphi^{-1}`, `φ⁻¹`, `φ^{-1}`.
2. **Scope.** Every `.md` file under `papers/`, subdirectories included, and `book/*.md` (chapters, appendices, front matter and `The-Incompleteness-of-Observation-FULL.md`) and `verification/lean/*.lean` at `3bc7a926`; `OIBridge` through the REV-III census output and `verification/lean-manuscript-census.json`. The generated `.tex` files mirror their `.md` sources and are not traced.
3. **Unit and assignment.** Each paragraph with at least one hit is assigned to exactly one of: N (non-use, with a reason code: literature or comparison; a permutation or inverse of an object other than the update; a mention with no consequence; a Hamiltonian or continuum comparison); Mi (a mirror of a classified row, with the same scope; a stronger mirror is a finding); W0 (§5); S (a substantive companion result: a new row, traced to its proof site, Lean included, and classified under §4).
4. **Parallel sources (§A.14).** Each chapter paragraph is matched to its FULL mirror. A difference in claim is a finding.
5. **Script.** `comp/trace_hits.py` reads the files with `git show` at `3bc7a926`, lists the hit paragraphs with stable identifiers and counts them per file. Its output and digest are recorded.

**Completeness criteria**, all required for RECOMMEND-RETIRE:

- (T1) assigned paragraphs equal hit paragraphs in each file in which `comp/trace_hits.py` finds a hit for the §7.1 terms (its output records the file list and count) and in `verification/lean/`;
- (T2) every identifier of `lean-manuscript-census.json` whose census line is `TYPED` or `CITED-USES` maps to a row;
- (T3) every row of REV-DEP §2 maps to a REV-IV row, or is marked as superseded by a kernel row;
- (T4) a re-grep after assignment returns no unassigned paragraph;
- (T5) the reviewer re-checks every tenth N assignment in file order. One misassignment sends every N assignment in that file to re-check.

## 8. Decision rule (preregistered)

Rows: REV-III's carried rows, Groups I–III, the S rows of Group IV, Groups V and VI, and one row per direction of every equivalence. Class O rows: M15 and any further support claim the trace finds (§7 assignment S). W0 is excluded.

**Controls**, all green before any verdict text is generated:

- (K) each new Lean file exits 0; it contains no `sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `implemented_by` or `extern`; every `#print axioms` line lies within `propext`, `Classical.choice`, `Quot.sound`;
- (S) each forward theorem specializes in one line, through `toForward`, to its bijective original;
- (X) each countermodel is kernel-checked;
- (T) T1–T5 hold;
- (P) no predecessor verdict and no Main statement is contradicted. A contradicted Main statement is a stop (§10).

**Rule.**

- **RECOMMEND-KEEP** iff some row has class A or some class O row forces G.
- **RECOMMEND-WEAKEN-TO-X** iff no row has class A, no class O row forces G, some row has class A_X or some class O row forces X, X is the strongest such condition, no row is U, T1–T5 hold, and Layer-0 (a), (b) and (c) pass with X as the global commitment. If X is a strict logical weakening of (iii), that is G ⇒ X with a stated witness, (b) is the completed empirical-content accounting of §9(b). If X is not implied by G, so that it is a new independent condition, (b) also requires a qualifying P2 candidate (§9(b)); without one the outcome is INCOMPLETE with that failure named (#914 comment 7484392683 (`amaybaum`, 2026-12-07T14:01:25Z), section 3).
- **RECOMMEND-RETIRE** iff no row has class A or A_X, no class O row forces any menu condition other than G0, no row is U, T1–T5 hold, and Layer-0 (a), (b) and (c) pass, where (b) is the completed empirical-content accounting of §9(b).
- **INCOMPLETE** otherwise. The record names each U row, each failed criterion and each failed Layer-0 part.

A failed control voids the verdict, which is then not rendered. `comp/rev4_decide.py` reads a structured row table (row, direction, class, need, witnesses, layer), checks that every named kernel witness occurs in its `.out` file with a permitted axiom line, checks T1–T5 from the trace output, and prints the outcome and the verdict text, which includes the count of B rows with source (xiii). The writer enters classes; the reviewer checks that each witness proves its row. Favourable readings receive maximum skepticism (§A.31): every D or C assigned to a Main root is pressure-tested by the reviewer against a countermodel search on the REV-III enumeration population (`|V| = 2`, `|H| ≤ 3`).

## 9. Layer-0 evaluation (§A.29)

**(a) Controls the retirement must preserve.** "Preserved" means that the conclusion is unchanged, with at most the row's own need added as an explicit hypothesis. G is allowed as a local hypothesis, following the owner's "Reversibility-dependent theorems — Preserved with explicit hypotheses". The controls are:

- S ⇔ D ⇔ Q_fb and the characterization theorem (§3.4);
- Lemma 3 on the eventual-image representative, and its whole-carrier clause under G;
- the stochastic-inverse and readback lemmas (§2.3);
- recurrence-scale P-indivisibility (§2.3) and the routed-readback discharge of (C4);
- CP-indivisibility (§3.2) and the doubly stochastic marginal (§3.2);
- the non-permutation witness (§3.4);
- C5;
- unavoidable hidden predictive memory and the capacity bound (C3);
- the cone and Bell corollary (§3.3) and §4.6;
- the continuous path (§3.2, §3.4);
- the all-time consolidation no-go (§3.4), whose form without G (only targets that are not eventually periodic are excluded) is reported as a change in content even where it is preserved with G as a local hypothesis;
- the one-step coherence theorem;
- REV-FR FR-1–FR-3, REV-MIN's verdicts, REV-OBS's §5 verdicts, REV-RED L1–L4, and REV-III's K1, K3 and K0 rows.

A control that would change beyond its added hypothesis fails (a). All existing results are preserved, with explicit local hypotheses where necessary (ruling 5 of §14).

**(b) Accounting of empirical content.** Following ruling 1 of §14, for this pure posit-retirement investigation the independent-prediction requirement of Layer-0 (b) is replaced by an explicit accounting of every change in empirical content. The accounting states:

- which existing predictions remain unchanged;
- which become conditional, and on which local hypothesis;
- which previously excluded observations become admissible;
- whether any empirical falsifier is lost.

It is made under the representation-choice reading of (iii), and again under the alternative commitment reading, so that any loss of falsifiability is visible. It is not described as a new prediction. P1 and the weakened M14 no-go are reported explicitly. The same accounting governs a strict logical weakening of (iii) (G ⇒ X) under RECOMMEND-WEAKEN-TO-X. The full independent-prediction requirement applies only to a new independent physical condition, that is, a global X not implied by G (#914 comment 7484392683 (`amaybaum`, 2026-12-07T14:01:25Z), section 3): "A genuine weakening should not be required to generate an additional prediction simply to justify removing an unnecessary restriction. Preserve the remaining Layer-0 requirements and disclose every lost falsifier." The items below are fixed now, and none is added after freeze.

- **P1, a discriminating protocol.** This is an observable difference, not a prediction. REV-OBS's six-state map merges two hidden values at one visible root. Passive statistics do not separate it from a reversible description at any horizon (`six_passive_matches`). The `𝔈_perm` experiments (step, flip, step) and (flip, step) at horizon 2, and the `𝔈_reset` pair, separate it from every reversible description that carries the uniform prior and applies the same visible maps (`six_not_statCond_perm`, `six_not_statCond_reset`). With its own prior and instruments (`𝔈_comb`) no separation remains (REV-OBS §7), so P1 discriminates only given item (iv)'s uniform prior and a fixed identification of instruments. The map satisfies E2, Red and Rec (`six_e2_red_rec`), and fails W2s and G. FI∞ ∧ W4 for it is proved in `RevIV.lean` from `six_map_eq`, or is marked paper (REV-OBS label A). The six-state map instantiates REV-III's frozen candidate ("a hidden merge is invisible to passive statistics and visible under intervened step orders"). `hidMerge_indistinguishable` shows only that not every hidden merge is visible. Under the representation-choice reading adopted by ruling 2, P1 shows a limit of the reversible representation under the conditions stated, and does not refute OI generally. Under the alternative commitment reading, or with (REV) adopted, OI excludes the signature, and retirement removes that falsifier; the accounting reports this. REV-III is not reinterpreted.
- **P2, postdiction candidates** (needed only for a global X not implied by G under RECOMMEND-WEAKEN-TO-X; reported in every outcome). P2a: the direction of record loss under merging updates, as a source of time asymmetry. P2b: the gravitational and black-hole information questions on which (REV) is cited. A candidate counts only if three conditions all hold: it follows from the revised premises with no added posit; it does not follow under (iii); and it matches a measured datum that was not used in building the revision. Matching a datum already explained under (iii) is a retrodiction and does not count.
- **M14.** The all-time consolidation no-go of §3.4 without G excludes only targets that are not eventually periodic. The accounting reports which targets this makes admissible.

**(c) Hard to vary.**

- (c1) Each local hypothesis is its row's need, fixed by a sufficiency witness and a sharpness countermodel from the menu of §3, and is not chosen to fit.
- (c2) Under RECOMMEND-RETIRE, the revision introduces no global replacement commitment. Under RECOMMEND-WEAKEN-TO-X, a global X with G ⇒ X is a strict logical weakening of (iii) and takes the empirical-content accounting; a global X not implied by G is a new independent condition and is judged by the full independent-prediction requirement (§9(b), §14).
- (c3) The variants keep, weaken globally to W2s, weaken globally to FI∞ ∧ W4, and retire are each decided by a stated result. A global weakening to X is rejected iff no non-circular row needs X globally.
- (c4) A class changes after its witness is read only through a new kernel or exact result.
- (c5) Every row is read by its mathematics, which removes the REV-III Nat-1 and Nat-2 reading inconsistency.
- (c6) A row is A, A_X or B by the consumer test of §4, not by whether its sentence is phrased as an assertion or as a conditional.

A failure of (c) fails the Layer-0 test.

## 10. Lean targets (§A.47 item 5)

These are only for substantive questions, all in `lean/RevIV.lean`, with a cap of about 800 new lines. Each target aims at the weakest sufficient condition and its sharpness.

- **K-C4 (I1, I2, M13 first direction), about 150 lines.** Forward forms on `ForwardRootedRealization`. The sufficiency ladder exists on `main` and is cited, not re-proved: `routed_forces_return_indivisibility` and `routedAtStorage_forces_return_indivisibility` (W4>s, typed and non-using in the census, so the forward form is control (S)'s one-line retyping); `tv_revives_of_nearReturn` (a near-return margin at some `n > s`, any matrix family) and `c4r_implies_pIndivisible` (any revival, no condition on the update). The weakest condition named for I1 and I2 is therefore "a TV revival of the overlapping rows after `s`", flagged off-menu under §3, with W4>s and the near-return margin as menu-side sufficient conditions.
  - Discovery question: does routed readback force a revival, and so P-indivisibility within some horizon, with no return of any kind?
  - Sharpness: a routed-readback forward realization with a return at some `1 ≤ n ≤ s` and no revival after `s` (a three-state chain of the REV-FR C4 type); and, if one exists, a routed-readback forward realization that is P-divisible within every horizon. Otherwise, the theorem that routed readback alone forces a revival, which makes the rows D.
- **K-W (M2; REV-DEP R28a), about 120 lines.**
  - Discovery question (REV-DEP §11, R28a): with a full-support prior, does W4 suffice for the C1 clause, that a non-permutation one-step matrix witnesses hidden-to-visible influence?
  - Kernel form of the countermodel without full support: the swap `φ(v,h) = (h,v)` with prior `δ₀` has `Γ_2 = 1` and a deterministic non-permutation `Γ_1` with no hidden influence.
  - One-step double stochasticity (E1 at step one) as the sufficient condition already used by Main's proof, via `overlap_of_nonPermutation`; and a collapse whose `T` is a 0/1 non-permutation with no hidden influence, as the countermodel showing that neither condition can be dropped.
  - The return clause reuses `fwd_pIndivisible_of_return_nonperm`.
- **K-EQ (M13), about 170 lines.** The direction from indivisibility to memory, with the recurrence order `L` replaced by a return time `n` (W4 at `n`): a readback gap at some order below `n`, under a full-support visible prior. A countermodel follows if the bound fails without periodicity, which REV-DEP H12-2 suggests.
- **K-C2 (M7), conditional, about 180 lines.** Only if step 3 finds that "holds by reversibility" is an unconditional premise. The target is sufficiency of injectivity on the reachable support for C2-structural retention as Main defines it, with an erasing countermodel of type `φ(v,h) = (h,0)`.
- **W-T (I3), exact algebra, cited.** On a finite type, `T∘f∘T∘f = id` with `T` involutive makes `T∘f∘T` a left inverse of `f`, so `f` is injective (`Function.LeftInverse.injective`) and bijective (`Finite.injective_iff_bijective`); a three-line `example`, not counted against the cap.

Lean is not used for reading items (I4–I8, II3–II15, M1, M3–M6, M8–M12, Groups IV, V and VI). Their class is a matter of which object the bijection acts on, or of which hypotheses a proof consumes, not an open mathematical question. M1's continuum limit is not a formal statement of Main, and formalizing it would be out of proportion to the claim (§A.41). Literature (Step 4): REV-III's Hedlund and Moore–Myhill note stands. No further search is planned unless a target touches measurable carriers.

## 11. Deliverable on RECOMMEND-RETIRE (proposed only; nothing is edited)

`RECOMMENDATION.md`:

1. **Theorem table.** Each reversibility-dependent theorem (classes B and C) with the explicit hypothesis it carries afterwards (G, W2s, W4, W4>s, E1, FI∞, IP, NR, IL, W1, or (xiii) as the source), its witness per direction, and its support layer.
2. **Ledger sketch.**
   - Item (iii) is replaced by a statement that OI makes no global information-preservation commitment, with the update a map on `S`, the eventual-image restriction as the bijective finite representative for registered histories in that image, and the theorem table's hypotheses carried where stated.
   - (REV) is kept as a named hypothesis available to results that state it, and not as a posit.
   - Item (iv) is restated on the eventual-image representative.
   - Item (xiii)'s entailment of bijectivity for the selected model is stated, with the list of B rows whose source is (xiii) and their consumers: after retiring (iii), the selected lattice model remains bijective by (xiii), and reversibility is left undecided only at the level of OI's axioms and of models outside (xiii). Even if item (iii) is retired, the selected second-order lattice dynamics under item (xiii) remains reversible by construction. Whether (xiii) should itself be generalized is a separate question for a new Issue.
3. **Manuscript sketch.** The edit targets are:
   - W0 1–5, and the wording of Nat-2;
   - the Abstract and §1.3 wording of M7;
   - §2.3, "requires only bijective dynamics (Lemma 3)";
   - the statements of §3.2, §3.4 and §4.6 that name G, with their hypotheses;
   - Substratum (A2), Methodology §4.4–§6.1, book ch02 and the FULL mirror, and the companion S rows.

   The sketch lists each site with its proposed hypothesis, the §A.25 propagation list and the forward theorems Main would cite. Those theorems must be on `main` and supported within Main before any edit (Main independence rule), so their integration is a prerequisite stated in the recommendation.
4. **Layer-0 report.** Parts (a)–(c) of §9 as measured, with the empirical-content accounting of §9(b) under both readings of (iii), P1, the M14 no-go and the P2 statement.
5. **Owner decisions required.** Retirement (§A.50 items 2 and 6), integration of the six records, and the manuscript propagation unit.

On RECOMMEND-WEAKEN-TO-X the deliverable has the same parts, with X stated as the replacement commitment, the A_X or class O rows that force it, and the ledger sketch replacing G by X. On RECOMMEND-KEEP the deliverable is the A row or class O row with its witnesses and dependency path. On INCOMPLETE it is the list of blocking rows, each with its remediation route.

## 12. Record, branch, stops and resources

**Record and branch.** The record is `verification/programmes/oi-qm/reversibility/rev-iv-1741-20261207/`, containing `PLAN.md`, `RESULT.md`, `TRACE.md`, `RECOMMENDATION.md`, `lean/RevIV.lean`, `lean/RevIV.out`, `comp/trace_hits.py`, `comp/rev4_decide.py` and their outputs, with SHA-256 digests. It sits on branch `research/rev-iv-1741-20261207`, cut from REV-III's head as re-fetched at the start. No merge. A head that has moved since drafting is accepted once each later commit is accounted for; any other difference is a stop. Before landing, the record is reconciled with `main` through ordinary review.

**Hard stops:**

- any control failure, or any forbidden token or axiom line (§8);
- more than about 800 new Lean lines;
- a contradicted predecessor verdict or Main statement, which is reported to the owner at once with no manuscript edit;
- free disk below 500 MB on the filesystem holding the session (§A.40; below 250 MB, preserve progress and suspend);
- peak resident memory above 6 GB in any Lean or Python process, enforced by a watchdog on resident memory, not by an address-space limit (Lean aborts at start-up under a 4 GB `ulimit -v`; a bare import of the predecessor modules peaks near 3.2 GB). Each run's peak is recorded. The host's 15 GB is shared with other units, so one Lean process runs at a time, under the lock. REV-III's census peaked near 4 GB and is not re-run;
- a Lean invocation running longer than 20 minutes, or more than 40 Lean invocations in all;
- a step outside the approval, a GitHub write not covered by the work package, or a §A.49 mismatch.

**Resources:**

- Lean only as `flock <lock-dir>/lean.lock lake env lean <file>` against the existing environment. No Mathlib download, no `lake update`, no `lake build` of new targets beyond the predecessor `.olean` files already compiled.
- Python under `nice`, with `python3 -I`.
- One writer. Two fresh independent reviewers, neither an author of REV-DEP or REV-IV (ruling 3): a premise reviewer for the REV-DEP derivations used as premises (§4), and a result reviewer for the classes, the T5 sample and the Group V and VI readings. Established evidence is reused wherever possible, and neither review extends beyond what this plan requires.
- Limits (ruling 4): 800 new Lean lines, 40 Lean invocations, 20 minutes per invocation, one concurrent Lean process for this unit, 6 GB peak resident memory. The stop conditions above stand, with no automatic expansion.
- No workflow dispatch.
- Cheap local checks only (§A.40).

## 13. §A.42 item 8 trace

| Reference | Claim it supports | Class |
|-|-|-|
| `origin/main` `3bc7a92607d793196d4be94d2a38f09d34bff0d4` (MAIN12-CORR `ab61ef577658818f8b4be23cb104a84d569ff5d5`) | the text traced | support on `main` |
| `4a2c1d9bbffd72e13936fa194c1f607e90854a0e` | the kernel read; byte-identical `OIBridge` | support on `main` |
| REV-DEP (`6555041d15499d4b73f5cf20cab097211e95c652`) | rows H5, H6, H9, H10, H12-2, H12-6m, H13′, R14, R16b, R19, R22, R24–R26, R28, R29; T3 | support on `main` (paper; used only after premise review) |
| REV-FR `6944afc7d96158f105254bc2f5eb9b2617385b59` | FR-1–FR-3, C2, C4, `toForward` | support off `main` (gap) |
| REV-MIN `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f` | `fwd_pIndivisible_of_return_nonperm`, `PhiF_cpIndivisible`, `pushMat_mem_unitaryGroup_iff`, menu order | support off `main` (gap) |
| REV-OBS `cc82efdcbcba86034b88e9763451846feceb9b76` | `six_not_statCond_perm`, `hidMerge_indistinguishable`, E1, label A | support off `main` (gap) |
| REV-RED `2ac7986f765d852fc538364405b8f24c578d58f9` | L1–L4; observation forces at most FI∞ ∧ W4 | support off `main` (gap) |
| REV-III head (at drafting `fe4e53e90633245e411da68fa297e9e3676cbf92`) | census output, K1, K3, K0 rows, the carried classes | support off `main` (gap) |
| #914 comment 7483443612; #914 comment 7483140555; #1741 | the owner direction; the owner's question; the accountable Issue | provenance |
| REV-III independent result review (cite where it is recorded; not in the REV-III tree at `fe4e53e9`) | the inventory of Groups I–III | provenance; the inventory is re-derived from the REV-III census output |
| `RecurrenceHorizon`, `PhysicalC4Discharge`, `PhysicalC4StorageReadback`, `ObservableRigidity`, `CausalReadback` at `3bc7a926` | the K-C4 sufficiency ladder | support on `main` |

The gaps are closed only by landing: this record lands no earlier than the five predecessor records. A RECOMMEND-RETIRE outcome also needs the forward theorems that Main would cite to be on `main`, supported within Main, before any manuscript change.

## 14. Rulings

The owner's rulings on the pre-freeze questions are recorded at #914 comment 7484157532 (`amaybaum`, 2026-12-07T13:52:28Z). The consolidated decision reads:

> 1. For this pure posit-retirement investigation, replace Layer-0 condition (b)'s independent-prediction requirement with an explicit accounting of all changes in empirical content, including lost falsifiers, P1 and the weakened M14 no-go. Preserve the remaining Layer-0 requirements.
> 2. Interpret posit (iii) as a representation choice, consistent with corrected Main §1.2. Retain the alternative commitment reading in the empirical-content assessment.
> 3. Assign two fresh independent reviewers, neither an author of REV-DEP nor REV-IV, for the premise review and result review respectively.
> 4. Incorporate these rulings into the plan and proceed with the proposed freeze and execution within the stated resource limits and stop conditions.
> 5. Preserve all existing results, with explicit local hypotheses where necessary. Do not predetermine the retirement recommendation.
>
> No retirement, replacement posit, manuscript modification or merge is authorized by this decision.
>
> The scientific objective is to determine whether reversibility is necessary, not to retire it regardless of the evidence.
>
> One additional distinction must remain explicit: even if posit (iii) is retired, the selected second-order lattice dynamics under posit (xiii) remains reversible by construction.

The same message also says: "Retain the full independent-prediction requirement for introducing new physical assumptions or replacement mechanisms."

The owner clarified the weakening case at #914 comment 7484392683 (`amaybaum`, 2026-12-07T14:01:25Z), section 3:

> | Foundational revision | Requirement |
> |-|-|
> | Pure removal of a posit | Full accounting of changes in empirical content |
> | Strict logical weakening of an existing posit | Same empirical-content accounting |
> | Introduction of a new independent physical condition | Independent prediction or postdiction required |
>
> A genuine weakening should not be required to generate an additional prediction simply to justify removing an unnecessary restriction.
>
> Preserve the remaining Layer-0 requirements and disclose every lost falsifier.

This is applied in §8 (RECOMMEND-WEAKEN-TO-X), §9(b) and §9(c2).

The rulings are applied as follows: ruling 1 in §8 and §9(b), ruling 2 in §3 and §9(b), ruling 3 in §4 and §12, ruling 4 in §12, ruling 5 in §1 and §9(a), and the (xiii) distinction in §3 and §11. The message describes itself as the scientific plan's approval as reviewer, and leaves the formal authorization to be given. Freezing and executing REV-IV therefore wait for the owner's explicit authorization under §A.50 items 2 and 5, recorded separately.
