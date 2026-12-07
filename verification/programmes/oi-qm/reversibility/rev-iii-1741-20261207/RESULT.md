# REV-III: formal reassessment of posit-ledger item (iii) (#1741)

**Standing.** A research record on branch `research/rev-iii-1741-20261207`, landed on `main` with its
predecessor and successor records by the REV-INTEG integration (#1741); WIP / UNVERIFIED.
It executes `PLAN.md` (#1741 comment 7479986709). The execution stopped at a disk-space stop and resumed under the owner decision at #914 comment 7482199278 (`amaybaum`,
2026-12-07T12:35:32Z): "Each unit first commits and pushes its preserved work, then continues under
its plan." It produces a recommendation only. No manuscript, posit-ledger entry, `OIBridge` file,
census registry or `AGENTS.md` text is changed. The independent non-author result review that the plan
requires was made at `412ff4a26216abf4ab9ecb5eae1934510ff96af3`, verdict ACCEPT WITH FIXES (`REVIEW.md`,
provenance in `REVIEW-PROVENANCE.md`); its fixes 1–9 are applied at
`e8d72a113b2a59069f63e83478bceb7804e66131`, and the label WIP / UNVERIFIED stays until a verification
that this commit implements the review's fixes is recorded. The frozen verdict `keep` (§4) stays as
generated, resting only on Nat-1, which restates item (iii), so its support is circular; the eight
census rows left unadjudicated in §4.1 are listed with a remediation plan in `PRESERVATION.md`,
and REV-IV and REV-IV-C classify the rows without Nat-1.

**Goal link (§A.47).** Serves #1741 and §A.29's rule that a posit is kept only where observation
forces it or a stated result needs it. It decides which recommendation §6's rule returns for item
(iii).

## 1. Recipe

From the Lean environment of `CENSUS.md` §1 (base kernel, predecessor oleans on `$OUT`):

```
lake env sh -c "LEAN_PATH=\$LEAN_PATH:$OUT lean lean/RevIII.lean"
python3 -I comp/rev3_enum.py
python3 -I comp/rev3_decide.py
```

Expected: exit status 0 for each, and output equal to `lean/RevIII.out` (local path prefix
stripped), `comp/rev3_enum.out` and `comp/rev3_decide.out`. The enumeration took 24 s.

SHA-256:

```
667a289ac2745152e90a09d5ca0c6ed0c923fc03f58f4d911d6a4c95d1baac8a  PLAN.md
1dacb6dd02ad582ff2488282c52c1c78a90b3c8398a549692171d3c563156fe8  lean/RevIII.lean
71cbfe03005aab517b7f49a110654dd0bf1eecda7dc66603fc6732cb20dfa617  lean/RevIII.out
1e7659836bf61cd29d2d682808fd19dd6dd067bee93f8fbe71e199512c7bbca6  lean/Census.lean
f89b761f7a986e0f7f62b54fbf6ac75ed7cbcfff6bb95145f80228e7e7edf19d  lean/Census.out
61ec28f105bad733b0fd8b49bac1db96d3e9e9196e85dc811d4ee735772970ba  comp/rev3_enum.py
d52ad40be138fdc17b8940cd0e260ec2863afaddbd3d08b246aa0ec11d821207  comp/rev3_enum.out
4e4c7ec77388f50c9e5de6ee283a92ac25fef7c3848430aabc8b8d1719b16fc2  comp/rev3_decide.py
f6bfebf90b80d5500e8464826cb4007e8edd0346283014d8aabca50b73ff27bf  comp/rev3_decide.out
```

**Outcome.** `RevIII.lean`, 552 lines: exit status 0, no error. Three warnings, all of them `push_neg`
deprecations. There is no `sorry`, `admit`, `native_decide` or `axiom` declaration. The 22
`#print axioms` lines all read `[propext, Classical.choice, Quot.sound]`. New Lean lines in the unit:
808 (`Census.lean` 256, `RevIII.lean` 552).

## 2. Kernel results (finite carriers)

| Target | Statement | Kernel theorem |
|-|-|-|
| K1 | For `f : X → X` on a finite nonempty `X`, every invariant probability vanishes off `E = ⋂ₙ f^n(X)`; `f` is a bijection of `E`; the uniform law on `E` is an invariant probability and has the largest entropy among invariant probabilities | `k1_eventual_image` (`k1_support`, `evImg_bijOn`, `k1_unif_invariant`, `k1_entropy_le`, `k1_entropy_unif`, `evImg_nonempty`) |
| K1, specialization | for a surjective `f`, `E` is the whole type, so the law is Lemma 3's counting measure | `evImg_of_surjective`, `k1_specialization` |
| K3 | `P_k` doubly stochastic for every `k` ⟺ uniform visible marginal for every `k` (both directions in one theorem; any prior) | `k3` (with `ds_step`) |
| K3, E1 | uniform visible marginal for every `k` ⟺ every `Γ_t` doubly stochastic (REV-OBS's E1) | `unif_iff_E1` |
| K3, specialization | a bijection with the uniform prior has every `P_k` doubly stochastic | `k3_specialization` |
| K3, countermodel | `F(v,h) = (h,0)` on `Fin 2 × Fin 2`, uniform prior: `P_0` doubly stochastic, `P_1` not, step-2 marginal `δ_0` | `k3_countermodel` |
| K3, sharpness | REV-OBS's six-state map and the hidden merge are not injective and have every `P_k` doubly stochastic | `k3_sharpness` |
| K0, Nat-1 | W2s does not give bijectivity (REV-FR's C3) | `k0_nat1_w2s_not_sufficient` |
| K0, Nat-2 and S ⇔ D ⇔ Q_fb | forward deterministic realizations (no injectivity) have exactly the stochastic laws, hence those of (D) and (Q_fb) | `k0_fwd_equivalence`, `k0_fwd_specialization` |
| K0, Lemma 3 literal clause | the hidden merge satisfies FI∞ and W4, and the counting measure on `Fin 2 × Fin 2` is not invariant under it | `k0_lemma3_literal_countermodel` |
| K0, doubly stochastic marginal | `ds4` on `Fin 2 × Fin 2`, uniform prior: FI∞, W4, step-1 marginal `(3/4, 1/4)`, some `P_k` not doubly stochastic | `k0_ds_countermodel` |
| K0, CP-indivisibility | under FI∞, `Γ_n = 1` and `Γ_s` not a permutation (`s < n`): the trace-out family is trace preserving at every positive time, P-indivisible within `n`, and has no positive trace-preserving divisor at some pair `0 < t₁ < t₂ ≤ n` | `k0_cp_indivisible` |
| K0, CP countermodel | REV-MIN's `m2` satisfies W4 and the family is not trace preserving at some time | `k0_cp_countermodel` |
| K2, K4 | cited: REV-MIN's `tb_return_countermodel`; `a2_every_substratum`, `ruleDynamics` | (not re-proved) |

## 3. Controls

- Specialization: `k1_specialization`, `k3_specialization`, `k0_fwd_specialization` hold.
- Census self-test: pass. REV-MIN's T-A, T-B and C5 classes are reproduced (`CENSUS.md` §3; that
  comparison rule was written after the census output had been read).
- Exact enumeration (`comp/rev3_enum.py`): 327,364 members, `|V| = 2`, `|H| ≤ 3`, every nonempty
  support. Controls E-C1 to E-C7 green: K3's equivalence holds on every member, and its countermodel
  checks out. The FR-3 shadow and the specialization hold. REV-OBS's tally replays from an independent
  implementation of `StatCond` and `Red`: 642 (Red, G), 1,482 (not Red, not G), 104 (not Red, G), and
  0 (Red, not G). The first full-support member with FI∞ ∧ W4 and a non-uniform marginal is `ds4`,
  which the kernel then proves.

The controls are green.

## 4. Decision rule (generated by `comp/rev3_decide.py`)

The script checks the controls above, checks that each kernel witness named in its `need` table
appears with a permitted axiom line in its output file, and applies §6's rule. The `need` values
and the choice of witnesses are entries the writer made from §2. The script confirms that the
witnesses exist and are axiom-clean, not that each one proves its row; that check is the
reviewer's. Output (`comp/rev3_decide.out`):

```
CONTROLS green
NEED Nat     G     Nat-1 Main §4.5 falsifiability statement: the hidden sector is a deterministic bijection
NEED Nat     none  Nat-2 physical identification of §3.4's characterization theorem (law level)
NEED Nat     none  Nat-3 item (iv) applied to nature: max-entropy invariant law on the finite representative
NEED control none  control S <=> D <=> Q_fb and the characterization theorem (forward realizations)
NEED control none  control Lemma 3 measure selection, eventual-image representative
NEED control G     control Lemma 3 literal clause: counting measure on the whole carrier invariant (full support; W2s = G there by REV-FR FR-3)
NEED control G     control doubly stochastic marginal of §3.2 (uniform prior; W2s = G there by REV-FR FR-3)
NEED control FIW4  control CP-indivisibility of §3.2 as a channel family, with P-indivisible input
NEED control FIW4  control recurrence-scale P-indivisibility of §2.3 (return within the horizon)
NEED control G     control C5: the permutation matrix of the update is unitary
OBS forces at most: FIW4
OUTCOME: keep (need(r) = G for Nat-1 Main §4.5 falsifiability statement: the hidden sector is a deterministic bijection)
GLOB (keep G as a local hypothesis): control Lemma 3 literal clause: counting measure on the whole carrier invariant (full support; W2s = G there by REV-FR FR-3) | control doubly stochastic marginal of §3.2 (uniform prior; W2s = G there by REV-FR FR-3) | control C5: the permutation matrix of the update is unitary
LAYER-0 TEST: not applicable (it governs non-keep outcomes only)
```

**Verdict.** The preregistered rule returns **keep**. The only row with `need = G` is Nat-1, whose
content, "a deterministic bijection on a set", is item (iii)'s own assertion about nature. Nat-2
needs no condition at law level; Nat-3 needs none on the eventual-image representative,
whose counting law Main §1.2 states has neither equal-size visible fibres nor the uniform-prior
statistics of the original description. `k1_eventual_image` proves that the uniform law on E attains
the maximal entropy, not that it is the unique maximizer. Observation forces at most FI∞ ∧ W4 (REV-OBS, REV-RED),
and no new proof here shows that it forces G. The rule therefore returns keep through Nat-1 for any
values of the other rows: within §6 as frozen, keep is fixed by the choice of `Nat`, not by the
mathematics of the other rows. That is a property of the plan, recorded for the owner, and the
verdict is not reinterpreted because of it (§A.39). The Layer-0 test applies only to non-keep
outcomes and was not evaluated.

**Results that keep G as a local hypothesis** (on the chain, finite carriers): Lemma 3's clause that
the counting measure on the whole carrier is invariant; the doubly stochastic marginal of §3.2 under
the uniform full-support prior, where W2s equals G (on the chain; off it, E1 is necessary
and sufficient and strictly weaker than G: `k3`, `unif_iff_E1`, `k3_sharpness`); and C5, unitarity of the update's permutation
matrix. Each has a weaker local route: K1, the eventual-image representative, with no condition; K3,
a uniform marginal at every step, or (IP); and C5 has none on the menu.

**Results that do not need G** (finite carriers): the law-level equivalence S ⇔ D ⇔ Q_fb with
forward realizations (none); the measure selection on the eventual-image representative (none);
CP-indivisibility as a channel family and recurrence-scale P-indivisibility (FI∞ ∧ W4 on the chain; the indivisibility conclusions need only
W4 at the return with a non-permutation rooted map, and FI∞ only makes the family trace
preserving).

A kernel theorem certifies the stated implication, not the physical standing of FI∞, W4, W2s or
(IP).

### 4.1 The owner's question

**The owner's question (#914 comment 7483140555, `amaybaum`).** "The decisive question is whether any substantive established result requires reversibility as a general foundational commitment, rather than as a local theorem hypothesis." Among the results this record examines, none does. The only row that needs G as a statement about nature is Nat-1, whose content is item (iii) itself; on a finite representative restricted to the eventual image it needs nothing (`evImg_bijOn`), and it needs G only for whole-carrier uniform-prior statistics or an infinite carrier. Lemma 3's whole-carrier counting clause and C5 need G as a local hypothesis, necessary and sufficient (`k0_lemma3_literal_countermodel`, `pushMat_mem_unitaryGroup_iff`). The §3.2 doubly stochastic marginal needs exactly E1, which is strictly weaker than G (`k3`, `unif_iff_E1`, `k3_sharpness`). CP- and recurrence-scale P-indivisibility need W4 (`fwd_pIndivisible_of_return_nonperm`, `PhiF_cpIndivisible`). The answer is not corpus-wide. Unclassified: the eight unadjudicated cited rows of `CENSUS.md` §4, two of them cited by Main (`routed_forces_indivisible_somewhere`, `routedAtStorage_forces_indivisible_somewhere`); the fifteen cited inverse-using rows with a conclusion hit, classed *constructs* without reading; Main's Liouville continuum limit (§1.2), the C1-witness of §3.4, the cone of §3.3, §4.6 and the readback and stochastic-inverse lemmas of §2.3; and every match outside Main.

Classes: (A) needs G globally, independently of the posit's wording; (B) needs G only as a local hypothesis; (C) a weaker condition suffices; (D) needs nothing. The frozen verdict (keep) is unchanged by this section. The verdict line of §4 stays as generated: keep is the preregistered outcome. Its only supporting row, Nat-1, restates the wording of posit (iii) itself, so the support is circular. The verdict is therefore not evidence for retaining reversibility (owner direction, #914 comment 7483443612, `amaybaum`, 2026-12-07T13:25:17Z). Classes and witnesses as given by the independent review of this record; the rows marked unclassified carry the reviewer's reading, which is not kernel-backed.

| Result | Class | Kernel witness |
|-|-|-|
| Nat-1, §4.5 "a deterministic bijection on a set" | (A) only by the posit's own wording. Independently of the wording: (D) on the finite representative restricted to E; G needed for whole-carrier uniform-prior statistics or an infinite set | `k0_nat1_w2s_not_sufficient`; `evImg_bijOn` |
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
| Census, unadjudicated (8): `PhysicalC4Discharge.routed_forces_indivisible_somewhere`, `PhysicalC4StorageReadback.routedAtStorage_forces_indivisible_somewhere` (both cited in Main) | unclassified in the record. Reviewer's reading, not kernel-backed: G enters through `rootedMap_periodic` of a `RootedRealization`. W2s or an explicit return (W4) probably suffices, as for REV-MIN's forward forms. Not proved here | none |
| `Reciprocity.theorem_19` (SM Thm 19) | unclassified in the record. Reviewer's reading: (B). The hypothesis φ⁻¹ = TφT (T-invariance, SM Thm 17, of the (xiii) second-order update) already entails bijectivity | none |
| `StructuralClosure.bijectiveOperator_conjTranspose`, `LiftSource.correlationExtension_preservesDiag` (GR) | unclassified in the record. Reviewer's reading: (B), a permutation operator taken as hypothesis | none |
| `ThermalOrientation.transported_gibbs`, `PairIdentification.twoBranch_of_signed_spectral_classification`, `MinimalRepertoire.phaseFree_of_cyclic` (GR) | unclassified in the record. Reviewer's reading: outside (iii). The permutation relabels levels or the operator repertoire | none |

## 5. Classification (§A.31)

**ELABORATING.** K3 is new: double stochasticity of the one-step kernel at every step is
equivalent to a uniform visible marginal at every step, under any prior. It is not implied by
double stochasticity at one step, and it does not imply injectivity. Pressure test of the favourable
reading that most results do not need G: the doubly stochastic marginal of §3.2, under its own
uniform prior, does need G on the chain (`ds4`). The weaker routes change the representative (K1)
or add a hypothesis on the law (K3, IP). They do not leave the uniform-prior statement unchanged.

## 6. Discrepancies with the plan

1. The census comparison rule (`CENSUS.md` §3) was not written to a file before the census output
   was read; it is recorded after the fact.
2. C1 hand adjudication covers the 35 cited, typed, hypothesis-position rows that use an
   inverse-dependent constant. It was made from hit kinds and modules; eight of them are left not
   adjudicated. The other typed rows keep the mechanical classification.
3. C2 traces Main's load-bearing passages to proof sites. Other files are counted mechanically and
   not traced.
4. K0 rows were produced for the three `Nat` results and seven controls. The cone of §3.3, §4.6, the
   continuous path, the readback and stochastic-inverse lemmas of §2.3, and the predecessor verdicts
   have no K0 row; the keep outcome does not read them. K5 adds nothing beyond REV-MIN's re-typed
   forms. K6 was not attempted. K2 and K4 are cited.
5. The `need` table is entered by the writer. The decision script checks witnesses and axiom lines,
   not the content of each row (§4).
6. Under the uniform full-support prior of §3.2, W2s and G coincide (REV-FR FR-3), so the chain has
   no separate W2s step for the doubly stochastic marginal.
7. The census and `RevIII.lean` were built against a Lean environment whose `OIBridge` sources come
   from `4a2c1d9b`. They are byte-identical to the base's (`CENSUS.md` §1).
8. The plan's 1,500-line stop was not reached (808 new lines).
9. Nat-1 is read by its wording and Nat-2 by its mathematics. Read by its wording, Nat-2 ("the physical identification of nature with its deterministic ontology") would also need G; the outcome is unchanged. Nat-1 restates item (iii), so under §6 as frozen the outcome keep was settled when the plan placed it in `Nat`. With Nat-1 outside `Nat`, every remaining Nat row needs none, and a non-keep outcome would still require the Layer-0 test, which was not evaluated. The verdict line of §4 stays as generated: keep is the preregistered outcome. Its only supporting row, Nat-1, restates the wording of posit (iii) itself, so the support is circular. The verdict is therefore not evidence for retaining reversibility (owner direction, #914 comment 7483443612, `amaybaum`, 2026-12-07T13:25:17Z).
10. `lean/Census.out` ends with the line `296.17 s 4050288 KB`, a time and memory measurement printed by the run's wrapper, not compiler output. It is kept as generated and is not part of the expected output (`CENSUS.md` §1).

## 7. §A.42 item 8 trace

| Reference | Claim | Class |
|-|-|-|
| REV-FR `c3_support_return_not_bijective`, `fr3_full_support` (branch `research/rev-fr-1741-20261206`) | Nat-1 countermodel; W2s = G at full support | support off `main` (gap) |
| REV-MIN `ForwardChannel`, `ForwardOrder` (`research/rev-min-1741-20261206`) | CP-indivisibility and P-indivisibility rows, `m2`, `m3_facts`, C5 | support off `main` (gap) |
| REV-OBS `InterventionNecessity` (`research/rev-obs-1741-20261206`) | `E1`, `six`, `hidMerge`, `uniformReal`; the 642/1,482/104 tally replayed in §3; observation forces at most FI∞ ∧ W4 | support off `main` (gap) |
| `4a2c1d9b` (Lean environment's `OIBridge` source) | kernel read for the census and `RevIII.lean`; byte-identical to the base | support on `main` |
| REV-RED (`research/rev-red-1741-20261207`) | observation forces at most FI∞ ∧ W4 under Red | support off `main` (gap) |
| #914 comments 7482199278 and 7483140555, #1741 comment 7479986709 | resumption authority; the owner's decisive question; the plan | provenance |
| #914 comment 7483443612 (`amaybaum`, 2026-12-07T13:25:17Z) | the owner direction that keep stays the preregistered outcome, with its circular support stated, and is not evidence for retaining reversibility | provenance |

This record lands no earlier than the four predecessor records (plan §8).
