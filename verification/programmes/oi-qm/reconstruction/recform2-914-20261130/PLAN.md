# RECFORM-2 under #914: H-PH, a named candidate posit for persistent, physically accessible records, plan (rev 0)

**Standing.**
- Bounded plan, paper-only. Model-written by the drafting agent. This plan authorizes nothing, adopts nothing and establishes nothing.
- Authorization to plan: owner `amaybaum`, 2026-11-30, #914 c.7278145390 (quoted in EVIDENCE Standing). Adoption of H-PH into OI and execution each need separate owner approval.
- Prepared under AGENTS.md §A.29 as amended at `77ae508d`, including "Introduce, then challenge".
- Base: `main` at `77ae508d`. Inputs: EVIDENCE.md beside this plan; RECFORM-1 rev 1 at `9ee5726e` (off `main`).
- Proposed location: `verification/programmes/oi-qm/reconstruction/recform2-914-20261130/`, branch `research/recform2-914-20261130`.
- Constraints:
  - no computation, enumeration, simulation or Lean;
  - no manuscript, census, registry or Issue edit;
  - P8 and BSM-2 are not started;
  - R6 stays out of scope;
  - W3 is unchanged.

**Goal link (§A.47).**
- **Ranking.** The owner's ranking of 2026-11-30 (#914 c.7278145390) puts RECFORM-2 first, under #914 (Foundational).
- **What the unit decides.** It decides, for the closed list of initial laws H-PH admits and a parameter range fixed now:
  - whether a persistent, physically accessible record (write, hold and read on one protocol) forms under the unchanged native rule;
  - whether H-PH's two model-internal predictions hold in a form independent of P1 and C5;
  - which competing hypotheses those predictions separate H-PH from;
  - the status of the single-framework question.
- **What it serves.** O-ACC's missing producer (O-ACC H6), O-INS, #1363's readiness question, and AW-PASS-1 for #1059.
- The expected outcome is disclosed in §9 and is not part of the goal.

## 0. Scope

- **H-PH is a resource, not a result.** It is a statement about an initial law only. It stipulates no write, hold or read. Whether those occur is what the unit decides.
- **The target is a persistent, physically accessible record.** That is W ∧ H ∧ R at the robust grade, on one protocol:
  - H with `τ_g ≥ 3` and the source's two-slice state at baseline at some tick in `[3, τ_g]`;
  - R with Rd1–Rd4, where Rd3 requires the read to pass through the register;
  - reading at some `τ ≤ τ_g`.
  
  Storage (W alone, or W ∧ H) is reported but is not the target.
- **Failure is an admissible outcome.** A verdict that no persistent accessible record forms under H-PH is a scientific result. It is reachable (§8 line 2) and is never routed to VOID.
- **Three levels.** As in RECFORM-1 §0: mathematical possibility and admission by rule are decided here; operational realization is not. O-ACC stays UNSOURCED / NOT PASSED whatever the outcome.
- **Status of every result under H-PH.** Conditional on H-PH, a named candidate posit of relocation class. Never sourced. Never empirically validated. Never presented as derived (§A.29, "Never present an assumed result as an independently derived result").

## 1. The H-PH statement (fixed now)

**H-PH.** The state of the substratum at the single tick `t = 0` has law `µ₀ ∈ 𝓗`, where `𝓗` is the following closed list:
- **H-PH(2, p):** IL-2 of RECFORM-1: product Bernoulli(`p`) on both slices at every site, `p ∈ Π₂ := (0,1) ∖ {1/2}`.
- **H-PH(3, p₁, p₂):** IL-3 of RECFORM-1: product Bernoulli(`p₁`) on `{n₁ < 0}` and Bernoulli(`p₂`) on `{n₁ ≥ 0}`, both slices, `(p₁, p₂) ∈ Π₃ := {(p₁, p₂) ∈ (0,1)² : p₁ ≠ p₂}`, with the interface fixed through the origin along `e₁`.

The law at every other tick is `µ_t = φ^t_* µ₀`, `t ∈ ℤ`, under the unchanged rule `φ(X, Y) = (Y, AY − X)` (`papers/SM.md:296`, `:298`). There is one start tick for all protocols.

