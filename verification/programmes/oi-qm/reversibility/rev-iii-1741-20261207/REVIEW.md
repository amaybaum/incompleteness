# Independent non-author result review: REV-III (#1741)

Reviewed: branch `research/rev-iii-1741-20261207`, head `412ff4a26216abf4ab9ecb5eae1934510ff96af3`,
record `verification/programmes/oi-qm/reversibility/rev-iii-1741-20261207/`. The reviewer wrote none of it.
Nothing was pushed, committed or written to GitHub. The only GitHub access was a read of #1741 comment 7479986709.

**Verdict: ACCEPT WITH FIXES.** The kernel, the enumeration, the census self-test and the
decision script all replay. Read literally, the frozen rule returns **keep**. That keep is decided
by the choice of rows in `Nat`. It is not decided by the mathematics. The `need` table has three
witness defects, none of which changes the verdict. The record does not yet answer the owner's
question at #914 comment 7483140555. Within the rows examined, the answer is "no result needs G as
a global commitment". The census and C2 gaps stop that answer from being corpus-wide. Fixes 1–9
are below.

## 0. Plan identity, hashes, replay

- `PLAN.md` is byte-equal to the body of #1741 comment 7479986709 with three parts removed: the
  posting preface (lines 1–13, ending at the `***` rule) and the attribution footer (`---`
  followed by the generated-by line). Nothing else differs.
- All nine SHA-256 values in RESULT §1 match the files at the head.
- The Lean environment's `OIBridge` (from `4a2c1d9b`) is byte-identical to `OIBridge` at the base
  `2f8544bb`. I checked this with `diff -r` against `git archive`.
- I compiled the predecessor modules from the branch into my own olean directory. Order:
  ForwardRootedReturn, ForwardChannel, ForwardOrder, InterventionNecessity,
  InterventionRealization, ReducedAgreement. Each exited 0.
- `RevIII.lean`: exit 0. The output equals `lean/RevIII.out` except for the path prefix. It has
  three `push_neg` deprecation warnings and 22 `#print axioms` lines, each reading exactly
  `[propext, Classical.choice, Quot.sound]`.
  - The source has no `sorry`, `admit`, `native_decide` or `axiom`.
  - It has no `unsafe`, `implemented_by`, `extern` or `opaque`.
  - It uses `decide` on `Fin 2` carriers only.
- `Census.lean`: exit 0 in about 4 minutes. The output equals `lean/Census.out` except for two
  things:
  - the path prefix;
  - the committed file's last line, `296.17 s 4050288 KB`, which is a time/memory line and not
    compiler output (fix 8).

  The line `SELFTEST … : pass` is reproduced.
- `comp/cited_list.py` was run on the base tree's `papers`, `book` and census JSON. It reproduces
  `lean/cited.txt` byte for byte (669 identifiers).
- `comp/rev3_enum.py` (run under nice, 21 s) gives output byte-equal to the committed file.
  - E-C1–E-C7 pass.
  - The REV-OBS replay gives (Red, G) 642, (not Red, not G) 1,482 and (not Red, G) 104. The class
    (Red, not G) is absent, i.e. 0.
  - The first FI∞ ∧ W4 member with a non-uniform marginal, `F=(0,2,1,1)`, is `ds4` exactly.
- `comp/rev3_decide.py`: output byte-equal to the committed file.

## 1. Kernel statements against RESULT's claims

- **`k1_eventual_image`.** The statement holds for any `f : X → X` with `X` finite and nonempty:
  - (a) every `p` with `marg p f = p` vanishes off `evImg f`, for any real `p`, which is stronger
    than stated;
  - (b) `Set.BijOn f E E`;
  - (c) `unif E` is invariant;
  - (d) `unif E` is a probability;
  - (e) every invariant probability has entropy ≤ that of `unif E`.

  This matches RESULT. It proves that `unif E` *attains* the maximum, not that it is the unique
  maximizer. The base `counting_maximal_entropy` has the same form, so the bijective control is
  matched exactly. Plan §5's phrase "the maximal-entropy one" (uniqueness) is not delivered;
  RESULT's wording is accurate.
