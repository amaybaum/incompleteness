# #1556 STRING-2: native confinement and emergent effective strings (plan, rev0)

## Status

- **Stage.** Plan for independent non-author plan review. No argument has been made and no computation has been run. Execution and any premise adoption need separate owner approval.
- **Authorization.** Planning only. Owner `amaybaum`, decision of 2026-11-30T15:08:10Z, recorded at #1556 comment 7282546438 and #914 comment 7282543616; quoted in EVIDENCE §0:

  > STRING-2: Build on OI-STRING and distinguish native confinement from emergent effective strings.
  >
  > Every proposed physical posit must satisfy the amended §A.29 requirements, including independent physical motivation, preservation of established results, independent predictions and rejection criteria.
  >
  > Planning is explicitly authorized for all five new investigations. Execution and premise adoption require separate approval.

  Writer: Claude, as recorded in both comments.
- **Pin and home.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`; `Main:n`, `SM:n`, `GR:n` are lines at the pin. Directory `verification/audits/foundations/string2-1556-20261130/`, beside the OI-STRING record `oi-string-bridge-1556-20261125/` and the OI-STRING unit `oi-string-tmax-1556-20261130/`. Branch `research/string2-1556-20261130`. Guiding draft PR: to be opened after the first commit (§A.43). Labels E, O and X refer to EVIDENCE.md; KS labels are this plan's controls (§5).
- **Scope.** Paper-only: source reading and hand derivation. Excluded: computation, Lean, manuscript, ledger or registry edits, adoption of any premise, CI dispatch, freeze and merge. Execution needs a lane under the owner's execution cap (EVIDENCE §0).
- **Proportionality.** The unit reuses OI-STRING's definitions and controls and A5-PHYS's candidate classes and must-preserve set rather than defining new ones. Every element below feeds a decision rule or a control.

## Goal link (§A.47)

- **Item served.** #1556 (tier Exploratory, owner, #1556 comment 7163940263; the work "must not displace existing higher-tier active work").
- **What this work decides for it.** For each of four named mechanism candidates, whether it yields a physically meaningful string-like excitation, at which level (native, induced law, observer lift), with stability and dynamics derived from the candidate's own rule; and, where it does not, which requirement fails. This is the first milestone the owner names, and it decides the standing of row S1′ of the bridge map (REPORT-r3 §2, "the earliest unsupported OI -> strings step") for each named mechanism.
- **What it cannot decide.** Any correspondence with string theory (deferred, below); physical selection of any rule; operational realization by an observer. No expected outcome is part of the link; expectations are disclosed separately.

## 1. Levels and definitions (fixed in advance)

**Levels.** Every statement carries exactly one level label.

| Level | Object | Corpus anchor |
|---|---|---|
| **L0 native** (O-rule) | Configurations of the substratum rule on Z^d and their deviations from a stated background solution | Main:738 (xiii); Main:298 |
| **L1 induced law** (O-law) | Visible transition laws of finite regions V under the hidden prior, Π-V | Main §3.2; GR §3.2 lemma (a) (GR:112–118); GR App. B |
| **L2 observer lift / coarse-grained** (O-lift) | Features of an observer-level description: Π-L (L_obs, SM:232), Π-M (the readout of SM:811 and its measure, SM:809), or a fixed coarse-graining Π-C (named hypothesis H-CG, §3 C4) | SM:232, SM:809, SM:811 |

**D1. Background and deviation.** A background is a solution b of the rule, fixed before the test (named hypothesis H-BG where the rule is not linear). A deviation is a second solution x; its support at time t is Δ(t) = {a : x(t)(a) ≠ b(t)(a)}. For a linear rule a deviation is the solution x − b (N-diff); for a nonlinear rule it is not a solution by itself, and only Δ(t) is used.

**D2. Tubes.** For d = 3, a lattice curve γ that is an axis line or a closed axis-aligned rectangle, and r ≥ 0: N_r(γ) = {a : ℓ∞-distance from a to γ ≤ r}. For γ the a_3-axis, N_r(γ) is OI-STRING's Cyl_r.

**D3. Native confinement (L0).** A deviation is natively confined to N_r(γ) if Δ(t) ⊆ N_r(γ) for every t ≥ 0 on Z^d (stay time τ = ∞ in OI-STRING's sense). A finite stay time, however long, is not confinement. On a finite torus no confinement is stated (every orbit is periodic).

**D4. String-like geometry (SL).** The deviation is natively confined to N_r(γ), and the positions along γ at which Δ(t) is nonempty, over the window, cover an interval of length at least 8(2r + 1), or all of γ. The ratio 8 is fixed here and is not revised.

**D5. Stability (ST).**
- **ST1 (invariance).** The excitation is defined by a stated condition on (x(t−1), x(t)) that is proved to be preserved for every t ≥ 0. A finite-horizon observation does not meet ST1.
- **ST2 (robustness).** Under the minimal perturbation class P_min, fixed now as: one site of N_r(γ) changed by one representative unit, or one site at ℓ1-distance ≥ 3 from N_r(γ) changed by one unit, the perturbed configuration stays in the class or its deviation stays confined. A perturbation that breaks confinement is named, and the excitation is labelled FRAGILE.

**D6. Dynamics (DY).**
- **DY1 (longitudinal).** Some datum in the class has content that moves along γ with nonzero velocity, shown by an exact solution or a derived equation.
- **DY2 (transverse).** Some datum in the class has a tube location that changes in time: no single N_r(γ) with r fixed contains Δ(t) for all t, while for every t some translate of N_r(γ) does. An excitation whose support stays in a set fixed by its initial data for all t is RIGID.
- **DY3 (own equation).** An evolution law for the excitation's own degrees of freedom (its content along γ, and its location where DY2 holds) is derived from the rule, not posited.

The physical reason for DY2 is fixed now: a string's degrees of freedom include its transverse displacement, so a line excitation pinned by its initial data is a wire, not a string.

**D7. Physically meaningful string-like excitation.** SL, ST1, ST2 without FRAGILE, DY1, DY2 and DY3, all derived at paper level from the candidate's own rule, with the preserved results of §2 intact. At L0 this is a **native string**.

**D8. Emergent effective string (L1 or L2).** For a named description Π, a feature of Π(history) that satisfies the analogues of SL, ST1, ST2 and DY1–DY3 for Π's own variables over a stated window, while the underlying L0 deviation is not natively confined (D3). If the L0 deviation is also confined, the object is native, and the L2 feature is its description.

**D9. Separator (native versus emergent), fixed in advance.** Exterior independence XT: for a candidate localized in N_r(γ), and every finite region V at ℓ1-distance ≥ 2 from N_r(γ), the L0 content of V equals the background's at every time. Native confinement implies XT. An emergent effective string over a rule whose deviations exit N_r(γ) fails XT at a finite time. For a rule in OI-STRING's class 𝓛, γ the a_3-axis and data in a class P1 covers, the deviation has left Tube_r ⊇ N_r(γ) at t = T_up(r) + 1, and its L1 consequence is OI-STRING's cell N2 × Π-V: the visible difference δ_V has support outside N_r(γ) at that time, for V as in that cell. Only the direction L0 ⇒ L1 is used; the converse is not assumed (§A.34).

## 2. Preserved results and the obstruction guard

**Preserved, fixed now (these are the controls of any posit, §A.29 Layer-0 test).**

| Id | Result | Support layer | Use |
|---|---|---|---|
| P1 | The confinement obstruction within its scope: REPORT-r3 §5.2, Proposition (a)–(c) and Corollaries 1–3 (EVIDENCE E1–E3), as OI-STRING's verdict leaves it (§4) | Paper proof, one independent review, preserved; OI-STRING re-derivation pending | Guard G |
| P2 | Coupling-graph causal cone, Main:370 | Paper; kernel for the pointwise step | Any excitation moves at most one site per tick |
| P3 | M-1, M-8, M-10, M-11 of A5-PHYS (EVIDENCE §4), as observed content at the observer level | As A5-PHYS states each | A mechanism whose rule fails one of them is reported with that cost |
| P4 | Ledger (vi), spatial isotropy (an empirical input of the reconstruction) | Empirical input | Bears on any mechanism whose excitations exist only along lattice axes |
| P5 | DELIVER-1 Theorem 2.2; UNIV-1 Lemma 2.2, Proposition 1.4; MEAS-Q MQ1, MQ2 (EVIDENCE §3) | [W], [EC], as each record states | Known answers (controls); not re-argued |
| P6 | SM:835, the stated absence of GUT-chain cosmic strings | Manuscript statement | Bears on C2 only |

**Guard G (the obstruction is not contradicted).** For each candidate statement the report lists the hypotheses of P1 (rule in 𝓛: E1 form, alpha a unit, d ≥ 2; data class (F), and (P_{L_z}) or (X) where OI-STRING extends them; tube; setting) and names the hypothesis the statement lies outside of: linearity (rule outside 𝓛), level (an L1 or L2 object), or data class not covered. A statement at L0 that asserts confinement inside every covered hypothesis contradicts P1. Such a statement is rejected (GUARD-CONFLICT). If it comes with an explicit datum, the datum is reported to the owner as a candidate counterexample to P1, to be adjudicated under OI-STRING's rules and not here, and the candidate stops.

**What the guard allows.** A mechanism may circumvent P1's hypotheses: a rule outside 𝓛, an L2 object, or a data class P1 does not cover. Circumventing a hypothesis is stated as that, not as a weakness of P1. P1 is never restated as a no-go beyond its scope (Code Review Rules, "Bridge and no-go scope").

## 3. Candidate mechanisms

Dynamics are drawn only from the A5-PHYS candidate classes (EVIDENCE §4): W0 (`LIN_V`, A5), W1f (`AFF_V^fix`), W1 (`AFF_V`), W3 (`LIFT`), W4 (`G`) and X1 (`G` \ `AFF_*`). The concrete rules are those the corpus already states: E1 (𝓛, inside W0), the affine S1 of SM:240 (W1), the rounded rule Q = R_{2^16} of SM:294 (X1, UNIV-1 Proposition 1.4) and its q = 2 member U₂ (W4). No other rule is introduced. A class-level verdict needs a proof covering the class; a member shown to fail rejects only that member (A5-PHYS (h2)).

Every candidate states its physical premise first, then its formal reading, then the support levels of amended §A.29: mathematical (consistent; productive), physical (independently motivated; plausible mechanism), empirical (compatible; distinctive consequence observed). Plan-time levels are recorded in EVIDENCE §6 and re-assessed in the report. Producing a string is not physical motivation; mathematical consistency is not physical justification; an independent prediction is not empirical confirmation.

### C1. Stable collective excitations (linear and affine dynamics)

- **Physical premise.** Many coupled disturbances can form a pattern whose parts sustain one another, so that the pattern keeps its shape as a unit while it propagates.
- **Formal reading.** L0: a natively confined string-like deviation of a W0, W1f or W1 rule. L2: under W3 (a linear lift), a solution of the observer-level linear wave equation whose energy fraction in N_r(γ) stays at least one half for a time growing faster than r.
- **Named hypotheses.** None at L0. At L2, H-bridge of A5-PHYS (the lift is the leading-order description; SM:232 states the map is not proved).
- **Status.** No posit is added at L0. W1f and W1 are A5-PHYS weakenings under test, not adopted.
- **Stability and dynamics to derive.** At L0 for W1f and W1: whether deviations obey the linear part (A5-LA D2), so that P1 applies to them when the linear part is in 𝓛. At L2: transverse localization in the stated energy-fraction sense, with ST and DY.
- **Distinguishing consequence.** A collective native string in a linear or affine rule would contradict P1 inside its scope. One at L2 would carry finite energy per unit length in a homogeneous linear medium.
- **Rejection criterion.** At L0, GUARD-CONFLICT for any member whose linear part is in 𝓛 and whose data class P1 covers. At L2, rejected if every transversely localized solution in the stated sense either has infinite energy per transverse slice or loses its energy fraction within a time of order r, by a cited [background] result on the homogeneous linear wave equation, checked before use.

### C2. Topological defects and conserved winding

- **Physical premise.** An extended object is stable when removing it requires a change that no local step can make: a phase that winds by a whole turn around a closed loop cannot unwind by small local changes.
- **Formal reading.** H-PH, the U(1) reading of the SM:811 map: a site value k ∈ Z/q is read as the phase e^{2πik/q}, and a link difference as its representative in (−q/2, q/2]. The winding of a closed lattice loop is the sum of its link differences divided by q. A vortex string is an excitation in N_r(γ) such that loops outside N_r(γ) that encircle γ once have nonzero winding. Admissibility A outside the core: every link with both ends outside N_r(γ) has difference of modulus at most εq, and every site outside N_r(γ) changes by at most δq per tick, with ε = δ = 1/8 fixed now. This is an L2 object (an E-def object of a Π-M-type readout); its underlying L0 deviation is tested separately by XT.
- **Named hypotheses.** H-PH (a candidate in the corpus, SM:809 "under-determined"; owner question Q2). The values of ε and δ are fixed above and are not revised.
- **Status.** H-PH is a readout, not a substratum posit. No rule is added; the dynamics are E1 at d = 3 (W0) or Q (X1) as above.
- **Stability and dynamics to derive.** Whether A implies conservation of the winding of every encircling loop outside N_r(γ) (to be derived, not assumed); ST1: whether A is preserved by the rule for every t on a stated nonempty class containing a configuration with nonzero winding. DY: motion of the vortex line under the rule. XT (D9) for the underlying deviation.
- **Distinguishing consequence.** An integer charge conserved on the class; a vortex line cannot end except on a defect or at the boundary of the class. If the L0 deviation is not confined (P1 for E1), the vortex is emergent (D8) and fails XT.
- **Rejection criterion.** Rejected if, for every class stated in advance, an admissible configuration with nonzero winding is shown to leave A at a finite time, or the winding changes, under the candidate rule. Rejected as REPRESENTATIONAL if its verdict changes under an automorphism k ↦ uk of Z/q (u a unit) without a physical premise fixing the identification (control KS10). A derived vortex tension or density is checked against P6 and the [background] cosmic-string bounds before it is reported.

### C3. Nonlinear stabilization

- **Physical premise.** A site's response to its neighbourhood is not proportional to the stimulus: below a threshold it does not respond, so a weak disturbance cannot spread across a quiet layer, while a stronger one does.
- **Formal reading.** The threshold of the rounded rule: G(s) = ⌊(s + 1)/3⌋ vanishes exactly for |s| ≤ 1 (UNIV-1 RZ form), and g(s) = ⌊(s + 1)/3⌋ mod 2 vanishes for s ≤ 1 and s ≥ 5 (U₂). Rules: Q (X1) on a uniform background c, and U₂ (W4) on its parity-uniform backgrounds. The backgrounds are fixed now: c = 2^15 (UNIV-1's embedding window) and c = 0 (the vacuum, explosive, control KS8) for Q; the sixteen backgrounds of DELIVER-1 §2.1 for U₂.
- **Named hypotheses.** H-BG (which background is the physical vacuum) is open and carried into every conclusion. The rule choice is an A5-PHYS candidate, not adopted (§A.50 item 6).
- **Status.** The rounded rule is the published nonlinear candidate (SM:294, SM:298, SM:1416). Its independent physical motivation is to be stated by the report and tested by the target-citing test of A5-PHYS K7: a premise that states, or is equivalent to, confinement is not an independent motivation.
- **Stability and dynamics to derive.** Native confinement is already in the corpus (P5): for all time under U₂ (closure invariance), and under Q while the inner boundary layer stays within one unit of c (MQ1, MQ2) and in the ternary line sector (Lemma 2.2). To derive: ST1 for all time for a stated Q class (not a window); ST2 under P_min; DY1 (Lemma 2.2 gives a one-dimensional rule on the line); DY2 for some datum; DY3.
- **Distinguishing consequence.** Confinement with a threshold: deviations whose boundary amplitude exceeds one unit spread (MQ1 converse), so confined excitations have a bounded amplitude in units of the alphabet. XT holds at L0 for confined data.
- **Rejection criterion.** For a member: rejected if every datum in the stated class leaves confinement at a finite time (only windowed confinement), or if the class is empty on the fixed backgrounds. As a physical string mechanism: rejected if every confined excitation is pinned to lattice axes and no orientation-independent long-wavelength limit is derived, since that contradicts P4; and reported with the cost if its confining regime coincides with the regime in which M-8 requires linear propagation at low amplitude. A member's RIGID label (DY2 fails) does not reject the mechanism; it gives CONFINED-NOT-STRING.

### C4. Extended structures through observational coarse-graining

- **Physical premise.** An observer with finite resolution sees only averaged quantities, and an averaged quantity can keep a persistent line-shaped pattern while the underlying disturbance spreads, as a wake or a caustic does.
- **Formal reading.** A feature of Π-V, Π-M (as in OI-STRING Part C), or of Π-C under H-CG: the complex mean of the H-PH phase e^{2πik/q} over disjoint cubes of side b = 2r + 1, read at every tick; the Π-C deviation support is the set of cubes whose mean differs from the background's by more than 1/4 in modulus. b and the threshold 1/4 are fixed now. Π-L is UNDETERMINED in advance (SM:232: "the map φ→L_obs→Δ_g is not proved").
- **Named hypotheses.** H-CG (Π-C as the observer's coarse description; owner question Q1); H-PH where Π-M or Π-C is used.
- **Status.** H-CG is a description choice motivated by ledger (xv) (finite observer resolution). It is introduced, if the owner permits, as a named investigative hypothesis, not adopted.
- **Stability and dynamics to derive.** D8's analogues of SL, ST and DY for Π's variables over a stated window W; the ratio of W to the native exit time T_up(r) + 1.
- **Distinguishing consequence.** For a rule in 𝓛, an emergent string fails XT and, where OI-STRING's N2 × Π-V cell is TRANSFERS, leaks into the visible difference δ_V outside N_r(γ) at t = T_up(r) + 1 (D9).
- **Rejection criterion.** Rejected if the feature does not persist beyond a fixed multiple, 4, of the native exit time T_up(r) + 1, or if it persists only for a choice of b or of the readout made after results, or if it is a relabelling of a spreading native solution with no own dynamics (DY1–DY3 fail for Π's variables).

### Not opened

- **Gauge-sense flux tubes** (S1′ route (a), SM §6.5): they need the induced measure and readout that SM:809 leaves under-determined (OI-STRING C-4, an owner decision).
- Rules outside the A5-PHYS classes, and members of them not listed above.
- Any string-theory correspondence (below).

## 4. Dependence on OI-STRING (conditional branches)

STRING-2's execution reads OI-STRING's verdicts from its report after independent result review (precondition E-1). Each branch is fixed now.

| OI-STRING outcome | Branch | Guard scope and effect |
|---|---|---|
| A-C2 CONFIRMED; Part B T-EXACT, T-BRACKET or T-KNOWN | **B1** | G covers 𝓛 with d ≥ 2, class (F), and each class and tube for which QB5–QB6 return EXTENDS. T_up(r) in D9 and C4 is the proved upper bound |
| A-C2 CONFIRMED-NARROWER; T-NARROWER | **B2** | G covers the narrowed scope only. Inside 𝓛 but outside that scope, native confinement stays open, belongs to OI-STRING's recovery and is not opened here |
| A-C2 INCONCLUSIVE; T-OPEN | **B3** | G uses the landed record's scope as written (EVIDENCE E2, T_up = 4r + 3). Every STRING-2 verdict using P1 carries "conditional on the landed record §5, not re-derived" |
| A-C2 REFUTED; REFUTES-RECORD | **B4** | STRING-2 stops before any verdict that uses P1, and the owner decides whether to replan |
| VOID | **B5** | STRING-2 waits for a valid OI-STRING outcome |
| QB5 for class (X): NOT-EXTENDED or NOT-REACHED | any | Native confinement of tube-extended data in 𝓛 stays open. C1 at L0 does not open it |
| Part C N2 × Π-V: UNDETERMINED or DOES-NOT-TRANSFER | any | The L1 leakage consequence in D9 and C4 is UNDETERMINED; the L0 form of XT is unaffected |

If the owner waives E-1, branch B3 applies to every item.

## 5. Controls with known answers (reproduced by hand before any verdict)

| Control | System | Known answer | Governs |
|---|---|---|---|
| **KS1** | OI-STRING K1: E1, point source | Not confined; first exits Tube_r at t = r + 2 | D3, D9 |
| **KS2** | OI-STRING K2: time-reversed point source, T0 = r | Stays through t = 2r + 2, exits at 2r + 3: a long stay that is not confinement | D3 |
| **KS3** | OI-STRING K3: d = 2, q = 7, alpha = 0 | Confined with period 4 in every tube containing D, outside 𝓛, decoupled: DY1 fails and M-8 fails; not a string | D6, D7 |
| **KS4** | S1 of SM:240 (W1) | Hand check on one pair of solutions that their difference solves the linear part x(t+1) = x_{i−1}(t) + x_{i+1}(t) − x(t−1) mod 5 | C1 (affine reduction) |
| **KS5** | U₂ on a parity-uniform background, data in a box tube (DELIVER-1 Theorem 2.2, Lemma 2.3(a)) | Confined for all t ∈ Z within the 2-neighbour closure of A_0; RIGID (DY2 fails) | C3, D6 |
| **KS6** | Q, UNIV-1's W1 signal on the line Ze_1, background c = 2^15 (UNIV-1 [EC E1]) | Confined to the line; moves along it by 2 sites per 6 ticks (DY1); no transverse motion exhibited | C3 |
| **KS7** | Q, finite segments (UNIV-1 [EC E6a, E6]) | A finite segment of UNIV-1's W1 signal leaves the line sector; a finite W2 segment is frozen (confined, DY1 fails) | C3, D5 |
| **KS8** | Q, vacuum c = 0 (UNIV-1 [EC C1, C2]) | A seed grows at the light-cone speed: not confined | C3, H-BG |
| **KS9** | Q, MQ1 converse, by hand | Background site with x(t−1) = c and one neighbour at c + 2: neighbour sum 6c + 2, ⌊(6c + 3)/3⌋ − c = c + 1 ≠ c (perturbed); at c + 1: ⌊(6c + 2)/3⌋ − c = c (not perturbed) | C3 threshold |
| **KS10** | H-PH winding, q = 8 | Plaquette values 0, 2, 4, 6 in order: differences 2, 2, 2, 2, winding +1. Under k ↦ 3k: values 0, 6, 4, 2, differences −2 each, winding −1. Values 0, 4, 0, 4: differences of exactly q/2, whose representative depends on the half-open convention; such links are excluded outside N_r(γ) by A | C2 |
| **KS11** | OI-STRING K1 at d = 3, γ the a_3-axis, V = {(r + 2)e_1} (ℓ1-distance 2 from N_r(γ)) | The coefficient of x(r + 3) at (r + 2)e_1 is alpha^{r+2}, a unit: XT fails at t = r + 3 | D9, C4 |

**Effect of a failed control.** KS1, KS2 or KS11 voids the separator D9 and every native/emergent label (unit outcome VOID). KS3 voids D7. KS4 voids C1's affine reduction. Any of KS5–KS9 voids C3. KS10 voids C2.

## 6. Decision rules (first match; not relaxed after results)

### Per candidate and level

1. **VOID.** A control governing the candidate fails.
2. **GUARD-CONFLICT.** Guard G, §2.
3. **REJECTED(criterion).** The candidate's rejection criterion (§3) is met by a written derivation or an explicit datum, or a preserved result P1–P4 fails for it under its hypotheses. Only the member shown is rejected unless the proof covers the class.
4. **STRING(level).** D7 at L0 (**NATIVE-STRING**) or D8 for a named Π (**EFFECTIVE-STRING(Π)**), each requirement derived at paper level, P2–P4 intact, and one independent prediction beyond the existence of the excitation identified and derived (§A.29 Layer-0 test).
5. **CONFINED-NOT-STRING(missing).** Native confinement (D3) with ST1, or a persistent L1/L2 feature with ST1, but one of SL, ST2, DY1, DY2, DY3 fails or is not derived; the missing items are named (RIGID, FRAGILE, NO-DY1, NO-DY3, NOT-SL).
6. **UNDETERMINED(node).** None of the above; the node is named.

Each label carries its level, rule (member and background), named hypotheses, the guard line (which hypothesis of P1 it circumvents) and the three §A.29 support levels. STRING at the mathematical level is reported as mathematically supported, not physically established.

### Unit outcome

| Clause | Condition | Outcome |
|---|---|---|
| U0 | KS1, KS2 or KS11 fails | **VOID** |
| U1 | OI-STRING branch B4 or B5 | **HALTED-UPSTREAM** |
| U2 | Some candidate is NATIVE-STRING and passes the skepticism pass | **NATIVE-STRING-IDENTIFIED**, with member, background and hypotheses |
| U3 | Some candidate is EFFECTIVE-STRING(Π) and passes the skepticism pass; none is NATIVE-STRING | **EFFECTIVE-STRING-IDENTIFIED(Π)** |
| U4 | Some candidate is CONFINED-NOT-STRING; none is STRING | **CONFINEMENT-WITHOUT-STRING**, naming what each lacks |
| U5 | Every candidate is REJECTED or GUARD-CONFLICT | **NO-SUPPORTED-MECHANISM** (scoped to the four candidates and their listed members) |
| U6 | Otherwise | **INCONCLUSIVE**, naming each UNDETERMINED node |

Every candidate's label is reported whatever the unit outcome. No label is a statement about S1′ beyond the named mechanism and level, or about rules and descriptions not listed.

### §A.31 classification

| Outcome | Class | Propagation |
|---|---|---|
| U2, U3 | NEW if the excitation and its dynamics were not on record | Reported to the owner; S1′ standing for that mechanism changes only by owner decision |
| U4 | ELABORATING, or NEW where a requirement's failure exposes an unstated assumption | Reported to the owner |
| U5 | NEW for each rejection on a criterion not already settled | Reported to the owner |
| U6, U0, U1 | BORDERLINE (non-gem) | Record-only |

**Productivity test.** Known before the argument and excluded: P5's statements, KS1–KS11, OI-STRING's verdicts, and the RIGID label of U₂ (KS5). The unit is a gem only if it derives a fact strictly stronger than these (for example ST1 for all time for a Q class, DY2 for any member, conservation of winding on a stated class, or an XT failure time below the light-cone bound) that constrains the S1′ row or exposes a hidden assumption.

## 7. Skepticism pass (§A.31), applied to every favourable branch

For every STRING or CONFINED-NOT-STRING label, and for any reading that favours a mechanism:
- **SK1, horizon.** Does any step rest on a finite-horizon observation? It then meets no ST1.
- **SK2, inertness.** Is the confinement that of a frozen or decoupled pattern (compare KS3, KS5, KS7)?
- **SK3, tuning.** Were the background, the tube, ε, δ, b or the readout fixed in §1–§3, or chosen after a result?
- **SK4, target-citing.** Does a premise state, or imply by itself, confinement or the string's existence (A5-PHYS K7)?
- **SK5, representation.** Does the verdict survive a relabelling of the alphabet (A5-PHYS K6; KS10 for C2)?
- **SK6, preserved content.** Do P2–P4 still hold, in particular isotropy (P4) and low-amplitude propagation (M-8)?
- **SK7, scope loophole.** Does the excitation exist only through a degenerate member (alpha non-unit, d = 1) or a hypothesis the corpus marks as outside its class?
- **SK8, relabelled spreading.** For an L2 object: is it a feature of a spreading native solution with no own dynamics?

A raised flag downgrades the label to CONFINED-NOT-STRING, REJECTED or UNDETERMINED as the flag determines, and is recorded.

## 8. Disclosure: known and expected outcomes (planning-time sketch, not evidence)

- **Known.** P5 and KS1–KS11. In particular, native confinement for all time is already shown for U₂ (DELIVER-1 Theorem 2.2 [W, EC]) and is RIGID, and Q has confined line signals with a derived longitudinal rule (UNIV-1 Lemma 2.2 [W]) and no exhibited transverse motion (UNIV-1, missing off-line transfer).
- **Expected.** C1: GUARD-CONFLICT at L0 for members with linear part in 𝓛; REJECTED or UNDETERMINED at L2. C2: UNDETERMINED at ST1 (invariance of A under E1 or Q is not on record) unless Q2 is answered. C3: CONFINED-NOT-STRING (RIGID) for U₂; CONFINED-NOT-STRING or UNDETERMINED for Q, with a possible P4 cost from axis pinning. C4: UNDETERMINED unless Q1 permits Π-C. Expected unit outcome: U4 or U6.
- **Reachability.** Every clause is reachable: U2 needs DY2 for a C3 member or a C2 vortex at L0; U3 needs C2 or C4 at L2 under Q1, Q2; U5 needs every listed member rejected.

## 9. Stop conditions

The unit stops an item, recording the step and giving UNDETERMINED, at any step that needs: a computation; a rule or background not fixed in §3; adoption of a premise; a choice of the Π-M measure (SM:809); the map φ → L_obs (SM:232); Lean work; or a manuscript change. It stops the whole unit at a failed control (§5), at a GUARD-CONFLICT with a datum (§2), or at branch B4 or B5. It ends once every candidate has a label at each level it states and the skepticism pass is recorded; nothing beyond §3 is opened.

**Computations that would need separate owner authorization (none is run).** C-1: invariance of A under E1 or Q on small tori. C-2: search for DY2 data in Q within the line sector and its neighbours. C-3: persistence of Π-C features against T_up(r). Each would carry its own preregistered rule and would not change a verdict of this unit after the fact.

## 10. Deferred: string-theory correspondence

Not opened: effective string equations (S2), quantization (S3, blocked by #1558), critical-string content (S4), the holography ladder H1–H6 and the direction recorded at #1556 comment 7188019554. A later stage may open them only after a STRING verdict and a separate owner decision.

## 11. Owner questions

- **Q1.** May execution use H-CG (Π-C, §3 C4) as a named investigative hypothesis, or is C4 restricted to Π-V, Π-L and Π-M?
- **Q2.** May execution use H-PH (the U(1) reading of SM:811) as a named investigative hypothesis for C2 and C4, given that SM:809 leaves the readout under-determined?
- **Q3.** Precondition E-1: wait for OI-STRING's reviewed report (default), or run under branch B3?

## 12. Invariants and checkpoints (§A.41)

| # | Invariant | Checkpoint |
|---|---|---|
| I1 | Only `.md` files in the unit directory change | Branch diff against the pin |
| I2 | No premise adopted; every named hypothesis carried | The report's hypothesis table lists H-BG, H-PH, H-CG, H-bridge with status and the verdicts using each |
| I3 | Controls precede verdicts | Report §1 reproduces KS1–KS11 with the answers above |
| I4 | Rules not relaxed | The report records PLAN.md's SHA-256 at acceptance, equal to the blob at the report commit |
| I5 | Guard applied | Every candidate row has a guard line (§2) |
| I6 | Levels kept | Every verdict row has one level label; no L0 no-go is restated at L1 or L2 |
| I7 | OI-STRING branch stated | The report names the branch of §4 and the OI-STRING report commit it read |
| I8 | Off-`main` references classified | The report carries the trace of EVIDENCE §7, updated |

## 13. Does not establish

- That nature's rule is any listed member, that any background is the vacuum, or that any named hypothesis holds. No correctness band moves.
- Any correction of P1 or of OI-STRING's verdicts; a candidate counterexample goes to the owner.
- Absence of strings for rules, descriptions or mechanisms not listed.
- Gauge confinement in the SM §6.5 sense, or any string-theory correspondence.
- Any manuscript change; findings bearing on manuscripts are listed for a separate owner decision (§A.25, §A.27).

**Output.** One REPORT.md in the unit directory: controls, guard table, one section per candidate, unit outcome, skepticism record, hypothesis table, trace. It goes to independent non-author result review and then to the owner. Landing, if any, is a separate owner decision under §A.46 item 8, after the OI-STRING report it depends on is on `main` (EVIDENCE §7).
