# SUBSTATE-1 (#1014): finite observational and boundary capacity over an infinite substratum. Plan rev 0

## 0. Standing

- **What this is.** A plan for a research unit, written by a model. It is a plan only: no execution, no
  premise adoption, no change to any manuscript, census, registry or Issue.
- **Authorization.** Owner `amaybaum`, recorded at #1014 comment 7285203480 (2026-11-30T16:46:24Z), quoted:
  "Confirmed. Authorize lightweight planning for OI-QM-APPROX-2, SUBSTATE-1 and GRAV-PHYS." and
  "SUBSTATE-1 (#1014): Investigate finite observational and boundary capacity without restoring A1 or
  reopening E3." and "Apply the amended §A.29 physical-first methodology to all three. Independent plan
  acceptance and separate execution approval remain required."
- **Pin.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Every line number below is at this commit.
- **Not authorized.** Execution, a premise adopted or changed (§A.50 item 6), a manuscript edit, a theorem
  regrade, a workflow dispatch, F/E, a merge. The #1014 governance line also stands: "No manuscript edits or
  theorem regrades here."
- **Goal link (§A.47).** Item served: #1014, under #1007 and #914 (the planning status #1014 records is
  Supporting, provisional). This plan decides whether the finite capacities that Main and GR consume can hold over
  an unbounded or continuum substratum under a stated, non-A1, non-E3 physical hypothesis, or which of them
  cannot. That bears on §A.29's research target: finite measurement of a deeper dynamics that need not be finite.
  The plan names no expected outcome.

## 1. Fixed boundaries: A1, E3 and coordination

- **A1 (retired).** "(A1) Finiteness. The configuration space S is finite." (Sub:92 at `feca0cd4`; Main
  ledger item (ii)). Retired by the execution landed at `7cbf9b43`. There is no ledger item (ii) at the pin.
  H-count still carries a finite total system as a scoped condition (GR:58, :88). The retirement kept it there
  on purpose (row X-71 of the A1-EXIT preregistration).