- **`k3`, both directions.** The statement is `(∀ k, of (P R k) ∈ doublyStochastic) ↔ ∀ k v, vm R k v = 1`.
  - `vm` is the column sum of `Γ_k`, i.e. |V| × P(X_k = v) under `unif_V ⊗ prior`.
  - `P = jt / vm` is the one-step kernel.
  - The `→` direction is proved by induction from `vm_zero`. The `←` direction is `ds_step` at
    each `k`.

  This is a correct both-direction witness under §A.34, for an arbitrary prior. `unif_iff_E1` ties
  it to REV-OBS's E1. In `k3_countermodel`, `cm = (h,0)` is the plan's `f(v,h) = (h,a)`. The value
  `vm … 2 0 = 2` is the scaled form of `δ_0`.
- **`k0_fwd_equivalence`.** `FwdReal` is `RevReal` with `step : V×Hid → V×Hid` in place of `≃`
  (checked against `Equivalence.RevReal`). The theorem gives Fwd ⇔ S, Fwd ⇔ D and Fwd ⇔ Q_fb at
  the law level, through `S_imp_D`, `D_imp_Qfb` and `Qfb_imp_S`. It is correct. It is also cheap:
  since S ⇒ D, a superclass of D has the same laws. The finite-horizon equivalence therefore never
  needed injectivity of the realizing system, which is the substantive point.
- **`k0_lemma3_literal_countermodel`.** `hidMerge = (z.1, 0)` satisfies FI∞ and W4 (from
  `hidMerge_facts`). The counting measure gives `(0,1)` mass 0 after one step, so it is not
  invariant. Correct.
- **`k0_ds_countermodel`.** `ds4` satisfies FI∞ (decided per step through `ds4_cases`) and W4 at
  n = 2. It has `vm 1 0 = 3/2`, so `P_k` is not doubly stochastic for every `k`. Correct.
