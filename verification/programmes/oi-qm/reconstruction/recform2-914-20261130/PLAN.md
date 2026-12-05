# RECFORM-2 under #914: H-PH, a named candidate posit for persistent, physically accessible records, plan (rev 1.2.1)

**Standing.**
- Bounded plan, paper-only. Model-written by the drafting agent. It authorizes, adopts and establishes nothing.
- Rev 1 answers the independent review of rev 0 at `92e6afbd` (REVISE: RC-1 to RC-9, N1 to N10).
- Rev 1 at `6d451cae` was accepted with nits. Rev 1.1 applies those five text-only nits (N-A to N-E). Nothing else changes.
- Rev 1.2 adds Q-PM (§4.2) and records the owner's decisions D-1 and D-2, as approved by the owner at #914 c.7278823197 (`amaybaum`, 2026-11-30T12:42:58Z), and answers the independent review of the first rev 1.2 draft at `c00ec5bc` (REVISE: RC-A to RC-D, N-1 to N-3). This text is rebuilt from rev 1.1 by additive or targeted edits only; it replaces that draft. Quoted verbatim from the owner record:
  - "Add Q-PM and assess H-PH against the three support levels. In particular, investigate whether the low-entropy initial condition has physical motivation independent of the need to produce records."
  - "Keep both MARKER-ONLY and AT-START. Retain them as candidate improved criteria, with precise definitions. W3 remains unchanged, and previous results must not be retrospectively reclassified."
  - "An independent prediction is not itself empirical confirmation. Likewise, mathematical consistency is not itself physical justification."
- Rev 1.2 (second draft) at `45509b2a` was accepted with nits. Rev 1.2.1 applies those five nits; nothing else changes.
- Authorization to plan: #914 c.7278145390. Binding requirements: #914 c.7278518855 (`amaybaum`, 2026-11-30T12:29:51Z). Both are quoted in EVIDENCE Standing. Adoption of H-PH and execution each need separate owner approval.
- Prepared under AGENTS.md §A.29 as amended at `77ae508d`.
- Base: `main` at `77ae508d`. Inputs: EVIDENCE.md (rev 1.2.1) and RECFORM-1 rev 1 at `9ee5726e` (off `main`).
- Proposed location: `verification/programmes/oi-qm/reconstruction/recform2-914-20261130/`, branch `research/recform2-914-20261130`.
- Constraints:
  - no computation, enumeration, simulation or Lean;
  - no manuscript, census, registry or Issue edit;
  - P8 and BSM-2 are not started, and their territory is not entered (§3.2, §5);
  - R6 is out of scope;
  - W3 is unchanged.

**Goal link (§A.47).**
- The owner's ranking of 2026-11-30 (#914 c.7278145390) puts RECFORM-2 first, under #914 (Foundational).
- The unit decides, for the closed list of laws H-PH admits and a parameter range fixed now:
  - whether a persistent, physically accessible record forms under the unchanged rule;
  - which of H-PH's predictions separate it from which competitors, and how (derived, conditional, stipulated or absent);
  - H-PH's support at the mathematical, physical and empirical levels, feature by feature (Q-PM, §4.2);
  - the status of the single-framework question.
- It serves O-ACC H6, O-INS, #1363 and AW-PASS-1 (#1059).
- The expected outcome is disclosed in §9 and is not part of the goal.

## 0. Scope

- **H-PH is a resource, not a result.** It is a statement about an initial law only and stipulates no write, hold or read.
- **Target: a persistent, physically accessible record.** That is W ∧ H ∧ R at the robust grade, on one protocol:
  - **Hold:** `τ_g ≥ 3`, with the source's two-slice state at baseline at some tick in `[3, τ_g]`. By Lemma H0 this is exactly RECFORM-1's H criterion, so H is unchanged.
  - **Read:** Rd1–Rd4 at some `τ ≤ τ_g`, where Rd3 requires the read to pass through the register.
  
  Storage alone (W, or W ∧ H) is reported but is not the target.