**Its resource.** H-PH supplies readiness: `D_0(W) = 2|W|(1 − h(p)) > 0` for every finite window under H-PH(2, p), and the analogous sum under H-PH(3). This is a consequence of the law, not a stipulation. How much of it any protocol can use is decided by the P, W, H and R scoring.

**Status label.** Named candidate posit (Layer-0, measure selection; §A.29). Relocation class, never sourced, not adopted, not empirically validated. Results that depend on it are listed in §12.

**How H-PH differs from C2's exclusion.** C2 excludes laws defined through a protocol window, function or tick (RECFORM-1 TI-1, TI-3).
- H-PH's laws are translation-invariant (H-PH(2)) or invariant under translations orthogonal to `e₁` with an interface fixed now (H-PH(3)).
- They are fixed before any protocol, and the protocol windows are placed afterwards. H-PH passes TI-1 to TI-4.
- One residue is recorded and handled by a label, not by exclusion. At write tick `t_w = 0`, every conditional score given `Rdy` is the start law conditioned on a cylinder of the register and exhaust. That is C2's prepared start, up to W0's excess. Positives at `t_w = 0` carry the label AT-START (§2).

**How H-PH relates to the R1 guard.** The guard (RECFORM-1 PLAN Standing) forbids replacing readiness assumptions with an unexplained nonequilibrium initial condition. It requires that records appearing only under such a condition be recorded as relocation.
- H-PH is the explicit, named form of that relocation, introduced under "Introduce, then challenge" with a stated status and an elimination route (§6).
- The guard stays binding. No RECFORM-2 text may describe the resource as produced by the dynamics, as explained, or as sourced. Every positive is reported as relocation.

## 2. Objects and criteria

- **Unchanged from RECFORM-1 PLAN §§1–2 at `9ee5726e`:**
  - the carrier, tuples T and G, the protocol class, non-degeneracy, grades and baselines;
  - W0–W3, with **W3 exactly as preregistered**;
  - P and its origin labels;
  - H and the persistence classes;
  - R with Rd1–Rd4;
  - N (RENEW-2, RENEW-∞);
  - the rule that a correlation scores nothing.
- **Grade.** The robust grade is the target. Exact grade is excluded by E1 and is not re-scored.

**Two labels (diagnostic for components; used only in §3.3 and §8).** These do not change W3 or any component criterion. Component verdicts are scored and reported with and without them.
- **MARKER-ONLY.** For a protocol, let `K` be the coordinates of the `W` two-slice state at `t_w` on which the composite decoder output depends, as a function of the configuration at `t_w`. The composite decoder output is the pair (register-half decoder of `x(t_w+1)|R_M`, source-half decoder of `x(t_w+1)|R_S`). Let `Rdy_K` be the projection of `Rdy` onto `K`: the event that some configuration agreeing on `K` is ready. A positive is MARKER-ONLY if W3's consumption inequality holds for `Rdy` and fails for `Rdy_K`.
  - *Justification, independent of any result:* the owner safeguard of RECFORM-1 separates producing a resource from writing. Consumption certified only by coordinates that do not affect the write shows no use of the resource by the write.
  - *Disclosure:* the label is motivated by RECFORM-1's finding. It is defined for every protocol. It is known in advance to classify the star write of Prop. W2 as MARKER-ONLY (control C-STAR).
  - It is not a replacement consumption criterion; no replacement is proposed.
- **AT-START.** A positive with `t_w = 0`.
  - *Justification:* the R1 guard's "A specially prepared recording state … is not a success", applied to the residue identified in §1.
  - *Disclosure:* known in advance to classify the star write as AT-START.

A positive that is neither MARKER-ONLY nor AT-START is **qualifying**.

**Owner decision points before execution.**
- **D-1:** keep or strike MARKER-ONLY from the qualifying definition.
- **D-2:** keep or strike AT-START.

The rule texts of §8 are fixed now for each choice. A struck label is still reported per positive.

## 3. The Layer-0 test

### 3.1 Results preserved (each becomes a control, §7)

