# RECFORM-2 under #914: H-PH, a named candidate posit for persistent, physically accessible records, plan (rev 1.2)

**Standing.**
- Bounded plan, paper-only. Model-written by the drafting agent. It authorizes, adopts and establishes nothing.
- Rev 1 answers the independent review of rev 0 at `92e6afbd`. Rev 1.1 applies the five nits accepted with rev 1 at `6d451cae`. Rev 1.2 does two things, approved by the owner:
  - it adds Q-PM (§4.2);
  - it records the owner's decisions D-1 and D-2.
- Owner, 2026-11-30 (`amaybaum`; GitHub record #914 c.7278823197, 2026-11-30T12:42:58Z). Quoted verbatim:
  - "Add Q-PM and assess H-PH against the three support levels. In particular, investigate whether the low-entropy initial condition has physical motivation independent of the need to produce records."
  - "An independent prediction is not itself empirical confirmation. Likewise, mathematical consistency is not itself physical justification."
  - D-1 and D-2: keep MARKER-ONLY and AT-START "as candidate improved criteria, with precise definitions. W3 remains unchanged, and previous results must not be retrospectively reclassified."
- Authorization to plan: #914 c.7278145390. Binding requirements: #914 c.7278518855 (`amaybaum`, 2026-11-30T12:29:51Z). Adoption of H-PH and execution each need separate owner approval.
- Prepared under AGENTS.md §A.29 as amended at `77ae508d`.
- Base: `main` at `77ae508d`. Inputs: EVIDENCE.md (rev 1.1) and RECFORM-1 rev 1 at `9ee5726e` (off `main`).
- Proposed location: `verification/programmes/oi-qm/reconstruction/recform2-914-20261130/`, branch `research/recform2-914-20261130`.
- Constraints:
  - no computation, enumeration, simulation or Lean;
  - no manuscript, census, registry or Issue edit;
  - P8 and BSM-2 are not started, and their territory is not entered (§3.2, §5);
  - R6 is out of scope;
  - W3 is unchanged.

**Goal link (§A.47).**
- The owner's ranking of 2026-11-30 (#914 c.7278145390) puts RECFORM-2 first, under #914 (Foundational).
- For the closed list of laws H-PH admits, and a parameter range fixed now, the unit decides:
  - whether a persistent, physically accessible record forms under the unchanged rule;
  - which of H-PH's predictions separate it from which competitors, and how;
  - H-PH's support level at the mathematical, physical and empirical levels (Q-PM);
  - the status of the single-framework question.
- It serves O-ACC H6, O-INS, #1363 and AW-PASS-1 (#1059).
- The expected outcome is disclosed in §9 and is not part of the goal.

## 0. Scope

- **H-PH is a resource, not a result.** It is a statement about an initial law only, and it stipulates no write, hold or read.
- **Target: a persistent, physically accessible record.** That is W ∧ H ∧ R at the robust grade, on one protocol:
  - **Hold:** `τ_g ≥ 3`, with the source's two-slice state at baseline at some tick in `[3, τ_g]`. By Lemma H0 this is exactly RECFORM-1's H criterion.
  - **Read:** Rd1–Rd4 at some `τ ≤ τ_g`, where Rd3 requires the read to pass through the register.
  
  Storage alone (W, or W ∧ H) is reported but is not the target.
- **Failure is admissible.** NO-RECORD is a reachable scientific outcome (§8 line 2) and is never VOID.
- **Levels of decision.** Mathematical possibility and admission by rule are decided here; operational realization is not. O-ACC stays UNSOURCED / NOT PASSED.
- **Status of every result under H-PH.** Conditional on H-PH, a named candidate posit of relocation class. Never sourced, never empirically validated, never presented as derived.
- **Support levels (owner's definitions).**
  - *Mathematical:* the assumption is consistent and enables useful derivations.
  - *Physical:* it has an independent physical motivation or a plausible physical mechanism.
  - *Empirical:* observations or experiments support it or its distinctive predictions.
  
  An independent prediction is not empirical confirmation, and mathematical consistency is not physical justification.

## 1. The H-PH statement (fixed now)

**H-PH.** The state at the single tick `t = 0` has law `µ₀ ∈ 𝓗`, where `𝓗` is:
- **H-PH(2, p):** IL-2 of RECFORM-1, product Bernoulli(`p`) on both slices, `p ∈ Π₂ := (0,1) ∖ {1/2}`.
- **H-PH(3, p₁, p₂):** IL-3 of RECFORM-1, Bernoulli(`p₁`) on `{n₁ < 0}` and Bernoulli(`p₂`) on `{n₁ ≥ 0}`, both slices, `(p₁, p₂) ∈ Π₃ := {p₁ ≠ p₂}`, with the interface fixed through the origin along `e₁`.

Then `µ_t = φ^t_* µ₀` for `t ∈ ℤ` under the unchanged rule (`papers/SM.md:296`, `:298`). There is one start tick.

**Resource.**
- Under H-PH(2, p), `D_0(W) = 2|W|(1 − h(p)) > 0` for every finite window.
- Under H-PH(3), `D_0(W) > 0` exactly for windows that meet a half with `p_i ≠ 1/2`, and it is 0 for a window inside a half with `p_i = 1/2`.

These are consequences of the law, not stipulations.

**Status.** Named candidate posit (Layer-0, measure selection). Relocation class, never sourced, not adopted, not empirically validated.

**C2.** H-PH's laws are translation-invariant (H-PH(2)), or invariant under translations orthogonal to `e₁` with an interface fixed now (H-PH(3)). They are fixed before any protocol. H-PH passes TI-1 to TI-3. TI-4 is a negative control (C-TI).

**The residue, stated at every tick.** At any write tick, scoring conditional on `Rdy` scores the law `µ_{t_w}` conditioned on a cylinder of the register and exhaust. What distinguishes `t_w = 0` is only that no dynamical step separates the posited law from the ready event. This is the principle behind the label AT-START (§2). The boundary was chosen with the star write known (§9).

**The R1 guard.** H-PH is the explicit, named form of the relocation the guard requires to be recorded. The guard stays binding: no text may describe the resource as produced, explained or sourced.

## 2. Objects and criteria

**Unchanged from RECFORM-1 PLAN §§1–2 at `9ee5726e`:**
- carrier, tuples T and G, protocol class, non-degeneracy, grades and baselines;
- **W3, exactly as preregistered**;
- P and its origin labels;
- H and the persistence classes;
- R with Rd1–Rd4;
- N;
- the rule that a correlation scores nothing.

The robust grade is the target. The exact grade is excluded by E1.

**Two labels: candidate improved criteria, retained by owner decision (D-1, D-2; #914 c.7278823197).**
- MARKER-ONLY and AT-START are proposed under the owner's second W3 sentence and motivated by RECFORM-1's finding.
- The owner kept both "as candidate improved criteria, with precise definitions". W3 is unchanged.
- The labels apply only to RECFORM-2's scoring. No earlier result is reclassified: RECFORM-1's star write keeps its RECFORM-1 classification (W ACHIEVED, as reported there).
- Component verdicts in RECFORM-2 are scored under W3 and reported with the labels attached.

**MARKER-ONLY.**
- *Decoder pairs.* Let `δ = (δ_M, δ_S)` be any decoder pair, of `x(t_w+1)|R_M` and of `x(t_w+1)|R_S`, that achieves W2 at the positive's grade given `Rdy`.
- *Dependence set.* `K(δ)` is the set of coordinates `c` of `W`'s two-slice state at `t_w` for which two configurations of the whole lattice at `t_w`, differing only at `c`, give different values of `(δ_M(x(t_w+1)|R_M), δ_S(x(t_w+1)|R_S))`. Dependence is taken over all configurations.
- *Projected event.* `Rdy_{K}` is the event that some `W`-state agreeing on `K` is ready.
- *Label.* The positive is MARKER-ONLY if **some** W2-achieving pair `δ` has W3's consumption inequality failing for `Rdy_{K(δ)}`. Dummy dependence cannot change the label: it only enlarges `K`, and the pair without it is also quantified over.
- *Justification.* The owner safeguard separates producing a resource from writing.

**AT-START.**
- *Definition.* A positive with `t_w = 0`.
- *Principle.* No dynamical step separates the posited law from the ready event.
- *Justification.* The R1 guard.
- *Disclosure.* The principle was stated with the star write known.

**Qualifying.** A positive is qualifying if it carries neither label.

## 3. The Layer-0 test

### 3.1 Results preserved (each a control, §7)

| Result | Source | Preservation |
|---|---|---|
| E1 | RECFORM-1 §4 | No exact two-sided copy is claimed |
| P1 at its scope | RECFORM-1 §5 | No PRODUCED along H-PH(2) with `t = 0` as start |
| C5 | RECFORM-1 §1 | Mirrored protocols score identically |
| Lemma H0 | RECFORM-1 §6 | No H positive with `τ_g ≤ 2` |
| Star family's failure for `0 < |ε| < y*` and at G | RECFORM-1 §4, §7 | Not contradicted |
| O-ACC2 S1⇐, T4 | `o-acc2-914-20261130/REPORT.md:60-87`, `:113-125` | Haar and the N-law give no record |
| BSM-1 label (ii) | `born-sel-measure-1059-20261130/REPORT.md:34-41` | No selection claim |
| Anti-Boltzmann-brain corollary | `papers/Main.md:768` | Not contradicted; used for H-FLUC |
| MR-1 Lemma R | `measurement-record-formation/preregistration.md:177-179` | Renewal locates displaced content |
| Decision N | #1245 c.7276768866 | No E3 reading |
| RECFORM-1 classifications | RECFORM-1 REPORT at `9ee5726e` | Not reclassified (owner, D-1/D-2) |

### 3.2 Predictions

**Competitors.** Each is instantiated in the model where possible. None is adopted.
- **H-A3:** the stationary laws in `Inv` other than Haar. Instantiated.
- **H-FLUC:** product Haar at every tick. Instantiated.
- **H-SUP:** a maintained readiness supply. No law on the unchanged rule; stipulated.
- **H-ARR:** a time-asymmetric readiness supply. Not instantiated; stipulated.

**B, the record budget (H-PH(2) at T only; not stated for H-PH(3)).**
- *Statement.* B-strong, the scored form: for every cylinder event `E` and every progression `t_c = t_w + (c−1) T_c`, the Cesàro mean over `c` of `e_c = µ_{t_c}(E) − Haar(E)` tends to 0.
- *Dependence.* B is a consequence of H-PH together with the rule's mixing at T, not of H-PH alone. H-PH(2) fails B at G (IC-B), while P1 holds.
- *Route [plan derivation].* P8 with Pivato–Yassawi II Theorem 3 gives, for each `E`, a density-one set `J` along which `µ_j(E) → Haar(E)`. The ticks `t_c ∉ J` have relative density 0 in the progression, and `e_c` is bounded. So P8 ⇒ B-strong.
- *Scoring.* Only HOLDS-CONDITIONAL-ON-P8 or OPEN. B FAILS at T, and unconditional HOLDS at T, cannot be reached in this unit.
- *Separations:*
  - from H-SUP: stipulated;
  - from H-A3: **derived, conditional on P8 (H-A3 laws fail B by stationarity)**. A stationary `µ ≠ Haar` has a cylinder with a constant nonzero excess [plan derivation];
  - from H-FLUC: absent.

**A2S, the two-sided arrow.**
- *Statement.* `𝒞(t)` is the set of (class, value, component, grade) achieved by some forward protocol with write tick `t` whose write is not MARKER-ONLY. AT-START does not arise at the ticks used. **𝒞 counts qualifying components only.** `𝒞(t)` is compared with `𝒞(−t)` for `t ∈ {1, 2, 3}`. Outcomes:
  - AWAY: `𝒞(t) ⊇ 𝒞(−t)` for each `t`, strictly for some `t`;
  - SYMMETRIC: equality for each `t`;
  - TOWARD: the reverse of AWAY;
  - MIXED: none of these;
  - OPEN: some membership the comparison needs is undecided, or `𝒞` is empty at all six ticks.
  
  Every outcome is decided only for this tick window.
- *Not C5 (a stated argument, not a control).* C5 equates forward-at-`t` with backward-at-`−t`. A2S compares forward with backward under the same `µ_t`, which C5 does not constrain.
- *Separations:*
  - from H-A3: **derived, unconditional**. Under a stationary law, `𝒞(t) = 𝒞(−t)` [plan derivation];
  - from H-FLUC: absent;
  - from H-SUP and H-ARR: stipulated.
  - A2S cannot separate H-PH from a one-sided start at `t = 0`, which is the same law.

### 3.3 Separation table

| Prediction | H-A3 | H-FLUC | H-SUP | H-ARR |
|---|---|---|---|---|
| B | derived, conditional on P8 (H-A3 laws fail B by stationarity) | absent | stipulated | stipulated |
| A2S | **derived, unconditional** | absent | stipulated | stipulated |

A2S against H-A3 is the only unconditional derived separation. Whether H-PH's predictions distinguish it from its competitors is an outcome of the unit, and it can be negative. A derived separation is model-internal: it is not empirical support (§4.2).

### 3.4 Rejection criteria (fixed now)

H-PH is rejected as a record source in any of these cases:
- **R-a:** for every class and value, every protocol has some one of W, H, R NOT-ACHIEVED (line 2);
- **R-b:** positives exist, but none is qualifying (line 3);
- **R-c:** the tuning test fails (line 4);
- **R-d:** a preserved result is contradicted (VOID, reported as a finding).

### 3.5 Variants rejected now

These are rejected because each could fit any outcome:
- a fitted `p`, or a subrange chosen after the outcome;
- a start law or start tick chosen per protocol;
- site-dependent parameters, interfaces placed per protocol, or mixtures with free weights;
- conditioning on observers or records;
- tick sets, functionals or labels reshaped after scoring.

## 4. Decision questions

All at T and the robust grade, over `Π₂ ∪ Π₃`. G is reported separately and gates nothing.

| ID | Question |
|---|---|
| Q-PM | §4.2. Scored first, before any record result. Gates nothing |
| Q-W | W at every value, including `(p*, 1 − p*) ∖ {1/2}`, and at `t_w ≥ 1`; each positive labelled |
| Q-H | H (§0) and its persistence class |
| Q-R | R, Rd1–Rd4, with Rd3 required |
| Q-P | P label at each positive; transport caveat along H-PH(3) |
| Q-N | RENEW-2 and RENEW-∞ wherever W ∧ H ∧ R holds |
| Q-B | B (§3.2): CONDITIONAL-ON-P8 or OPEN only |
| Q-A2S | A2S (§3.2) |
| Q-5 | Noise fate of any positive; "reliable" is printed only with it |
| Q-SF | §5; gates nothing |

Per-parameter results are kept separate from tuning-test verdicts.

### 4.1 Skepticism and productivity (§A.31)

**Skepticism pass.** Each favourable branch gets a maximum-skepticism pass, recorded beside it. The favourable branches are:
- a qualifying positive;
- A2S AWAY;
- SF-1 or SF-2 YES;
- line 5a;
- any physical-level score of PROVISIONAL or SUPPORTED.

The pass checks four things:
- whether any coordinate, tick, parameter, decoder or motivation was chosen knowing the target;
- whether the result survives the retained labels;
- whether an instantiated competitor gives the same result;
- whether the result merely restates a preserved result.

**Productivity test.** A finding is a gem only if both hold:
- it is strictly stronger than a restatement of RECFORM-1 or of a record on `main`;
- it changes H-PH's status in §8 or §4.2, or exposes a hidden assumption.

Otherwise it is record-only.

### 4.2 Q-PM: H-PH's support at the three levels (fixed now; scored before any record result)

**Order.** Physical meaning, then physical motivation, then mathematical formulation (§1), then derivation (Q-W to Q-SF), then independent testing, then assumption reduction (§6). Q-PM is scored first, so that no physical-level score can draw on a record result.

**PM-0: physical meaning (fixed now).** H-PH asserts that there is an epoch at which the substratum's microstate is a typical sample of an uncorrelated law with entropy below its maximum per site.
- The entropy deficit is `2(1 − h(p))` bits per site, spatially homogeneous (H-PH(2)), or of two homogeneous domains with an interface (H-PH(3)).
- Before and after that epoch, the state follows from it by the unchanged reversible rule.
- This is the property of reality the posit describes. It says nothing about records.

**Physical-motivation candidates (a closed list, scored, not presumed):**

| ID | Candidate | Source |
|---|---|---|
| PM-1 | A cosmological past-hypothesis analogue: a low-entropy early universe | Context: Penrose 1979, Albert 2000 (EVIDENCE §4) |
| PM-2 | An open-boundary low-entropy supply on an infinite carrier, which `papers/Substratum.md:58` does not exclude; is H-PH its one-tick restriction? | `papers/Substratum.md:58` |
| PM-3 | SF-1's macrostate reformulation: Haar typicality given a low-entropy macrostate at one tick | §5 SF-1 |
| PM-4 | The observed thermodynamic arrow, whose direction "rests on a low-entropy or product boundary condition" | `papers/Substratum.md:58`, `:407` |

**Independence test (fixed now).** A candidate is independent of the record target only if all four conditions hold:
- **I-1.** Its statement names no W, H, R, record, memory, readiness for recording, or outcome of this unit.
- **I-2.** Its premises are on `main` or in cited literature, with their status stated.
- **I-3.** Replacing the record target by the empty target leaves its selection of H-PH, or of a class containing it, unchanged.
- **I-4.** Any selection it makes of the law's form (product, single tick) or of `p` is reached without reference to the record target.

**Candidate scores:**
- **INDEPENDENT-AND-LINKED:** independent, and a derivation in OI's own variables connects it to H-PH, or to a class containing it.
- **INDEPENDENT-UNLINKED:** independent, but no such derivation exists; plausibility only.
- **NOT-INDEPENDENT:** fails I-1 to I-4.
- **OPEN.**

**Level labels (fixed now):**
- **Mathematical:**
  - SUPPORTED if H-PH is consistent with every preserved result and enables a derivation in this unit beyond its own statement: a decided component or prediction, or a derived separation;
  - ABSENT if a preserved result is contradicted (R-d);
  - OPEN otherwise.
- **Physical:**
  - SUPPORTED if some candidate is INDEPENDENT-AND-LINKED;
  - PROVISIONAL if the best is INDEPENDENT-UNLINKED;
  - ABSENT if every candidate is NOT-INDEPENDENT;
  - OPEN otherwise.
  
  A mathematical SUPPORTED never raises the physical label.
- **Empirical:**
  - SUPPORTED needs an observation or experiment supporting H-PH or a distinctive prediction, through an observable derived in OI variables. No such observable is in this unit's scope, and B and A2S are model-internal. So SUPPORTED is not reachable here.
  - Reachable labels are ABSENT (no supporting observation identified) and OPEN (a candidate observation identified but not linked).
  - An independent prediction is never scored as empirical support.

**Binding.** No physical-level claim may cite the need for records. A motivation counts as independent only if it is stated without reference to W, H, R or any record outcome (I-1).

**Headline.** The three levels are printed with every §8 line, as "support: mathematical [label]; physical [label]; empirical [label]". Q-PM does not gate any line.

## 5. The single-framework question (open)

**The question.** Is there one probabilistic framework whose stationary sector gives BSM-1's Haar typicality, and whose non-stationary sector supplies H-PH's resource? This is not a premise, and the headline does not depend on it.

**Candidates.**
- **SF-1: one law plus one macrostate.** Haar at `t = 0`, conditioned on `E_n`: the frequency of ones over both slices on `Λ_n = {−n, …, n}³`, centred at the origin, lies within `δ_n = |Λ_n|^{−1/4}` of `p`. Two questions:
  - (a) Do the laws on fixed windows converge to H-PH(2, p) as `n → ∞`? This is equivalence of ensembles [O], to be confirmed.
  - (b) Does the construction pass the target-independence tests? TI-1 is applied to `E_n`, and TI-3 to the `n → ∞` local limit law. Haar conditioned on `E_n` is not translation-invariant at finite `n`.
  
  Scoring:
  - YES if (a) and (b) hold;
  - NO if either fails;
  - CONDITIONAL if (b) holds and (a) rests on an unconfirmed external input;
  - OPEN otherwise.
  
  A YES is a reformulation, not an elimination.
- **SF-2: a stationary history with a selected fluctuation location.** Haar on the trajectory, conditioned on a location; does any location selection pass TI-3 and reproduce H-PH locally? Scored YES, NO or OPEN.
- **SF-3: H-PH's own late-time sector.** At T only CONDITIONAL-ON-P8 or OPEN. At G, NO (diagnostic).
- **SF-4: observer-existence conditioning.** Reported separately; not scored.

**Labels**, computed over SF-1 and SF-2, with SF-3 and SF-4 printed alongside:
- FOUND: SF-1 or SF-2 is YES;
- CONDITIONAL: neither is YES, and at least one is CONDITIONAL;
- NONE-AMONG-SF-1-SF-2: both are NO;
- OPEN: otherwise.

All four labels are reachable.

## 6. Weakening, derivation and elimination (pointers only)

- **From A3.** Gated by P8.
- **From IL-3 transport.** A relocation.
- **From observer formation.** Needs a target-independent statement.
- **Through SF-1.** A reformulation.
- **Weakening the law's form.**
  - E1 needs full support.
  - P1 needs independence at one tick.
  - Prop. W2 needs a product law at `t_w = 0`.
  
  A weaker class is a separate unit.

## 7. Controls (each failure is VOID; evaluated before any verdict)

| ID | Object | Known answer |
|---|---|---|
| C1–C7 | As RECFORM-1 PLAN §6 | As recorded there; re-derived |
| CP-* | E1, P1, C5, H0, star-family failures, S1⇐/T4, label (ii), Main:768, Lemma R, Decision N, RECFORM-1 classifications | Each preserved per §3.1 |
| C-STAR | The star protocol as rescored within RECFORM-2 | MARKER-ONLY: the XOR decoders' `Rdy_K` is RECFORM-1's `Rdy′` without the `Z` conditions, and W3 fails for it by the bound `(1−p)^{6m}2^{−30m} > 2^{−36m}`. Also AT-START. A definitional check of the labels; RECFORM-1's classification of the star write is unchanged |
| C-TI | H-PH laws; a target-prepared law | H-PH passes TI-1 to TI-3; the prepared law gives clause 0 (TI-4) |
| IC-B | H-PH(2) at G | `µ_t(a_0 = 0) = (1+ε²)/2` for all `t` [plan derivation; A3-READ S3] |
| C-ROUTE | §8 applied to a synthetic table in which H is NOT-ACHIEVED for every protocol at every value | Line 2, not VOID |
| C-PM | The independence test applied to a deliberately non-independent motivation ("low entropy is needed so that records form") | NOT-INDEPENDENT, by I-1 |

## 8. Decision rule (first match; every component's status and the three support levels always reported)

A **positive** is a (class, value, protocol) with W, H and R ACHIEVED at the robust grade on one protocol. A line whose condition depends on an OPEN item, neither met nor excluded, stops at line 7.

1. **VOID** if a control fails.
2. **NO-RECORD-UNDER-H-PH** if, for every class, every value and every protocol, some one of W, H, R is NOT-ACHIEVED. Text: "under H-PH no persistent, physically accessible record forms at the robust grade over Π; components achieved: [per class]; first failing component: [W/H/R]; resource label [P]; support: mathematical [ ]; physical [ ]; empirical [ ]". This is a scientific outcome (R-a), never VOID.
3. **NO-QUALIFYING-RECORD** if positives exist and none is qualifying. Text names the labels carried, under the owner's decision to retain both (#914 c.7278823197) (R-b), plus the support levels.
4. **PARAMETER-SPECIFIC-RECORD** if qualifying positives exist but no class has them at every value (R-c), plus the support levels.
5. **RECORD-UNDER-H-PH** if some class has qualifying positives at every value. Text: "under H-PH ([class]) a persistent, physically accessible record forms at the robust grade at every value; resource [P]; persistence [class]; renewal [status]; support: mathematical [ ]; physical [ ]; empirical [ ]; relocation class, not sourced, not empirically validated; adoption subject to owner decision". The Layer-0 leg is scored for the class that fired:
   - **5a LAYER-0-SUPPORTED (model-internal):** A2S is AWAY and no prediction is decided against.
   - **5b LAYER-0-FAILS:** A2S is decided against, and B is not HOLDS-CONDITIONAL-ON-P8, or is not stated.
   - **5c LAYER-0-SPLIT-CONDITIONAL:** A2S is decided against, and B is HOLDS-CONDITIONAL-ON-P8.
   - **5d LAYER-0-CONDITIONAL:** A2S is OPEN, and B is HOLDS-CONDITIONAL-ON-P8.
   - **5e LAYER-0-OPEN:** otherwise.
   
   None of 5a to 5e is empirical support.
6. (Reserved.)
7. **INCONCLUSIVE**, naming the first OPEN item and its class, with every decided component listed, plus the support levels.

**Always reported:** Q-PM per candidate and per level; Q-B and Q-A2S with the §3.3 classification; Q-SF; the A3 state (row B); the skepticism passes; the weakening pointers.

**Reachability.**

| Line | Fires when |
|---|---|
| 1 | A known answer is not reproduced |
| 2 | For every protocol at every value, some one of W, H, R is shown NOT-ACHIEVED |
| 3 | All positives carry a label |
| 4 | Qualifying positives at some values only |
| 5a | A2S AWAY |
| 5b | A2S against; B OPEN or not stated |
| 5c | A2S against; B conditional |
| 5d | A2S OPEN; B conditional |
| 5e | A2S OPEN; B OPEN or not stated |
| 7 | A needed item exceeds §11's limit, or needs a premise outside §§1–2 |

*Note.* For H-PH(2), B is expected to score HOLDS-CONDITIONAL-ON-P8. So 5b and 5e are effectively reachable only through H-PH(3), unless review rejects the route P8 ⇒ B.

## 9. Disclosure of what is known in advance

- **The star write under RECFORM-2's scoring.** Rescored within RECFORM-2, the star protocol carries both labels (C-STAR) and does not qualify. RECFORM-1's classification of it is unchanged. With both labels retained, line 5 needs a write at `t_w ≥ 1` whose consumption its decoders read.
- **AT-START's boundary** was chosen with the star write known. MARKER-ONLY is motivated by the same finding.
- **MARKER-ONLY's bias.** Its existential form biases outcomes toward NO-QUALIFYING-RECORD: any decoder pair that ignores weakly informative coordinates and still meets the grade can trigger the label. The owner retained the label knowing this.
- **B for H-PH(2).** P8 ⇒ B-strong is in hand (§3.2). B scores HOLDS-CONDITIONAL-ON-P8 unless review rejects that route, and is OPEN only then. It reaches at most 5c or 5d.
- **B against H-A3** is derived, conditional on P8. A2S against H-A3 is the only unconditional derived separation.
- **SF-3 at T** is CONDITIONAL-ON-P8 or OPEN. At G it is NO.
- **Q-PM.**
  - The empirical level is expected to be ABSENT or OPEN; SUPPORTED is not reachable in this unit.
  - The physical level is at most PROVISIONAL unless a derivation in OI variables links a candidate to H-PH. No such derivation exists on `main` (EVIDENCE §5).
  - The mathematical level is ABSENT only through R-d.
- **No expectation is held** about H, R, A2S at T, SF-1, SF-2, or the independence scores of PM-1 to PM-4.
- These disclosures are not evidence (§A.22).

## 10. Stages and stop

1. **Stage 0.** Plan reviewed and accepted. Owner approval of rev 1.2 and decisions D-1 and D-2 are recorded (#914 c.7278823197). Execution still needs owner authorization and a designated writer.
2. **Stage 1.** Controls; then Q-PM; then Q-W, Q-H, Q-R, Q-P, Q-N, Q-B, Q-A2S, Q-5 and Q-SF, in that order; then §8.

**Stop** at the first of:
- VOID;
- a needed premise outside §§1–2, which makes the result INCONCLUSIVE;
- every question scored;
- the review budget exhausted: one argument and at most two report reviews.

## 11. Size and evidence layer

- The argument is at most about 15 pages. Any question needing more than about 2 pages for one class is OPEN, with the step named.
- Every step is labelled: kernel-checked, exact algebra, paper derivation, numerical, or conjecture. The whole report is a model-written paper derivation awaiting independent non-author review.
- Literature is marked "confirmed online" or "cited from memory".

## 12. What the unit does not establish, and what depends on H-PH

**Not established:**
- H-PH as part of OI, or as empirically validated.
- Physical or empirical support beyond the Q-PM labels:
  - a motivation is not a justification;
  - an independent prediction is not empirical confirmation;
  - mathematical consistency is not physical justification.
- A sourced record or any operational realization. O-ACC stays UNSOURCED / NOT PASSED, and O-INS stays blocked.
- An explanation of the start (#1112 unchanged), or production of readiness by the dynamics.
- A reusable mechanism without RENEW-∞.
- A single framework, unless Q-SF finds one; even then the condition is a posit.
- Anything about A3, P8 or BSM-2 beyond the stated conditionals.
- Anything outside `𝓗`, T and G, or the noise model `N`.
- Anything quantum.
- Any reclassification of RECFORM-1's results.

**Dependence ("Introduce, then challenge").**
- **Results that depend on H-PH:** every positive at lines 3–5, Q-B, Q-A2S, and SF-1's local identification.
- **Sufficiency:** lines 2–5.
- **Necessity:** not decided.
- **Derivability:** Q-PM (physical level), Q-SF and §6.
- **Eliminability:** §6 pointers.

## 13. Invariant to checkpoint (§A.41)

| Invariant | Checkpoint |
|---|---|
| H-PH is a law only | §1; the reviewer checks that no component is assumed |
| Rule unchanged | Substitutions checked against `papers/SM.md:296`, `:298` |
| W3 unchanged; labels are candidate criteria retained by the owner | W3 diffed against RECFORM-1 §2; §2 cites #914 c.7278823197 |
| Owner record for D-1/D-2 cited | #914 c.7278823197 is cited (2026-11-30T12:42:58Z) |
| No retrospective reclassification | RECFORM-1 classifications quoted unchanged; C-STAR scoped to RECFORM-2 |
| Labels fixed before any result | The plan commit precedes argument commits; C-STAR is reproduced |
| Q-PM scored before any record result | Report order: Q-PM precedes Q-W |
| No physical-level claim cites records | I-1 applied to each candidate; C-PM reproduced |
| Support levels printed with every line | Line texts |
| Prediction is not confirmation; consistency is not justification | Empirical label never SUPPORTED from B or A2S; physical label never raised by the mathematical level |
| Parameter range and tick set fixed | §1 and §3.2 diffed between plan and report |
| Preserved results intact | CP-* precede every verdict |
| B independent of P1 | IC-B |
| A2S independent of C5 | The §3.2 argument, checked by the reviewer (not a control) |
| Separations classified | §3.3 table reproduced |
| P8 territory not entered | B and SF-3 at T reported only as CONDITIONAL-ON-P8 or OPEN |
| NO-RECORD reachable, not VOID | C-ROUTE |
| Q-SF labels reachable; SF-1 scoring fixed | §5 |
| Skepticism on favourable branches | §4.1 pass recorded beside each |
| Relocation never sourced | Line texts; origin labels |
| No computation, Lean, P8 or BSM-2 | Branch diff: paper files only |
| No off-`main` proof imported | §A.42 item 8 table |

## 14. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| RECFORM-1 rev 1 at `9ee5726e` | Criteria, preserved results, known answers | Support off `main`; a gap until it lands, with or before RECFORM-2 |
| #914 c.7278145390, c.7277927374, c.7278518855, c.7278823197; #1245 c.7276768866, c.7277618675 | Authority, requirements, D-1/D-2, Decision N, W3 guidance | Provenance of authority |
| Reviews of rev 0 at `92e6afbd` and rev 1 at `6d451cae` | Changes from rev 1 onward | Provenance |
| Literature (EVIDENCE §4) | Context; SF-1 and PM-1 inputs | External; provenance until confirmed |