- **Failure is admissible.** NO-RECORD is a reachable scientific outcome (§8 line 2) and is never VOID.
- **Levels.** Mathematical possibility and admission by rule are decided here; operational realization is not. O-ACC stays UNSOURCED / NOT PASSED.
- **Status of every result under H-PH.** Conditional on H-PH, a named candidate posit of relocation class. Never sourced, never empirically validated, never presented as derived.
- **Support levels (owner's definitions, relayed by the coordinating session; the order and the two binding sentences are in #914 c.7278823197).** Mathematical: the assumption is consistent and enables useful derivations. Physical: it has an independent physical motivation or a plausible physical mechanism. Empirical: observations or experiments support it or its distinctive predictions. An independent prediction is not empirical confirmation, and mathematical consistency is not physical justification. Order: physical meaning, physical motivation, mathematical formulation, derivation, independent testing, assumption reduction.

## 1. The H-PH statement (fixed now)

**H-PH.** The state at the single tick `t = 0` has law `µ₀ ∈ 𝓗`, where `𝓗` is:
- **H-PH(2, p):** IL-2 of RECFORM-1, product Bernoulli(`p`) on both slices, `p ∈ Π₂ := (0,1) ∖ {1/2}`.
- **H-PH(3, p₁, p₂):** IL-3 of RECFORM-1, Bernoulli(`p₁`) on `{n₁ < 0}` and Bernoulli(`p₂`) on `{n₁ ≥ 0}`, both slices, `(p₁, p₂) ∈ Π₃ := {p₁ ≠ p₂}`, with the interface fixed through the origin along `e₁`.

Then `µ_t = φ^t_* µ₀` for `t ∈ ℤ` under the unchanged rule (`papers/SM.md:296`, `:298`). There is one start tick.

**Resource.**
- Under H-PH(2, p): `D_0(W) = 2|W|(1 − h(p)) > 0` for every finite window.
- Under H-PH(3): `D_0(W) > 0` exactly for windows meeting a half with `p_i ≠ 1/2`. It is 0 for a window inside a half with `p_i = 1/2`.

These are consequences of the law, not stipulations.

**Status.** Named candidate posit (Layer-0, measure selection). Relocation class, never sourced, not adopted, not empirically validated.

**C2.** H-PH's laws are translation-invariant (H-PH(2)), or invariant under translations orthogonal to `e₁` with an interface fixed now (H-PH(3)). They are fixed before any protocol. H-PH passes TI-1 to TI-3; TI-4 is a negative control (C-TI).

**The residue, stated at every tick.** At any write tick, scoring conditional on `Rdy` scores the law `µ_{t_w}` conditioned on a cylinder of the register and exhaust. What distinguishes `t_w = 0` is only that no dynamical step separates the posited law from the ready event: the ready event is evaluated directly on `µ₀`. This is the principle behind the label AT-START (§2). The boundary was chosen with the star write known (disclosed in §9).

**The R1 guard.** H-PH is the explicit, named form of the relocation the guard requires to be recorded. The guard stays binding: no text may describe the resource as produced, explained or sourced.

## 2. Objects and criteria

**Unchanged from RECFORM-1 PLAN §§1–2 at `9ee5726e`:**
- carrier, tuples T and G, protocol class, non-degeneracy, grades and baselines;
- **W3 exactly as preregistered**;
- P and its origin labels;
- H and the persistence classes;
- R with Rd1–Rd4;
- N;
- the rule that a correlation scores nothing.

The robust grade is the target. The exact grade is excluded by E1.

**Two labels: candidate improved criteria.** MARKER-ONLY and AT-START are proposed under the owner's second W3 sentence ("Any improved criterion should be justified independently before a subsequent investigation"). They are motivated by RECFORM-1's finding. The owner retained both at D-1 and D-2 (#914 c.7278823197) "as candidate improved criteria, with precise definitions". They do not change W3. They apply only to RECFORM-2's scoring: no earlier result is reclassified, and RECFORM-1's star write keeps its RECFORM-1 classification. Component verdicts, including the star write's W ACHIEVED, are scored under W3 and reported with the labels attached.

**MARKER-ONLY.**
- *Decoder pairs.* Let `δ = (δ_M, δ_S)` be any decoder pair (of `x(t_w+1)|R_M` and of `x(t_w+1)|R_S`) that achieves W2 at the positive's grade given `Rdy`.
- *Dependence set.* `K(δ)` is the set of coordinates `c` of `W`'s two-slice state at `t_w` such that two configurations of the whole lattice at `t_w`, differing only at `c`, give different values of `(δ_M(x(t_w+1)|R_M), δ_S(x(t_w+1)|R_S))`. Dependence is taken over all configurations, not only those in `Rdy`.
- *Projection.* `Rdy_{K}` is the event that some `W`-state agreeing on `K` is ready.
- *Label.* The positive is MARKER-ONLY if **some** W2-achieving pair `δ` has W3's consumption inequality failing for `Rdy_{K(δ)}`.
- *Why dummy dependence cannot change the label.* The label is existential over W2-achieving pairs. A dummy dependence only enlarges `K`, and the pair without it is also in the quantified set.
- *Justification.* The owner safeguard separates producing a resource from writing. Consumption certified only by coordinates the write never reads shows no use of the resource by the write.

**AT-START.** A positive with `t_w = 0`.
- *Principle:* no dynamical step between the posited law and the ready event (§1).
- *Justification:* the R1 guard's "A specially prepared recording state … is not a success".
- *Disclosure:* the principle was stated with RECFORM-1's star write known. It is not independent of that finding.

**Qualifying.** A positive is qualifying if it carries neither label retained by the owner.

**Owner decisions (recorded).** D-1 keeps MARKER-ONLY and D-2 keeps AT-START (#914 c.7278823197, item 4). W3 remains unchanged, and previous results are not reclassified.

## 3. The Layer-0 test

### 3.1 Results preserved (each a control, §7)

| Result | Source | Preservation |
|---|---|---|
| E1 | RECFORM-1 §4 | No exact two-sided copy is claimed |
| P1 at its scope | RECFORM-1 §5 | No PRODUCED along H-PH(2) with `t = 0` as start |
| C5 | RECFORM-1 §1 | Mirrored protocols score identically |
| Lemma H0 | RECFORM-1 §6 | No H positive with `τ_g ≤ 2` |
| Star family's failure for `0 < |ε| < y*` and at G | RECFORM-1 §4, §7 | Not contradicted; no positive in that range is attributed to the star family |
| O-ACC2 S1⇐, T4 | `o-acc2-914-20261130/REPORT.md:60-87`, `:113-125` | Haar and the N-law give no record |
| BSM-1 label (ii) | `born-sel-measure-1059-20261130/REPORT.md:34-41` | No selection claim |
| Anti-Boltzmann-brain corollary | `papers/Main.md:768` | Not contradicted; used for H-FLUC |
| MR-1 Lemma R | `measurement-record-formation/preregistration.md:177-179` | Renewal locates displaced content |
| Decision N | #1245 c.7276768866 | No E3 reading |
| GR Theorem A.6 (sector-entropy inequality: from a product state at `t = 0`, the summed sector entropies are bounded below by their `t = 0` value at every earlier and later time) | `papers/GR.md:779-783`, cited at `:607`; `papers/Substratum.md:407` | Not contradicted; A2S is distinguished from it (§3.2) |
| RECFORM-1 classifications | RECFORM-1 REPORT at `9ee5726e` | Not reclassified (owner, #914 c.7278823197 item 4) |

### 3.2 Predictions

**Competitors.** Each is instantiated in the model where possible; none is adopted.
- **H-A3:** the stationary laws in `Inv` (translation- and φ-invariant) other than Haar. A non-Haar A3 limit would be such a law. Instantiated.
- **H-FLUC:** product Haar at every tick. Instantiated.
- **H-SUP:** a maintained readiness supply. No law on the unchanged rule is specified on `main`, so not instantiated and its predictions are stipulated.
- **H-ARR:** a time-asymmetric readiness supply. Not instantiated; stipulated.

**B, the record budget (H-PH(2) at T only; not stated for H-PH(3)).**
- *Statement (B-strong; the scored form).* For every cylinder event `E` and every progression `t_c = t_w + (c−1) T_c`, the Cesàro mean over `c` of `e_c = µ_{t_c}(E) − Haar(E)` tends to 0.
- *What it depends on.* B is a consequence of H-PH together with the rule's mixing at T, not of H-PH alone. H-PH(2) fails B at G (control IC-B: `µ_t(a_0 = 0) = (1+ε²)/2` for all `t`, while P1 holds).
- *Route [plan derivation].* P8 with Pivato–Yassawi II Theorem 3 gives, for each `E`, a density-one set `J` with `µ_j(E) → Haar(E)` along `J`. The ticks `t_c ∉ J` have relative density 0 in the progression. Since `e_c` is bounded, B-strong follows. So **P8 ⇒ B-strong**.
- *Scoring in this unit.* Only HOLDS-CONDITIONAL-ON-P8 or OPEN. Any decision of B at T by another route decides A3-identity territory that belongs to P8, so **B FAILS at T and unconditional HOLDS at T cannot be reached in this unit**.
- *Separations* (see §3.3 for the classification):
  - from H-SUP: definitional only, so stipulated;
  - from H-A3: **derived, conditional on P8 (H-A3 laws fail B by stationarity)**. A stationary law `µ ≠ Haar` in `Inv` has some cylinder `E` with `µ(E) ≠ Haar(E)`. Its excess is the same nonzero constant at every tick, so its Cesàro mean never tends to 0 and B fails. H-PH(2) satisfies B under P8. [plan derivation]
  - from H-FLUC: none (Haar satisfies B trivially).

**A2S, the two-sided arrow.**
- *Statement.* `𝒞(t)` is the set of (class, value, component, grade) achieved by some forward protocol with write tick `t` whose write is qualifying, that is, not MARKER-ONLY when D-1 retains that label. AT-START does not arise at the ticks used. **𝒞 counts qualifying components only.** It is compared with `𝒞(−t)` for `t ∈ {1, 2, 3}` (fixed now). Outcomes:
  - AWAY: `𝒞(t) ⊇ 𝒞(−t)` for each `t`, strictly for some `t`;
  - SYMMETRIC: equality for each `t`;
  - TOWARD: the reverse inclusion, strictly for some `t`;
  - MIXED: none of these;
  - OPEN: if any membership the comparison needs is undecided, or if `𝒞` is empty at all six ticks.
  
  Every outcome is decided only for this tick window.
- *Why it is not C5 (stated argument, not a control).* C5 equates forward-at-`t` with backward-at-`−t`, because `µ_{−t} = R_*µ_t`. A2S compares forward-at-`t` with forward-at-`−t`, which by C5 is forward against backward under the same `µ_t`. C5 places no constraint on that comparison. No witness model is claimed.
- *Separations:*
  - from H-A3: **derived, unconditional**. Under a stationary law `µ_t = µ` for all `t`, and the protocol class is invariant under time shifts, so `𝒞(t) = 𝒞(−t)`. H-A3 therefore predicts SYMMETRIC or OPEN, never AWAY. [plan derivation]
  - from H-FLUC: **absent**. Haar gives no component (C1), so `𝒞` is empty.
  - from H-SUP and H-ARR: **stipulated**.
  - A2S cannot separate H-PH from a one-sided start at `t = 0`, which is the same law.
- *How A2S differs from GR Theorem A.6.* Theorem A.6 bounds a sum of sector entropies, two-sidedly in time, below by its value at a product reference state, in the Hilbert-space setting of GR's nested formalism. It holds for every product start, including the Haar product start, under which `𝒞` is empty. It says nothing about which record components are achieved, or about forward against backward write capacity under the same `µ_t`. So A2S is neither implied by Theorem A.6 nor a restatement of it. Whether Theorem A.6 bears on PM-4's link is scored in Q-PM (§4.2).

### 3.3 Separation table

| Prediction | H-A3 | H-FLUC | H-SUP | H-ARR |
|---|---|---|---|---|
| B | derived, conditional on P8 (H-A3 laws fail B by stationarity) | absent | stipulated | stipulated |
| A2S | **derived, unconditional** | absent | stipulated | stipulated |

A2S against H-A3 is the only unconditional derived separation. Whether H-PH's predictions distinguish it from its competitors, as the owner requires, is therefore an outcome of this unit, not a premise. It can come out negative.

### 3.4 Rejection criteria (fixed now)

H-PH is rejected as a record source if:
- **R-a:** for every class and value, for every protocol, some one of W, H, R is NOT-ACHIEVED (§8 line 2);
- **R-b:** positives exist but none is qualifying (line 3);
- **R-c:** the tuning test fails (line 4); a restricted variant needs independent justification first;
- **R-d:** a preserved result is contradicted (VOID, reported as a finding).

The Layer-0 leg is scored per §8 line 5.

### 3.5 Variants rejected now

These are rejected because they could fit any outcome:
- a fitted `p` or a subrange chosen after the outcome;
- a start law or start tick chosen per protocol;
- site-dependent parameters, interfaces placed per protocol, mixtures with free weights;
- conditioning on observers or records (H-OBS-FORM, C2);
- tick sets, functionals or labels reshaped after scoring.

## 4. Decision questions

At T, robust grade, over `Π₂ ∪ Π₃`. G is reported separately and gates nothing.

| ID | Question |
|---|---|
| Q-PM-PHYS | §4.2: physical meaning and the physical level, scored first, before any record result (PM-3's link waits for SF-1 (a)) |
| Q-W | W at every value, including `(p*, 1 − p*) ∖ {1/2}`, and at `t_w ≥ 1`; each positive labelled |
| Q-H | H (§0) and its persistence class |
| Q-R | R, Rd1–Rd4, with Rd3 required |
| Q-P | P label at each positive; transport caveat along H-PH(3) |
| Q-N | RENEW-2 and RENEW-∞ where W ∧ H ∧ R holds |
| Q-B | B (§3.2), scored only CONDITIONAL-ON-P8 or OPEN |
| Q-A2S | A2S (§3.2) |
| Q-5 | Noise fate of any positive; "reliable" is printed only with it |
| Q-SF | §5; gates nothing |
| Q-PM-MATH, Q-PM-EMP | §4.2: the mathematical and empirical levels, and PM-3's link, scored once their inputs exist; gate nothing |

Per-parameter results are kept separate from tuning-test verdicts.

### 4.1 Skepticism and productivity (§A.31)

**Skepticism pass.** Each favourable branch gets a maximum-skepticism pass, recorded beside it. The favourable branches are: a qualifying positive, A2S AWAY, SF-1 or SF-2 YES, line 5a, and any physical-level score of PROVISIONAL or SUPPORTED for any feature. The pass checks:
- whether any coordinate, tick, parameter or decoder was chosen knowing the target;
- whether the result survives D-1 and D-2 as decided;
- whether an instantiated competitor (H-A3, H-FLUC) gives the same result;
- whether the result is a restatement of a preserved result.

**Productivity test, fixed now.** A finding is reported as a gem only if two conditions hold:
- it is strictly stronger than a restatement of RECFORM-1 or of a record on `main`;
- it either changes H-PH's status in §8 or exposes a hidden assumption.

Otherwise it is record-only.

### 4.2 Q-PM: H-PH's support at three levels (fixed now)

**Order.** The order is physical meaning, then physical motivation, then mathematical formulation (§1), then derivation (Q-W to Q-SF), then independent testing, then assumption reduction (§6). The physical level is scored first, before any record result, so that no physical-level score can draw on one. PM-3's link waits for SF-1 (a). The mathematical and empirical levels are scored once their inputs exist (§10).

**PM-0: physical meaning.** H-PH asserts that there is an epoch at which the substratum's microstate is a typical sample of an uncorrelated law whose entropy per site is below its maximum. The deficit is `2(1 − h(p))` bits per site. The state is spatially homogeneous (H-PH(2)) or consists of two homogeneous domains with an interface (H-PH(3)). The unchanged reversible rule gives the state at every earlier and later time. PM-0 says nothing about records.

**The features of H-PH, scored separately:**
- F-1: an entropy deficit at one epoch;
- F-2: the product (uncorrelated) form;
- F-3: a single start tick for all of space;
- F-4: homogeneity (H-PH(2)), or the two-domain form (H-PH(3));
- F-5: the value of `p`.

E1 uses full support, which follows from F-2 with `p ∈ (0,1)` and is not a separate feature; P1 and Prop. W2 use F-2 and F-3, and the tuning test uses F-5.

**Physical-motivation candidates (a closed list, scored, not presumed):**

| ID | Candidate | Sources |
|---|---|---|
| PM-1 | A cosmological past-hypothesis analogue: a low-entropy early universe | `book/ch18-beyond.md` §18.8 (`:194`); context: Penrose 1979 (from memory) |
| PM-2 | An incoming low-entropy supply on an infinite carrier, which `papers/Substratum.md:58` does not exclude ("on an infinite carrier an invariant law can carry a low-entropy stream entering from spatial infinity … whether such an incoming supply is excluded is not settled"). The same statement appears in `papers/Complexity.tex:756-761`. The maintained Markdown source is `papers/Substratum.md:58`. As stated, the premise describes an invariant supply, not a one-tick start | `papers/Substratum.md:58` |
| PM-3 | SF-1's macrostate reformulation: Haar typicality given a low-entropy macrostate at one tick | §5 SF-1; context: Albert 2000 (from memory) |
| PM-4 | The thermodynamic arrow, whose direction "rests on a low-entropy or product boundary condition", with GR Theorem A.6's two-sided entropy bound from a product state at `t = 0` | `papers/Substratum.md` §5.4 (`:399-411`, the cascade at `:407`); `papers/GR.md:779-783`, cited at `:607` |

**Independence test (fixed now).** It is applied per candidate and per feature. All four conditions must hold.
- **I-1.** The statement names no W, H, R, record, memory, readiness for recording, observer, observer existence, anthropic selection, or outcome of this unit. A motivation argued from the reliability of records or from the existence of observers fails I-1 in that form. Albert's argument for the Past Hypothesis is of this kind (from memory). Such a motivation may be restated without that premise and tested again.
- **I-2.** Its premises are on `main` or in cited literature, with their status stated.
- **I-3.** Replacing the record target by the empty target leaves unchanged the candidate's selection of the feature.
- **I-4.** It selects the feature (for F-5, the value or range of `p`) without reference to the record target.

I-3 and I-4 hold vacuously for a feature the candidate does not select. Scores are assigned in this order: NOT-INDEPENDENT, then NOT-SELECTING, then INDEPENDENT-AND-LINKED or INDEPENDENT-UNLINKED.

**Scores (per candidate, per feature):**
- **INDEPENDENT-AND-LINKED:** independent, and it selects the feature through a derivation in OI's own variables.
- **INDEPENDENT-UNLINKED:** independent, and it selects the feature, but no such derivation is given. This is plausibility only.
- **NOT-SELECTING:** independent, but it does not select the feature, or any class that restricts it to H-PH's form.
- **NOT-INDEPENDENT:** it fails I-1 to I-4.
- **OPEN.**

**Level labels (fixed now).**
- **Physical.** A label is given for each feature:
  - SUPPORTED if some candidate is INDEPENDENT-AND-LINKED for it;
  - PROVISIONAL if the best is INDEPENDENT-UNLINKED;
  - ABSENT if every candidate is NOT-SELECTING or NOT-INDEPENDENT for it;
  - OPEN otherwise.
  
  "Physical SUPPORTED" is printed only for the features listed. This plan fixes a stricter reading than the owner's definition: a plausible mechanism without a derivation in OI variables gives PROVISIONAL, not SUPPORTED. This choice is fixed in advance (§9).
- **Mathematical.**
  - SUPPORTED if no preserved result is contradicted and this unit decides a derivation with positive content beyond what is known in advance: a qualifying W, or any H or R, ACHIEVED under H-PH, or A2S AWAY.
  - Conditional results (P8 ⇒ B), the known non-qualifying star write and NOT-ACHIEVED components do not count.
  - CONSISTENT-ONLY if no preserved result is contradicted and no such derivation is decided.
  - ABSENT if a preserved result is contradicted (R-d).
  - OPEN otherwise.
  - The mathematical label never raises the physical label.
- **Empirical.**
  - SUPPORTED needs an observation or experiment supporting H-PH, or a distinctive prediction, through an observable derived in OI variables. No such observable is in this unit's scope, and B and A2S are model-internal. So only ABSENT (no supporting observation identified) or OPEN (a candidate observation identified but not linked) is reachable.
  - `book/ch18-beyond.md:326` states that the arrow of time "is not directly testable as a framework prediction".
  - An independent prediction is never scored as empirical support.

**Headline.** The levels are printed with every §8 line (§8, "Support levels"). Q-PM gates no line.

## 5. The single-framework question (open)

**Question.** Is there one probabilistic framework whose stationary sector gives BSM-1's Haar typicality and whose non-stationary sector supplies H-PH's resource? It is not a premise, and the headline does not depend on it.

**Candidates.**
- **SF-1: one law plus one macrostate.** Haar at `t = 0`, conditioned on `E_n`. `E_n` is the event that the frequency of ones over both slices on `Λ_n = {−n, …, n}³` (centred at the origin, fixed now) lies within `δ_n = |Λ_n|^{−1/4}` of `p`. So `δ_n → 0` and `δ_n |Λ_n|^{1/2} → ∞`. Questions:
  - (a) Do the laws on fixed windows converge to H-PH(2, p) as `n → ∞` (equivalence of ensembles [O], to be confirmed)?
  - (b) Does the conditioning pass the target-independence tests? TI-1 is applied to the event `E_n`, which names no protocol window, function or tick. TI-3 is applied to the `n → ∞` local limit law, not to the finite-`n` laws. Haar conditioned on `E_n` is not translation-invariant at finite `n`, because the box is centred at the origin. This choice of TI-3 target is fixed now, before any result.
  - (c) A YES relocates the posit to the macrostate condition; it is a reformulation, not an elimination.

  **Scoring, fixed now:**

  | Score | Condition |
  |---|---|
  | YES | (a) and (b) both hold |
  | NO | (a) or (b) fails |
  | CONDITIONAL | (b) holds and (a) rests on an unconfirmed external input |
  | OPEN | otherwise |
- **SF-2: a stationary history with a selected fluctuation location.** Haar on the trajectory. Under W0 it gives no write (C1), so it supplies records only through conditioning on a location. Question: does any such location selection pass TI-3 and reproduce H-PH locally? Scored YES, NO or OPEN.
- **SF-3: H-PH's own late-time sector.** Scored at T only as CONDITIONAL-ON-P8 or OPEN. YES or NO at T cannot be reached in this unit. At G the answer is NO (A3-READ S3), a diagnostic.
- **SF-4: observer-existence conditioning.** Not statable independently of its target. Reported separately; not scored.

**Labels (computed over SF-1 and SF-2; SF-3 and SF-4 printed alongside).**
- **FOUND:** SF-1 or SF-2 is YES.
- **CONDITIONAL:** neither is YES, and at least one is CONDITIONAL.
- **NONE-AMONG-SF-1-SF-2:** both are NO.
- **OPEN:** otherwise.

All four labels are reachable in this unit. A positive answer bears on AW-PASS-1 and changes no BSM-1 label.

## 6. Weakening, derivation and elimination (pointers only)

- **From A3:** gated by P8, which is queued and not started.
- **From IL-3 transport:** a relocation route, since the interface is itself a posit.
- **From observer formation:** needs a target-independent statement first.
- **Through SF-1:** a reformulation. Whether it is a weaker posit is for the owner's "most basic" criterion.
- **Weakening the law's form:** E1 needs full support; P1 needs independence at one tick; Prop. W2 needs a product law at `t_w = 0`. A weaker class is a separate unit.

## 7. Controls (each failure gives VOID; evaluated before any verdict)

| ID | Object | Known answer |
|---|---|---|
| C1–C7 | As RECFORM-1 PLAN §6 | As recorded there; re-derived |
| CP-* | E1, P1, C5, H0, star-family failures, S1⇐/T4, label (ii), Main:768, Lemma R, Decision N, GR Theorem A.6, RECFORM-1 classifications | Each preserved per §3.1 |
| C-STAR | Prop. W2's star write, rescored within RECFORM-2 only (its RECFORM-1 classification is unchanged) | W ACHIEVED at `|ε| ≥ y*`. MARKER-ONLY: the XOR decoders' dependence set gives `Rdy_K` = RECFORM-1's `Rdy′` without the `Z` conditions, and W3 fails for it by RECFORM-1 §4's bound `(1−p)^{6m}2^{−30m} > 2^{−36m}`. AT-START |
| C-TI | H-PH laws; a target-prepared law | H-PH passes TI-1 to TI-3; the prepared law gives clause 0, TARGET-PREPARED (TI-4) |
| IC-B | H-PH(2) at G | `µ_t(a_0 = 0) = (1+ε²)/2` for all `t`: B fails while P1 holds [plan derivation; A3-READ S3] |
| C-ROUTE | §8 applied to a synthetic table in which, for every protocol at every value, H is NOT-ACHIEVED | Line 2, not VOID |
| C-PM-REC | I-1 applied to "low entropy is needed so that records form" | NOT-INDEPENDENT (I-1) |
| C-PM-OBS | I-1 applied to "low entropy is needed so that observers exist", and to a motivation argued from the reliability of records | NOT-INDEPENDENT (I-1) |
| C-PM-P | I-4 applied to a `p` chosen so that a write exists, for example `|1−2p| ≥ y*` | Fails I-4 for F-5 |
| C-PM-POS | I-1 to I-4 applied to the record-free statement "at one epoch the substratum's entropy per site is below its maximum" | Passes I-1 to I-4; selects F-1 and F-3, NOT-SELECTING for F-2, F-4 and F-5 |

## 8. Decision rule (first match; every component's status always reported)

A **positive** is a (class, value, protocol) with W, H and R ACHIEVED at the robust grade on one protocol. A line whose condition depends on an OPEN item that is neither met nor excluded stops the rule at line 7.

1. **VOID** if a control fails.
2. **NO-RECORD-UNDER-H-PH** if, for every class, every value and every protocol, some one of W, H, R is NOT-ACHIEVED. Text: "under H-PH no persistent, physically accessible record forms at the robust grade over Π; components achieved: [per class]; first failing component: [W/H/R]; resource label [P]". This is a scientific outcome (R-a), never VOID.
3. **NO-QUALIFYING-RECORD** if positives exist and none is qualifying. Text names the labels carried (R-b). Both labels are retained (#914 c.7278823197).
4. **PARAMETER-SPECIFIC-RECORD** if qualifying positives exist but no class has them at every value (R-c).
5. **RECORD-UNDER-H-PH** if some class has qualifying positives at every value. Text: "under H-PH ([class]) a persistent, physically accessible record forms at the robust grade at every value; resource [P]; persistence [class]; renewal [status]; relocation class, not sourced, not empirically validated; adoption subject to owner decision". The Layer-0 leg is scored for the class that fired, using only predictions stated for that class (B is "not stated" for H-PH(3)):
   - **5a LAYER-0-SUPPORTED (model-internal):** A2S is AWAY (the one unconditional derived separation, from H-A3), and no prediction is decided against H-PH. Text names H-A3 as the separated competitor and lists the conditional, absent and stipulated separations.
   - **5b LAYER-0-FAILS:** A2S is decided against H-PH (SYMMETRIC, TOWARD or MIXED), and B is not HOLDS-CONDITIONAL-ON-P8 (for H-PH(2)) or is not stated (H-PH(3)).
   - **5c LAYER-0-SPLIT-CONDITIONAL:** A2S is decided against H-PH, and B is HOLDS-CONDITIONAL-ON-P8 (H-PH(2) only). It is never printed as supported.
   - **5d LAYER-0-CONDITIONAL:** A2S is OPEN, and B is HOLDS-CONDITIONAL-ON-P8. It is never printed as supported.
   - **5e LAYER-0-OPEN:** otherwise.
6. (Reserved.)
7. **INCONCLUSIVE**, naming the first OPEN item and its class, with every decided component listed.

**Always reported:** Q-PM per candidate and per feature; Q-B and Q-A2S with the §3.3 classification; Q-SF; the A3 state (row B); the skepticism passes; the weakening pointers.

**Support levels.** Every line's text, RECORD-UNDER-H-PH included, ends with "support: mathematical [label]; physical [label per feature]; empirical [label]" from §4.2. The levels gate no line. None of 5a to 5e is empirical support.

**Reachability.**

| Line | Fires when |
|---|---|
| 1 | A known answer is not reproduced |
| 2 | For every protocol at every value, some one of W, H, R is shown NOT-ACHIEVED |
| 3 | All positives carry a retained label |
| 4 | Qualifying positives at some values only |
| 5a | A2S AWAY |
| 5b | A2S against; B OPEN or not stated |
| 5c | A2S against; B conditional |
| 5d | A2S OPEN; B conditional |
| 5e | A2S OPEN; B OPEN or not stated |
| 7 | A needed item exceeds §11's limit, or needs a premise outside §§1–2 |

*Note.* For H-PH(2), B is expected to score HOLDS-CONDITIONAL-ON-P8 (§9). So 5b and 5e are effectively reachable only through H-PH(3), where B is not stated, unless review rejects the route P8 ⇒ B.

## 9. Disclosure of what is known in advance

- **The star write does not qualify under either label** within RECFORM-2's scoring (C-STAR); its RECFORM-1 classification is unchanged. With both labels retained, line 5 needs a write at `t_w ≥ 1` whose consumption the decoders read.
- **AT-START's boundary was chosen with the star write known.** MARKER-ONLY is motivated by the same finding.
- **MARKER-ONLY's existential form biases outcomes toward NO-QUALIFYING-RECORD.** Any decoder pair that ignores weakly informative coordinates and still meets the grade can trigger the label. The owner retained the label at D-1 knowing this.
- **B for H-PH(2).** The conditional P8 ⇒ B-strong is already in hand (§3.2). So B scores HOLDS-CONDITIONAL-ON-P8 unless review rejects that route, and OPEN only then. It can reach at most 5c or 5d, never 5a.
- **B against H-A3** is a derived separation conditional on P8: H-A3 laws fail B by stationarity.
- **SF-3 at T is CONDITIONAL-ON-P8 or OPEN.** At G it is NO; IC-B fails at G. Neither is a verdict at T.
- **A2S against H-A3 is the only unconditional derived separation.** The owner's requirement that the predictions distinguish H-PH may therefore come out negative.
- **No expectation is held** about H, R, A2S at T, SF-1 or SF-2.
- **Q-PM.** The empirical level is expected to be ABSENT or OPEN: B and A2S are model-internal, and an independent prediction is not empirical confirmation. The mathematical level is not settled in advance: P8 ⇒ B (conditional), the star write (non-qualifying, known) and NOT-ACHIEVED components do not count toward SUPPORTED (§4.2). The physical level is capped by a choice fixed now: without a derivation in OI variables, an independent motivation gives at most PROVISIONAL. Whether GR Theorem A.6, `papers/Substratum.md` §5.4 or `book/ch18-beyond.md` §18.8 supply such a link for any candidate is scored at execution. No expectation is held about the independence or link scores of PM-1 to PM-4.
- These disclosures are not evidence (§A.22).

## 10. Stages and stop

1. **Stage 0:** independent review of this plan. The owner's decisions D-1 and D-2 are recorded (#914 c.7278823197 item 4). Execution is approved conditionally (item 5, D-3): it proceeds once rev 1.2 passes independent review, including its Layer-0 and physical-motivation assessments. The record names the writer: "Claude, the plan's writer, with an independent non-author reviewer". H-PH remains a provisional hypothesis, not an adopted OI posit.
2. **Stage 1:** controls; then Q-PM-PHYS; then Q-W, Q-H, Q-R, Q-P, Q-N, Q-B, Q-A2S, Q-5, Q-SF, in that order; then Q-PM-MATH, PM-3's link and Q-PM-EMP; then §8.

**Stop** at the first of:
- VOID;
- a needed premise outside §§1–2 (INCONCLUSIVE);
- every question scored;
- the review budget exhausted: one further plan review, one argument, at most two report reviews.

## 11. Size and evidence layer

- The argument is at most about 14 pages. A question needing more than about 2 pages for one class is OPEN, with the step named.
- Every step is labelled kernel-checked, exact algebra, paper derivation, numerical or conjecture. The whole report is a model-written paper derivation awaiting independent non-author review.
- Literature is marked "confirmed online" or "cited from memory".

## 12. What the unit does not establish, and what depends on H-PH

**Does not establish:**
- H-PH as part of OI, or as empirically validated;
- a sourced record or any operational realization (O-ACC stays UNSOURCED / NOT PASSED; O-INS stays blocked);
- an explanation of the start (#1112 unchanged), or production by the dynamics;
- a reusable mechanism without RENEW-∞;
- a single framework, unless Q-SF finds one, and even then the condition is a posit;
- anything about A3, P8 or BSM-2 beyond the stated conditionals;
- anything outside `𝓗`, T and G, or the noise model `N`;
- anything quantum;
- physical or empirical support beyond the Q-PM labels, and only for the features listed: a motivation is not a justification, an independent prediction is not empirical confirmation, and mathematical consistency is not physical justification;
- any reclassification of RECFORM-1's results.

**Dependence ("Introduce, then challenge").** Every positive at lines 3–5, Q-B, Q-A2S and SF-1's local identification depend on H-PH. For H-PH itself:
- **Sufficiency** is decided by lines 2–5.
- **Necessity** is not decided. That would need a record under some law outside `𝓗`; IL-1 laws give none (C1), and other laws are out of scope.
- **Derivability** is addressed by Q-PM (physical level), Q-SF and §6.
- **Eliminability** has pointers in §6, which are separate units.

## 13. Invariant to checkpoint (§A.41)

| Invariant | Checkpoint |
|---|---|
| H-PH is a law only | §1; the reviewer checks that no component is assumed |
| Rule unchanged | Substitutions checked against `papers/SM.md:296`, `:298` |
| W3 unchanged; the labels are candidate criteria only | Diff of W3 against RECFORM-1 §2; §2 wording |
| D-1 and D-2 recorded before execution | #914 c.7278823197 cited in the report's Standing before any argument |
| Labels fixed before any result | Plan commit precedes argument commits; C-STAR reproduced |
| Parameter range and tick set fixed | §1 and §3.2 diffed between plan and report |
| Preserved results intact | CP-* precede every verdict |
| B independent of P1 | IC-B reproduced |
| A2S independent of C5 | §3.2 argument checked by the reviewer (not a control) |
| Separations classified | §3.3 table reproduced in the report |
| P8 territory not entered | B and SF-3 at T reported only CONDITIONAL-ON-P8 or OPEN |
| NO-RECORD reachable, not VOID | C-ROUTE |
| Q-SF labels reachable; SF-1 scoring and TI-3 target fixed | Labels over SF-1 and SF-2; SF-1 scoring table; SF-3 and SF-4 reported separately |
| Skepticism on favourable branches | §4.1 pass recorded beside each |
| Relocation never sourced | Line texts; origin labels |
| No computation, Lean, P8 or BSM-2 | Branch diff: paper files only |
| No off-`main` proof imported | §A.42 item 8 table |
| No retrospective reclassification | RECFORM-1 classifications quoted unchanged; C-STAR scoped to RECFORM-2 |
| Physical level scored before any record result; mathematical level and PM-3's link only after their inputs | Report order (§10 Stage 1) |
| Independence test well-posed in both directions | C-PM-REC, C-PM-OBS, C-PM-P and C-PM-POS reproduced |
| Physical support restricted to features motivated | §4.2 feature table reproduced; SUPPORTED printed only per feature |
| No physical-level claim cites records or observers | I-1 applied to each candidate |
| Prediction is not confirmation; consistency is not justification | Empirical never SUPPORTED from B or A2S; physical never raised by the mathematical level |
| Support levels printed with every line | Line texts (§8) |

## 14. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| RECFORM-1 rev 1 at `9ee5726e` | Criteria, preserved results, known answers | Support off `main`; a gap until it lands, with or before RECFORM-2 |
| #914 c.7278145390, c.7277927374, c.7278518855, c.7278823197; #1245 c.7276768866, c.7277618675 | Authority, requirements, D-1/D-2, conditional execution approval, Decision N, W3 guidance | Provenance of authority |
| Reviews of rev 0 at `92e6afbd`, of rev 1 at `6d451cae` and of the first rev 1.2 draft at `c00ec5bc` | Rev 1, rev 1.1 and rev 1.2 changes | Provenance |
| Literature (EVIDENCE §4) | Context; SF-1 and PM-1 inputs | External; provenance until confirmed |