| Result | Source | What preservation means |
|---|---|---|
| E1 | RECFORM-1 §4 | No exact two-sided copy is claimed under any H-PH law |
| P1 at its scope | RECFORM-1 §5 | No PRODUCED label along an H-PH(2) trajectory with `t = 0` as start; IL-3 and the alternative IL-4 reading stay open as in RECFORM-1 |
| C5 | RECFORM-1 §1 | Every positive's mirrored protocol scores identically |
| Lemma H0 | RECFORM-1 §6 | No H positive with `τ_g ≤ 2` |
| O-ACC2 S1⇐ and T4 | `o-acc2-914-20261130/REPORT.md:60-87`, `:113-125` | Haar and the noise-selected law give no record |
| BSM-1 label (ii) | `born-sel-measure-1059-20261130/REPORT.md:34-41` | No RECFORM-2 statement claims that the dynamics or H-PH selects a stationary law |
| Decision N | #1245 c.7276768866 | No E3 reading is used |

### 3.2 Independent predictions

Each prediction is stated in a form that is not a consequence of the preserved results. A control shows a model in which the preserved result holds and the prediction fails. Each names the competing hypotheses it separates H-PH from.

**Competing hypotheses (fixed now; none adopted):**
- **H-SUP:** maintained readiness supply. Examples: a gradient, or an incoming low-entropy flux from spatial infinity (`papers/Substratum.md:58`).
- **H-ARR:** a global one-directional arrow, from a time-asymmetric supply or a one-sided boundary with asymmetric content.
- **H-A3:** readiness supplied by a stationary non-Haar A3 limit.
- **H-FLUC:** a stationary Haar history with spontaneous low-entropy fluctuations (Boltzmann).

**B, the record budget.**
- *Statement.* Under H-PH(2, p) at T, for every cylinder event `E` and every arithmetic progression of ticks `t_c = t_w + (c−1) T_c`, the Cesàro mean of the excess `e_c = µ_{t_c}(E) − Haar(E)` tends to 0 (B-strong). The weaker form B-weak is `liminf_c e_c ≤ 0`.
- *Reading.* Readiness at a fixed window is a non-renewable stock: repeated cycles cannot draw a uniform excess from the dynamics alone.
- *Why it is not P1.* P1 bounds `D_t(W)` by `D_0(W)` at each `t`. It is compatible with the excess staying at its initial value forever. At G, P1 holds and B-weak fails: the mover cylinder `{a_0 = 0}` has `µ_t = (1+ε²)/2` for every `t` [plan derivation, from `a_z(t) = a_{z−t}(0)`; control IC-B].
- *What it separates.*
  - H-PH from H-SUP and from H-A3, both of which predict a uniform excess at a fixed window indefinitely.
  - It does not separate H-PH from H-FLUC, whose excess is always 0. That separation is W0's and §5's.
- *Expected route at T, disclosed.* P8 with Pivato–Yassawi II Theorem 3 would give Cesàro convergence to Haar, hence B-strong. The plan derivation: a density-one set meets every positive-density progression in a relatively density-one set. P8 is not started, so B at T is expected to be scored HOLDS-CONDITIONAL-ON-P8 or OPEN. A proof of B at T by another route is in scope only within §11's size limit.
- *Outcomes:* HOLDS, HOLDS-CONDITIONAL-ON-P8, FAILS, OPEN.

**A2S, the two-sided arrow.**
- *Statement.* For a tick `t`, let `𝒞(t)` be the set of (class, parameter, component, grade) for which some forward protocol with write tick `t` achieves the component. The question compares `𝒞(t)` with `𝒞(−t)` for `t ∈ {1, 2, 3}` (fixed now). Outcomes:
  - AWAY: `𝒞(t) ⊇ 𝒞(−t)` for each `t`, strictly for some `t`. Records point toward the start on each side.
  - SYMMETRIC: equality for each `t`.
  - TOWARD: the reverse inclusion, strict for some `t`.
  - MIXED: none of the above.
  - OPEN.