- **`k0_cp_indivisible` / `k0_cp_countermodel`.** Both match RESULT. Within them, FI∞ is used only
  for trace preservation (`PhiF_traceToPreserving_iff`). The P- and CP-indivisibility conclusions
  use W4 at `n` plus the non-permutation hypothesis and nothing else
  (`fwd_pIndivisible_of_return_nonperm`; `PhiF_cpIndivisible`, documented there as "No condition
  on the update"). `m2` has W4 but not FI∞, so it refutes only the trace-preservation part.

## 2. Every row of the `need` table

| # | Row | Witness checked | Proves the row? |
|-|-|-|-|
| 1 | Nat-1, need G | sufficiency: the statement itself; next weaker: `k0_nat1_w2s_not_sufficient` (c3: `ReturnsOnSupport`, step not bijective, prior δ₀) | yes, trivially: the row's content is bijectivity |
| 2 | Nat-2, none | `k0_fwd_equivalence` | yes, at law level only (the row says so) |
| 3 | Nat-3, none | `k1_eventual_image` | yes for item (iv) as worded ("maximal-entropy invariant measure … on a finite representative"), on the eventual-image representative. Main §1.2 itself states that this representative has neither equal-size fibres nor the uniform-prior statistics; RESULT should say so (fix 4) |
| 4 | control S⇔D⇔Q_fb, none | `k0_fwd_equivalence` | yes |
| 5 | control Lemma 3, eventual image, none | `k1_eventual_image` | yes |
| 6 | control Lemma 3 literal clause, G | sufficiency `k1_specialization` (`unif (evImg φ) = unif univ`; invariance then needs `k1_unif_invariant`, or directly the base `CanonicalMeasure.counting_invariant`); next weaker: `k0_lemma3_literal_countermodel` | **defect.** The countermodel satisfies FI∞ ∧ W4 but not W2s (`hidMerge_facts`: ¬`ReturnsOnSupport`). The step after G on the chain is W2s. The row is valid only through FR-3 (counting measure = full support, so W2s = G), which the table states for row 7 and not for row 6 (fix 2) |
| 7 | control DS marginal, G | `k3_specialization`; `k0_ds_countermodel` | yes on the chain, with FR-3 (W2s = G at full support). But `k3` + `unif_iff_E1` + `k3_sharpness` show that the conclusion holds exactly under E1, which is strictly weaker than G (`six` and `hidMerge` are non-injective). The enumeration finds 1,466 + 1,842 full-support non-bijective members with uniform marginals at every step. Placing this row under "keep G" is a chain artifact (fix 3) |
| 8 | control CP-indivisibility, FIW4 | `k0_cp_indivisible`; `k0_cp_countermodel` | yes, with local hypotheses `Γ_n = 1` and `Γ_s` not a permutation. The CP-indivisibility conclusion itself needs only W4 (fix 5) |
| 9 | control recurrence-scale P-indivisibility, FIW4 | `fwd_pIndivisible_of_return_nonperm` (hypotheses: W4 at `n`, non-permutation; **no FI∞**); `m3_facts` (FI∞, no W4, P-divisible within every horizon) | yes on the chain. Mathematically W4 alone suffices, which is off the chain (fix 5) |
| 10 | control C5, G | `pushMat_mem_unitaryGroup_iff` (pushforward matrix unitary ⟺ update bijective) | sufficiency and necessity both, by the iff. **Defect:** no next-weaker witness is listed, so the script checks none. The rule requires one; `k0_nat1_w2s_not_sufficient` plus the iff supplies it (fix 2) |

The decision script matches witnesses by the last name component only, and checks existence and
axiom lines only (disclosed in RESULT §6.5). None of the three defects changes a `need` value or
the outcome.

## 3. Does "keep" follow from the frozen rule, and is Nat-1 a claim about nature?

**Literal reading.** The rule is plan §6, not reinterpreted:
- `Nat` is fixed as {Main §4.5's falsifiability statement, the physical identification of §3.4's
  characterization theorem, item (iv) applied to nature}.
- The falsifiability paragraph of Main §4.5 opens: "The framework's structural claim is that *the
  hidden sector is a classical substratum* — a deterministic bijection on a set whose cardinality
  is left open".
- `need` of that sentence is G. A W2s countermodel exists (c3).
- "Keep iff some r ∈ Nat has need(r) = G" therefore returns **keep**.

Keep follows from the rule as frozen.

**Nat-1 is a restatement of the posit, not an independent claim about nature.** Its content is
item (iii)'s conclusion, asserted of nature. It has no derivation or observable consequence of its
own that the census could test. So under §6 as frozen:
- keep was settled once the plan placed the falsifiability statement in `Nat`;
- no computation in the unit could have changed it;
- the rule could not test §A.29's "kept only where observation forces it or a stated result needs
  it" for item (iii).

RESULT §4 already says that keep is "fixed by the choice of `Nat`". That is accurate and must stay.

The reading is also inconsistent: Nat-1 is taken by its wording, and Nat-2 by its mathematics. Read
by wording, Nat-2 ("physical identification of nature with its deterministic ontology",
§4.5/§3.4 (iii) "marginalizing a deterministic bijection") is also G. Either way the verdict is
unchanged; it should be disclosed (fix 6).

**A further fact for the owner.** On a finite representative, item (iii)'s own structural prong
makes every finite map a bijection of its eventual image (`evImg_bijOn`, no hypothesis). Read on
the finite representative restricted to E, the sentence of Nat-1 therefore needs nothing. It needs
G only under one of two readings:
- the whole-carrier reading, with uniform-prior statistics on `C_V × C_H` (Main §1.2 shows that
  these do not transfer to E);
- an infinite set, where the eventual-image prong is unavailable.

**What the mathematics shows for every other result** (a fact, not a verdict):
- Nat-2: none, at law level.
- Nat-3: none, on E.
- S⇔D⇔Q_fb: none.
- Lemma 3 on E: none.
- Lemma 3, counting measure on the whole carrier: G, necessary and sufficient. This is a local
  hypothesis on the update.
- §3.2 DS marginal: E1 is necessary and sufficient. E1 is strictly weaker than G and is not on the
  menu. G is a sufficient local hypothesis, and is the need on the chain.
- CP-indivisibility: W4 for the indivisibility, FI∞ for trace preservation.
- Recurrence-scale P-indivisibility: W4.
- C5: G, necessary and sufficient by the iff. This is a local hypothesis: there is a unitary
  permutation matrix only for a permutation.

If Nat-1 were outside `Nat`, the rule's branch would be "retire with local hypotheses", because
both remaining Nat rows need none. That outcome would still require the Layer-0 test, which was not
evaluated:
- (a) the controls without K0 rows (§3.3 cone, §4.6, the continuous path, §2.3 readback and
  stochastic-inverse lemmas, the predecessor verdicts) are not shown to be preserved;
- (b) the intervention protocol is not stated in this record.

No non-keep outcome is established. Any ledger change remains the owner's decision (§A.50 items 2
and 6).

