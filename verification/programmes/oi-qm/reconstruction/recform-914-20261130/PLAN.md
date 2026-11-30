# RECFORM under #914: nonequilibrium record formation, coordinated with A3-law, plan (rev 2)

**Standing.**
- Bounded plan, paper-only. Writer: Claude, as drafting agent.
- Rev 1 answers the independent plan review of rev 0 at `70dde941` (REVISE: RC-1 to RC-11, N1 to N9). `RESPONSE.md` of rev 1 maps each item to its change.
- Rev 2 answers the re-review of rev 1 at `1c1b3e4f`, which accepted rev 1 except three items: the read component (§1, §2 R), the renewal conditioning (§2 N) and the verbatim guard quote (Standing); and four nits: the bias disclosure (§8), the `μ(¬Rdy) = 0` convention (§2 P), routing row B (§5) and a declared window for W3 (§1, §2 W3). It also cites the GitHub record of the planning authorization (Standing). Nothing else changes. An independent non-author review accepts this exact plan before any argument.
- Authorization: owner `amaybaum`, 2026-11-30, relayed in the planning brief: "Prepare bounded plans for the E3-VOL correction, nonequilibrium record formation and targeted mathematical verification. Coordinate A3-law with record formation. This authorizes planning only, not scientific execution or manuscript changes." The GitHub record of this authorization is [#914 c.7275947983](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7275947983) (`amaybaum`, 2026-11-30T10:41:39Z). This plan authorizes nothing. Each stage of §9 needs its own recorded owner authorization and designated writer (§A.45 rule 3).
- Owner safeguard, owner `amaybaum`, 2026-11-30, coordinating conversation, verbatim: "Nonequilibrium record formation: Distinguish four separate achievements: producing a recording resource, writing information, retaining it reliably and reading it. Statistical correlations alone are insufficient. Resource renewal must also be addressed before claiming a reusable recording mechanism." Built in at §2 and §7.
- Guard, the R1 guard of the owner-accepted reassessment, owner `amaybaum`, 2026-11-30, coordinating conversation, verbatim: "The unit must not replace the existing readiness assumptions with an unexplained nonequilibrium initial condition. A specially prepared recording state, or a stationary correlation, is not a success. If records appear only under an initial condition the dynamics does not produce, the result is a relocation to initial conditions (a past-hypothesis analogue) and is recorded as such (Wolpert and Kipper 2024 locate the same difficulty)." Built in at §3 (origin labels), §6 (C2, C3) and §7.
- Execution: owner `amaybaum`, 2026-11-30, "Approved: execute #1662 at `4b400a70` with the three non-blocking wording fixes. Maintain the execution cap of three and keep G3 queued." GitHub record: [#914 c.7276608775](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7276608775). The three wording fixes of the acceptance review are applied in this file (Standing, §2 W3, §2 R). The R6 gate of §9 still applies.
- The safeguard and the guard are relayed by the coordinating session; a GitHub record of each, with its author and time, will be cited when the plan lands (§A.42 item 7).
- Base: `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. Evidence: `EVIDENCE.md` beside this plan.
- The argument and the reading unit each get their own review. Merging needs a separate owner decision.
- No computation, enumeration, simulation or Lean is planned. No manuscript, census, registry or Issue edit. No premise is adopted.

**Goal link (§A.47).**
- **Ranking.** The owner-accepted reassessment of 2026-11-30 ranks nonequilibrium record formation (its item R1) as the highest proposed scientific priority and A3-law (R3) as complementary. The #914 O-ACC tier is provisional and is not cited as a ranking.
- **#914, O-ACC and O-INS.** O-ACC's native protocol stops at a missing producer and renewal (O-ACC H6); O-INS is blocked on O-ACC among others. The unit decides, for a closed list of target-independent initial laws, which of the four record components the unchanged native rule achieves, with what persistence time, and whether the resource is produced and renewed by the dynamics or inherited from the initial law.
- **#1363.** It decides whether a native law trajectory supplies the readiness and replenishment that the detector-readiness assessment found unsourced, in OI's own variables rather than through a temperature gradient.
- **#1059, part (b), for A3-law.** A3-READ decides which hypotheses of the Pivato–Yassawi and Kari–Taati results the native rule meets, which fixes the route to deciding the last open entry of 𝒬.
- The outcome expected is disclosed in §8 and is not part of the goal.

## 0. Scope and three distinctions

- **Mathematical possibility.** Some law and some protocol in the declared class exhibit a component. This is what the paper unit can decide.
- **Physical selection.** The law is admitted by the initial-law criterion of §3, fixed now, and its origin label is recorded. The unit decides admission by rule; it selects no law for nature.
- **Operational realization.** An embedded observer executes the write and the read through native couplings, with a sourced setting (O-ACC H6; MR-1's "available"). This is **not** decided here. Every component verdict in this unit is at the first two levels, and O-ACC's physical verdict UNSOURCED / NOT PASSED stays unchanged whatever the outcome.

**No new physical postulate is adopted.** The posited initial laws of §3 (IL-2, IL-3) are hypotheses under test, labelled POSITED-START. A result under them is conditional on them and is classified as relocation (§7). The rule, its coefficients and the carrier are unchanged.

## 1. Objects (fixed now)

- **Carrier and rule.** `Λ = ℤ^d`, `Q = ℤ/q`, slices `x(t)`, state at tick `t` the pair `(x(t−1), x(t))`, and `φ(X, Y) = (Y, AY − X)` with `A = α Σ_j (T_j + T_j⁻¹)` (`papers/SM.md:296,298`; O-ACC H1). The **new slice** at tick `t + 1` is `x(t+1)`; the **two-slice state** on a window `W` at tick `t` is `(x(t−1), x(t))` restricted to `W`.
- **Tuples.** Primary **T** `= (q, α, d) = (2, 1, 3)`, LAW-LIFT's tuple. Secondary **G** `= (2, 1, 1)`, where the movers are transported rigidly (R1-INF Prop. 6; O-ACC2 G0). G is reported separately and gates nothing.
- **Law trajectory.** For an initial law `μ₀` on states, `μ_t = φ^t_* μ₀` for every integer `t`. The law need not be invariant. `Haar` is product Haar on states.
- **Excess and readiness.** For a cylinder event `E`, `exc_t(E) = μ_t(E) − Haar(E)`. For a finite window `W`, the **readiness** `D_t(W)` is the relative entropy of the law under `μ_t` of the two-slice state on `W` with respect to its law under Haar. `D_t(W)` is the whole-window quantity fixed now for P (§2).
- **Protocol class 𝒫.** A protocol is a tuple `(R_S, R_M, R_E, R_X, R_O, s, rdy, m, o, t_w, τ, T_c)`:
  - pairwise disjoint finite windows: source `R_S`, register `R_M`, exhaust `R_E` (where displaced register content may go), a declared outside window `R_X` for displaced content (possibly empty), reader `R_O`; write `W = R_M ∪ R_E`;
  - finite-valued functions: the source alternative `S = s(two-slice state on R_S at t_w)`; the ready flag `Rdy = rdy(two-slice state on W at t_w)`; the register value `M_t = m(two-slice state on R_M at t)`; the reader value `O_τ = o(two-slice state on R_O at t_w + τ + 1)`;
  - a write tick `t_w`, a hold `τ ≥ 1`, and, for renewal, a cycle period `T_c ≥ τ + 1`.

  Every output a protocol uses, including `Rdy`, window labels and failure or empty outputs, counts as output (O-ACC H4, C7). 𝒫 is quantified existentially: a component is achieved if some protocol in 𝒫 achieves it. The protocol may be chosen for the target; the law may not (§3).
- **Non-degeneracy.** A protocol is admissible only if, conditional on `Rdy`, every value of `S` has probability at least `1/(2k)`, where `k ≥ 2` is the number of values of `S`. A constant `S` is never admissible.
- **Recovery and baselines, per component.** Exact: a decoder recovers `S` with probability 1 under the stated conditioning. Robust: success probability at least `max{3/4, p₀ + 1/4}`, where `p₀` is the component's baseline:
  - P and W: `p₀ = max_s Pr(S = s | Rdy)`, or `| ¬Rdy` for the ¬Rdy clause of P;
  - H: the same as W;
  - R: `p₀ = max_s Pr(S = s | Rdy)`, the bar for both the reader's own window and the interventional test of §2 R.

  The margin follows LAW-LIFT's admissible-positive rule.

## 2. The record protocol for transient laws (RP): four components, plus renewal

Each component has its own criterion and its own verdict, ACHIEVED, NOT-ACHIEVED, or OPEN with the step named, per law (or per law class under the tuning test of §3) and per tuple. The components are scored separately; they are not independent, since P scores the readiness that an achieved write uses (so P ACHIEVED implies W ACHIEVED, while W can be ACHIEVED with P INHERITED or ABSENT), and H and R presuppose W.

**W. Write.** For a protocol and its `Rdy`:
- (W0) *readiness above equilibrium:* `exc_{t_w}(Rdy) ≥ Δ`, with `Δ` as in P below. A write conditioned on a ready event at Haar frequency is a fluctuation record (the analogue of Main §4.6's anti-Boltzmann-brain corollary) and is not scored.
- (W1) *pre-write independence:* `S` is independent of the two-slice state on `W` at `t_w`. (It is then independent of it conditional on `Rdy` too, since `Rdy` is a function of that state.)
- (W2) *copy on the new slice:* conditional on `Rdy`, `S` is recoverable at the stated grade from the new slice `x(t_w+1)` on `R_M`, **and** from the new slice `x(t_w+1)` on `R_S`. The old slice `x(t_w)`, which the state at `t_w+1` still contains, is not used for either half. A transfer that leaves the source's new slice without `S` is a move, not a write.
- (W3) *consumption:* `μ(Rdy at t_w + 1 | Rdy at t_w) ≤ Haar(Rdy)`, the same event evaluated on the same windows one tick later, and the content displaced from `R_M` is located (MR-1 Lemma R) in the decidable form: conditional on `Rdy`, the two-slice state on `R_M` at `t_w` is almost surely a function of the two-slice state on `R_M ∪ R_E ∪ R_X` at `t_w + 1`, with `R_X` declared with the protocol. Because `φ⁻¹` is local, the location half is met by declaring `R_X` as the one-site neighbourhood of `R_M`, which uses only reversibility; the substantive content of W3 is the consumption inequality.

W is ACHIEVED if W0–W3 hold for some admissible protocol.

**P. Resource production.** P is scored for the `Rdy` of a write attempt, never for a free-standing event. `Rdy` is **operative** for the protocol if:
- `exc_{t_w}(Rdy) ≥ Δ`, with `Δ > 0` (pointwise: for each parameter value of a law class there is such a `Δ`, possibly depending on the value; no uniform bound is required; the value is reported);
- the write that uses it meets W0–W3, so in particular, conditional on `Rdy`, `S` is recoverable at the stated grade from `x(t_w+1)` on `R_M` and on `R_S`;
- conditional on `¬Rdy`, the best decoder of `S` from `x(t_w+1)` on `R_M` succeeds with probability at most `p₀(¬Rdy)`, the prior baseline. A ready event that does not change the register's recovery is not a resource. Convention: if `μ_{t_w}(¬Rdy) = 0`, this clause fails and `Rdy` is not operative, since a ready event that always occurs shows no contrast.

P's origin labels are mutually exclusive and assigned in this order:
1. **ABSENT** if no operative `Rdy` exists, or `D_{t_w}(W) = 0`;
2. **MAINTAINED** if `μ₀` is invariant (then `μ_t = μ₀`, and no other label applies);
3. **PRODUCED** if `D_{t_w}(W) > D_0(W)`: the dynamics raised the whole-window readiness between `t = 0` and `t_w`;
4. **INHERITED** otherwise: the readiness was present at `t = 0` and was not raised, including every case where it only decays toward Haar.

P is ACHIEVED exactly for PRODUCED or MAINTAINED.

**H. Reliable retention, with persistence time.** For grade `g` (exact or robust), the persistence time is `τ_g = max{τ ≥ 1 : conditional on Rdy, S is recoverable at grade g from M_{t_w+τ'} for every τ' in [1, τ]}`, and `τ_g = 0` if the set is empty. Revivals and periodic returns after a failed tick do not raise `τ_g`. H is ACHIEVED if W is ACHIEVED for the protocol, `τ_g ≥ 2`, and at some tick in `[2, τ_g]` the two-slice state on `R_S` no longer recovers `S` above its baseline (the record outlives its source). The report gives `τ_g` as a function of register size `n` where it can, in one of three persistence classes: unbounded, growing in `n`, bounded. "Reliable" is printed only together with R5's noise verdict (§4); otherwise the text says "retained in the noise-free rule".

**R. Read.** R is ACHIEVED at grade `g` if, for some `τ ≤ τ_g`, all of the following hold conditional on `Rdy`. R is reported per grade: Rd1 at grade `g`, and Rd2 and Rd3 always at the `p₀` bar:
- (Rd1) *reading:* `O_τ = o(two-slice state on R_O at t_w + τ + 1)` recovers `S` at grade `g`;
- (Rd2) *not already in the reader:* the best decoder of `S` from the reader's own two-slice state on `R_O` at `t_w + τ` succeeds with probability at most `p₀`;
- (Rd3) *through the register, at a fixed tick:* replace the two-slice state on `R_M` at `t_w + τ` by an independent copy of its marginal (conditional on `Rdy`), leave every other site unchanged, and apply one step `φ`; the best decoder of `S` from the resulting `O_τ` succeeds with probability at most `p₀`;
- (Rd4) *Markov form:* `O_τ` is conditionally independent of `S` given `M_{t_w+τ}`, the reader's two-slice state on `R_O` at `t_w + τ`, and `Rdy`.

R is decided at the level of mathematical possibility only (§0).

**N. Renewal (a further claim, not a component).** Cycles `c = 1, 2, …` use the same windows, with write ticks `t_w^{(c)} = t_w + (c−1) T_c`. The attempt history before cycle `c` is the cylinder event `A_{c−1} = Rdy_1 ∩ … ∩ Rdy_{c−1}` (`A_0` the sure event), each `Rdy_i` the protocol's ready function at `t_w^{(i)}`. Renewal conditions on attempts only, never on success, so failed reads are not conditioned away. Within each cycle, its components are scored conditional on `A_{c−1}` with their success probabilities at the stated grade, and the cycle's read success probability `μ(δ_R(O^{(c)}) = S_c | A_{c−1} ∩ Rdy_c)` is reported, `δ_R` being the read decoder fixed with the protocol.
- **RENEW-2:** conditional on `A_1`, cycle 2 achieves P (operative `Rdy_2`), W, H and R; cycle 1's outcome `S_1` remains recoverable at its grade from a declared window at the end of cycle 2; and cycle 2's displaced content is located (W3).
- **RENEW-∞:** there is `Δ* > 0` such that for every `c`, `μ(Rdy_c | A_{c−1}) ≥ Haar(Rdy_c) + Δ*`; conditional on `A_{c−1}`, cycle `c` achieves P, W, H and R; and each cycle's displaced content is located (W3; MR-1 Lemma R).

A renewal scored by resetting only the register, with nothing displaced, is invalid (control C7). The phrase **"reusable recording mechanism" is printed only if RENEW-∞ is ACHIEVED**, together with P, W, H and R. RENEW-2 alone is reported as "renewed once".

**Statistical correlation scores nothing.** A dependence between variables at two times, including VR-stat and VR-exact of O-ACC2, a mutual-information value or a nonzero covariance, satisfies none of P, W, H, R or N by itself. Each component requires the event structure stated above: an operative ready event with excess above Haar, pre-write independence of the whole written window, a copy present on both new slices, consumption with the displaced content located, a contiguous persistence that outlives the source, a read through the register, and renewal across cycles.

**How RP differs from a stationary two-time correlation (O-ACC2 §4).** O-ACC2's positives are law-level dependences between `x(t)` and `x(t+1)` with no ready event, no consumption, no copy left at the source and no cycle. Stationarity alone does not make W1 fail; what excludes a correlation is the conjunction of excess (W0), operativeness, W1, the two-sided copy on the new slice and W3. Control C3 derives this for the construction the rev 0 review gave and for every protocol in a stated class, and the rule never credits a law outside the admitted list (§7, clause 0). RP reduces to O-ACC's readout when `τ = 1`, `Rdy` is the sure event and the address is constant; the sure event has excess 0, so P is ABSENT there.

## 3. Initial-law criterion IL (preregistered now; not relaxed, extended or reinterpreted after any argument)

**The closed list.** A law is admissible only through one entry. Each entry carries an origin label that the decision rule uses.

| Entry | Laws | Source on `main` | Origin label |
|---|---|---|---|
| IL-1 | The invariant laws selected by 𝒬 (A1 product Haar; A2 lifted torus counting laws judged as a whole, tuning over `L`) and by N | LAW-LIFT Q0; O-ACC2 §2 | SELECTED |
| IL-A3 | A3: Cesàro limits of `φ^t_* β`, for `β` a Bernoulli product law with parameter `p ∈ (0,1) ∖ {1/2}` on both slices. Admitted only once their existence and identity are decided (§5); until then removed from the list, and the headline carries "A3 undecided". The value `1/2` is excluded for a reason independent of the target: at `p = 1/2` the start is product Haar, which is A1 and already in IL-1, as for IL-2. This departs from LAW-LIFT Q0's text, which states the parameter range as `(0,1)`; the departure removes only a value at which the entry duplicates A1 | LAW-LIFT Q0 A3; C-ENV D1 | A3-LIMIT: reached by the dynamics from an unselected low-entropy start; carries PASSES-A3; relocation class |
| IL-2 | Low-entropy start: `μ₀` a Bernoulli product law with parameter `p ∈ (0,1) ∖ {1/2}`, the same on both slices | `papers/Substratum.md:58`, `:407` (low-entropy or product boundary condition); LAW-LIFT Q0 A3's `μ₀` class | POSITED-START |
| IL-3 | Separated start (Rovelli-type proxy): `μ₀` a product law, Bernoulli `p₁` on the half-space `{n₁ < 0}` and `p₂` on `{n₁ ≥ 0}`, both slices, `p₁ ≠ p₂` in `(0,1)`. The half-space is fixed now through the origin along `e₁`. The Bernoulli parameter stands in for temperature, which has no native statement (EVIDENCE §7.5); slow thermalization is a property to be found, not part of the law | Rovelli 2022 (EVIDENCE §5), as a declared proxy | POSITED-START |
| IL-4 | Laws `μ_t`, `t ≥ 1`, on the trajectories of IL-2 and IL-3 starts | — | inherits its start's label |

Only an IL-1 law can reach a SOURCED line of §7. An A3 limit and an IL-2 start rest on the same unselected low-entropy Bernoulli start, so a result through IL-A3 is reported under its own relocation-class headline, never as sourced (RC-1).

**Exclusions, each for a reason other than its outcome.** Any law defined through a protocol window, function, time or readout; conditional laws on record or ready cylinders, which are preparations (R1-INF Prop. 7); mixtures with free weights; single ergodic components chosen from an admitted law; the `d = 1` Gibbs probe and other laws outside 𝒬 (O-ACC2 G4); C-ENV's Node 10 Lagrangian initial law, whose scope is an open owner question; any law with a noise or environment input, which belongs to C4 only.

**Tuning test.** For a parameterized entry, a component verdict counts toward a decision line only if it holds at every parameter value of the entry (IL-2 and IL-A3: every `p ∈ (0,1) ∖ {1/2}`; IL-3: every `p₁ ≠ p₂`; A2: every admitted `L`). `Δ` may depend on the value (§2). Verdicts at some values only are reported per value and are routed by line 7 of §7.

**Target-independence test (applied now, re-applied by the reviewer).**
- (TI-1) No entry's text, parameter set or reason mentions a protocol window, function, tick, recovery or any RP component. Checked entry by entry in the table above.
- (TI-2) Substitution: replacing the target, RP, by its time-reversed protocol or by the empty target leaves the list unchanged. This follows from TI-1 and adds no separate test; it is kept as the statement of what TI-1 secures.
- (TI-3) Placement: every admitted `μ₀` is translation-invariant (IL-1, IL-2, IL-A3, IL-4 of IL-2) or invariant under translations orthogonal to `e₁` with the interface fixed now (IL-3, IL-4 of IL-3). The protocol windows are quantified over all placements after the law is fixed, so no law locates a register.
- (TI-4) Negative control: a law conditioned on, or prepared at, a protocol window fails TI-1 and TI-3. Control C2 checks the rule's output for it.

**Admissible candidates considered and not listed.** A temperature or energy gradient as such (no native statement; #1363 UNSOURCED); an incoming low-entropy supply from spatial infinity under an invariant law (Substratum `:58` leaves its exclusion open, and no law is specified on `main`); an environment with fresh noise (BSM-1 H-IND fails by recurrence on finite carriers and needs an incoming supply on infinite ones). Adding any of these is an owner decision and does not change this plan's verdicts.

## 4. Statements the argument stage must score

| ID | Statement | Layer sought |
|---|---|---|
| R0 | RP is well defined for every admissible law at T and G; the reduction to O-ACC's readout of §2 | [P-here] |
| R1 | IL-1 laws at T: P, W, H, R and N verdicts (C1 fixes the answer for Haar and for A2 at large `L`) | [P-here], re-deriving O-ACC2 T1, T2, T4 where used |
| R2 | IL-2 at T, for every `p ∈ (0,1) ∖ {1/2}`: each component's verdict, P's origin label, `τ_g` and its class, and N | [P-here] |
| R3 | IL-3 at T, for every `p₁ ≠ p₂`: as R2 | [P-here] |
| R4 | IL-4 laws from R2 and R3: whether P is PRODUCED at some `t_w > 0`, or only INHERITED | [P-here] |
| R5 | Noise: for any positive of R2–R4, its fate under `N_ε` (C4) | [P-here], [O] Taati if C4a applies |
| R6 | IL-A3 at T, only if the gate of §9 puts it in scope | [P-here] |
| RG | R2–R4 at G, reported separately | [P-here] |

R1–R5 and RG do not depend on A3. Each statement's verdict: ACHIEVED or NOT-ACHIEVED with a complete paper proof and every [O] item stated with its hypotheses; OPEN with the step named otherwise. Prior records on `main` that a verdict relies on are re-derived (§A.46 item 7).

## 5. A3-law coordination

**The sub-question.** For the native two-slice rule at T, do the Cesàro limits of `φ^t_* β`, `β` Bernoulli with parameter `p ∈ (0,1) ∖ {1/2}`, exist, and are they product Haar, and are their consecutive slices dependent? This is O-ACC2 T3, LAW-LIFT Q3's A3 and C-ENV D1. **Routing uses T only.** Answers at G and at `d = 2`, `q = 2`, `α = 1` are recorded as diagnostics and route nothing; a disagreement between tuples is reported and does not change the T row.

**How each answer at T routes RECFORM.** Rows are tested in order; every outcome matches exactly one row.

| Row | A3 outcome at T | Effect on 𝒬 and IL | Route for RECFORM |
|---|---|---|---|
| A | Non-existence of the limit decided at some `p` | IL-A3 is not admitted (the entry is defined by the limit) | R6 out of scope; headline carries "A3: limit does not exist at some parameter" |
| B | Existence or identity undecided at some `p`, or the limit decided non-Haar with slice dependence undecided at some `p` (and row A not matched) | IL-A3 stays removed | R6 out of scope; headline carries "A3 undecided" |
| C | Exists and is product Haar at every `p` | A3 null by O-ACC2 S1⇐; 𝒬's last entry closed | R6 out of scope: IL-A3 adds no non-Haar law |
| D | Exists, non-Haar, dependent slices at every `p` | IL-A3 admitted with A3-LIMIT | R6 in scope. A one-tick value channel (O-ACC2 S1⇒) is a correlation and scores nothing; the components of §2 must be shown |
| E | Exists, non-Haar, independent slices at every `p` | IL-A3 admitted with A3-LIMIT; one-tick channel closed (S1⇐) | R6 in scope, for multi-tick components |
| F | Exists at every `p`, with the classes C, D, E mixed across `p` | Fails the tuning test as a family | R6 out of scope; per-parameter classes reported as a diagnostic |

**A3-READ, the bounded first step (reading only).**
- Read Pivato–Yassawi I and II in full; record verbatim their definitions of LCA, diffusive and harmonically mixing, and every theorem giving convergence in density, with hypotheses.
- Write the native rule as a first-order LCA on the pair alphabet `(ℤ/q)²` and tabulate, at T (routing) and at G and `d = 2` (diagnostic), each hypothesis as:
  - **MET-BY-CITATION** only if a cited theorem's stated sufficient condition is verified by direct substitution of the native coefficients, written out in full within half a page per hypothesis, with no lemma beyond the cited text;
  - **NOT-MET** if a cited definition visibly excludes the native rule, with the clause quoted;
  - **STEP-NEEDED** otherwise, with the precise statement that would have to be proved. Anything longer than the bound above is STEP-NEEDED.
- Start from paper II's sufficient conditions for `[ℤ/(p^r)]^J` (EVIDENCE §7.2).
- Record whether a Bernoulli product law with parameter `p ∈ (0,1) ∖ {1/2}` on the pair alphabet falls under paper II's harmonically-mixing statement as stated.
- Read Kari–Taati Theorems 41 and 42 with their hypotheses, and record what each says about a surjective CA that conserves a nontrivial additive quantity. Record the conserved-density question at `d ≥ 2` (R1-INF, open) as a STEP-NEEDED item; the reading does not attempt it.
- At G, record as a STEP-NEEDED item, without attempting it, the rev 0 review's unverified suggestion (N9): from a Bernoulli(`p`) start the movers `a_z = c_z + p_{z+1}` and `b_z = c_{z+1} + p_z` are each i.i.d. Bernoulli(`2p(1−p)`) within their field, but `a_z` and `b_{z−1}` share `c_z`, so the two fields are dependent at `t = 0`. The steps a proof would need are the decorrelation of the two fields under their counter-shifts and the uniformity of the fibre coordinates in the limit; if both held, the limit at G would be the Gibbs-probe member `μ_{p′,p′}`, `p′ = 2p(1−p) ≠ 1/2`.
- Output: one hypothesis table and a routing recommendation to the owner: (a) A3 decided by citation, only if every needed hypothesis at T is MET-BY-CITATION or NOT-MET under the bound above; (b) a named proof step for a separately authorized unit; (c) the cited results do not reach the native rule.
- Size about 4 pages. Stop at the table; no proof is attempted, and a step that needs one is recorded, not taken.

## 6. Controls (each failure voids every verdict; known answers come from records on `main`, direct substitution or definitions, not from the statements they check)

Derivations marked [plan derivation] are short substitutions written here; the reviewer re-checks them.

| ID | Object | Known answer |
|---|---|---|
| C1 | IL-1 laws: product Haar (every `d`); A2 judged as a whole; the N-selected law, which is Haar (O-ACC2 T4) | **Haar.** Every cylinder event has excess 0 and `D_t(W) = 0` for every `W`, by definition. So W0 fails for every `Rdy`: W is NOT-ACHIEVED for every protocol, P is ABSENT, and H, R and N are not scored. **A2.** For `L` larger than the diameter of `W` in every coordinate direction, the sites of `W` are distinct mod `L`, the lifted law's two-slice marginal on `W` is uniform (O-ACC2 T2 ⇐, applied to each slice of the product law on `Per_L × Per_L`), and every event on `W` has excess 0; W0 fails as for Haar. At small `L` the components are not decided here; the tuning test over `L` therefore fails for every component, and A2 contributes to no line. The rule must output no line above NO-RECORD from IL-1, so lines 2 and 3 of §7 cannot fire |
| C2 | A target-prepared start: `μ₀` = Haar conditioned on the register's two-slice state taking a ready value on `R_M`, or any law laid out for the protocol | It may score W, H and R. It fails TI-1 and TI-3 (§3), so it is outside 𝓛. Clause 0 of §7 must output "RELOCATION-TO-INITIAL-CONDITION (TARGET-PREPARED)" for it, and it must not enter the headline. A rule-application check |
| C3 | Statistical correlation: the `d = 1` Gibbs-probe member with `p_a = 1/2`, `p_b ∈ (0, 1/4]` (O-ACC2 G0), outside IL. The class: `S` any function of the two-slice state on `R_S = {0}`, register `R_M = {1}`, any `R_E ⊆ {2, 3, …}`, any `Rdy` and any `m`. It contains the rev 0 review's construction, `S = Y_0`, `Rdy = {Y_6 + X_5 = 0} = {b_5 = 0}`, with `R_E = {5, 6}` | **Under the rev 0 criteria the construction scores P (MAINTAINED, excess `1/2 − p_b`) and W, as the review found; confirmed.** [plan derivation] In O-ACC2 G0's coordinates at `t_w`, state `Θ(a, b, p_0, c_0)` with independent coordinates, `X = p`, `Y = c`: (i) `(X_1, Y_1) = (a_0 + c_0, b_0 + p_0)` is independent of `c_0 = Y_0` because `a_0` is uniform, so W1 held; (ii) `Z_1 = Y_0 + Y_2 + X_1 = Y_0 + b_1`, robust at `1 − p_b ≥ 3/4`; (iii) the source half was met by the old slice `Y_0` inside the state at `t_w + 1`. **Under rev 1 the whole class scores nothing.** Sites `z ≥ 1` are functions of `(p_0, c_0, a_z, b_z : z ≥ 0)` by the forward recursion `p_{z+1} = a_z + c_z`, `c_{z+1} = b_z + p_z`. The source's new slice is `Z_0 = Y_1 + Y_{−1} + X_0 = b_0 + p_0 + a_{−1}`, using `c_{−1} = p_0 + a_{−1}`. Since `a_{−1}` is uniform and independent of every other coordinate, `Z_0` is uniform and independent of `(S, Rdy, the state on W, Z|_{R_M})`. So the source half of W2 fails at every grade for every `S` admissible under non-degeneracy, W is NOT-ACHIEVED, no `Rdy` is operative for a write meeting W2, P is ABSENT, and H, R and N are not scored. Also, for the review's `Rdy = {b_5 = 0}`, `b_5` is independent of `(Y_0, b_1)`, so recovery on `¬Rdy` equals recovery on `Rdy` and `Rdy` is not operative. Whether every protocol at every placement scores nothing for this law is not claimed; the law is outside IL, and clause 0 of §7 never credits it |
| C3′ | The O-ACC2 G1⇒ readout itself: `M = Y_0`, `U = Z_1`, constant address, sure `Rdy`, any `p_b ≠ 1/2` | The sure event has excess 0, so no `Rdy` is operative: P ABSENT, and W, H, R, N are not scored. The VR-stat positive is a correlation and scores nothing |
| C4b | Noise at flip probability `1/2`, every `d` | The new slice `x(t_w+1) = AY − X + ξ`, with `ξ` product-uniform and independent of the past, is uniform and independent of the state at `t_w` (O-ACC2 C8; BSM-1 K-½). W2 already fails at `τ = 1`, so W is NOT-ACHIEVED for every protocol and `τ_g = 0`; after two steps the law is product Haar and no event has excess. Gating |
| C4a | Taati rate, applied only if A3-READ or the argument stage first checks that current-slice noise on the second-order rule meets Taati's hypotheses | Any H positive under `N_ε`, `ε ∈ (0,1)`, has `τ_g = O(log n)` for registers of diameter `n` [O]. If the hypotheses are not checked, C4a is reported as not applied, and R5 states noise robustness only through C4b and T4 |
| C5 | Time reversal: with `R(x, y) = (y, x)`, `RφR = φ⁻¹` (direct substitution, confirmed by the rev 0 review). For an `R`-invariant start (IL-2 at `t = 0`), `μ_{−t} = R_* μ_t` | Every RP verdict at `t_w > 0` equals the verdict of the mirrored protocol at negative times. A record "of the future" under the mirrored protocol is scored identically; the arrow is set by the start (Substratum `:407`; Wolpert–Kipper's time-symmetric memory types) |
| C6 | Consistency check on the argument, not an independent control: IL-3 at `p₁ = p₂ = p` | It is the IL-2 law at `p` by definition; every verdict the argument gives must coincide. This is the matched comparison #1363 and PSH row G08 ask for |
| C7 | Renewal by register-only reset | Impossible for a bijection (MR-1 §3.3 Lemma R). N must locate the displaced content in every cycle, and a renewal that does not is not scored |

## 7. Decision rule (every component's status is reported in every case)

**Clause 0 (laws outside 𝓛).** 𝓛 is the admissible laws of §3 at T, with IL-A3 included only when the gate of §9 puts R6 in scope. A law outside 𝓛 never enters the headline. The rule outputs, per such law, one classification: "RELOCATION-TO-INITIAL-CONDITION (TARGET-PREPARED)" if the law fails TI-1 or TI-3 because it is defined through a protocol window, function or tick; "UNADMITTED" otherwise. Controls C2 and C3 read these outputs.

**Headline, over 𝓛, first matching line.** A line whose condition depends on an OPEN component of a law in 𝓛, and is neither met nor excluded, is not passed over: the rule stops at INCONCLUSIVE (line 9), naming that step. Every headline text prints the persistence class of H, and "reliable" only with R5's noise verdict.

1. **VOID** if any of C1, C2, C3, C3′, C4b, C5, C7 fails its known answer (C4a counts only when applied; C6 is a consistency check, and its failure voids the argument's verdicts for IL-2 and IL-3).
2. **SOURCED-RECORD, REUSABLE** if an IL-1 law has P (MAINTAINED), W, H, R and RENEW-∞, all ACHIEVED under the tuning test. Text: "a reusable recording mechanism under [law], at grade [g], persistence [τ_g, class]; operational realization not established".
3. **SOURCED-RECORD, SINGLE-USE** if line 2's conditions hold except RENEW-∞. Text: "a sourced write–hold–read cycle; renewal [RENEW-2 achieved / not achieved / open]; no reusable mechanism is claimed".
4. **RECORD UNDER A3 LIMIT (PASSES-A3; unselected initial condition)** if an IL-A3 law has W, H and R ACHIEVED under the tuning test. Text: "write, hold and read under an A3 limit law, reached by the dynamics from an unselected low-entropy Bernoulli start; resource [P label]; renewal [RENEW-∞ / RENEW-2 / not achieved / open]; persistence [class]". This is a relocation-class outcome; it is never printed as sourced, and "reusable recording mechanism" is printed only with RENEW-∞, qualified by the same clause.
5. **RELOCATION-TO-INITIAL-CONDITION** if, for a law of origin POSITED-START (or IL-4 inheriting it), W, H and R are ACHIEVED under the tuning test. Text: "write, hold and read under a posited initial condition: resource [PRODUCED from the start / INHERITED]; renewal [status]; persistence [class]; the departure from equilibrium is supplied by the initial law, a past-hypothesis analogue". Reported with exactly the components achieved, and nothing stronger.
6. **PARTIAL-RECORD** if some law in 𝓛 achieves W under the tuning test but not all of H and R. Text names the achieved components exactly, for example "write and hold under IL-2, no read; resource INHERITED; no renewal", with the origin label.
7. **PARAMETER-SPECIFIC-WRITE** if no law class in 𝓛 achieves W under the tuning test, but W is ACHIEVED at some parameter values of some class. Text lists the class, the values and the components achieved there, with origin labels. NO-RECORD is not printed in this case.
8. **NO-RECORD** if W is NOT-ACHIEVED for every law in 𝓛 at every parameter value. P's status per law is reported.
9. **INCONCLUSIVE** otherwise, naming the first OPEN step and its law, with every decided component listed.

**Reachability.**

| Line | Fires when |
|---|---|
| 1 | A control's known answer is not reproduced |
| 2, 3 | Only through IL-1. C1 closes this route: Haar has P ABSENT and W NOT-ACHIEVED (W0), and A2 fails the tuning test. These lines are unreachable in this unit by construction; they are kept so the rule is complete |
| 4 | The gate admits IL-A3 (row D or E of §5) and R6 shows W, H and R at every `p` |
| 5 | R2, R3 or R4 shows W, H and R at every parameter value |
| 6 | A copy occurs at every parameter value of an admitted class but the record is lost within 2 ticks, does not outlive its source, or cannot be read through the register |
| 7 | A copy occurs at some parameter values only |
| 8 | No admitted law writes at any parameter value |
| 9 | A needed component exceeds the size limit of §10, or a premise outside §§1–3 is needed |

**Control outputs reachable by the rule text.** C1: lines 2–3 cannot be matched from IL-1 (stated above). C2: clause 0, TARGET-PREPARED. C3: clause 0, UNADMITTED, with every component NOT-ACHIEVED or not scored in the stated class. C3′: P ABSENT by the excess clause. C4b and C4a: R5's report. C5: R2's report for the mirrored protocol. C6: R3's report at `p₁ = p₂`. C7: N's location clause.

## 8. Disclosure of what is known in advance

- **SOURCED is unreachable in this unit by construction.** Lines 2 and 3 require an IL-1 law, and C1 shows from the definitions and O-ACC2 T2 that none achieves P or W. This follows from the origin labels and the IL list, not from a dynamical argument. The best outcome reachable is relocation class: line 4 (through IL-A3, if the gate admits it) or line 5 (through IL-2, IL-3, IL-4). Entropy-density conservation (C-ENV D1 R3, AW-CENV-2) is supporting context only: it constrains the translation-invariant entropy density, not the readiness of one window, so it does not by itself decide P's label.
- **Fixed by records on `main` or by substitution here.** C1, C3, C3′ and C4b.
- **Expected by the writer, not argued.** No expectation is held about whether the linear reversible rule copies a source into a ready register under IL-2 or IL-3, about `τ_g` or its class, about PRODUCED against INHERITED, or about renewal. At G, the rigid mover transport (O-ACC2 G0) and the review's N9 lead the writer to expect a non-Haar A3 limit there, without argument; at T the writer has no expectation.
- **Why the unit is still worth running.** Its informative outputs are decided at the level of mathematical possibility and none is fixed in advance: whether the unchanged rule can write, hold and read at all under a target-independent start; the persistence time and its class; whether the dynamics concentrates readiness (PRODUCED) or only spends what the start supplied (INHERITED); and whether renewal occurs. A NO-RECORD or PARAMETER-SPECIFIC-WRITE verdict would be a substantive negative for O-ACC's producer and for #1363's replenishment. A relocation verdict would locate the resource precisely in the initial law, as the guard requires.
- **Bias toward NO-RECORD, disclosed.** Three choices together make W hard to meet and bias the plan toward NO-RECORD or PARAMETER-SPECIFIC-WRITE: the copy test is applied only to the new slice `x(t_w+1)`, on both the register and the source (W2); a ready event must leave the register's recovery at or below the prior baseline on `¬Rdy` (P's operativeness); and the ready event must exceed its Haar frequency (W0). Each was chosen to exclude a known false positive (C3, C1), not for its effect on the outcome. A NO-RECORD verdict is therefore read as a negative for these criteria, not for every definition of a record.
- The disclosed expectation is not evidence (§A.22). A relocation verdict follows partly from the criterion chosen and does not show that no justified law supports a sourced record (§A.29).

## 9. Stages, sequencing and stop condition

1. **Stage 0 (this plan and EVIDENCE.md).** Independent non-author plan review of rev 1.
2. **Stage 1, A3-READ (§5).** Needs owner authorization and a designated writer. Reading only.
3. **Gate.** The owner decides from A3-READ's routing only whether R6 is in scope (rows D, E), possibly after a separately authorized A3 proof unit. The gate does not hold back R1–R5 or RG, which do not depend on A3 and may be authorized independently of it.
4. **Stage 2, RECFORM-1 argument.** Paper-only scoring of §4 under §§1–3, controls first. Needs owner authorization.
5. **Later work (each needs separate authorization).** Any computation, enumeration or simulation (for example, finite-torus checks of `τ_g`); an A3 proof; any Lean statement; operational realization of a read; any widening of IL.

**Stop.** One report, at the first of: every statement scored and the rule applied; a failed control (VOID); a step needing a premise outside §§1–3 (recorded, not adopted; INCONCLUSIVE); or the review budget exhausted without closure, the budget being one further plan review round after this revision, one argument, and at most two review rounds of the report. A positive outside IL starts no second criterion.

## 10. Size

The argument stage is at most about 12 pages. A component that needs more than about 2 pages of new argument for one law class is OPEN, with the step named. A3-READ is at most about 4 pages, with at most half a page per MET-BY-CITATION substitution.

## 11. What the unit does not establish

- **No operational realization.** No embedded observer, executing selector, sourced setting or read coupling; O-ACC stays UNSOURCED / NOT PASSED, and O-INS stays blocked.
- **No sourced record.** Lines 2–3 are unreachable (§8); every positive is relocation class.
- **No reusable mechanism without RENEW-∞**, and no mechanism at all from a correlation.
- **No selection of a law.** IL admits laws for testing; IL-2 and IL-3 stay posited and unadopted.
- **No source for the initial condition.** A relocation verdict locates the resource in the start; it does not explain the start (#1112 stays open).
- **No temperature.** IL-3's parameter is a proxy; #1363's gradient stays unsourced.
- **Nothing beyond T and G**, beyond the noise model N, or for laws outside IL. C3's derivation covers its stated class only.
- **Nothing on A3 itself** beyond the reading table, unless a separately authorized proof unit decides it.
- **Nothing quantum.** No noncommuting instrument, Born rule, interference or Bell coverage (O-ACC C9).
- **Nothing established on `main`.** Author work awaiting independent review (§A.46).

## 12. Invariant to checkpoint (§A.41)

| Invariant asserted | Checkpoint that measures it |
|---|---|
| Unchanged rule, coefficients and carrier | §1 equation; the reviewer compares each substitution in the argument with `papers/SM.md:296,298` |
| IL fixed before any argument | Plan commit precedes every argument commit; the reviewer diffs §3 between the accepted plan and the report |
| IL independent of the target | TI-1, TI-3 and TI-4 in §3, re-applied by the reviewer; C2 |
| Four components scored separately | The report's component table has one row per law class and tuple and one column each for P, W, H, R and N, with no merged cells |
| P scores only an operative `Rdy` used by a write | The report names, for each P verdict, the write attempt and the operativeness checks of §2 |
| Correlation scores nothing | C3 and C3′; the reviewer checks that no verdict cites a correlation alone |
| `τ_g` contiguous | The report states the recovery at every tick in `[1, τ_g]` |
| `Δ` quantifier fixed before the argument | §2 states it (pointwise per parameter value); the reviewer diffs §2 between plan and report |
| "Reusable" printed only with RENEW-∞; "reliable" only with R5 | Text search of the report for "reusable" and "reliable" against N's and R5's verdicts |
| Relocation never reported as sourced, including through IL-A3 | Origin labels in the component table; line 4 and line 5 texts; lines 2–3 matched only by IL-1 |
| Control answers independent of the statements they check | Each control's known answer cites a record on `main`, a definition or a substitution written in §6, never a statement of §4; the reviewer checks each citation |
| Controls evaluated before verdicts | Report order: controls section precedes the rule section; any failure stops at line 1 |
| Tuning test applied | Per-parameter diagnostics are separated from line-matching verdicts in the report; line 7 used where they differ |
| A3-READ reading-only, within its page limit | A3-READ's output contains a hypothesis table and no proof; each MET-BY-CITATION entry is a written substitution within half a page; total length checked against §10 |
| Argument within §10's size limits | Page count of the report; every component over about 2 pages is OPEN with the step named |
| No computation or Lean | The writer's statement and the branch diff: paper files only |
| No off-`main` proof imported | §A.42 item 8 table in the report |
| A3 status carried | The headline names A3's state and §5's row; IL-A3's admission is cited to a recorded owner gate decision |
| No new postulate adopted | §0 statement; the reviewer checks that no IL entry is called adopted or selected for nature |