- *Why it is not C5.* C5 equates forward-at-`t` with backward-at-`−t` under `µ_{−t} = R_*µ_t`. A2S compares forward-at-`t` with forward-at-`−t`, equivalently forward with backward under the same `µ_t`, which C5 does not relate. The α = 0 member of the same rule family, `x(t+1) = −x(t−1)`, satisfies `RφR = φ⁻¹`. Under an R-invariant product start its law is invariant, so it gives SYMMETRIC (control IC-A).
- *What it separates.*
  - H-PH (AWAY expected if records form at all) from H-ARR (one direction on both sides) and from H-A3 (stationary, SYMMETRIC).
  - It does not separate H-PH from H-FLUC, whose arrows also point away from each fluctuation minimum (Carroll–Chen; Barbour–Koslowski–Mercati, cited from memory as context).
  - Within OI's bijective dynamics, H-PH and a one-sided start at `t = 0` define the same law, so A2S cannot separate them; that is recorded, not argued.
- *Scope.* A2S is scored on the qualifying components available at those ticks. If no component is achieved at any of them, A2S is OPEN.

### 3.3 Rejection criteria (fixed now)

H-PH is **rejected as a record source** if any of the following holds:
- **R-a.** For every class and parameter value in `Π₂ ∪ Π₃`, no protocol achieves W ∧ H ∧ R at the robust grade (§8 line 2).
- **R-b.** Positives exist, but none is qualifying (§8 line 3, under the owner's D-1 and D-2 choices).
- **R-c.** Qualifying positives exist, but no class has them at every parameter value: the tuning test fails (§8 line 4). A restriction of H-PH to a parameter subrange is a new variant. It needs an independent justification stated before its outcome, and it is not adopted here.
- **R-d.** A preserved result of §3.1 is contradicted. The run is then VOID, and the contradiction is reported as a finding about one of the two documents.

H-PH **fails the independent-prediction leg** of the Layer-0 test if both B and A2S are decided against it: B FAILS, and A2S is SYMMETRIC, TOWARD or MIXED. The leg is OPEN while neither is decided.

### 3.4 Variants rejected now because they could fit any outcome

- `p` fitted after the outcome, or a parameter subrange chosen after the outcome.
- A start law or start tick chosen per protocol: preparation, failing TI-1 and TI-3.
- Site-dependent Bernoulli parameters, interfaces placed per protocol, or mixtures with free weights.
- A start conditioned on observer existence or on record cylinders (H-OBS-FORM; RECFORM-1 C2). Excluded until it can be stated independently of its target (#914 c.7278145390, row T4).
- Budget or arrow statements reshaped after scoring: the tick set, the excess functional and the outcome labels are fixed above.

## 4. Decision questions

All at T, robust grade, over `Π₂ ∪ Π₃`. G is reported separately and gates nothing.

| ID | Question | Note |
|---|---|---|
| Q-W | W at every value, including the middle range `(p*, 1 − p*) ∖ {1/2}` left open by RECFORM-1, and at write ticks `t_w ≥ 1` | H and R presuppose W. Each positive carries the MARKER-ONLY and AT-START labels |
| Q-H | H: `τ_g ≥ 3`, with the source's two-slice state at baseline at some tick in `[3, τ_g]`; persistence class as a function of register size | Lemma H0 makes `τ = 3` the first possible tick |
| Q-R | R: Rd1–Rd4 at some `τ ≤ τ_g` on the same protocol as W and H | Rd3 is the accessibility condition |
| Q-P | P's label at every positive (INHERITED, ABSENT, PRODUCED or MAINTAINED); PRODUCED along H-PH(3) as transport, with the RECFORM-1 caveat | P1 excludes PRODUCED along H-PH(2) |
| Q-N | RENEW-2 and RENEW-∞, only where W ∧ H ∧ R holds | Otherwise not scored |
| Q-B | B (§3.2) | |
| Q-A2S | A2S (§3.2) | |
| Q-SF | The single-framework question (§5) | Does not gate the headline |
| Q-5 | Noise fate under `N_ν` of any positive, as RECFORM-1 R5 | "Reliable" is printed only with this verdict |

Per-parameter results are reported separately from tuning-test verdicts, in the format of RECFORM-1 §8a and §8b.

## 5. The single-framework question (open; every outcome reachable)

**Question.** Is there one probabilistic framework whose stationary sector gives the typicality law (BSM-1's Haar on S-inf), and whose non-stationary sector supplies H-PH's resource?

This is a question, not a premise. Neither a yes nor a no is assumed, and the headline does not depend on it.

**Closed list of candidates (fixed now), each scored YES, NO, CONDITIONAL or OPEN:**
- **SF-1, one law plus one macrostate condition.** Haar at `t = 0`, conditioned on a target-independent macrostate: the empirical frequency of ones in the two-slice state on a box `Λ_n` lies within `δ_n` of `p`, with `δ_n → 0` slowly, so that the event has positive probability. Questions:
  - (a) Do the local laws on fixed windows inside `Λ_n` converge to H-PH(2, p) as `n → ∞`? This is equivalence of ensembles [O], to be confirmed.
  - (b) Does the conditioning event pass TI-1 and TI-3?
  - (c) What does SF-1 relocate? The posit moves to the choice of macrostate condition.
  
  YES makes H-PH a consequence of one stationary law plus one conditioning event. That is a reformulation of the posit, not an elimination.
- **SF-2, stationary history with fluctuations (H-FLUC).** Haar on the whole trajectory, unconditioned. Under RECFORM's W0, Haar gives no write (C1). So SF-2 can supply records only through conditioning on a fluctuation's location, which is SF-1 with a selected location. The question is whether the location selection passes TI-3.
- **SF-3, one non-stationary law whose late-time sector is typicality.** H-PH's own trajectory: is its Cesàro limit at T product Haar?
  - This is P8's question; the answer is CONDITIONAL-ON-P8 unless decided otherwise within §11's limit.
  - At G the answer is NO: no Cesàro limit point is Haar (A3-READ S3). Disclosed.
- **SF-4, conditioning a single law on observer existence.** Pointer only; not statable independently of its target now (row T4). Scored OPEN.

**Outcome labels for Q-SF:**
- SINGLE-FRAMEWORK-FOUND (some candidate YES);
- SINGLE-FRAMEWORK-CONDITIONAL (best is CONDITIONAL);
- NO-SINGLE-FRAMEWORK-IN-LIST (all NO);
- OPEN.

A positive answer bears on AW-PASS-1, which the owner directs not to assume. It changes no BSM-1 label.

## 6. Weakening, derivation and elimination (pointers only; no argument in this unit)

- **From A3 (H-A3).** If the A3 limit at T is non-Haar, it could supply readiness without a start posit. This is gated by P8 (queued, not started); if P8 holds, H-A3 is rejected.
- **From IL-3 transport.** Readiness carried across an interface. The interface is itself a posit, so this route relocates rather than derives.
- **From observer formation** (BSM-1 mechanism (b); H-OBS-FORM). Needs a target-independent statement first.
- **Reformulation through SF-1.** Replaces H-PH by a macrostate condition on Haar. Whether that is a weaker posit is a question for the Layer-0 criterion of "most basic", fixed by the owner before it is used.
- **Weakening the law's form.** Which of the product form, translation invariance and full support each result needs:
  - E1 needs full support;
  - P1 needs independence at one tick;
  - Prop. W2 needs a product law at `t_w = 0`.
  
  A weaker H-PH class is a separate unit.

## 7. Controls (each failure gives VOID; evaluated before any verdict)

| ID | Object | Known answer and its source |
|---|---|---|
| C1–C7 | As RECFORM-1 PLAN §6 at `9ee5726e` | As recorded there; re-derived |
| CP-E1 | Any claimed positive | Robust grade only (E1) |
| CP-P1 | P labels along H-PH(2) | No PRODUCED (P1) |
| CP-C5 | Each positive | Its mirrored protocol scores identically (`RφR = φ⁻¹`, substitution) |
| CP-H0 | Each H positive | `τ_g ≥ 3` (H0) |
| CP-S1 | Haar, the N-law | No record (O-ACC2 S1⇐, T4; RECFORM C1) |
| CP-BSM | All statements | No selection claim; label (ii) unchanged |
| CP-N | All statements | No E3 reading |
| C-STAR | Prop. W2's star write | W ACHIEVED at `|1−2p| ≥ y*`; MARKER-ONLY; AT-START (RECFORM-1 §4) |
| C-TI | H-PH laws; a target-prepared law | H-PH passes TI-1 to TI-4; the prepared law gives clause 0, TARGET-PREPARED |
| IC-B | IL-2 at G | `µ_t(a_0 = 0) = (1+ε²)/2` for all `t`, so B-weak fails while P1 holds [plan derivation; A3-READ S3] |
| IC-A | The α = 0 rule, R-invariant product start | Invariant law, so A2S is SYMMETRIC while C5 holds [plan derivation] |
| C-ROUTE | The rule of §8 applied to a synthetic table in which H is NOT-ACHIEVED for every protocol at every value | Output is line 2, NO-RECORD-UNDER-H-PH, not VOID (rule-application check) |

## 8. Decision rule (first matching line; every component's status reported in every case)

Notation:
- A **positive** is a (class, value, protocol) with W, H and R ACHIEVED at the robust grade on one protocol.
- **Qualifying** is as fixed in §2, under the owner's D-1 and D-2 choices.
- A line whose condition depends on an OPEN item that is neither met nor excluded stops the rule at line 7, which names that item.

1. **VOID** if a control of §7 fails.
2. **NO-RECORD-UNDER-H-PH** if, for every class and every value, no positive exists: some component is NOT-ACHIEVED for every protocol. Text: "under H-PH no persistent, physically accessible record forms at the robust grade over Π; components achieved: [list per class]; first failing component: [W/H/R]; resource label [P]". This is a scientific outcome. H-PH is rejected as a record source (R-a). It is not VOID.
3. **NO-QUALIFYING-RECORD** if positives exist but none is qualifying. Text names the labels carried (MARKER-ONLY, AT-START or both) and states that H-PH is rejected as a record source under the owner's D-1/D-2 choice (R-b). With both labels struck, this line cannot fire.
4. **PARAMETER-SPECIFIC-RECORD** if qualifying positives exist but no class has them at every value. Text lists the values. No restricted variant is adopted (R-c).
5. **RECORD-UNDER-H-PH** if some class has qualifying positives at every value. Text: "under H-PH ([class]) a persistent, physically accessible record forms at the robust grade at every value; resource [P label]; persistence [class]; renewal [status]; relocation class, not sourced, not empirically validated; adoption subject to owner decision". It is followed by the Layer-0 leg:
   - 5a. **LAYER-0-SUPPORTED (model-internal)** if B or A2S is decided in H-PH's favour (B HOLDS or HOLDS-CONDITIONAL-ON-P8, with the condition printed; A2S AWAY), naming the competitors it separates;
   - 5b. **LAYER-0-FAILS** if both are decided against;
   - 5c. **LAYER-0-OPEN** otherwise.
6. (Reserved; no further positive line.)
7. **INCONCLUSIVE** otherwise, naming the first OPEN item and its class, with every decided component listed.

**Always reported, whatever line fires:**
- Q-B and Q-A2S outcomes, with the competitors each separates;
- Q-SF per candidate;
- the A3 state (row B unless P8 is decided elsewhere);
- the weakening pointers.

**Reachability.**

| Line | Fires when |
|---|---|
| 1 | A known answer is not reproduced |
| 2 | H or R (or W) is shown NOT-ACHIEVED for every protocol at every value |
| 3 | All positives are MARKER-ONLY or AT-START |
| 4 | Qualifying positives at some values only |
| 5 | Qualifying positives at every value of a class |
| 7 | A needed item exceeds §11's limit, or needs a premise outside §§1–2 |

## 9. Disclosure of what is known in advance

- C-STAR: the only positive write so far is AT-START and MARKER-ONLY, so it does not qualify under either label. With both labels kept, line 5 needs a write at `t_w ≥ 1` whose consumption is read by its decoders.
- IC-B and SF-3 at G are decided in advance (FAILS and NO respectively). They show only that B and SF-3 are not automatic; neither is a verdict at T.
- B at T and SF-3 at T are expected to be CONDITIONAL-ON-P8 or OPEN, because P8 is not started.
- No expectation is held about H, R, A2S at T, or SF-1. Lemma H0 makes H harder than W; that is a structural fact, not an expectation.
- The disclosed expectations are not evidence (§A.22).

## 10. Stages and stop

1. **Stage 0:** independent non-author review of this plan. Then owner decisions D-1 and D-2. Then owner authorization of execution, with a designated writer.
2. **Stage 1, execution:** controls; then Q-W, Q-H, Q-R, Q-P, Q-N, Q-B, Q-A2S, Q-5, Q-SF, in that order. Then the rule of §8.

**Stop** at the first of:
- a failed control (VOID);
- a step needing a premise outside §§1–2 (recorded, not adopted; INCONCLUSIVE);
- every question scored;
- the review budget exhausted: one plan-review round after this one, one argument, at most two report reviews.

## 11. Size and evidence layer

- The argument is at most about 14 pages. A question needing more than about 2 pages of new argument for one class is OPEN, with the step named.
- Every step is labelled kernel-checked, exact algebra, paper derivation, numerical or conjecture. The whole report is a model-written paper derivation awaiting independent non-author review.
- Literature is marked "confirmed online" or "cited from memory".

## 12. What the unit does not establish

- H-PH as part of OI, or as empirically validated. Its predictions are model-internal.
- A sourced record, or any operational realization (O-ACC stays UNSOURCED / NOT PASSED; O-INS stays blocked).
- An explanation of the start (#1112 unchanged), or production of readiness by the dynamics.
- A reusable recording mechanism, unless RENEW-∞ is achieved together with W, H and R.
- A single probabilistic framework, unless Q-SF decides one. Even then the conditioning event is a posit.
- Anything about A3 beyond conditionals on P8; anything about P8 or BSM-2 themselves.
- Anything for laws outside `𝓗`, beyond T and G, or beyond the noise model `N`.
- Anything quantum.

**Results that will depend on H-PH**, listed per §A.29: every positive of §8 lines 4–5, B, A2S, and SF-1's local-law identification.

## 13. Invariant to checkpoint (§A.41)

| Invariant | Checkpoint |
|---|---|
| H-PH is a law only; it stipulates no write, hold or read | §1 text; the reviewer checks that no component is assumed |
| Rule, coefficients, carrier unchanged | Substitutions compared with `papers/SM.md:296`, `:298` |
| W3 unchanged; no replacement criterion | Diff of RECFORM-1 §2 W3 against the report's criteria section |
| MARKER-ONLY and AT-START fixed before any result | Plan commit precedes every argument commit; C-STAR reproduces the disclosed classification |
| Parameter range and tick set fixed | §1 `Π₂`, `Π₃` and §3.2 tick set diffed between plan and report |
| Preserved results intact | Controls CP-* in the report precede every verdict |
| Predictions independent of P1 and C5 | IC-B and IC-A reproduced |
| Competitors named per prediction | The report's Q-B and Q-A2S rows name them |
| NO-RECORD reachable and not VOID | C-ROUTE |
| Single-framework question open | Q-SF scored per candidate with all four labels available; no line depends on it |
| Relocation never reported as sourced | Line texts; origin labels in the component table |
| No computation, Lean, P8 or BSM-2 | Branch diff: paper files only |
| No off-`main` proof imported | The report's §A.42 item 8 table |

## 14. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| RECFORM-1 rev 1 at `9ee5726e` | Criteria, preserved results, known answers | Support off `main`: a gap until it lands, with or before RECFORM-2 |
| #914 c.7278145390, c.7277927374; #1245 c.7276768866, c.7277618675 | Authority, ranking, Decision N, W3 guidance | Provenance of authority |
| Coordinator-relayed owner requirements (2026-11-30) | §0, §8 | Provenance of authority; GitHub record to be cited at landing |
| Literature (EVIDENCE §4) | Context; SF-1 candidate input | External; provenance until confirmed |
