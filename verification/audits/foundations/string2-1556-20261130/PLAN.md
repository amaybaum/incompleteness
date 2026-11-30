# #1556 STRING-2: native confinement and emergent effective strings (plan, rev2.1)

## Status

- **Stage.** Plan for independent non-author plan review. Rev1 answers the review of rev0 at `9867c03e` (verdict REVISE); rev2 answers the delta check of rev1 at `ca137f10` (verdict REVISE); rev2.1 applies the nits of the delta check of rev2 at `be44fbfb` (verdict ACCEPT-WITH-NITS). No argument has been made and no computation has been run. Execution and any premise adoption need separate owner approval.
- **Authorization.** Planning only. Owner `amaybaum`, decision of 2026-11-30T15:08:10Z, recorded at #1556 comment 7282546438 and #914 comment 7282543616; quoted in EVIDENCE §0:

  > STRING-2: Build on OI-STRING and distinguish native confinement from emergent effective strings.
  >
  > Every proposed physical posit must satisfy the amended §A.29 requirements, including independent physical motivation, preservation of established results, independent predictions and rejection criteria.
  >
  > Planning is explicitly authorized for all five new investigations. Execution and premise adoption require separate approval.

  Writer: Claude, as recorded in both comments.
- **Pins.**
  - `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`; `Main:n`, `SM:n`, `GR:n` are lines there.
  - OI-STRING report at `c21bc3c3` on `research/oi-string-tmax-1556-20261130` (REPORT.md, under independent result review).
  - A5-PHYS plan r3.3 at `45cea5c4` and its report, revision 1.1, at `5990f8fa` on `research/a5-phys-1049-20261130` (report under independent result review).
- **Home.** Directory `verification/audits/foundations/string2-1556-20261130/`, beside `oi-string-bridge-1556-20261125/` and `oi-string-tmax-1556-20261130/`. Branch `research/string2-1556-20261130`. Guiding draft PR: to be opened (§A.43). Labels E, O and X refer to EVIDENCE.md; KS labels are this plan's controls (§5).
- **Scope.** Paper-only: source reading and hand derivation. Excluded: computation, Lean, manuscript, ledger or registry edits, adoption of any premise, CI dispatch, freeze and merge. Execution needs a lane under the owner's execution cap (EVIDENCE §0).
- **Proportionality.** The unit reuses OI-STRING's definitions, controls and verdicts, and A5-PHYS's candidate classes and must-preserve set, rather than defining new ones.

## Goal link (§A.47)

- **Item served.** #1556 (tier Exploratory, owner, #1556 comment 7163940263; the work "must not displace existing higher-tier active work").
- **What this work decides for it.** For each of four named mechanism candidates: whether it yields a physically meaningful string-like excitation, at which level (native, induced law, observer lift), with stability and dynamics derived from the candidate's own rule. Where it does not, the work decides which requirement fails. This is the first milestone the owner names. It decides the standing of row S1′ of the bridge map (REPORT-r3 §2, "the earliest unsupported OI -> strings step") for each named mechanism.
- **What it cannot decide.** Any correspondence with string theory (deferred, §10); physical selection of any rule; operational realization by an observer. No expected outcome is part of the link; expectations are disclosed in §8.

## 1. Levels and definitions (fixed in advance)

**Levels.** Every statement carries exactly one level label.

| Level | Object | Corpus anchor |
|---|---|---|
| **L0 native** (O-rule) | Configurations of the substratum rule on Z^d and their deviations from a stated background solution | Main:738 (xiii); Main:298 |
| **L1 induced law** (O-law) | Visible transition laws of finite regions V under the hidden prior, Π-V | Main §3.2; GR §3.2 lemma (a) (GR:112–118); GR App. B |
| **L2 observer lift / coarse-grained** (O-lift) | Features of an observer-level description: Π-L (L_obs, SM:232), Π-M (the readout of SM:811 and its measure, SM:809), or a fixed coarse-graining Π-C (named hypothesis H-CG, §3 C4) | SM:232, SM:809, SM:811 |

**D1. Background and deviation.** A background is a solution b of the rule, fixed before the test (named hypothesis H-BG where the rule is not linear). A deviation is a second solution x; its support at time t is Δ(t) = {a : x(t)(a) ≠ b(t)(a)}. For a linear rule the deviation is the solution x − b (N-diff). For a nonlinear rule it is not a solution by itself, and only Δ(t) is used.

**D2. Tubes.** For d = 3, a lattice curve γ that is an axis line or a closed axis-aligned rectangle, and r ≥ 0: N_r(γ) = {a : ℓ∞-distance from a to γ ≤ r}. For γ the a_3-axis, N_r(γ) is OI-STRING's Cyl_r. For d = 2 (control KS12 only), γ is an axis line and N_r(γ) a strip.