## 4. Owner's decisive question (#914 comment 7483140555)

"Whether any substantive established result requires reversibility as a general foundational
commitment, rather than as a local theorem hypothesis."

Classes:
- **(A)** needs G globally, independently of the posit's wording;
- **(B)** needs G only as a local hypothesis;
- **(C)** a weaker condition suffices;
- **(D)** needs nothing.

The frozen verdict (keep) is unchanged by this section.

| Result | Class | Kernel witness |
|-|-|-|
| Nat-1, §4.5 "a deterministic bijection on a set" | (A) **only by the posit's own wording.** Independently of the wording: (D) on the finite representative restricted to E; G needed for whole-carrier uniform-prior statistics or an infinite set | `k0_nat1_w2s_not_sufficient`; `evImg_bijOn` |
| Nat-2, physical identification (law level) | (D) | `k0_fwd_equivalence` |
| Nat-3, item (iv) on nature | (D) on E; the whole-carrier counting form is row L3 below | `k1_eventual_image` |
| S⇔D⇔Q_fb, characterization theorem | (D) | `k0_fwd_equivalence`, `k0_fwd_specialization` |
| L3: Lemma 3 counting measure on the whole carrier | (B), G necessary and sufficient | `k1_specialization` + `k1_unif_invariant` (or `counting_invariant`); `k0_lemma3_literal_countermodel` |
| §3.2 DS marginal, uniform prior | (C): E1 necessary and sufficient. As Main states it ("the marginal of a bijection"), G enters as a local hypothesis (B) | `k3`, `unif_iff_E1`, `k3_sharpness`, `k3_specialization`, `k0_ds_countermodel` |
| §3.2 CP-indivisibility (channel family) | (C): W4 (+FI∞ for trace preservation) | `k0_cp_indivisible`, `PhiF_cpIndivisible`, `k0_cp_countermodel` |
| §2.3 recurrence-scale P-indivisibility | (C): W4 | `fwd_pIndivisible_of_return_nonperm`, `m3_facts` |
| C5, unitarity of the update's permutation matrix | (B), G necessary and sufficient | `pushMat_mem_unitaryGroup_iff` |
| Census: `invariance_does_not_select` | (D) on E | `k1_eventual_image` |
| Census: `D_imp_Qfb` | (D) | `k0_fwd_equivalence` |
| Census: `EquivalenceChain.isDiag_Phi` | (D) | REV-MIN `PhiF_isDiag` |
| Census: `EquivalenceChain/DilationChoice.permMatrix_mem_unitaryGroup` | (B) | `pushMat_mem_unitaryGroup_iff` |
| Census: `rootedMap_periodic`, `pper_of_finiteRootedRealizable` | (C): W2s | REV-FR FR-1 (off `main`) |
| Census: 7 Quasilocal/SecondOrderDrive rows | (B) within item (xiii): bijective by construction. Retiring (iii) moves the commitment to (xiii) | `a2_every_substratum`, `ruleDynamics` (cited) |
| Census: 13 LiftAudit/LiftSource/DerivedQ3/ExecSource rows | outside (iii): operator-basis or layer permutations | none needed |
| **Census, unadjudicated (8):** `PhysicalC4Discharge.routed_forces_indivisible_somewhere`, `PhysicalC4StorageReadback.routedAtStorage_forces_indivisible_somewhere` (both cited in **Main**) | **unclassified in the record.** Reviewer's reading, not kernel-backed: G enters through `rootedMap_periodic` of a `RootedRealization`. W2s or an explicit return (W4) probably suffices, as for REV-MIN's forward forms. Not proved here | none |
| `Reciprocity.theorem_19` (SM Thm 19) | **unclassified in the record.** Reviewer's reading: (B). The hypothesis φ⁻¹ = TφT (T-invariance, SM Thm 17, of the (xiii) second-order update) already entails bijectivity | none |
| `StructuralClosure.bijectiveOperator_conjTranspose`, `LiftSource.correlationExtension_preservesDiag` (GR) | **unclassified in the record.** Reviewer's reading: (B), a permutation operator taken as hypothesis | none |
| `ThermalOrientation.transported_gibbs`, `PairIdentification.twoBranch_of_signed_spectral_classification`, `MinimalRepertoire.phaseFree_of_cyclic` (GR) | **unclassified in the record.** Reviewer's reading: outside (iii). The permutation relabels levels or the operator repertoire | none |