- **E3 (closed under decision N).** "(E3) Finite boundary entropy. The entropy of any bounded region is
  finite and bounded above by a quantity of order the area of its boundary" (Sub:82). Decision N, as #914
  records it, makes E3 a named, unjustified posit:
  - no count, entropy or admissibility reading is privileged;
  - the conflict between `ln|C_V| ~ 10^183` (Main:226) and `A/4 ~ 10^122` is unresolved;
  - E3-dependent results stay conditional.

  E3-ADM "Remain closed under decision N" (#914 c.7282543616).
- **GRAV-PHYS (#873, #1245)** owns gravitational coupling, the energy reference, H-count's first-law energy
  clause (an 𝓘2 item in the G3 report) and the ε calibration. SUBSTATE-1 treats only H-count's
  finiteness and counting clause. It derives nothing about Λ, the 1/4 coefficient or the energy zero.
- **OI-QM-BRIDGE-2 (#1211)** integrates. SUBSTATE-1 hands it the survival ledger (§5) and edits no
  integration record.
- **Not duplicated.**
  - CAP-PHYS's route table for K-IND(0): SUBSTATE-1 takes it as an input and does not re-score it.
  - FACT-PHYS's factorization question: H-OBS is cited, not re-scored for uniqueness.
  - MIX-PHYS's mixing axes.

## 2. Target

**Infinite substratum classes.**
- Σ-Z: `ℤ^d` with a finite alphabet per site (uncountable configuration space).
- Σ-C: a continuum internal carrier per site, the #1014 question, for example a compact group with Haar
  measure.
- Σ-H: a hidden sector of arbitrary cardinality beyond a collar.

None is adopted. Each is a test class.

**Finite capacities that must coexist with these classes, and what consumes each.**

| Id | Capacity | Form (CAP-PHYS names) | Consumers at the pin |
|---|---|---|---|
| K1 | Per-observer distinguishability | K-IND(0) per observer, U-T per observer, U-P over finite families; not U-O | Definition (Main:42), Lemma 1 (Main:48), ledger (xv) (Main:738), stochastic-inverse and readback lemmas, finite-horizon equivalence and dilation, uniform continuum realization (Main:608) |
| K2 | Boundary-mode count and per-mode entropy | finite `N_modes = A/ε²`, `σ ≤ ln q` per mode (GR:98) | GR §2.3 and §3.1 (`T_cl`), the gap equation `ħ = c³ε²/(4Gσ)` (GR:150) under H-count and H-slope, Boundary-only Lemma (GR:112–130) under H-BD, deep-sector gauge Corollary (GR:132) under (D1)–(D5) |
| K3 | Boundary-bounded mutual information | `I(V;V^c) ≤ |∂V| log₂ q` in the uniform class under H-µ(φ,Θ) (SM:122) | SM:150 area-law step feeding the Jacobson chain (GR:98) |
| K4 | Accessible records | finite records over an accessible window, with no all-time cumulative bound | readback lemma, (C4) at an accessible order, finite-horizon equivalence |

**Target statement.** For each Σ class and each capacity: does a named physical hypothesis (§3) make the capacity
hold with the consumers' proofs intact, while |S| stays unbounded? Q-HC adds one narrower question: can
H-count's finite-total clause be replaced by a condition on the boundary collar alone?

The U-O form (one bound shared by all observers) is out of scope. CAP-PHYS records it as touching E3 at
horizon scale, and the owner requires any such link to be recorded only, with separate approval.

## 3. Candidate hypotheses (named, provisional, not adopted)

Each dossier is frozen at CK-1, before any scoring. A candidate lacking a verified independent prediction
cannot reach L2 (§6). It is reported, not discarded.

**H-OBND (observer boundaries).**
- *Physical property.* Each observer V is a region of bounded coupling-graph diameter. It couples to the rest
  only through a finite collar B of finite-alphabet links.
- *Motivation.* Main §4.6 already reads V as such a region (Main:758–760). FACT-PHYS names H-OBS at
  `a919890e` (cited, not re-scored).
- *Preserved results.* K1 forms of Lemma 1 and (xv). Boundary-only Lemma (a).
- *Independent prediction (to be verified).* The per-tick record inflow into V scales with |∂V|, not
  with |V|, in Σ-Z and Σ-C. This is a dynamical statement distinct from SM:122's static mutual-information
  bound.
- *Rejection.* Reject if:
  - K1 needs a bound that holds for every observer at once (that is U-O);
  - a Σ-C model satisfies H-OBND yet has K-IND fail;
  - the inflow scaling is fitted after observation.

**H-BW (finite coupling bandwidth).**
- *Physical property.* The interface map from the hidden side into the collar transmits at most b bits per
  tick per link. This holds whatever the cardinality of the internal carrier.
- *Motivation.* GR:98 bounds σ by ln q for a q-state mode, and SM §2.7's alphabet-size hypothesis leaves q
  free. A continuum carrier makes ln q infinite unless the coupling, not the alphabet, is limited.
- *Preserved results.* K2 finite σ in Σ-C. K3 with `log₂ q` replaced by b. #1016's R map (one fresh bit per
  tick) as an allowed case.
- *Independent prediction (to be verified).* It must go beyond GR:98's σ ≤ ln q. Candidate: the visible
  entropy rate is at most b·|∂V| per tick for every hidden prior, including non-uniform ones, without
  H-µ(φ,Θ). This would carry K3 outside the uniform class that AW-3 records.
- *Rejection.* Reject if:
  - b is adjustable to any σ;
  - b is chosen to fit `ħ` or σ = 1 nat;
  - the leakage countercontrol C-LEAK passes under H-BW.

**H-DEC (hidden-state decoupling).**
- *Physical property.* The sector beyond a collar of width n carries a normalized prior. It is either exactly
  decoupled (Theorem 24(iii); Main:62) or influences the collar only through the causal cone. It contributes
  no energy-dependent multiplicity at the shell scale.
- *Motivation.* The deep-sector gauge Corollary (GR:132, :138) already holds for a deep sector of any
  cardinality under (D1)–(D5), without H-BD.
- *Preserved results.* The deep-sector gauge Corollary. Boundary-only Lemma (a). The candidate replacement of
  H-count's finite-total clause (Q-HC).
- *Independent prediction (to be verified).* β_E = ∂s_H/∂E is invariant under enlarging the deep sector in
  a model, at every cardinality.
- *Rejection.* Reject if:
  - the prior is unnormalizable (Theorem 24(iii) does not cover it);
  - the candidate uses H-BD's E3-coupled U* clauses (#914 T6);
  - the "no energy-dependent multiplicity" clause needs a finite deep sector.

**H-ACC (accessibility limits).**
- *Physical property.* An observer's records and the consumers' all-time bounds are needed only on accessible
  horizons K.
- *Motivation.* CAP-PHYS A4: only consumers 6 to 8 use a bound over unboundedly many times.
- *Preserved results.* K4; the finite-horizon equivalence. Consumers 6 to 8, checked again on horizons
  limited to K.
- *Independent prediction (to be verified).* None known at plan time. The dossier must find one or record
  "none".
- *Rejection.* Reject if:
  - a consumer 6 to 8 conclusion fails when restricted to finite K and no weaker form is proved;
  - the candidate is only the restatement "unobservable means irrelevant".

## 4. A1 / E3 guard and the restatement detector

**Definitions.** L is Main's posit ledger at the pin. Each candidate statement C (and every combination of
candidates scored together) is classified before scoring.

- **A1-RESTORE** holds if any of:
  - (a) L ∧ C ⊢ |S| < ∞;
  - (b) C puts a finite bound on the configuration space of S, or of any sector other than one observer's V and
    collar B;
  - (c) C selects the counting measure on all of S;
  - (d) C promotes H-count's finite-total clause beyond the result that names it.
- **A1-EQUIV** holds if, in addition, |S| < ∞ ∧ L ⊢ C.
- **E3-REOPEN** holds if C, as a premise and not as a derived result, does any of:
  - (a) bounds a region's count or entropy at order its boundary area;
  - (b) selects an E3 reading (E3-C count or E3-S entropy);
  - (c) supplies an admissibility criterion or probability law restricting fundamental configurations;
  - (d) takes its bound from holographic or Bekenstein bounds;
  - (e) fixes a per-area coefficient κ chosen for area scaling (a relocated posit);
  - (f) addresses the ln|C_V| versus A/4 conflict.
- **E3-ADJ** holds if C implies U-O at horizon scale. This is recorded only, as a candidate direction needing
  separate approval.

**Detector procedure (three tests; any hit flags).**
- **T-MOD.** A witness model in Σ-Z and one in Σ-C satisfies L ∧ C with |S| infinite. No witness, with
  cardinality as the obstruction, means A1-RESTORE.
- **T-TXT.** C is compared clause by clause with Sub:92 at `feca0cd4`, Sub:82, and decision N's three reading
  classes.
- **T-DEP.** Every proof C uses is checked for finite-representative results applied outside their scope.

A flagged candidate is excluded from scoring, and its flag and evidence are recorded.

## 5. Questions (preregistered; status separate per candidate)

- **Q1 Consistency.** Is there one explicit model, per Σ class, satisfying the candidate and K1 to K4 at once,
  plus GR's named conditions where K2 is claimed? Or is there a proved obstruction, scoped to the class?
- **Q2 Preservation.** The survival ledger (#1014 item 5) gives one label per consumer of §2: *survives
  unchanged / needs new proof / fails in candidate / not applicable*. "Needs new proof" requires a recovery
  note (Code Review Rules, theorem recovery before concession).
- **Q3 Equivalence.** The detector verdict for each candidate and each scored combination (§4).
- **Q-HC.** Under H-DEC (alone, or with H-BW), does a collar-only clause give GR:58's `P(i)` and `β_E`
  without the finite-total clause? Answer: yes with proof / no with countermodel / open.
- **Leakage (#1014 item 2).** Does the candidate exclude C-LEAK? State the conditions needed.

The d=3 item (#1014 item 4) is outside this plan's capacity scope unless the owner directs otherwise (OQ-1).

## 6. Outcome labels (first match; text generated from the recorded scores)

| Label | Condition |
|---|---|
| L0 VOID | Any of: a §7 control fails; the detector misclassifies a control; a §9 checkpoint ran out of order |
| L1 ALL-EXCLUDED | Every candidate is flagged A1-RESTORE or E3-REOPEN |
| L2 COEXIST | An unflagged candidate holds Q1 in Σ-Z and Σ-C for K1 to K4, with every Q2 consumer "survives unchanged" or a completed new proof, a verified independent prediction, and no rejection criterion met |
| L3 COEXIST-PARTIAL | An unflagged candidate holds Q1 for a named subset of capacities or classes; the rest are listed with labels |
| L4 NO-GO (scoped) | A proved obstruction for a candidate class; stated only for that class (Code Review Rules, negative results) |
| L5 INCONCLUSIVE | Otherwise; the text lists the open items |

The two answers to OQ-4 are printed side by side. An L2 or L3 outcome adopts nothing. At most it puts a
candidate to the owner under §A.29 and §A.50 item 6.

## 7. Controls (known answers; run and committed at CK-2, before any candidate is scored)

| Id | Object | Known answer |
|---|---|---|
| C-A1 | A1 verbatim | A1-RESTORE and A1-EQUIV |
| C-A1d | Disguised forms: the "counting measure on S" selection; H-count's finite-total clause stated globally; "every sector finite" | A1-RESTORE |
| C-E3 | Sub:82 verbatim; `|C_V×C_B| ≤ e^{A/4}`; an "admissible iff region entropy ≤ A/4" rule; an E3-S selection | E3-REOPEN |
| C-NEG | Ledger (xv) per observer; GR's one-mode-per-area hypothesis at its existing status (GR:90, :589); Theorem 24(iii) | not flagged |
| C-DEC | #1016 D map (decoupled shift) | constant records; K4 bounded |
| C-XOR | #1016 R map at q = n+1, n = 1..9, exact prefix enumeration | i.i.d. visible bits; history entropy n+1 bits; 1 bit per tick |
| C-TOG | #1016 Q map | rooted Γ₁ = all(1/2), Γ₂ = I |
| C-LEAK | Continuum carrier read into one boundary mode at increasing resolution | per-mode entropy unbounded; must fail any candidate claiming K2 |
| C-AREA | SM:122 on small tori, q = 2, 3, uniform law, exact | `I(V;V^c) ≤ |∂V| log₂ q` holds; with q growing, the bound grows without limit |
| C-CAP | CAP-PHYS C-2 (prefix-free code) and C-4 (one cell added per tick) | K-IND no; U-T no |
| C-SCORE | A constructed table in which a flagged candidate scores L2 | detected as an error |

The #1016 maps and the C-AREA enumeration are re-derived under this unit's own record (standard-library Python,
exact rationals). #1016's off-`main` probe is provenance only.

## 8. Import and circularity flags

| Flag | Meaning | Effect |
|---|---|---|
| CIRC-A1 | A step uses finiteness of S, or applies a finite-representative result outside its scope | detector hit |
| CIRC-E3 / IMP-HOLO | A step uses E3 or the holographic/Bekenstein bounds (Main:714 calls their use at the foundational layer circular) | detector hit |
| CIRC-HC | H-count's finite-total clause is used to justify a finite boundary count, which then justifies H-count | demote to fails |
| CIRC-UNIF | The uniform class H-µ(φ,Θ) is used to derive K3, which then is used to justify the class (AW-3) | demote to fails |
| CIRC-FIT | b, σ, ε or κ is chosen after `ħ` or the area scaling is seen | rejection criterion |
| AMB-Q | An ambient quantum import (speed limits, entropy bounds of QFT) | counted per OQ-4; labelled non-native |
| IMP-𝓘2 | The first-law energy clause or another GRAV-PHYS item is used | marked; GRAV-PHYS's to decide |

## 9. Stages and invariant → checkpoint table

**Stages.** Each checkpoint is committed and pushed to the unit's research branch before the next stage starts.
- CK-0: plan frozen and pinned.
- CK-1: consumer map re-derived from `main`, dossiers and detector frozen.
- CK-2: controls run.
- CK-3: Q1 to Q3, Q-HC and leakage scored.
- CK-4: §A.31 depth-first skepticism pass, then the verdict generated.
- CK-5: independent non-author review of the result.

| Invariant | Checkpoint that measures it |
|---|---|
| The consumer map of §2 is read from `main` at the pin, not taken from CAP-PHYS | CK-1 commit, with line citations |
| Dossiers, rejection criteria and detector are fixed before any score | CK-1 commit precedes the CK-3 commit (git order) |
| Controls pass before scoring | CK-2 commit holds the control outputs; exit status 0 for computed controls |
| No candidate is flagged A1-RESTORE, A1-EQUIV or E3-REOPEN and still scored | CK-3 table cross-checked against the CK-2 detector record |
| No premise is adopted; no manuscript or Issue edit | CK-4 diff touches only the unit's directory |
| Labels are not raised after yields are known | CK-4 change log: every change after CK-3 lists the old value and is a demotion |
| A favourable branch gets maximum skepticism | CK-4 pass section, one node per L2/L3 claim |
| The result is reviewed by a non-author | CK-5 review record on the guiding PR |

A missed checkpoint order is L0, as CAP-PHYS (CK-2) and FACT-PHYS (D-1) showed. It cannot be cured afterwards.

## 10. Resources and stop conditions

- **Method.** Paper derivations plus small exact computations (C-XOR, C-TOG, C-AREA, Q1 witness models). No Lean
  build, no workflow dispatch, no launch. Heavy work moves to CI under a separate approval (§A.40).
- **Stop.** Stop on any of:
  - a detector misfire;
  - a control failure;
  - a provenance anomaly (§A.26);
  - any step needing an E3 reading, a GRAV-PHYS item resolved, or a new premise adopted.

  The owner is told.

## 11. §A.42 item 8 trace

The references are listed in EVIDENCE §3, each classified by reading the claim it supports. No reference is used
as support off `main`.
- CAP-PHYS's F* and FACT-PHYS's H-OBS enter as provenance. Their content is re-derived from `main` at CK-1.
- #1016's trichotomy is re-derived (C-DEC, C-XOR, C-TOG).
- Decision N is quoted as #914 records it.

## 12. Owner questions (defaults apply if no answer is recorded)

- **OQ-1.** Scope is #1014 items 1, 2, 3 and 5; item 4 (d=3) is deferred. The coordinator's stage checkpoints
  are CK-0 to CK-5. *Default: yes.*
- **OQ-2.** May execution run the small exact standard-library computations of §7 locally, with no CI launch?
  *Default: yes, under the execution approval.*
- **OQ-3.** Is the H-count split right: the finiteness clause to SUBSTATE-1, the first-law clause to GRAV-PHYS?
  *Default: yes.*
- **OQ-4.** Do ambient quantum imports count toward coexistence? *Default: as CAP-PHYS: counted, labelled
  non-native, verdict printed both ways.*
- **OQ-5.** Should H-OBND cite FACT-PHYS's H-OBS rather than re-scope it? *Default: cite it; capacity
  consequence only.*
- **OQ-6.** Does this Supporting (provisional) unit need a recorded reason under §A.47 item 2 while
  higher-tier items are ready? *Default: the owner's planning authorization records none; please state one if
  needed.*
- **OQ-7.** Confirm that the Main:226 versus A/4 conflict, and U-O at horizon scale, stay out of scope under
  decision N. *Default: yes; E3-ADJ hits are recorded only.*