**D3. Native confinement (L0).** A deviation is natively confined to N_r(γ) if Δ(t) ⊆ N_r(γ) for every t ≥ 0 on Z^d (stay time τ = ∞ in OI-STRING's sense). A finite stay time, however long, is not confinement. On a finite torus no confinement is stated, since every orbit is periodic.

**D4. Moving tubes.** A tube family is a sequence of curves γ_t, each the graph over a fixed axis line of a function f_t with |f_t(s + 1) − f_t(s)| ≤ 1 (bounded slope), or for closed γ a translate of γ_0. The deviation is confined to the family if Δ(t) ⊆ N_r(γ_t) for every t ≥ 0. D3 is the case γ_t = γ_0.

**D5. String-like geometry (SL), evaluated at every t.** At every t ≥ 0: Δ(t) ⊆ N_r(γ_t), the projection of Δ(t) onto γ_t has no gap longer than 2r + 1, and it spans a length of at least 8(2r + 1) or is unbounded. The ratio 8 is fixed here and is not revised.

**D6. Stability (ST).**
- **ST1 (invariance).** The excitation is defined by a stated condition on (x(t−1), x(t)), proved to be preserved for every t ≥ 0. A finite-horizon observation does not meet ST1.
- **P_min.** The minimal perturbation class, fixed now: changing one site of N_r(γ_0) by one representative unit, or one site at ℓ1-distance ≥ 3 from N_r(γ_0) by one unit, at t = 0. Disclosure: for Q, a one-unit change of a boundary-layer site already at c ± 1 reaches c ± 2, which is past MQ1's threshold (KS5(e)); P_min therefore probes the threshold itself.
- **ST2 (robustness).** For every perturbation in P_min, with x′ the perturbed history and Δ′(t) its support measured from the background, one of the following holds: x′ stays in the excitation's class for every t ≥ 0; or there are a tube family γ′_t and sets B(t), each contained in the ℓ∞-ball of radius 2r + 3 about the perturbed site, such that for every t ≥ 0 (i) Δ′(t) ⊆ N_r(γ′_t) ∪ B(t), (ii) Δ′(t) \ B(t) satisfies SL with respect to γ′_t, and (iii) where the unperturbed datum meets DY1, Δ′(t) \ B(t) meets DY1 as well. All three are conditions, not diagnostics. A perturbation that annihilates or freezes the string, or leaves debris that escapes the ball, fails them. A perturbation for which neither alternative holds is named, and the excitation is labelled FRAGILE.
- **Two-unit diagnostic (mandatory, reported, not part of ST2).** The same test with a change of two units. Its outcome is reported beside ST2 and does not change the label.

**D7. Dynamics (DY).**
- **DY1 (longitudinal).** Some datum in the class has content that moves along γ_t with nonzero velocity, shown by an exact solution or a derived equation.
- **DY2 (transverse).** Some datum in the class is confined to a tube family (D4) for which, at some t and some position s along the axis whose transverse fibre meets Δ(t), |f_t(s) − f_0(s)| ≥ 2r + 1. A displacement only where Δ(t) is empty does not count.
- **RIGID.** The negation of DY2 at the stated r: no datum in the class has such a family. For data confined to the fixed tube N_r(γ_0) this holds, since a fibre meeting Δ(t) meets both N_r(γ_0) and N_r(γ_t), so |f_t(s) − f_0(s)| ≤ 2r.
- **DY3 (own equation).** An evolution law for the excitation's own degrees of freedom (its content along γ_t and, where DY2 holds, f_t) is derived from the rule, not posited.

The physical reason for DY2 is fixed now: a string's degrees of freedom include its transverse displacement, so a line excitation pinned by its initial data is a wire, not a string.

**D8. Physically meaningful string-like excitation.** SL, ST1, ST2 without FRAGILE, DY1, DY2 and DY3, all derived at paper level from the candidate's own rule, with the preserved results of §2 intact. At L0 this is a **native string**. Control KS12 shows that SL, ST1, DY1, DY2 and DY3 can be met together by an exact system; it does not cover ST2. Its failure voids D8.

**D9. Emergent effective string (L1 or L2).** For a named description Π: a feature of Π(history) that satisfies the analogues of SL, ST1, ST2 and DY1–DY3 for Π's own variables over a stated window, while the underlying L0 deviation is not natively confined. If the L0 deviation is also confined, the object is native and the L2 feature is its description. An object whose definition makes its L0 deviation non-local at t = 0 (C2) is L2 by construction.

**D10. Separator (native versus emergent), fixed in advance.** Exterior independence XT: for a candidate confined to a tube family, and every finite region V at ℓ1-distance ≥ 2 from N_r(γ_t), the L0 content of V at time t equals the background's, for every t.
- Native confinement implies XT.
- **Fixed tubes only.** For E1 with α a unit, d = 3, the fixed tube about γ_0 the a_3-axis (γ_t = γ_0) and data of class (X) in Tube_r, XT fails at some t ≤ 2r + 4 (Theorem 1 holds for every d ≥ 1). Theorem 1 concerns the fixed slab |a_1| ≤ r and does not decide confinement to a moving family (node N-MOVE, §2). This is read from OI-STRING Theorem 1, step (4): e_t ≥ t − r − 2 for t ≥ m, with m ≤ r + 2, so a site with |a_1| ≥ r + 2 carries the deviation by t = 2r + 4. It is subject to the report's acceptance (§4).
- **L1 consequence.** For class (F) data only: OI-STRING's cell N2 × Π-V (TRANSFERS) gives supp δ_V(2r + 3) ⊄ Tube_r for V ⊇ D + (2r + 3)·oct. For class (X) the L1 consequence is UNDETERMINED.
- Only the direction L0 ⇒ L1 is used; the converse is not assumed (§A.34).

## 2. Preserved results and the obstruction guard

**Preserved, fixed now (these are the controls of any posit, §A.29 Layer-0 test).**

| Id | Result | Support layer | Use |
|---|---|---|---|
| P1 | The confinement obstruction: REPORT-r3 §5.2 (EVIDENCE E2), with OI-STRING's sharpening (EVIDENCE E8): exit from the fixed slab Tube_r at every t ≥ 2r + 3 for E1, α a unit, every d ≥ 1, class (X) ⊇ (P_{L_z}) ⊇ (F), on Z^d; T_max = 2r + 2. It concerns fixed tubes only | Landed record: paper proof, one review, preserved. Sharpening: hand proof in OI-STRING's report, under review | Guard G |
| P2 | Coupling-graph causal cone, Main:370 | Paper; kernel for the pointwise step | Any excitation moves at most one site per tick |
| P3 | M-1, M-8, M-10, M-11 of A5-PHYS (EVIDENCE §4), as observed content at the observer level | As A5-PHYS states each | Costs. Per-member M-8 status is read from A5-PHYS's report, a gap until it lands (EVIDENCE X4); otherwise P3 costs are reported "not assessed" |
| P4 | Ledger (vi), spatial isotropy (an empirical input of the reconstruction) | Empirical input | Bears on any mechanism whose excitations exist only along lattice axes |
| P5 | DELIVER-1 Theorem 2.2; UNIV-1 Lemma 2.2, Proposition 1.4; MEAS-Q MQ1, MQ2 (EVIDENCE §3) | [W], [EC], as each record states | Known answers (controls); not re-argued |
| P6 | SM:835, the stated absence of GUT-chain cosmic strings | Manuscript statement | Bears on C2 only |

**Guard G (the obstruction is not contradicted).** For each candidate statement the report lists P1's hypotheses (rule E1, α a unit; data class; fixed tube, γ_t = γ_0; setting) and names the hypothesis the statement lies outside of: linearity (rule outside 𝓛), level (an L1 or L2 object), data class not covered, or a moving tube family.
- A candidate whose L0 statement falls inside P1's scope is **REJECTED(P1)**.
- **GUARD-CONFLICT** is reserved for a statement that asserts a contradiction of P1, with or without a datum. It goes to the owner, to be adjudicated under OI-STRING's rules and not here, and the candidate stops.

**Node N-MOVE.** Confinement of E1 data (α a unit, d ≥ 2) to a moving tube family (D4) is not decided by P1. OI-STRING's K5 (d = 1, x(t) = δ_t) is an E1 solution confined to a moving family. N-MOVE is UNDETERMINED unless proved separately in the report, with its own derivation and the guard line "moving tube family".

**What the guard allows.** A mechanism may circumvent P1's hypotheses: a rule outside 𝓛, an L2 object, a data class P1 does not cover, or a moving tube family. Circumventing a hypothesis is stated as that, not as a weakness of P1. P1 is never restated as a no-go beyond its scope (Code Review Rules, "Bridge and no-go scope").

## 3. Candidate mechanisms

Dynamics are drawn only from the A5-PHYS candidate classes (EVIDENCE §4): W0 (`LIN_V`, A5), W1f (`AFF_V^fix`), W1 (`AFF_V`), W3 (`LIFT`), W4 (`G`) and X1 (`G` \ `AFF_*`).
- The concrete rules are those the corpus already states: E1 (𝓛, inside W0), the affine S1 of SM:240 (W1), the rounded rule Q = R_{2^16} of SM:294, and its q = 2 member U₂.
- Q is in X1 and W4 (UNIV-1 Proposition 1.4; A5-PHYS report §5.4). U₂ is in W4. Whether U₂ is in X1 is not on record: Proposition 1.4 concerns q = 2^16.
- No other rule is introduced. A class-level verdict needs a proof covering the class; a member shown to fail rejects only that member (A5-PHYS (h2)).

Every candidate states its physical premise first, then its formal reading, then the support levels of amended §A.29:
- mathematical (consistent; productive);
- physical (independently motivated; plausible mechanism);
- empirical (compatible; distinctive consequence observed).

Plan-time levels are in EVIDENCE O7 and are re-assessed in the report. Producing a string is not physical motivation; mathematical consistency is not physical justification; an independent prediction is not empirical confirmation.

### C1. Stable collective excitations (linear and affine dynamics)

- **Physical premise.** Many coupled disturbances can form a pattern whose parts sustain one another, so that the pattern keeps its shape as a unit while it propagates.
- **L0, fixed tubes closed under B1.** For members in 𝓛, and for W1 members whose linear part is in 𝓛 (deviations obey the linear part, A5-LA D2, control KS4), confinement to a fixed tube is REJECTED(P1), subject to the acceptance of OI-STRING's report. Confinement to a moving family is node N-MOVE (§2).
- **Formal reading at L2.** Under W3 (a linear lift): a solution of the observer-level linear wave equation whose energy fraction in N_r(γ) stays at least one half for a time growing faster than K·r, with K = 4 fixed now.
- **Named hypotheses.** H-bridge of A5-PHYS (the lift is the leading-order description; SM:232 states the map is not proved).
- **Status.** No posit is added.
- **Stability and dynamics to derive.** Transverse localization in the stated energy-fraction sense, with ST and DY.
- **Distinguishing consequence.** Finite energy per unit length in a homogeneous linear medium.
- **Rejection criterion.** Rejected if every transversely localized solution in the stated sense either has infinite energy per transverse slice or loses its energy fraction within a time ≤ K·r. This is decided by a cited [background] result on the homogeneous linear wave equation, checked before use.
- **Cost.** Under H-bridge with (L0)–(L3) and (T), every scalar-coupled linear or affine member, offsets included, has a leading-order lift that is unstable or not massless, or admits none at d ≥ 2 (A5-PHYS report §5.1); this is reported as a P3 cost under X4a.

### C2. Topological defects and conserved winding (L2 by construction)

- **Physical premise.** An extended object is stable when removing it requires a change that no local step can make. A phase that winds by a whole turn around a closed loop cannot unwind by small local changes.
- **Formal reading.** H-PH, the U(1) reading of the SM:811 map.
  - A site value k ∈ Z/q is read as the phase e^{2πik/q}, and a link difference as its representative in (−q/2, q/2].
  - The winding of a closed lattice loop is the sum of its link differences divided by q.
  - A vortex string is an excitation in N_r(γ) such that loops outside N_r(γ) that encircle γ once have nonzero winding.
  - Admissibility A outside the core: every link with both ends outside N_r(γ) has difference of modulus at most εq, and every site outside N_r(γ) changes by at most δq per tick, with ε = δ = 1/8 fixed now.
- **Level.** A nonzero winding around loops far from γ requires a non-background configuration outside every tube at t = 0, so XT fails at t = 0 for every uniform background. C2 is therefore L2 by construction (D9), an E-def object of a Π-M-type readout. It can reach EFFECTIVE-STRING, not NATIVE-STRING. A native counterpart would need a localized defect or energy density as its L0 object; that is not opened.
- **Named hypotheses.** H-PH (a candidate in the corpus, SM:809 "under-determined"; owner question Q2). ε and δ are fixed above and not revised.
- **Status.** H-PH is a readout, not a substratum posit. No rule is added; the dynamics are E1 at d = 3 (W0) or Q (X1).
- **Stability and dynamics to derive.**
  - Whether A implies conservation of the winding of every encircling loop outside N_r(γ). This is to be derived, not assumed.
  - ST1: whether A is preserved by the rule for every t on a stated nonempty class containing a configuration with nonzero winding.
  - DY: motion of the vortex line under the rule.
- **Distinguishing consequence.** An integer charge conserved on the class. A vortex line cannot end except on a defect or at the boundary of the class.
- **Rejection criterion.**
  - Rejected if, for every class stated in advance, an admissible configuration with nonzero winding is shown to leave A at a finite time, or the winding changes, under the candidate rule.
  - Rejected as REPRESENTATIONAL if its verdict changes under an automorphism k ↦ uk of Z/q (u a unit) without a physical premise fixing the identification (control KS10).
  - A derived vortex tension or density is checked against P6 and the [background] cosmic-string bounds before it is reported.

### C3. Nonlinear stabilization

- **Physical premise.** A site's response to its neighbourhood is not proportional to the stimulus. Below a threshold it does not respond, so a weak disturbance cannot spread across a quiet layer, while a stronger one does.
- **Formal reading.** The threshold of the rounded rule.
  - G(s) = ⌊(s + 1)/3⌋ vanishes exactly for |s| ≤ 1 (UNIV-1 RZ form).
  - g(s) = ⌊(s + 1)/3⌋ mod 2 vanishes for s ≤ 1 and s ≥ 5 (U₂).
  - Rules: Q on a uniform background c, and U₂ on its parity-uniform backgrounds.
  - The backgrounds are fixed now. For Q: c = 2^15 (UNIV-1's embedding window) and c = 0 (the vacuum, explosive, KS5(d)). For U₂: the sixteen backgrounds of DELIVER-1 §2.1. Deviations are measured from the uniform background (D1).
- **Named hypotheses.** H-BG (which background is the physical vacuum) is open and carried into every conclusion. H-R ("the update is R_q", A5-PHYS report §5.4). The rule choice is an A5-PHYS candidate, not adopted (§A.50 item 6).
- **Status.** The rounded rule is the published nonlinear candidate (SM:294, SM:298, SM:1416). Its independent physical motivation is to be stated by the report and tested by A5-PHYS's target-citing test K7. A premise that states, or is equivalent to, confinement is not an independent motivation.
- **Stability and dynamics to derive.** Native confinement is already in the corpus (P5):
  - for all time under U₂ (closure invariance);
  - under Q while the inner boundary layer stays within one unit of c (MQ1, MQ2), and in the ternary line sector (Lemma 2.2).

  To derive: ST1 for all time for a stated Q class (not a window); ST2 under P_min, with the two-unit diagnostic; DY1 (Lemma 2.2 gives a one-dimensional rule on the line); DY2 for some datum; DY3.
- **Distinguishing consequence.** Confinement with a threshold: deviations whose boundary amplitude exceeds one unit spread (MQ1 converse), so confined excitations have a bounded amplitude in units of the alphabet.
- **Rejection criterion.**
  - For a member: rejected if every datum in the stated class leaves confinement at a finite time (only windowed confinement), or if the class is empty on the fixed backgrounds.
  - As a physical string mechanism: rejected if every confined excitation is pinned to lattice axes and no orientation-independent long-wavelength limit is derived, since that contradicts P4.
  - A member's RIGID label does not reject the mechanism; it gives CONFINED-NOT-STRING.
- **Regime cost.** A5-PHYS report §5.4 derives R_q's M-8 content in the regime 1 ≪ A ≪ q of the deviation amplitude A. The confining sector of Lemma 2.2 and MQ1 has |y| ≤ 1, disjoint from that regime. The report states this as a cost (confinement and M-8's derivation hold in disjoint amplitude regimes). It also states whether one configuration can carry both a confined excitation and an M-8 disturbance, or leaves this UNDETERMINED. This cost is read under X4.

### C4. Extended structures through observational coarse-graining

- **Physical premise.** An observer with finite resolution sees only averaged quantities. An averaged quantity can keep a persistent line-shaped pattern while the underlying disturbance spreads, as a wake or a caustic does.
- **Formal reading.** A feature of Π-V, Π-M (as in OI-STRING Part C), or of Π-C under H-CG.
  - Π-C: the complex mean of the H-PH phase e^{2πik/q} over disjoint cubes of side b = 2r + 1, read at every tick.
  - The Π-C deviation support is the set of cubes whose mean differs from the background's by more than 1/4 in modulus. b and the threshold 1/4 are fixed now.
  - Π-L is UNDETERMINED in advance (SM:232: "the map φ→L_obs→Δ_g is not proved").
- **Named hypotheses.** H-CG (Π-C as the observer's coarse description; owner question Q1); H-PH where Π-M or Π-C is used.
- **Status.** H-CG is a description choice motivated by ledger (xv) (finite observer resolution). It is introduced, if the owner permits, as a named investigative hypothesis, not adopted.
- **Stability and dynamics to derive.** D9's analogues of SL, ST and DY for Π's variables over a stated window W, and the ratio of W to the native exit time 2r + 3.
- **Distinguishing consequence.** For a rule in 𝓛, an emergent string fails XT, relative to the fixed tube, by t ≤ 2r + 4 (D10). For class (F) data it also leaks into δ_V outside Tube_r at t = 2r + 3. For class (X) the L1 leakage is UNDETERMINED.
- **Rejection criterion.** Rejected if any of the following holds:
  - the feature does not persist beyond 4(2r + 3);
  - it persists only for a choice of b or of the readout made after results;
  - it is a relabelling of a spreading native solution with no own dynamics (DY1–DY3 fail for Π's variables).

### Not opened

- **Gauge-sense flux tubes** (S1′ route (a), SM §6.5): they need the induced measure and readout that SM:809 leaves under-determined (OI-STRING C-4, an owner decision).
- Rules outside the A5-PHYS classes, and members of them not listed above.
- A native (L0) counterpart of C2.
- Any string-theory correspondence (§10).

## 4. Dependence on OI-STRING (conditional branches)

OI-STRING's report at `c21bc3c3` gives: A-C2 CONFIRMED; T-EXACT(2r + 2) for E1, d ≥ 2, α a unit, class (F), Tube_r, Z^d; QB5 EXTENDS(2r + 2, 2r + 2) for class (X) at every d ≥ 1 and for every (P_{L_z}); QB6 EXTENDS for Cyl_r; Part C N1–N3 × Π-V TRANSFERS, with N2 × Π-V for class (F) and V ⊇ D + (2r + 3)·oct; Π-M cells UNDETERMINED. **Branch B1 applies, with T_up(r) = 2r + 2, subject to the report's acceptance.** Execution precondition E-1: the report has passed its independent result review. If the review changes a verdict, the row for the changed verdict applies.

| OI-STRING outcome | Branch | Guard scope and effect |
|---|---|---|
| A-C2 CONFIRMED; T-EXACT, T-BRACKET or T-KNOWN | **B1** (current) | G covers E1 with α a unit and each class, fixed tube and setting for which QB5–QB7 return EXTENDS (relative to the fixed tube); T_up(r) is the proved upper bound |
| A-C2 CONFIRMED-NARROWER; T-NARROWER | **B2** | G covers the narrowed scope only. Inside 𝓛 but outside that scope, native confinement stays open, belongs to OI-STRING's recovery and is not opened here |
| A-C2 REFUTED; REFUTES-RECORD | **B4** | STRING-2 stops before any verdict that uses P1, and the owner decides whether to replan |
| VOID | **B5** | STRING-2 waits for a valid OI-STRING outcome |
| Otherwise (INCONCLUSIVE, T-OPEN, no reviewed report, or E-1 waived) | **B3** | G uses the landed record's scope as written (EVIDENCE E2, exit for t ≥ 4r + 4). Every STRING-2 verdict using P1 carries "conditional on the landed record §5, not re-derived" |

## 5. Controls with known answers (reproduced by hand before any verdict)

| Control | System | Known answer | Governs |
|---|---|---|---|
| **KS1** | OI-STRING K1: E1, point source | Not confined; first exits Tube_r at t = r + 2 | D3, D10 |
| **KS2** | OI-STRING K2: time-reversed point source, T0 = r | Stays through t = 2r + 2, exits at 2r + 3: a long stay that is not confinement | D3 |
| **KS3** | OI-STRING K3: d = 2, q = 7, α = 0 | Confined with period 4 in every tube containing D, outside 𝓛, decoupled: DY1 fails and M-8 fails; not a string | D7, D8 |
| **KS4** | S1 of SM:240 (W1) | By hand on one pair of solutions: their difference solves the linear part x_i(t+1) = x_{i−1}(t) + x_{i+1}(t) − x_i(t−1) mod 5 | C1 (affine reduction) |
| **KS5** | The rounded rules (P5) | (a) U₂, data whose cl₂(A_0) is a box tube N_r(γ_0) on a parity-uniform background: confined to N_r(γ_0) for all t ∈ Z (DELIVER-1 Theorem 2.2, Lemma 2.3(a)); RIGID, since at any s whose fibre meets Δ(t), |f_t(s) − f_0(s)| ≤ 2r (D7). (b) Q, background c = 2^15, UNIV-1's W1 signal on Ze_1 over its line background (a period-6 oscillation on the line): measured from c, Δ(t) lies on the line; the signal moves along it by 2 sites per 6 ticks (DY1); no transverse motion exhibited [EC E1]. (c) Q, finite segments: a finite W1 segment leaves the line sector; a finite W2 segment is frozen (DY1 fails) [EC E6a, E6]. (d) Q, vacuum c = 0: a seed grows at the light-cone speed, not confined [EC C1, C2]. (e) MQ1 converse, by hand: a background site with x(t−1) = c and one neighbour at c + 2 has neighbour sum 6c + 2 and ⌊(6c + 3)/3⌋ − c = c + 1 ≠ c (perturbed); with the neighbour at c + 1, ⌊(6c + 2)/3⌋ − c = c (not perturbed) | C3; H-BG; P_min |
| **KS10** | H-PH winding, q = 8 | Plaquette values 0, 2, 4, 6 in order: differences 2, 2, 2, 2, winding +1. Under k ↦ 3k: values 0, 6, 4, 2, differences −2 each, winding −1. Values 0, 4, 0, 4: differences of exactly q/2, whose representative depends on the half-open convention; such links are excluded outside N_r(γ) by A | C2 |
| **KS11** | OI-STRING K1 at d = 3, γ the a_3-axis, V = {(r + 2)e_1} (ℓ1-distance 2 from N_r(γ)) | The coefficient of x(r + 3) at (r + 2)e_1 is α^{r+2}, a unit: XT fails at t = r + 3 ≤ 2r + 4 | D10, C4 |
| **KS12** (positive control for D8) | The Margolus billiard-ball block rule on Z², as implemented by `bbm_step` in UNIV-1's checks on `main`, judged relative to its own postulates (a partitioned block rule, not of the second-order form and not an A5-PHYS member); empty background; particles at (4, 4 + 4k) for every k ∈ Z at t = 0 | Each particle is alone in its block at every tick and moves by (+1, +1) per tick [EC F1, the single glider]. The configuration at t is the row {(4 + t, 4 + t + 4k)}. With γ_t the line a_1 = 4 + t and r = 2: SL at every t (gaps of 4 ≤ 5, unbounded); ST1 (the class "one particle per block of the current partition, each at the corner of its block with both coordinates ≡ t mod 2, spaced 4 along one row, empty elsewhere" is invariant, by the one-particle block move; the partition alternates with the parity of t); DY1 (every particle moves along γ_t at speed 1); DY2 (γ_5 is displaced by 5 = 2r + 1 at every s, and Δ(5) meets the fibres at s = 9 + 4k); DY3 (x_k(t) = x_k(0) + t(1, 1)). ST2 is not part of the known answer and is reported as found | D8 |

**Effect of a failed control.**
- KS1, KS2 or KS11 voids the separator D10 and every native/emergent label (unit outcome VOID).
- KS3 voids D8. KS12 voids D8: if the stated requirements cannot be verified on it, they are not usable as written.
- KS4 voids C1's affine reduction. Any part of KS5 voids C3. KS10 voids C2.

## 6. Decision rules (first match; not relaxed after results)

### Per candidate and level

1. **VOID.** A control governing the candidate fails.
2. **GUARD-CONFLICT.** The candidate asserts a contradiction of P1 (§2). It goes to the owner.
3. **REJECTED(criterion).** One of the following, by a written derivation or an explicit datum:
   - the candidate's L0 statement falls inside P1's scope (REJECTED(P1));
   - its rejection criterion (§3) is met;
   - a preserved result P2 or P4 fails for it under its hypotheses.

   Only the member shown is rejected, unless the proof covers the class.
4. **STRING(level).**
   - At L0, **NATIVE-STRING**: D8, each requirement derived at paper level.
   - At L1 or L2, **EFFECTIVE-STRING(Π)**: D9 for a named Π.
   - In both cases P2 and P4 are intact, and one independent prediction beyond the existence of the excitation is identified and derived (§A.29 Layer-0 test).
5. **CONFINED-NOT-STRING(missing).** Native confinement (D3 or D4) with ST1, or a persistent L1/L2 feature with ST1, but one of SL, ST2, DY1, DY2, DY3 fails or is not derived. The missing items are named: RIGID, FRAGILE, NO-DY1, NO-DY3, NOT-SL.
6. **UNDETERMINED(node).** None of the above; the node is named.

Each label carries:
- its level and rule (member and background);
- its named hypotheses;
- the guard line (which hypothesis of P1 it circumvents);
- the three §A.29 support levels;
- its P3 costs (or "not assessed").

STRING at the mathematical level is reported as mathematically supported, not physically established.

### Unit outcome

| Clause | Condition | Outcome |
|---|---|---|
| U0 | KS1, KS2, KS11 or KS12 fails | **VOID** |
| U1 | OI-STRING branch B4 or B5 | **HALTED-UPSTREAM** |
| U2 | Some candidate is NATIVE-STRING and passes the skepticism pass | **NATIVE-STRING-IDENTIFIED**, with member, background and hypotheses |
| U3 | Some candidate is EFFECTIVE-STRING(Π) and passes the skepticism pass; none is NATIVE-STRING | **EFFECTIVE-STRING-IDENTIFIED(Π)** |
| U4 | Some candidate is CONFINED-NOT-STRING; none is STRING | **CONFINEMENT-WITHOUT-STRING**, naming what each lacks |
| U5 | Every candidate is REJECTED or GUARD-CONFLICT | **NO-SUPPORTED-MECHANISM**, scoped to the four candidates and their listed members |
| U6 | Otherwise | **INCONCLUSIVE**, naming each UNDETERMINED node |

Every candidate's label is reported whatever the unit outcome. No label is a statement about S1′ beyond the named mechanism and level, or about rules and descriptions not listed. NEW findings (§A.31) are reported to the owner; S1′'s standing for a mechanism changes only by owner decision.

**Productivity test (§A.31).** The following are known before the argument and excluded:
- P5's statements and KS1–KS5 and KS10–KS12;
- OI-STRING's verdicts;
- C1's L0 rejection under B1;
- the RIGID label of U₂ (KS5(a)).

The unit is a gem only if it derives a fact strictly stronger than these, and that fact constrains the S1′ row or exposes a hidden assumption. Examples: ST1 for all time for a Q class, DY2 for any member, or conservation of winding on a stated class.

## 7. Skepticism pass (§A.31), applied to every favourable branch

For every STRING or CONFINED-NOT-STRING label, and for any reading that favours a mechanism:
- **SK1, horizon.** Does any step rest on a finite-horizon observation? Then it meets no ST1.
- **SK2, inertness.** Is the confinement that of a frozen or decoupled pattern (compare KS3, KS5(a), KS5(c))?
- **SK3, tuning.** Were the background, the tube, ε, δ, b, K or the readout fixed in §1–§3, or chosen after a result?
- **SK4, target-citing.** Does a premise state, or imply by itself, confinement or the string's existence (A5-PHYS K7)?
- **SK5, representation.** Does the verdict survive a relabelling of the alphabet (A5-PHYS K6; KS10 for C2)?
- **SK6, preserved content.** Do P2 and P4 still hold, and what are the P3 costs, in particular isotropy and the M-8 regime?
- **SK7, scope loophole.** Does the excitation exist only through a degenerate member (α non-unit, d = 1) or a hypothesis the corpus marks as outside its class?
- **SK8, relabelled spreading.** For an L2 object: is it a feature of a spreading native solution with no own dynamics?

A raised flag downgrades the label to CONFINED-NOT-STRING, REJECTED or UNDETERMINED as the flag determines, and is recorded.

## 8. Disclosure: known and expected outcomes (planning-time sketch, not evidence)

- **Known.**
  - P5, KS1–KS5 and KS10–KS12, and OI-STRING's verdicts at `c21bc3c3` (under review).
  - Native confinement for all time is shown for U₂ (DELIVER-1 Theorem 2.2 [W, EC]) and is RIGID on box-tube data.
  - Q has confined line signals with a derived longitudinal rule (UNIV-1 Lemma 2.2 [W]) and no exhibited transverse motion (UNIV-1, missing off-line transfer).
  - R_q's M-8 regime is disjoint from its confining sector (A5-PHYS report §5.4, under review).
- **Expected.**
  - C1: REJECTED(P1) at L0 for fixed tubes under B1; UNDETERMINED(N-MOVE) for moving families unless N-MOVE is proved; REJECTED or UNDETERMINED at L2.
  - C2: UNDETERMINED at ST1 (invariance of A under E1 or Q is not on record) unless Q2 is answered; at most EFFECTIVE-STRING.
  - C3: CONFINED-NOT-STRING (RIGID) for U₂. CONFINED-NOT-STRING or UNDETERMINED for Q, with possible P4 and regime costs.
  - C4: UNDETERMINED unless Q1 permits Π-C.
  - Expected unit outcome: U4 or U6.
- **Reachability.**
  - U2 is reachable through C3, by DY2 for a Q or U₂ datum outside KS5(a)'s box-tube class, or through C1 if N-MOVE is resolved by a moving E1 excitation that meets D8. C1 is closed at L0 for fixed tubes only; C2 is L2 by construction.
  - U3 is reachable through C2 or C4 at L2, under Q1 and Q2.
  - U5 needs every listed member rejected.
  - U0, U1, U4 and U6 are reachable as stated.

## 9. Stop conditions

The unit stops an item, recording the step and giving UNDETERMINED, at any step that needs:
- a computation;
- a rule or background not fixed in §3;
- adoption of a premise;
- a choice of the Π-M measure (SM:809), or the map φ → L_obs (SM:232);
- Lean work or a manuscript change.

It stops the whole unit at a failed control (§5), at a GUARD-CONFLICT (§2), or at branch B4 or B5. It ends once every candidate has a label at each level it states and the skepticism pass is recorded; nothing beyond §3 is opened.

**Computations that would need separate owner authorization (none is run).**
- C-1: invariance of A under E1 or Q on small tori.
- C-2: search for DY2 data in Q within the line sector and its neighbours.
- C-3: persistence of Π-C features against 2r + 3.

Each would carry its own preregistered rule and would not change a verdict of this unit after the fact.

## 10. Deferred: string-theory correspondence

Not opened:
- effective string equations (S2);
- quantization (S3, blocked by #1558);
- critical-string content (S4);
- the holography ladder H1–H6, and the direction recorded at #1556 comment 7188019554.

A later stage may open them only after a STRING verdict and a separate owner decision.

## 11. Owner questions (folded into the execution-approval request)

Q1–Q3 are put to the owner inside the request for execution approval, not as a separate round.

- **Q1.** May execution use H-CG (Π-C, §3 C4) as a named investigative hypothesis, or is C4 restricted to Π-V, Π-L and Π-M?
- **Q2.** May execution use H-PH (the U(1) reading of SM:811) as a named investigative hypothesis for C2 and C4, given that SM:809 leaves the readout under-determined?
- **Q3.** Precondition E-1: wait for OI-STRING's reviewed report (default), or run under branch B3?

## 12. Invariants and checkpoints (§A.41)

| # | Invariant | Checkpoint |
|---|---|---|
| I2 | No premise adopted; every named hypothesis carried | The report's hypothesis table lists H-BG, H-R, H-PH, H-CG and H-bridge, with status and the verdicts using each |
| I3 | Controls precede verdicts | Report §1 reproduces KS1–KS5, KS10–KS12 with the answers above |
| I5 | Guard applied | Every candidate row has a guard line (§2) |
| I6 | Levels kept | Every verdict row has one level label; no L0 no-go is restated at L1 or L2 |
| I7 | OI-STRING branch stated | The report names the branch of §4 and the OI-STRING report commit and review verdict it read |
| I8 | Off-`main` references classified | The report carries the trace of EVIDENCE §7, updated |

## 13. Does not establish

- That nature's rule is any listed member, that any background is the vacuum, or that any named hypothesis holds. No correctness band moves.
- Any correction of P1 or of OI-STRING's verdicts; an asserted contradiction goes to the owner.
- Absence of strings for rules, descriptions or mechanisms not listed.
- Gauge confinement in the SM §6.5 sense, or any string-theory correspondence.
- Any manuscript change. Findings bearing on manuscripts are listed for a separate owner decision (§A.25, §A.27).

**Output.** One REPORT.md in the unit directory: controls, guard table, one section per candidate, unit outcome, skepticism record, hypothesis table and trace. It goes to independent non-author result review and then to the owner. Landing, if any, is a separate owner decision under §A.46 item 8. It comes after the OI-STRING report and, where P3 costs are read from it, the A5-PHYS report are on `main` (EVIDENCE §7).
