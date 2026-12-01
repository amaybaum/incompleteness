# SUBSTATE-1 (#1014): finite observational and boundary capacity over a continuum substratum. Plan rev 2.1

## 0. Standing

- **What this is.** A plan for a research unit, written by a model. Rev 2 answers the delta review of rev 1
  (`35d6e4ad`, PR #1684, verdict REVISE) and builds in the owner decision below. Rev 2.1 applies the eight nits
  of the final check of rev 2 (`be2ef8e2`, ACCEPT-WITH-NITS). EVIDENCE §6 maps the changes.
- **Authorization.** `amaybaum`, #1014 c.7285203480 (2026-11-30T16:46:24Z), quoted: "SUBSTATE-1 (#1014):
  Investigate finite observational and boundary capacity without restoring A1 or reopening E3."
- **Owner guidance.** #914 c.7285742085 (`amaybaum`, 2026-11-30T17:06:57Z), quoted: "Narrowing the investigation
  to the continuum case is appropriate. Reuse the established P7B result rather than rederive it."
- **Owner decision.** #1014 c.7285847546 (`amaybaum`, 2026-11-30T17:10:55Z), quoted:
  - "None of these quantities should be substituted for another without an independently established mathematical
    relationship. Likewise, a finite readout alphabet does not automatically establish a finite
    information-transfer bandwidth."
  - "Haar measure on energy shells: Approve investigating this as an explicit provisional hypothesis under §A.29."
  - "Do not adopt the hypothesis merely because it provides a convenient continuum generalization."
  - "Dropping H-BW and reusing existing proofs are appropriate. Keep energy-reference selection within GRAV-PHYS."
  - "No execution, premise adoption or further planning expansion is authorized yet."
- **Pin.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.
- **Not authorized.**
  - Execution, or freezing this plan (§A.50 item 5).
  - Any premise adopted or changed (§A.50 item 6).
  - Manuscript edits or theorem regrades.
  - Workflow dispatch, F/E or merge.
- **Goal link (§A.47).** Item served: #1014, under #1007 and #914. The unit decides whether, for a continuum per-site
  carrier, the finite observational capacity and the finite boundary entropy that Main and GR consume can hold under
  a named hypothesis that is neither A1 nor E3, with microscopic cardinality unbounded. It names no expected outcome.

## 1. The three quantities (owner, #1014 c.7285847546)

| Tag | Quantity | Meaning | Where it enters at the pin |
|---|---|---|---|
| M | Microscopic cardinality | How many underlying physical configurations exist: \|S\|, or the size of a sector | Main:46, :62 (left open); A1 (retired) |
| O | Observational capacity | How much an observer can access or distinguish: \|𝒞_V\|, the image of the observer's finite partition π_V of V's carrier, and its accessible records | Main:42, :48, ledger (xv) |
| B | Boundary entropy | The entropy of accessible boundary degrees of freedom under a specified probability law: N_modes·σ, or a mutual information under a stated law | GR:90, :98; SM:122; P7B |

**Rule (owner).** No quantity stands in for another without an independently established mathematical relationship,
and a finite readout alphabet (O) does not establish a finite transfer bandwidth.

**Relations this plan uses.** Each is cited with its proof:
- **R-σ.** σ ≤ ln q per mode (GR:98). This is B bounded by the mode's own alphabet size, by the Shannon-entropy
  bound for a law on a finite set. It is used in Σ-Z, and for a finite-alphabet readout in Σ-C (C-LEAK). For a
  continuum mode, ln q = ∞ and R-σ is vacuous.
- **R-H.** I(π_V; V^c) ≤ H(π_V) ≤ log|𝒞_V|.
  - *Proof.* I(A;B) ≤ H(A), and then the Shannon bound on the finite set 𝒞_V. By data processing,
    I(π_V; V^c) ≤ I(X_V; X_{V^c}), so R-H bounds the readout's mutual information, not that of V's carrier.
  - *Use.* An O to B relation for the readout only.
- No other relation is used. Any step that substitutes one quantity for another without a cited relation is flagged
  QTY-SUBST (§9).

## 2. Fixed boundaries

- **A1 is retired and is not restored.** "(A1) Finiteness. The configuration space S is finite." (Sub:92 at
  `feca0cd4`): a bound on M. H-count keeps a finite total system scoped to GR:58's own conclusion (A1-EXIT X-71).
- **E3 and E3-ADM are closed under decision N.** #1245 c.7276768866 as #914 quotes it; #914 c.7282543616. The
  bound common to all observers (U-O), the Main:226 versus A/4 conflict, and diffusivity are out of scope.
- **GRAV-PHYS (#873, #1245).** It owns the 𝓘2 items: the first law, β_E as identified through it, T_cl, ε,
  s_H = σA/ε², and every energy-reference selection, including the deep energy zero.
- **OI-QM-BRIDGE-2 (#1211)** integrates the survival ledger.
- **Reused from `main`, not re-derived:**
  - P7B (`verification/audits/foundations/p7-boundary-count-20261116/`);
  - `verification/programmes/substratum/continuous-substates/`: #1009's notes, #1016's `BOUNDARY-CONTROLS.md` and
    its probe, `yangmills-substate-bridge.md`, and ROOTED-INF in `substate1-20261130/`;
  - the kernel modules `OIBridge.ObservableFactorRecurrence` and `OIBridge.ObservableMeasureReturn`;
  - CAP-PHYS, FACT-PHYS and MIX-PHYS.

  The directory README states that its paper proofs are "not independently reviewed on `main`". Those proofs are
  bearing records only, not premises (§A.46 item 7).

## 3. Target

**Scored class: Σ-C.** A continuum carrier per site, with Haar measure. The named instances are #1009's carriers for
the 1-D lattice wave map:
- Σ-C(R): site values in R/Z;
- Σ-C(p): site values in the p-adic integers Z_p.

Any part of #1009 beyond these instances stays open.

**Cited baselines, not scored:**
- Σ-Z: finite alphabets per site. P7B's Theorem, proved conditionally on posited H2 and H4.
- Σ-H: a deep sector of any cardinality. GR:132 under (D1)–(D5).

**Capacities and their consumers:**

| Id | Tag | Capacity | Consumers at the pin |
|---|---|---|---|
| K1 | O | finite \|𝒞_V\| per observer; consistency only, since (xv) is in L | Main:42, :48, :738; Main:548/554; Main:608 |
| K2 | B | finite boundary entropy with a defined slope β = s′(E) on a shell, under a specified law | GR:90; GR:112–130; GR:132/:138 (O); P7B items 1–2; T_cl and GR:150, pre-marked IMP-𝓘2 |
| K3 | B | finite `I(X_V; X_{V^c})` for V's carrier, under a specified law (SM:122 in the uniform class; in Σ-C under λ_E ⊗ ν) | SM:150 |
| K4 | O | finite records over an accessible window, with no all-time cumulative bound | readback lemma; (C4); BOUNDARY-CONTROLS (R map: n+1 bits at horizon n) |

M is never bounded. It enters only through the detector (§5).

All-time consumers (O), named by Main line and re-derived at CK-1: Main:548/554, :115, :139, :145, :652.

## 4. Candidates (named, provisional, not adopted)

**Weaker-is-preferred ordering (fixed now).**
- C is weaker than C′ when every model of C′ is a model of C.
- Between incomparable candidates, the one with fewer primitive clauses is preferred.
- A remaining tie is reported.

**Non-restatement test.** A prediction passes only if all three hold:
- it concerns a quantity absent from the candidate's definition and from K1–K4;
- it does not follow from them by data processing or monotonicity alone;
- it is fixed at CK-1.

No candidate has such a prediction at plan time. COEXIST is unreachable for all three candidates unless one passes at
CK-1, which is not expected.

**H-DEC (hidden-state decoupling, Σ-C).**
- *Statement.* Beyond a finite collar B, the deep sector carries one normalized law ν, fixed independently of the
  V∪B shell energy. The dynamics is a product of a V∪B map and a ν-preserving measurable bijection of the deep
  sector. This is P7B's H4 decoupling with its product dynamics, without "deep coordinate of zero energy".
- *Observational motivation.* Cluster decomposition.
- *Preserved results.* GR:132's statements that do not use H-BD (O), which need new proof in Σ-C at (D4) and (D5).
- *Prediction.* None known.
- *Rejection.* Reject if any of these holds:
  - (a) ν has support finiteness (§5 (e)) or is unnormalized;
  - (b) the candidate uses H-BD's E3-coupled U* clauses;
  - (c) no hidden influence: V has no hidden influence at any accessible step in every Σ-C instance.

**H-HAAR-SHELL (Haar shell measure, Σ-C; investigation approved, not adopted).**
- *Statement.* An energy level set is in general not a group, so the Haar measure is not placed on the shell.
  Instead:
  - μ = Haar on the carrier of V∪B, and the cell weights are (π_V)_*μ. Equal cell mass is a condition, used only
    where it is proved or stated;
  - the shell law λ_E is the conditional measure obtained by disintegrating μ along the V∪B energy function e;
  - λ_E is taken in product with H-DEC's ν.

  The V∪B energy is a stated function. Whether it is the physical energy, and every reference choice, belong to
  GRAV-PHYS (IMP-𝓘2).
- *Replacements it must supply for P7B items 1–2:*
  - (i) H2;
  - (ii) #_{P_E};
  - (iii) ψ;
  - (iv) Z < ∞;
  - (v) the disintegration itself.

  P7B's H1, H8 and H9 are kept.
- *Preregistered questions, each with its own status:*
  - **HS-1 Physical appropriateness.** Is there an observational reason for Haar measure: a symmetry of the
    carrier's statistics, and a dynamics that preserves μ? Bearing: the restricted Haar-stationarity obstruction
    (`yangmills-substate-bridge.md`). Status: supported / motivated / unsupported.
  - **HS-2 Structure.**
    - (0) The owner's question: does the energy shell itself admit the required group structure and a normalized
      Haar measure? Expected answer: generally no. Status: yes / no / open.
    - For the Σ-C instances: is λ_E defined at the compared shells and not only for almost every E? Is it
      normalized, with Ω(E) the density of e_*μ, finite and positive? Is it invariant under the V∪B map?
      Status: yes / no with countermodel / open, for each part.
  - **HS-3 Independent consequences.** Beyond replacing counting, a consequence that passes the non-restatement
    test. Status: found / none.
  - **HS-4 Weaker assumption.** Does Q-HC's conclusion use group structure, or only one of:
    - W1: a normalized, φ-invariant disintegrated shell law of any reference measure, with no group;
    - W2: a disintegration of a specified reference measure that need not be Haar?

    Status: Haar needed / W1 suffices / W2 suffices / open. If a weaker form suffices, the §4 ordering prefers it.
- *Rejection.* Reject if any of these holds:
  - (a) the weights on a fixed level set depend on a choice that the hypothesis leaves free and GRAV-PHYS does not
    own. The slope's dependence on e (C-REPARAM) is IMP-𝓘2 and does not fire (a);
  - (b) λ_E has support finiteness;
  - (c) "not adopted merely because it provides a convenient continuum generalization": HS-1 is unsupported and
    HS-3 is "none", or HS-4 finds a weaker sufficient assumption.

**H-ACC (accessibility limits, O).**
- *Statement.* Records and bounds are needed only on accessible horizons K.
- *Observational motivation.* Finite observer lifetime and finite signal speed.
- *Preserved results.* K4; the finite-horizon equivalence. The all-time consumers are rechecked with K finite;
  `ObservableMeasureReturn` is cited.
- *Prediction.* None known.
- *Rejection.* Reject if the restriction changes a Main theorem that is not already horizon-scoped.

**Scored combination.** H-DEC + H-HAAR-SHELL, for Q-HC. It is scored only if neither member is EXCLUDED or REJECTED.

## 5. A1 / E3 guard and the restatement detector

**Definitions.** L is Main's posit ledger at the pin. A *sector* is an infinite set of sites, or the whole hidden
complement.

**A1-RESTORE** holds if any of:
- (a) [M] L ∧ C ⊢ |S| < ∞;
- (b) [M] C bounds a sector's configuration space;
- (c) [M] C selects the counting measure on all of S;
- (d) [M] H-count's finite-total clause is used beyond GR:58's own conclusion, or without its scope;
- (e) [law support; not M] C, or a law C selects, has support contained in a union of finite invariant sets of φ,
  on S or beyond V ∪ B. This is flagged by rule as an effective restoration. It is not read as a statement about M.

**E3-REOPEN** holds if C, as a premise, does any of:
- (a) [M or B] posits a bound on a region's bulk count (M) or entropy (B) as a function of its boundary measure;
- (b) [M or B] selects E3-C (M) or E3-S (B);
- (c) [M or B] supplies a law or criterion whose role is to bound a region's fundamental configuration count or
  entropy;
- (d) [M or B] uses holographic or Bekenstein bounds (Main:714), or E3 in any step;
- (e) [M or B] posits a coefficient whose only role is to scale a bulk-region bound with the boundary measure;
- (f) addresses the ln|C_V| (O) versus A/4 (B) conflict.

**E3-ADJ** is a derived area-order bulk bound, or U-O at horizon scale. It is recorded, scored and put to the owner;
it is not pursued.

**Tests.**
- **T-MOD.** Outcomes:
  - *witness*: one model of L ∧ C with |S| infinite (M);
  - *proved obstruction*: A1-RESTORE (a);
  - *undetermined*: GUARD-UNDETERMINED, not scored.
- **T-TXT.** C is compared clause by clause with Sub:92 at `feca0cd4`, Sub:82 and decision N's reading classes. A
  clause whose content is an item above flags.
- **T-DEP.** Each proof is checked for:
  - a finite-representative result applied beyond its scope;
  - any E3 or holographic step;
  - any QTY-SUBST.

## 6. Questions

- **Q1 Consistency.** For each candidate and each Σ-C instance: one model of L, the candidate and K1–K4, with M
  infinite. Or a proved obstruction, scoped to the instance.
- **Q2 Preservation (survival ledger, #1014 item 5).** One label per §3 consumer, tagged with its quantity:
  - survives unchanged;
  - needs new proof (with a recovery note);
  - fails in candidate;
  - not applicable (finite-representative scope unchanged).

  Pre-labels in Σ-C:
  - GR:112–130 and GR:132 (O) "need new proof" at (D4) and (D5);
  - P7B items 1–2 "need new proof" at replacements (i)–(v).
- **Q3 Equivalence.** The detector verdicts.
- **Q-HC (B; decoupled branch, Σ-C only).**
  - *The shell.* An abstract shell on V∪B energy, with β = s′(E). No first-law identification, no ε.
  - *Baseline.* P7B's Theorem, proved conditionally on posited H2 and H4, cited and not re-derived.
  - *Question.* Do H-DEC + H-HAAR-SHELL supply (i)–(v), so that p_i = Ω_B(E − e_i)/Z and T_ij/T_ji = p_j/p_i hold?
    Answer: yes with proof / no with countermodel / open.
  - *Coupled branch.* It is X-71 / C1, open and not attempted (P7B 6.3(ii)).
- **HS-1 to HS-4.** Each is scored as §4 states.
- **K3 (B) in Σ-C.** Is `I(X_V; X_{V^c})` finite for V's carrier under λ_E ⊗ ν? Answer: yes / no / open. A "yes"
  obtained through R-H, or one about the readout π_V rather than the carrier, is not an upward item.
- **Leakage (B, #1014 item 2).** Per candidate: is C-LEAK excluded in both its forms, and under which extra
  conditions?

#1014 item 4 (d=3) is out of scope.

## 7. Outcome labels

Each candidate, and the scored combination, takes the first matching label. Every proved result and obstruction is
listed under every label, with its quantity tag.

| Label | Condition |
|---|---|
| EXCLUDED | A1-RESTORE or E3-REOPEN flagged |
| GUARD-UNDETERMINED | T-MOD undetermined |
| REJECTED | A §4 rejection criterion met |
| COEXIST | Q1 holds in at least one Σ-C instance for K1–K4 (O and B), with M infinite; every Q2 label is "survives unchanged", a completed new proof, or "not applicable"; a prediction passes the non-restatement test |
| PARTIAL | At least one upward item proved, where an upward item is one of: a Q2 label moved from "needs new proof" or "fails" to "survives unchanged" or a completed new proof; Q-HC "yes" (B); K3 "yes" (B) for V's carrier, not obtained through R-H. Full coverage and a passing prediction are not required |
| NO-GO | A proved obstruction, scoped to a named Σ-C instance |
| INCONCLUSIVE | Otherwise; the open items are listed |

COEXIST is unreachable at plan time for all three candidates. The best outcome this unit can report is PARTIAL.

**Unit summary.**
- VOID if a §8 control fails, the detector misclassifies a control, a control contains a QTY-SUBST, or a §10
  checkpoint ran out of order.
- Otherwise it lists:
  - the labels;
  - the HS-1 to HS-4 statuses;
  - the E3-ADJ records;
  - the GUARD-UNDETERMINED items;
  - the #1009 residue;
  - the preferred survivor.

Nothing is adopted.

## 8. Controls (run and committed at CK-2; each has an answer not on `main`, or replays `main`)

| Id | Tag | Object | Known answer |
|---|---|---|---|
| C-A1 | M | Sub:92 verbatim | A1-RESTORE |
| C-A1d | M, law support | "counting measure on all of S"; "every sector finite"; a deep law on finitely many configurations; a law on periodic configurations of unbounded period | A1-RESTORE ((c), (b), (e), (e)) |
| C-HC | M | H-count as stated at GR:58 | A1-RESTORE (a); not a candidate |
| C-E3 | M, B | Sub:82; `\|C_V×C_B\| ≤ e^{A/4}`; "admissible iff region entropy ≤ A/4"; an E3-S selection | E3-REOPEN |
| C-NEG | O, B | (xv) per observer; GR:90's one-mode-per-area clause, detached from H-count; Theorem 24(iii) (Sub:251); Σ-Z's per-site alphabet | not flagged (follows from the rules) |
| C-ADJ | M or B | A derived bulk bound of order the area | E3-ADJ |
| C-QS | all | A step inferring finite transfer bandwidth from a finite readout alphabet; a step inferring B finite from O finite without R-H | QTY-SUBST |
| C-REPLAY | O | `wave_torus_probe.py` and `boundary_controls_probe.py` run from `main`, unmodified | Output equal to `expected-result.json` byte for byte; BOUNDARY-CONTROLS' D/R/Q results. Σ-C(p), as checked by the probe only on (Z/8)^6 with p = 2 and L = 3: finite readout (O), with every link reading full site values (no bandwidth), and the lowest-digit readout returns at ord(F mod 2) = 6. General p is cited from the README as a bearing record only. Σ-C(R): Γ_t uniform for t ≥ 1 |
| C-LEAK | B | An R/Z mode with Haar measure, read at resolution 2^-k | Shannon entropy of the k-bit readout under Haar = k bits (R-σ for a finite-alphabet readout); unbounded in k |
| C-LEAK-acc | O | A finite readout applied each tick for t ticks to a continuum mode | cumulative record entropy unbounded in t |
| C-AREA+ | B | q = 2, uniform on configurations of fixed global parity | I(V;V^c) = 1 bit |
| C-AREA− | B | A law copying V° into V^c | I = \|V°\| log₂ q > \|∂V\| log₂ q when \|V°\| > \|∂V\| |
| C-REPARAM | B | U(1) with normalized Haar measure dθ/2π, e = 1 − cos θ, and e′ = g(e) | Ω(E) = 1/(π√(E(2−E))); Ω′(E′) = Ω(E)/g′(E); the log-slope in E shifts by −g″/g′, and in E′ it becomes (β − g″/g′)/g′ |
| C-SCORE | — | A flagged candidate scored PARTIAL | detected |

Cited bearing records, not run: P7B node 5 (B: slope undetermined with a finite boundary count and an infinite deep
sector) and P7B 6.3(ii). Method: exact arithmetic in the Python standard library.

## 9. Import and circularity flags (beyond §5)

| Flag | Meaning | Effect |
|---|---|---|
| QTY-SUBST | One quantity used for another without a cited relation (§1) | the step fails; VOID if it occurs in a control |
| CIRC-HC | H-count's finite-total clause (M) used to justify the B that justifies H-count | the item is labelled "fails" |
| CIRC-UNIF | H-µ(φ,Θ) used to derive K3, which then justifies the class | the item is labelled "fails" |
| CIRC-FIT | σ, ε, e's parametrization or a coefficient chosen after the slope is seen | rejection |
| AMB-Q | An ambient quantum import | counted; labelled non-native; both answers printed |
| IMP-𝓘2 | A GRAV-PHYS item used, including any energy-reference selection | marked; not resolved |

## 10. Stages, invariants and checkpoints

Each checkpoint is committed and pushed to the unit's research branch before the next stage starts.
- **CK-0.** The owner freezes the plan.
- **CK-1.** The consumer map is re-derived from `main`, and the following are frozen together: the dossiers,
  HS-1 to HS-4, the predictions, the non-restatement verdicts, the ordering and the detector.
- **CK-2.** The controls are run.
- **CK-3.** Scoring.
- **CK-4.** The §A.31 skepticism pass, then the generated labels.
- **CK-5.** Independent non-author review.

| Invariant | Checkpoint |
|---|---|
| Consumer map read from `main` | CK-1, with line citations |
| Criteria, HS questions and predictions fixed before scores | CK-1 commit precedes CK-3 (git order) |
| Controls pass before scoring; replay matches | CK-2 outputs; exit status 0 |
| Every scored step carries a quantity tag; no QTY-SUBST stands | CK-3 table and T-DEP record |
| No flagged candidate scored | CK-3 checked against CK-2 |
| Nothing adopted; only the unit directory changes | CK-4 diff |
| After CK-3, a label changes only to correct a recorded scoring error, with evidence and the old value | CK-4 change log |
| Each PARTIAL item gets maximum skepticism | CK-4, one node per item |
| Non-author review | CK-5 record on PR #1684 |

## 11. Resources and stops

Paper derivations, the §8 computations and the two replays. No Lean build, dispatch or CI launch. Stop and tell the
owner on any of:
- a detector misfire or a control failure;
- a §A.26 anomaly;
- any step needing an E3 reading, an energy-reference choice, the coupled shell law, diffusivity, or a premise
  adopted.

## 12. §A.42 item 8

EVIDENCE §3 classifies each reference. Every record this plan uses is on `main`.

## 13. Owner questions (defaults apply if no answer is recorded)

- **OQ-1.** Scope is #1014 items 1, 2, 3 and 5, in the continuum case; d=3 is deferred. Stages are CK-0 to CK-5.
  *Default: yes.*
- **OQ-2.** May execution run the §8 computations and the two replays locally, with no CI launch? *Default: yes,
  under the execution approval.*
- **OQ-3.** Confirm that U-O, the Main:226 versus A/4 conflict and E3-ADJ findings stay record-only. *Default: yes.*