**Answer.** Among the results the record examines, no substantive result needs G as a global
commitment:
- the only (A) row is the posit's own sentence;
- every other G-need is a local hypothesis: the whole-carrier counting measure, C5, and the DS
  marginal as worded;
- the DS marginal's conclusion needs only E1.

The answer is **not corpus-wide**. The following remain unclassified:
- the 8 unadjudicated cited rows (two of them Main's C4 discharge);
- 15 cited, inverse-using rows with a conclusion-position hit, which the census classed
  *constructs* without reading. Some are iff statements whose one direction consumes a bijective
  carrier: `RootedClassification.finiteRootedRealizable_iff_pper`,
  `Equivalence.finite_horizon_equivalence`, `SM TasteBranching.theorem_8`,
  `RegionTower.state_selection_audit`, `ScopeTransfer.real_to_integer_surrogate`,
  `SecondOrderDrive.driveQ_isContinuousPath`, …;
- Main passages without a trace:
  - §1.2's "the invariant counting measure, in the continuum limit, becomes the Liouville
    measure";
  - §3.4's C1-witness ("the common uniform prior makes `T` doubly stochastic", which is likely E1
    like the §3.2 row);
  - §3.3 cone;
  - §4.6;
  - §2.3 readback and stochastic-inverse;
- every hit outside Main (counted, not traced).

None of these gaps affects the frozen verdict, because keep is fixed by Nat-1. They do bound the
answer to the owner's question.

## 5. Census comparison rule and coverage disclosure

- The comparison rule written after the run is disclosed in CENSUS §3 and RESULT §6.1. The
  decision script reads only the `SELFTEST` line (planted rows). It never reads the REV-MIN
  comparison. The post-hoc rule therefore cannot affect the verdict. The seven REVMIN-ROW lines
  agree with REV-MIN's classes under the stated rule.
- Two disclosures are inaccurate (fix 7):
  - CENSUS §2 counts 1,457 "a hit in the conclusion (*constructs*)" rows. This includes the 13
    `pol=HC` rows that §4 adjudicates as "typed in hypothesis position".
  - The 15 cited `pol=C` inverse-using rows are not mentioned anywhere.

  Neither affects the verdict.

## 6. §A.42 item 8 and hygiene

RESULT §7 classifies the four predecessor records correctly as support off `main` (gaps), and plan
§8 orders landing accordingly. Three changes are needed (fix 9):
- the REV-OBS row omits the 642/1,482/104 tally that §3 replays;
- `4a2c1d9b` (on `main`; byte-identical `OIBridge`) is not listed;
- the new owner direction is not cited.

Hygiene: no local paths, secrets or e-mail addresses in the record. `Census.out` ends with a
non-deterministic timing line inside a file whose digest is the expected output (fix 8). The "24 s"
enumeration time in RESULT §1 is informational and is not an expected output.

## Fixes

Quoted RESULT and CENSUS text is matched modulo the files' hard line wraps.

**1. Answer the owner's question (RESULT).** Insert after §4's paragraph beginning "**Results that
do not need G**":

> **The owner's question (#914 comment 7483140555, `amaybaum`).** "The decisive question is whether any substantive established result requires reversibility as a general foundational commitment, rather than as a local theorem hypothesis." Among the results this record examines, none does. The only row that needs G as a statement about nature is Nat-1, whose content is item (iii) itself; on a finite representative restricted to the eventual image it needs nothing (`evImg_bijOn`), and it needs G only for whole-carrier uniform-prior statistics or an infinite carrier. Lemma 3's whole-carrier counting clause and C5 need G as a local hypothesis, necessary and sufficient (`k0_lemma3_literal_countermodel`, `pushMat_mem_unitaryGroup_iff`). The §3.2 doubly stochastic marginal needs exactly E1, which is strictly weaker than G (`k3`, `unif_iff_E1`, `k3_sharpness`). CP- and recurrence-scale P-indivisibility need W4 (`fwd_pIndivisible_of_return_nonperm`, `PhiF_cpIndivisible`). The answer is not corpus-wide. Unclassified: the eight unadjudicated cited rows of `CENSUS.md` §4, two of them cited by Main (`routed_forces_indivisible_somewhere`, `routedAtStorage_forces_indivisible_somewhere`); the fifteen cited inverse-using rows with a conclusion hit, classed *constructs* without reading; Main's Liouville continuum limit (§1.2), the C1-witness of §3.4, the cone of §3.3, §4.6 and the readback and stochastic-inverse lemmas of §2.3; and every match outside Main.

