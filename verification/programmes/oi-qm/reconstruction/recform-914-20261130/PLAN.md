# RECFORM under #914: nonequilibrium record formation, coordinated with A3-law, plan (rev 0)

**Standing.**
- Bounded plan, paper-only. Writer: Claude, as drafting agent. Unreviewed.
- Authorization: owner `amaybaum`, 2026-11-30, relayed in the planning brief: "Prepare bounded plans for the E3-VOL correction, nonequilibrium record formation and targeted mathematical verification. Coordinate A3-law with record formation. This authorizes planning only, not scientific execution or manuscript changes." This plan therefore authorizes nothing. Each stage of §9 needs its own recorded owner authorization and designated writer (§A.45 rule 3).
- Owner safeguard, 2026-11-30, relayed by the coordinating session, built in at §2 and §7: four separately scored achievements (resource production, write, reliable retention, read); statistical correlation meets none of them; a reusable mechanism further requires renewal.
- Base: `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. Evidence: `EVIDENCE.md` beside this plan.
- An independent non-author review accepts this exact plan before any argument. The argument and the reading unit each get their own review. Merging needs a separate owner decision.
- No computation, enumeration, simulation or Lean is planned. No manuscript, census, registry or Issue edit. No premise is adopted.

**Goal link (§A.47).**
- **#914, O-ACC and O-INS.** O-ACC's native protocol stops at a missing producer and renewal (O-ACC H6); O-INS is blocked on O-ACC among others. The unit decides, for a closed list of target-independent initial laws, which of the four record components the unchanged native rule achieves, with what persistence time, and whether the resource is produced and renewed by the dynamics or inherited from the initial law.
- **#1363.** It decides whether a native law trajectory supplies the readiness and replenishment that the detector-readiness assessment found unsourced, in OI's own variables rather than through a temperature gradient.
- **#1059, part (b), for A3-law.** A3-READ decides which hypotheses of the Pivato–Yassawi and Kari–Taati results the native rule meets, which fixes the route to deciding the last open entry of 𝒬.
- The outcome expected is disclosed in §8 and is not part of the goal.

## 0. Scope and three distinctions

- **Mathematical possibility.** Some law and some protocol in the declared class exhibit a component. This is what the paper unit can decide.
- **Physical selection.** The law is admitted by the initial-law criterion of §3 fixed now, and its origin label is recorded. The unit decides admission by rule; it selects no law for nature.
- **Operational realization.** An embedded observer executes the write and the read through native couplings, with a sourced setting (O-ACC H6; MR-1's "available"). This is **not** decided here. Every component verdict in this unit is at the first two levels, and O-ACC's physical verdict UNSOURCED / NOT PASSED stays unchanged whatever the outcome.

**No new physical postulate is adopted.** The posited initial laws of §3 (IL-2, IL-3) are hypotheses under test, labelled POSITED-START. A result under them is conditional on them and is classified as relocation (§7). The rule, its coefficients and the carrier are unchanged.

## 1. Objects (fixed now)

- **Carrier and rule.** `Λ = ℤ^d`, `Q = ℤ/q`, slices `x(t)`, state `(x(t−1), x(t))`, and `φ(X, Y) = (Y, AY − X)` with `A = α Σ_j (T_j + T_j⁻¹)` (`papers/SM.md:296,298`; O-ACC H1).
- **Tuples.** Primary **T** `= (q, α, d) = (2, 1, 3)`, LAW-LIFT's tuple. Secondary **G** `= (2, 1, 1)`, where the movers are transported rigidly (R1-INF Prop. 6; O-ACC2 G0). G is reported separately and gates nothing.
- **Law trajectory.** For an initial law `μ₀` on states, `μ_t = φ^t_* μ₀` for every integer `t`. The law need not be invariant. `Haar` is product Haar on states.
- **Excess of an event.** For a cylinder event `E` on a finite window, `exc_t(E) = μ_t(E) − Haar(E)`.
- **Protocol class 𝒫.** A protocol is a tuple `(R_S, R_M, R_E, R_O, s, rdy, m, o, t_w, τ)`:
  - pairwise disjoint finite windows: source `R_S`, register `R_M`, exhaust `R_E` (where displaced register content may go), reader `R_O`;
  - finite-valued functions of the state restricted to the named window at the named tick, where the state at tick `t` is the pair `(x(t−1), x(t))`, so a window function sees both slices on its window: the source alternative `S = s(·|R_S, t_w)`, a two-valued or finite variable; the ready flag `Rdy = rdy(·|R_M ∪ R_E, t_w)`; the register value `M_t = m(·|R_M, t)`; the reader value `O = o(·|R_O, t_w + τ + 1)`;
  - a write tick `t_w` and a hold `τ ≥ 1`.

  Every output a protocol uses, including `Rdy`, window labels and failure or empty outputs, counts as output (O-ACC H4, C7). 𝒫 is quantified existentially: a component is achieved if some protocol in 𝒫 achieves it. The protocol may be chosen for the target; the law may not (§3).
- **Recovery.** Exact: a decoder recovers `S` with probability 1 conditional on `Rdy`. Robust: success probability at least `max{3/4, p₀ + 1/4}`, where `p₀` is the best success probability from `Rdy` and the reader's own window at `t_w` alone, with the register excluded. The margin follows LAW-LIFT's admissible-positive rule.

## 2. The record protocol for transient laws (RP), four components plus renewal

Each component has its own criterion and its own verdict: ACHIEVED, NOT-ACHIEVED, or OPEN with the step named. A verdict is per law (or per law class under the tuning test of §3) and per tuple.

**P. Resource production.** Some ready event has positive excess at the write tick: `exc_{t_w}(Rdy) ≥ Δ` for a stated `Δ > 0`. Its origin label is fixed by comparing with the initial law at the same window:
- **PRODUCED**: `μ_{t_w}(Rdy) > μ₀(Rdy)`, the dynamics raised the frequency of ready events at that window;
- **MAINTAINED**: `μ` is invariant and `exc(Rdy) ≥ Δ` at every tick;
- **INHERITED**: the excess is present at `t = 0` and not raised by `t_w`;
- **ABSENT**: no ready event has positive excess.

P is ACHIEVED exactly for PRODUCED or MAINTAINED. Ready events at Haar frequency (excess zero) are fluctuations; any write conditioned on them is classed as a fluctuation record (the analogue of Main §4.6's anti-Boltzmann-brain corollary) and scores nothing.

**W. Write.** Conditional on `Rdy`:
- (W1) *pre-write independence:* `S` is independent of `M_{t_w}`;
- (W2) *copy:* at `t_w + 1`, `S` is recoverable (exact or robust, stated) from `M_{t_w+1}`, **and** still recoverable from the source window's own state at `t_w + 1`. A transfer that leaves the source without `S` is a move, not a write;
- (W3) *consumption:* the ready flag's excess at `R_M ∪ R_E` after the write is reported, and the displaced register content is located (MR-1 Lemma R).

W is ACHIEVED only if P is ACHIEVED or INHERITED for the same `Rdy`, and W1–W2 hold.

**H. Reliable retention, with persistence time.** For recovery grade `g` (exact or robust), the persistence time is `τ_g = sup{τ : S is recoverable at grade g from M_{t_w+τ} conditional on Rdy}`. H is ACHIEVED if `τ_g ≥ τ_min = 2`, and at some `τ` in `[2, τ_g]` the source window's own state at `t_w + τ` no longer recovers `S` (the record outlives its source). The report gives `τ_g` as a function of register size `n` where it can, in one of three classes: unbounded, growing in `n`, bounded.

**R. Read.** For some `τ ≤ τ_g`, the reader value `O` recovers `S` at the stated grade, conditional on `Rdy`, and the dependence runs through the register: `O` is conditionally independent of `S` given `M_{t_w+τ}` and the reader's pre-read window, and the reader's window at `t_w + τ` alone does not recover `S`. R is decided at the level of mathematical possibility only (§0).

**N. Renewal (a further claim, not a component).** For cycles `c = 1, 2, …` on the same register window, with write ticks after the previous read:
- **RENEW-2**: a second cycle achieves P, W, H and R while the first cycle's outcome remains recoverable somewhere in the declared windows (O-ACC C8; #1363's two opportunities);
- **RENEW-∞**: there is `Δ* > 0` with `μ(Rdy_c | cycles 1, …, c−1 completed) ≥ Haar(Rdy_c) + Δ*` for every `c`, and each cycle achieves P, W, H and R.

A renewal scored by resetting only the register, with nothing displaced, is invalid (MR-1 Lemma R, control C7). The phrase **"reusable recording mechanism" is printed only if RENEW-∞ is ACHIEVED**, together with P, W, H and R. RENEW-2 alone is reported as "renewed once".

**Statistical correlation scores nothing.** A dependence between variables at two times, including VR-stat and VR-exact of O-ACC2, a mutual-information value or a nonzero covariance, satisfies none of P, W, H, R or N by itself. Each component requires the event structure stated above: a ready event with excess, pre-write independence, a copy that leaves the source informed, a record that outlives its source, a read through the register, and renewal across cycles.

**How RP differs from a stationary two-time correlation (O-ACC2 §4).** Under an invariant law the pair at `(t, t+1)` has the law of the pair at `(t−1, t)`, so a correlation of `M` with `S` after `t_w` is matched by the same correlation one tick earlier; this is checked by W1, which then fails for that readout (control C3). A correlation has no ready event, no consumption, no source decorrelation and no cycle. RP reduces to O-ACC's readout when `τ = 1`, `Rdy` is the sure event and the address is constant (control C1).

## 3. Initial-law criterion IL (preregistered now; not relaxed, extended or reinterpreted after any argument)

**The closed list.** A law is admissible only through one entry. Each entry carries an origin label that the decision rule uses.

| Entry | Laws | Source on `main` | Origin label |
|---|---|---|---|
| IL-1 | The invariant laws selected by 𝒬 (A1 product Haar; A2 lifted torus counting laws judged as a whole, tuning over `L`) and by N | LAW-LIFT Q0; O-ACC2 §2 | SELECTED |
| IL-A3 | A3: Cesàro limits of `φ^t_* β`, for `β` a Bernoulli product law with parameter in `(0,1)` on both slices. Admitted only once their existence and identity are decided (§5); until then removed from the list, and the headline carries "A3 undecided" | LAW-LIFT Q0 A3; C-ENV D1 | SELECTED-A3: reached by the dynamics from an unselected start; carries PASSES-A3 |
| IL-2 | Low-entropy start: `μ₀` a Bernoulli product law with parameter `p ∈ (0,1)`, the same on both slices, `p ≠ 1/2` | `papers/Substratum.md:58`, `:407` (low-entropy or product boundary condition); LAW-LIFT Q0 A3's `μ₀` class | POSITED-START |
| IL-3 | Separated start (Rovelli-type proxy): `μ₀` a product law, Bernoulli `p₁` on the half-space `{n₁ < 0}` and `p₂` on `{n₁ ≥ 0}`, both slices, `p₁ ≠ p₂` in `(0,1)`. The half-space is fixed now through the origin along `e₁`. The Bernoulli parameter stands in for temperature, which has no native statement (EVIDENCE §7.5); slow thermalization is a property to be found, not part of the law | Rovelli 2022 (EVIDENCE §5), as a declared proxy | POSITED-START |
| IL-4 | Laws `μ_t`, `t ≥ 1`, on the trajectories of IL-2 and IL-3 starts | — | inherits its start's label |

**Exclusions, each for a reason other than its outcome.** Any law defined through a protocol window, function, time or readout; conditional laws on record or ready cylinders, which are preparations (R1-INF Prop. 7); mixtures with free weights; single ergodic components chosen from an admitted law; the `d = 1` Gibbs probe and other laws outside 𝒬 (O-ACC2 G4); C-ENV's Node 10 Lagrangian initial law, whose scope is an open owner question; any law with a noise or environment input, which belongs to C4 only.

**Tuning test.** For a parameterized entry, a component verdict counts toward a decision line only if it holds at every parameter value of the entry (for IL-2, every `p ≠ 1/2`; for IL-3, every `p₁ ≠ p₂`). Verdicts at some values only are reported per value as a diagnostic (natprep-1 U4 style) and match no line.

**Target-independence test (applied now, re-applied by the reviewer).**
- (TI-1) No entry's text, parameter set or reason mentions a protocol window, function, tick, recovery or any RP component. Checked entry by entry in the table above.
- (TI-2) Substitution: replacing the target, RP, by its time-reversed protocol or by the empty target leaves the list unchanged, since no entry refers to the target.
- (TI-3) Placement: every admitted `μ₀` is translation-invariant (IL-1, IL-2, IL-A3, IL-4 of IL-2) or invariant under translations orthogonal to `e₁` with the interface fixed now (IL-3, IL-4 of IL-3). The protocol windows are quantified over all placements after the law is fixed, so no law locates a register.
- (TI-4) Negative control: a law conditioned on, or prepared at, a protocol window fails TI-1 and TI-3. Control C2 checks that the rule never credits it.

**Admissible candidates considered and not listed.** A temperature or energy gradient as such (no native statement; #1363 UNSOURCED); an incoming low-entropy supply from spatial infinity under an invariant law (Substratum `:58` leaves its exclusion open, and no law is specified on `main`); an environment with fresh noise (BSM-1 H-IND fails by recurrence on finite carriers and needs an incoming supply on infinite ones). Adding any of these is an owner decision and does not change this plan's verdicts.

## 4. Statements the argument stage must score

| ID | Statement | Layer sought |
|---|---|---|
| R0 | RP is well defined for every admissible law at T and G, and it reduces to O-ACC's readout in the case of control C1 | [P-here] |
| R1 | IL-1 laws at T: P, W, H, R and N verdicts | [P-here], re-deriving O-ACC2 T1, T2, T4 where used |
| R2 | IL-2 at T, for every `p ≠ 1/2`: each component's verdict, P's origin label, `τ_g` and its class, and N | [P-here] |
| R3 | IL-3 at T, for every `p₁ ≠ p₂`: as R2, plus the comparison with IL-2 required by C8 | [P-here] |
| R4 | IL-4 laws from R2 and R3: whether P is PRODUCED at some `t_w > 0`, or only INHERITED | [P-here] |
| R5 | Noise: for any positive of R2–R4, its fate under `N_ε` (C4) | [P-here], [O] Taati if C4a applies |
| R6 | IL-A3 at T, only if §5 has admitted it before the argument starts | [P-here] |
| RG | R2–R4 at G, reported separately | [P-here] |

Each statement's verdict: ACHIEVED or NOT-ACHIEVED with a complete paper proof and every [O] item stated with its hypotheses; OPEN with the step named otherwise. Prior records on `main` that a verdict relies on are re-derived (§A.46 item 7).

## 5. A3-law coordination

**The sub-question.** For the native two-slice rule at T (and separately at G and at `d = 2`, `q = 2`, `α = 1`), do the Cesàro limits of `φ^t_* β`, `β` Bernoulli with parameter in `(0,1)`, exist, and are they product Haar? This is O-ACC2 T3, LAW-LIFT Q3's A3 and C-ENV D1.

**How each answer routes RECFORM.**

| A3 answer | Effect on 𝒬 and IL | Route for RECFORM |
|---|---|---|
| Haar at every parameter | A3 null by O-ACC2 S1⇐; 𝒬's last entry closed; IL-A3 adds no non-Haar law | The SOURCED lines of §7 have no admissible law. RECFORM's headline is among the lower lines, and the owner may decide not to run R6 |
| A non-Haar limit with dependent slices at every parameter | IL-A3 admitted with SELECTED-A3; tuning test passed | R6 runs. A one-tick value channel (O-ACC2 S1⇒) is a correlation and scores nothing; P must be MAINTAINED with ready excess, and W, H, R, N must be shown |
| Non-Haar at some parameters only | Fails the tuning test | Reported as a diagnostic; IL-A3 not admitted |
| Non-Haar with independent slices | Admitted; one-tick channel closed (S1⇐) | R6 runs on multi-tick components only |
| Existence or identity undecided | IL-A3 stays removed | Headline carries "A3 undecided"; SOURCED lines unreachable in that run (§8) |

**A3-READ, the bounded first step (reading only).**
- Read Pivato–Yassawi I and II in full; record verbatim their definitions of LCA, diffusive and harmonically mixing, and every theorem giving convergence in density, with hypotheses.
- Write the native rule as a first-order LCA on the pair alphabet `(ℤ/q)²` and tabulate, at T, G and `d = 2`, each hypothesis as MET-BY-CITATION (a cited theorem covers it as stated), NOT-MET (a cited definition visibly excludes it, with the clause), or STEP-NEEDED (the precise statement that would have to be proved). Start from paper II's sufficient conditions for `[ℤ/(p^r)]^J` (EVIDENCE §7.2).
- Record whether a Bernoulli product law with parameter in `(0,1)` on the pair alphabet falls under paper II's harmonically-mixing statement as stated.
- Read Kari–Taati Theorems 41 and 42 with their hypotheses, and record what each says about a surjective CA that conserves a nontrivial additive quantity. Record the conserved-density question at `d ≥ 2` (R1-INF, open) as a STEP-NEEDED item; the reading does not attempt it.
- At G, record the hypotheses' standing given the rigid mover transport on `main` (O-ACC2 G0), without arguing a conclusion.
- Output: one hypothesis table and a routing recommendation to the owner: (a) A3 decided by citation; (b) a named proof step for a separately authorized unit; (c) the cited results do not reach the native rule.
- Size about 4 pages. Stop at the table; no proof is attempted, and a step that needs one is recorded, not taken.

## 6. Controls (each failure voids every verdict; known answers come from records on `main`, direct substitution or definitions, not from the statements they check)

| ID | Object | Known answer |
|---|---|---|
| C1 | Selected invariant laws: product Haar (every `d`), A2 judged as a whole, the N-selected law | P is ABSENT: for Haar, `exc ≡ 0` by definition; for A2, excess vanishes on windows distinct mod `L`, so the tuning test over `L` fails (O-ACC2 T2). With `τ = 1`, sure `Rdy` and constant address, RP is O-ACC's readout and the value channel is closed (O-ACC Props. 1–2; O-ACC2 T1, T2, T4). The rule must output nothing above NO-RECORD from these laws |
| C2 | A target-prepared start: `μ₀` = Haar conditioned on the register reading a ready value at `R_M`, or any law laid out for the protocol | It may score W, H and R. It fails TI (§3). The rule must map it to RELOCATION-TO-INITIAL-CONDITION with the sub-label TARGET-PREPARED, and it must never enter 𝓛 or the headline. A rule-application check |
| C3 | A statistical correlation: the `d = 1` Gibbs probe at `p_b ≠ 1/2`, readout `M = Y₀`, `U = Z₁` (O-ACC2 G1⇒) | VR-stat holds. Under invariance the same channel links the previous pair (O-ACC2 §4.1), so W1 fails for this readout and no component is scored. The probe is outside IL in any case (G4) |
| C4b | Noise at flip probability `1/2`, every `d` | Two steps send any law to product Haar, independent of the earlier state (O-ACC2 C8; BSM-1 K-½). So every protocol has `τ_g ≤ 1` and H is NOT-ACHIEVED, and no ready event has excess after two steps. Gating |
| C4a | Taati rate, applied only if A3-READ or the argument stage first checks that current-slice noise on the second-order rule meets Taati's hypotheses | Any H positive under `N_ε`, `ε ∈ (0,1)`, has `τ_g = O(log n)` for registers of diameter `n` [O]. If the hypotheses are not checked, C4a is reported as not applied, and R5 states noise robustness only through C4b and T4 |
| C5 | Time reversal: with `R(x, y) = (y, x)`, `RφR = φ⁻¹`, to be verified by direct substitution. For an `R`-invariant start (IL-2 at `t = 0`) | Every RP verdict at `t_w > 0` equals the verdict of the mirrored protocol at negative times. A record "of the future" under the mirrored protocol is scored identically; the arrow is set by the start (Substratum `:407`; Wolpert–Kipper's time-symmetric memory types) |
| C6 | IL-3 at `p₁ = p₂ = p` | It is the IL-2 law at `p` by definition; every verdict must coincide. This is the matched comparison #1363 and PSH row G08 ask for |
| C7 | Renewal by register-only reset | Impossible for a bijection (MR-1 §3.3 Lemma R). N must locate the displaced content, and a renewal that does not is not scored |

## 7. Decision rule (first matching line; every component's status is reported in every case)

Let 𝓛 be the admissible laws of §3 at T, with IL-A3 included only if decided. A line whose condition depends on an OPEN component of a law in 𝓛, and is neither met nor excluded, is not passed over: the rule stops at INCONCLUSIVE (line 7), naming that step.

1. **VOID** if any of C1–C3, C4b, C5–C7 fails its known answer (C4a counts only when applied).
2. **SOURCED-RECORD, REUSABLE** if a law of origin SELECTED or SELECTED-A3 has P (PRODUCED or MAINTAINED), W, H with `τ_g ≥ 2`, R, and RENEW-∞, all ACHIEVED under the tuning test. Text: "a reusable recording mechanism under [law], at grade [g], persistence [τ_g, class]; operational realization not established". With SELECTED-A3 the text adds: "the law is reached by the dynamics from an unselected low-entropy start (PASSES-A3)".
3. **SOURCED-RECORD, SINGLE-USE** if line 2's conditions hold except RENEW-∞. Text: "a sourced write–hold–read cycle; renewal [RENEW-2 achieved / not achieved / open]; no reusable mechanism is claimed".
4. **RELOCATION-TO-INITIAL-CONDITION** if, for a law of origin POSITED-START (or IL-4 inheriting it), W, H and R are ACHIEVED under the tuning test. Text: "write, hold and read under a posited initial condition: resource [PRODUCED from the start / INHERITED]; renewal [status]; the departure from equilibrium is supplied by the initial law, a past-hypothesis analogue". Reported with exactly the components achieved, and nothing stronger.
5. **PARTIAL-RECORD** if some law in 𝓛 achieves W but not all of H and R. Text names the achieved components exactly, for example "write and hold under IL-2, no read; resource INHERITED; no renewal", with the origin label.
6. **NO-RECORD** if every law in 𝓛 has W NOT-ACHIEVED. P's status per law is reported.
7. **INCONCLUSIVE** otherwise, naming the first OPEN step and its law, with every decided component listed.

**Reachability.**

| Line | Fires when |
|---|---|
| 1 | A control's known answer is not reproduced |
| 2 | A3 is admitted as non-Haar (§5) and R6 shows all four components and RENEW-∞; or an IL-1 law does so, which C1 excludes for the laws decided on `main` |
| 3 | As line 2 with renewal not shown |
| 4 | R2, R3 or R4 shows W, H and R at every parameter |
| 5 | A copy occurs under an admitted law but the record is lost within 2 ticks or cannot be read through the register |
| 6 | No admitted law writes |
| 7 | A needed component exceeds the size limit of §10, or a premise outside §§1–3 is needed |

If A3 is undecided when the argument starts, lines 2 and 3 have no admissible SELECTED law beyond those of C1 and cannot fire in that run. That is disclosed in §8 and is the reason for the sequencing gate of §9.

## 8. Disclosure of what is known in advance

- **Fixed by records on `main`.** IL-1 laws give no component (C1). The `d = 1` Gibbs probe scores nothing (C3). Noise at `1/2` erases within two steps (C4b).
- **Expected by the writer, not argued.** Translation-invariant entropy density is conserved by the rule (C-ENV D1 R3, AW-CENV-2). Any ready excess under an admitted start that is not IL-1 or IL-A3 therefore draws on the start's departure, so lines 2 and 3 can only be reached through IL-A3. With A3 undecided the writer expects the headline to be RELOCATION-TO-INITIAL-CONDITION, PARTIAL-RECORD or NO-RECORD. The writer has no expectation about which, about whether the linear rule copies a source into a ready register under IL-2 or IL-3, or about `τ_g`. These are the unit's informative outputs.
- **A3.** At G the rigid mover transport (O-ACC2 G0) leads the writer to expect, without argument, that Pivato–Yassawi's diffusivity hypothesis is not met there; at T the writer has no expectation.
- The disclosed expectation is not evidence (§A.22). A relocation verdict follows partly from the criterion chosen, and does not show that no justified law supports a sourced record (§A.29).

## 9. Stages, sequencing and stop condition

1. **Stage 0 (this plan and EVIDENCE.md).** Independent non-author plan review. Revisions before acceptance only.
2. **Stage 1, A3-READ (§5).** Needs owner authorization and a designated writer. Reading only.
3. **Gate.** The owner decides from A3-READ's routing whether to authorize an A3 proof unit first, or to run RECFORM-1 with A3 undecided and lines 2–3 disclosed as unreachable.
4. **Stage 2, RECFORM-1 argument.** Paper-only scoring of §4 under §§1–3, controls first. Needs owner authorization.
5. **Later work (each needs separate authorization).** Any computation, enumeration or simulation (for example, finite-torus checks of `τ_g`); an A3 proof; any Lean statement; operational realization of a read; any widening of IL.

**Stop.** One report, at the first of: every statement scored and the rule applied; a failed control (VOID); a step needing a premise outside §§1–3 (recorded, not adopted; INCONCLUSIVE); one plan, one argument and one review round exhausted without closure. A positive outside IL starts no second criterion.

## 10. Size

The argument stage is at most about 12 pages. A component that needs more than about 2 pages of new argument for one law class is OPEN, with the step named.

## 11. What the unit does not establish

- **No operational realization.** No embedded observer, executing selector, sourced setting or read coupling; O-ACC stays UNSOURCED / NOT PASSED, and O-INS stays blocked.
- **No reusable mechanism without RENEW-∞**, and no mechanism at all from a correlation.
- **No selection of a law.** IL admits laws for testing; IL-2 and IL-3 stay posited and unadopted.
- **No source for the initial condition.** A relocation verdict locates the resource in the start; it does not explain the start (#1112 stays open).
- **No temperature.** IL-3's parameter is a proxy; #1363's gradient stays unsourced.
- **Nothing beyond T and G**, beyond the noise model N, or for laws outside IL.
- **Nothing on A3 itself** beyond the reading table, unless a separately authorized proof unit decides it.
- **Nothing quantum.** No noncommuting instrument, Born rule, interference or Bell coverage (O-ACC C9).
- **Nothing established on `main`.** Author work awaiting independent review (§A.46).

## 12. Invariant to checkpoint (§A.41)

| Invariant asserted | Checkpoint that measures it |
|---|---|
| Unchanged rule, coefficients and carrier | §1 equation; the reviewer compares each substitution in the argument with `papers/SM.md:296,298` |
| IL fixed before any argument | Plan commit precedes every argument commit; the reviewer diffs §3 between the accepted plan and the report |
| IL independent of the target | TI-1 to TI-4 in §3, re-applied by the reviewer; C2 |
| Four components scored separately | The report's component table has one row per law class and tuple and one column each for P, W, H, R and N, with no merged cells |
| Correlation scores nothing | C3; the reviewer checks that no verdict cites a correlation alone |
| "Reusable" printed only with RENEW-∞ | Text search of the report for "reusable" against N's verdict |
| Relocation never reported as sourced | Origin labels in the component table; line 4 text |
| Controls evaluated before verdicts | Report order: controls section precedes the rule section; any failure stops at line 1 |
| Tuning test applied | Per-parameter diagnostics are separated from line-matching verdicts in the report |
| No computation or Lean | The writer's statement and the branch diff: paper files only |
| No off-`main` proof imported | §A.42 item 8 table in the report |
| A3 status carried | The headline names A3's state; IL-A3's admission is cited to a recorded decision |
| No new postulate adopted | §0 statement; the reviewer checks that no IL entry is called adopted or selected for nature |