**2. `need` witnesses (`comp/rev3_decide.py`, then regenerate `.out` and the hash).**
- In the Lemma 3 literal row, replace the row label
  `"control Lemma 3 literal clause: counting measure on the whole carrier invariant"` with
  `"control Lemma 3 literal clause: counting measure on the whole carrier invariant (full support; W2s = G there by REV-FR FR-3)"`.
- In the C5 row, replace
  `[("ForwardChannel", "pushMat_mem_unitaryGroup_iff")],\n     []),  # REV-FR C3 (W2s, not bijective) with the iff; REV-MIN verdict`
  with
  `[("ForwardChannel", "pushMat_mem_unitaryGroup_iff")],\n     [("RevIII", "k0_nat1_w2s_not_sufficient")]),  # with the iff: c3 satisfies W2s and its matrix is not unitary`.

**3. DS-marginal classification (RESULT §4).** Replace "the doubly stochastic marginal of §3.2
under the uniform full-support prior, where W2s equals G;" with "the doubly stochastic marginal of
§3.2 under the uniform full-support prior, where W2s equals G (on the chain; off it, E1 is necessary
and sufficient and strictly weaker than G: `k3`, `unif_iff_E1`, `k3_sharpness`);".

**4. Nat-3 scope (RESULT §4).** Replace "Nat-2 and Nat-3 need no condition from the chain." with
"Nat-2 needs no condition at law level; Nat-3 needs none on the eventual-image representative,
whose counting law Main §1.2 states has neither equal-size visible fibres nor the uniform-prior
statistics of the original description. `k1_eventual_image` proves that the uniform law on E attains
the maximal entropy, not that it is the unique maximizer."

**5. Weakest conditions (RESULT §4).** Replace "CP-indivisibility as a channel family and
recurrence-scale P-indivisibility (FI∞ ∧ W4)." with "CP-indivisibility as a channel family and
recurrence-scale P-indivisibility (FI∞ ∧ W4 on the chain; the indivisibility conclusions need only
W4 at the return with a non-permutation rooted map, and FI∞ only makes the family trace
preserving)."

**6. Row-reading disclosure (RESULT §6, new item 9).**

> 9. Nat-1 is read by its wording and Nat-2 by its mathematics. Read by its wording, Nat-2 ("the physical identification of nature with its deterministic ontology") would also need G; the outcome is unchanged. Nat-1 restates item (iii), so under §6 as frozen the outcome keep was settled when the plan placed it in `Nat`. With Nat-1 outside `Nat`, every remaining Nat row needs none, and a non-keep outcome would still require the Layer-0 test, which was not evaluated.

**7. Census disclosure (CENSUS §2 and §4).**
- In §2, replace "| Typed, a hit in the conclusion (*constructs*) | 1,457 |" with "| Typed, a hit
  in the conclusion (1,457, of which rows with hits in both positions were treated as
  hypothesis rows in §4) | 1,457 |".
- Append to §4's first paragraph: "Fifteen further cited rows that use an inverse-dependent
  constant have conclusion-position hits only and are classed *constructs* without adjudication;
  several are equivalences whose one direction consumes a bijective carrier
  (`RootedClassification.finiteRootedRealizable_iff_pper`,
  `Equivalence.finite_horizon_equivalence`)."

**8. `Census.out` (CENSUS §1).** Delete the last line, `296.17 s 4050288 KB`, and update both
digests. Alternatively, append to the Outcome sentence: "Its last line is a time and memory
measurement, not compiler output, and is not part of the expected output."

**9. §A.42 table (RESULT §7).**
- Replace the REV-OBS claim cell with "`E1`, `six`, `hidMerge`, `uniformReal`; the 642/1,482/104
  tally replayed in §3; observation forces at most FI∞ ∧ W4".
- Add the row "| `4a2c1d9b` (Lean environment's `OIBridge` source) | kernel read for the census
  and `RevIII.lean`; byte-identical to the base | support on `main` |".
- Replace the provenance row's reference cell with "#914 comments 7482199278 and 7483140555,
  #1741 comment 7479986709", and its claim cell with "resumption authority; the owner's decisive
  question; the plan".
