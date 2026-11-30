# AOP-INTERFACE-2 under #914: plan (rev0)

## Status

- **Kind.** Paper-only preregistered research unit. This is the plan only. Nothing here is a result, and no premise is adopted or proposed for adoption (§A.29, §A.50 item 6).
- **Pin.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `Main:n` is a line of `papers/Main.md` at `D`. Kernel identifiers are cited by name at `D` and not rebuilt.
- **Planning authorization.** [#914 c.7284869131](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7284869131), posted 2026-11-30T16:33:47Z, quotes the owner (`amaybaum`, coordinating session, 2026-11-30): "Approve lightweight planning for all three units, with AOP-KIN-2 and OI-INTERFACE-2 combined into one investigation." and "Planning is authorized immediately. Execution and premise adoption require separate approval." The record lists this unit's objective as: "Physically justify, weaken or replace the no-restriction hypothesis FP-4 through concrete observer–system interactions."
- **Owner scope** (quoted from the coordinating session's relay): "Focus on physical mechanisms supporting preparation, control, measurement and accessible records." and "The objective is not necessarily to justify unrestricted measurement availability. A weaker, physically realizable interface that provides sufficient quantum operations may be preferable." Earlier, the owner described FP-4 as "a mathematical completeness assumption, not an established physical fact".
- **Accountable Issue.** #914. **Proposed home:** `verification/programmes/oi-qm/reconstruction/aop-interface-2-914-20261130/` on `research/aop-interface-2-914-20261130`, with one guiding draft PR (§A.43). The coordinator confirms both.
- **Roles.** One designated writer, plus an independent non-author reviewer for the plan and again for the report.

## Goal link (§A.47)

The unit serves #914 (Foundational), in four places:
- F2's extension clause (row 21);
- row 4, where DIM-1 consumes the full effect set through `maxCone`;
- rows 8 and 9, the control ceilings;
- row 20 and the O-INS, O-REC and O-PHASE planning rows.

For each mechanism fixed in §3, the unit decides:
- which preparation, effect and reversible-operation sets it induces on its own operational quotient;
- whether that set satisfies FP-4, a named weakening of FP-4 (§2), or neither;
- which located selection survives with that set.

It then decides the first-match label of §6. The link names what is decided, not the expected answer.

## Scope and non-duplication

- **In scope.** Physical observer–system interaction mechanisms, and the operation sets they induce: preparation, effects, reversible control, instruments and records. Also how those sets relate to FP-4 and its weakenings, and whether the located selections survive (AOP-KIN leads L5 and, as a secondary question, L4).
- **Not here.**
  - Integrating conditional results into one reconstruction: OI-QM-BRIDGE-2, #1211.
  - The field or complex structure (KF-C, PK-SYM, H-PF, L3): COMPLEX-PHYS, #1217.
  - Native sourcing of a ready/request producer or a retained record: closed scoped negatives on `main` (EVIDENCE §3), not re-attempted here. Every mechanism that needs a prepared joint input carries those stops as named conditions in its conclusion.
- **Vocabulary guard.** A mechanism's statement and motivation use no Hilbert space, amplitude, density operator, unitary, trace rule or Hilbert tensor product. Quantum statements appear only as comparators, tagged [CMP]. A comparator can pass or fail a control. It cannot justify anything.

## 1. Target: which operations are "sufficient", and who needs them

Notation: the **operational quotient** $(S_M,E_M)$ of a mechanism $M$ is the set of preparations it induces, identified when every effect it induces agrees on them, together with those effects. FP-4 is evaluated on $(S_M,E_M)$. Any other state space used is named.

| Structure | MM (Masanes–Müller, Requirements 1–5) | DIM-1 / K-chain | Main characterization (complex kinematics given) | Location |
|---|---|---|---|---|
| Preparations | state space of each system; mixing (FP-1) | product corner states (`frame`); body `eball d` | (d) mixed-ancilla preparation | MM §II–III; CompositeDimension.lean:218; Main:574 |
| Effects | Requirement 5, all effects, on capacity-2 systems (W-BIT) | `maxCone` over all affine effects (FP-4), or `maxConeOf avail` under OG-1's four hypotheses; dense-orbit form | (e) ancilla readout; available families exactly the Kraus instruments | MM §III; CompositeDimension.lean:186; K1Bridge.lean:138; DenseOrbit.lean:307; Main:574 |
| Reversible control | Requirement 4: continuous, transitive on pure states | `NativeGate`, `IsNot`, `Entangling`; K∞-Trans / V4′ (`SeedOrbitAvailable`) | (iv) full unitary control | MM §III; OrbitGeneration.lean:74; Main:574 |
| Instruments | not used | not used | (c), (e), (f); the algebra is open (Main:500) | Main:500, :574 |
| Records | implicit (frequencies) | implicit | (e); the classical comb is constructed (Main:494) | Main:490–496 |
| Composition | Requirement 2 (local tomography); no-signalling from FP-5 with FP-3 | carrier `W d` | (iii), (v) | MM §II; CompositeDimension.lean:97 |

Execution confirms every MM location against the text before use. A use that cannot be located is recorded as such (§6 rule 6).

## 2. FP-4 and its named weakenings (fixed in advance)

These are evaluated on $(S_M,E_M)$, closed in the sup-norm on $S_M$ wherever a closure is stated.

| ID | Statement | Relation |
|---|---|---|
| FP-4 | Every affine functional with values in $[0,1]$ on $S_M$ is in $E_M$ (all systems) | reference |
| W-BIT | FP-4 on capacity-2 systems only | MM's form |
| W-EXT | Every extreme point of the effect set of $S_M$ is in $\overline{E_M}$ | with MIX, to be checked equivalent to FP-4 (S2.0) |
| MIX | $E_M$ is closed under mixtures and coarse-graining, and contains $0$ and the unit | closure part |
| W-SHARP | On a ball body, every sharp directional effect is in $E_M$ | EFF-1's family |
| W-DENSE | The available sharp directions are dense (`DenseBoundaryOrbit` form) | KTRANS-DENSE-1 |
| W-CONE | `maxConeOf` $E_M$ = `maxCone` | the form DIM-1 consumes |
| W-EPS | Every effect is approximated within any $\varepsilon>0$ by effects available at some finite stage | Λ-C form |

**Step S2.0 (exact algebra).** Prove or refute: on a compact convex finite-dimensional $S_M$, FP-4 ⇔ (W-EXT and MIX), by Krein–Milman applied to the compact convex effect set. If it is refuted, record the counterexample and evaluate W-EXT and MIX separately.

**Levels** (as in AOP-KIN; restated):
- **Λ-F:** fixed finite interface. Its state space is a polytope with a finite affine automorphism group.
- **Λ-C:** completion or limit over stages.
- **Λ-L:** observer lift, a representation only.
- **Λ-S:** a substratum posit.

## 3. Candidate mechanisms: named provisional hypotheses (§A.29, introduce then challenge)

Each mechanism is introduced as a hypothesis with status **under test, not adopted**. Its physical property comes before its mathematical representation. Each dossier fixes five things:
- (1) the physical property;
- (2) the motivation and its source;
- (3) preserved results, which act as its controls;
- (4) a candidate independent prediction, to be derived or reported as "none located";
- (5) rejection criteria.

Common preserved results, which every mechanism must leave true, are listed below. A mechanism contradicting any of them is rejected.
- O-2 (Main:558);
- the stated-access ceilings `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict`, `substratumGen_not_control`, `obsTheory_rule_independent`;
- Route B (`routeB_target`);
- `c4r_implies_pIndivisible`;
- Bell factorization under the stated conditions (Main:664);
- operational no-signalling as a requirement (Main:420);
- O-ACC2's NO-SOURCED-RECORD;
- the native-source stops (EVIDENCE §3).

Common rejection criteria: the mechanism imports (§5 X-IMP), restates FP-4 (§5 X-RES), can be tuned to give any compact group or any effect set (X-TUNE), or needs an operator outside $\varphi$ while claiming the stated access.

**IM-COUP (coupling through the substratum's own dynamics).**
1. **Property.** A finite observer register $R$ and a system region $V_S$ interact for $k$ ticks under the substratum update $\varphi$ alone. The outcome is $R$'s configuration at tick $k$. The induced effect is $e_r=\Pr(R_k=r\mid$ preparation, hidden law$)$.
2. **Motivation.** Registering from a locus (Main:36); (C1) non-zero coupling (Main:74); REV (Main:738 (iii)); graph causal cones (Main:220).
3. **Preserved.** The common list. Under the stated access, its induced operations must lie in `substratumClass`.
4. **Prediction to test.** A finite-access bound: the number of distinct effects realizable at depth $k$ is bounded by $|C_R|$ and the radius-$k$ graph ball.
5. **Reject if** an added operator is needed.

**IM-REC (records as persistent correlations).**
1. **Property.** An effect is available only if its outcome is retained, as a register variable that stays correlated with the system variable until it is read (C2-structural, Main:76).
2. **Motivation.** Axiom 1 (registered content); (C2).
3. **Preserved.** O-ACC2 (no sourced record under invariant laws). The mechanism therefore names its non-invariant law as a condition.
4. **Prediction to test.** Delay restriction: the fast-bath lemma (Main:167) removes effects whose records erode, so $E_M$ shrinks with read delay.
5. **Reject if** retention is assumed rather than supplied by a stated coupling.

**IM-COND (preparation by conditioning on records).**
1. **Property.** Preparations are the conditional states of the system given IM-COUP outcomes, together with their FP-1 mixtures.
2. **Motivation.** Heralded preparation; the classical comb construction (Main:494).
3. **Preserved.** The native preparation stops, carried as the condition "prepared joint input supplied".
4. **Prediction to test (Q-DUAL).** Whether conditioning and readout through one reversible coupling relate $\mathrm{cone}(S_M)$ and $\mathrm{cone}(E_M)$ (an inclusion in either direction).
5. **Reject if** the conditioning law is chosen to fit a target state space.

**IM-ORB (measurement = reversible control, then a fixed readout).**
1. **Property.** $E_M=\{r\circ g : r\in R_{\rm nat},\ g\in G_{\rm avail}\}$. The observer measures other observables only by evolving before a fixed native readout.
2. **Motivation.** Standard measurement-model practice; OG-1's V4′ is exactly this form. The [CMP] counterpart is the pointer coupling and dilation of finite-dimensional QM.
3. **Preserved.** EFF-1, K1-BRIDGE-1, KTRANS-DENSE-1, OG-1. With $G_{\rm avail}$ the stated access, the `permTheory` ceilings.
4. **Prediction to test.** Measurement resolution is bounded by control resolution: no effect outside the closure of the $G_{\rm avail}$-orbit of $R_{\rm nat}$ is available.
5. **Reject if** $G_{\rm avail}$ is chosen per target.

**IM-RAND (classical randomization of choice and post-processing).**
1. **Property.** An independent random device selects the measurement, and outcomes are coarse-grained. This is the measurement analogue of FP-1, and it supplies MIX.
2. **Motivation.** FP-1's (observed relative frequencies; random choice devices).
3. **Preserved.** J-MIX's known answer (selects nothing).
4. **Prediction to test.** None is expected beyond MIX. If none is located, that is recorded.
5. **Reject if** the device is not independent of the system.

**IM-FIN (strictly restricted: finite access per stage).**
1. **Property.** At each stage, register capacity $\ell$ and coupling depth $k$ are bounded, so $E_M$ is a finite set. The asymptotic version takes the union over stages.
2. **Motivation.** Finite capacity (Main:48, Lemma 1); finite causal reach per tick; the read-resolution assumption marker AW-COMP2-1 (EVIDENCE §4).
3. **Preserved.** K-POLY (a finite stage gives a polytope); every common item.
4. **Prediction to test.** Fixed-resource statistics are polyhedral, and the gap to FP-4 closes only as $\ell,k\to\infty$. Execution states at what rate, or that the rate is undetermined.
5. **Reject if** the limit behaviour is chosen after the outcome.

**Combinations.** A verdict may use only the combinations fixed here: COUP+ORB+RAND; COUP+REC+COND+ORB+RAND; ORB without RAND (the second strictly restricted candidate); FIN at fixed stage; and FIN as a union over stages.

**Q1 and Q3 scoring** (restated from AOP-KIN; applied clause by clause, weakest clause governing).
- **Q1 INDEPENDENT** iff the motivation:
  - names no quantum target (I-1);
  - has a located source, or is statable without the outcome (I-2);
  - is the one frozen here (I-3);
  - fixes no value by reference to QM (I-4);
  - does not rest on naturalness alone (I-5);
  - is not stated by its source as equivalent to the postulate (I-6).
- **Q3:**
  - SUPPORTED: an observation, or a principle with a confirmed consequence other than the target;
  - PARTIAL;
  - ABSENT-AT-BOUND.
- **Q4 (OI supply, from records on `main`):** NATIVE-K, NATIVE-P, NATIVE-COND (with the conditions named), NOT-SUPPLIED, or OPEN.

## 4. Questions (fixed in advance)

- **Q-IND (per mechanism and combination).** Which $S_M$, $E_M$ and $G_M$ does it induce, at which level (Λ-F, Λ-C, Λ-S), and does it need the stated access or an extension (named)? Exact algebra or a cited theorem.
- **Q-W (per mechanism).** For each row of §2: holds, fails (with a witness), or undetermined. Whether $E_M$ is strictly restricted, with a witness: an effect of $S_M$ not in $\overline{E_M}$.
- **Q-SURV (per located selection: Σ_MM; DIM-1 / K1-BRIDGE-1; DIM-1 dense form; Σ_CDP only if its no-restriction status is confirmed).**
  - Locate each use of FP-4 or W-BIT in the proof.
  - Find the weakest row of §2 that suffices at that use.
  - Decide whether the selection survives with the mechanism's $E_M$, with co-premise accounting ("modulo M").
- **Q-RED (Σ_MM specifically).** Given Requirement 4 (continuous transitivity on pure states) and IM-ORB+IM-RAND with a seed readout, is W-EXT, and hence FP-4, implied? Or which added premise is needed (for example transitivity on extreme effects, or self-duality)?
- **Q-CTRL.** For each mechanism that reaches FP-4 or a sufficient weakening only through $G_{\rm avail}$: which control premise it needs (K∞-Trans, `DenseBoundaryOrbit`, V4′, (iv)), and that premise's #914 row and status.
- **Q-NS (secondary; AOP-KIN L4).** With registers coupled by IM-COUP to disjoint regions inside graph cones, and with FP-5 temporal causality (Main:364), does the mechanism supply FP-3's product-effect clause and spatial operational no-signalling? Or which premise is added, given Main:420? Labels: NS-SUPPLIED-COND / NS-ADDED-PREMISE / NS-OPEN. This question does not enter §6 except through Σ_MM's accounting.
- **Q-PHYS (per mechanism).** Q1, Q3 and Q4 of each clause; the prediction of dossier item 4, derived or recorded as "none located".

## 5. Controls (evaluated and committed before any mechanism verdict)

| ID | Object | Known answer | Support | Voids if failed |
|---|---|---|---|---|
| C-BIT | Classical bit (segment), configuration readouts, IM-ORB with trivial group + IM-RAND | $E_M$ = all effects; FP-4 holds; selects nothing | exact algebra | every FP-4 verdict |
| C-GBIT | One gbit (square $[0,1]^2$), fiducial readouts + IM-RAND, trivial group | $E_M$ = all effects (extreme effects $0,u,x,1-x,y,1-y$) | exact algebra | every FP-4 verdict |
| C-BOX | Boxworld composites under IM-ORB | reversible group generated by local operations and permutations (Gross et al.); whether every effect is a wiring is unmarked unless confirmed | published | Q-W cells on boxworld |
| C-PERM | IM-COUP/IM-ORB with the stated access on `Fin 2` | induced operations lie in `substratumClass`: no quarter phase, no dense control, no `rot` | `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `substratumGen_not_control` | every stated-access verdict |
| C-AXIS | One-axis family with the unit on `eball 3` | consists of effects, but its cone is not `maxCone`: strictly restricted and insufficient | `cone_eq_fails_axis` | every W-CONE verdict |
| C-SHARP | `sharpUnitFamily d` | satisfies OG-1's four hypotheses; strictly restricted (`¬MixingClosed`, not full); cone equal | `not_fullEffects_of_orbit`, `maxConeOf_sharpFamily` | every W-SHARP/W-CONE verdict |
| C-DENSE | Rational reflections at $d=3$ | countable seed orbit determines `maxCone`; not boundary-transitive | `countable_seedOrbit_cone`, `not_boundaryTransitive_ratRefl` | every W-DENSE verdict |
| C-POLY | Any fixed finite stage | polytope; finite automorphism group; no continuous transitivity | elementary (K-POLY) | every Λ-F claim |
| C-QM [CMP] | Finite-dimensional QM, unitary coupling with an ancilla + projective readout; Main's characterization | every effect realized (dilation); full Kraus instruments from (i)–(v) with readout | `exactAll_of_physical_general`, `readout_is_localLuders`; literature [M] | IM-ORB's representation |
| X-IMP | "The register's outcome probability is $\mathrm{Tr}(\rho E)$ for every $0\le E\le 1$" | flagged IMPORT | vocabulary guard | unit (VOID) |
| X-RES | "The observer can perform every measurement consistent with the state space" | flagged RESTATES FP-4: NOT-INDEPENDENT (I-6) | rule | unit (VOID) |
| X-TUNE | A family whose access parameter yields any compact group | rejected (Layer-0 test) | rule | unit (VOID) |

A failed cell voids only the verdict named in its row. A failed X-control voids the unit. A cell that cannot be confirmed within the bound is unmarked, not failed. C-QM is a comparator: passing it shows the representation is faithful, never that the mechanism is justified.

**Circularity and import flags, applied to every mechanism before scoring:**
- **IMPORT:** Hilbert-space or quantum-effect vocabulary in the statement.
- **RESTATES:** $E_M$ defined as "all effects of $S_M$".
- **TARGET-CHOSEN:** $G_{\rm avail}$, $R_{\rm nat}$ or a law chosen by reference to the outcome.
- **HIDDEN-CONTROL:** IM-ORB used with a $G_{\rm avail}$ beyond the stated access but not named as an extension.

A flagged mechanism is recorded and excluded from §6 rules 2–4.

## 6. Outcome labels (first match)

1. **VOID.** An X-control fails, or a control the outcome uses fails, or a mechanism the outcome uses is flagged.
2. **FP-4-JUSTIFIED.** A fixed mechanism or combination induces FP-4 on a non-polytope $(S_M,E_M)$ at the level a located selection uses, and four further conditions hold:
   - every clause is Q1 INDEPENDENT and Q3 SUPPORTED;
   - its Q4 is NATIVE-* or it needs no access beyond the stated access;
   - no premise beyond the selection's own members is added;
   - the pressure test (§7) passes.
3. **FP-4-REPLACEABLE.** A named weakening W in §2, strictly weaker than FP-4 (witnessed by an induced $E_M$ satisfying W and not FP-4), is induced by a mechanism whose clauses are eligible at PARTIAL or better, and a named located selection still selects with W in place of FP-4, modulo only premises already among its members. The output names the selection, W, the mechanism and the "modulo" set.
4. **FP-4-REDUCED-TO-CONTROL.** FP-4 or a sufficient W is induced only together with a reversible-control premise not among the selection's members and unsourced, or settled independent, for the stated access (K∞-Trans, V4′, `DenseBoundaryOrbit`, (iv); rows 6, 8, 9). Every other clause must be eligible at PARTIAL. The output names that premise and its row.
5. **FP-4-NEEDED-UNJUSTIFIED.** All of the following hold:
   - every located selection's FP-4 use is located;
   - no weakening induced by any fixed mechanism suffices at it (with witnesses);
   - no mechanism induces FP-4 except through a flagged route.
6. **INCONCLUSIVE.** None of the above. This includes the case where a needed FP-4 use cannot be located within the bound, or a deciding Q-W cell is undetermined. The output names the deciding unknown.

**Verdict text** is generated from the recorded cells. A label is not a derivation of QM, not a no-go beyond the mechanisms and bound, and not an adoption.

## 7. Pressure test, productivity, stop rule

- **Pressure test (§A.31)** on every favourable cell (FP-4 or W holds; selection survives; Q3 SUPPORTED):
  - rerun the import flags;
  - check that the witness is not a polytope fact (C-POLY);
  - check that the induced group is not chosen per target;
  - check that the favourable reading survives the clause-level Q3.
- **Productivity test (gem iff).** The unit yields a fact strictly stronger than the EVIDENCE §2 baseline, which already includes EFF-1, K1-BRIDGE-1 and KTRANS-DENSE-1, so "a strictly restricted sharp or dense family suffices for DIM-1's cone" is not new. The fact must also constrain a #914 row or expose a hidden assumption. Candidates are: S2.0's decomposition, if not already on record; a Q-RED answer; a mechanism-specific witness; or a selection's survival or failure under a weakening not previously recorded. Otherwise the result is recorded as a non-gem.
- **Fixed point.** Stop after three consecutive passes with no NEW finding.
- **Bound.** EVIDENCE §5, plus at most one confirmed source per question. Every [M] item is confirmed against its text before use, or not used.

## 8. Stages and checkpoints (coordinator commits each)

| Stage | Content | Checkpoint |
|---|---|---|
| S0 | Plan review (independent non-author); owner execution approval naming the plan commit | K0: plan commit; review record; approval quoted with author and time |
| S1 | S2.0 and every §5 control, committed before S2 | K1: controls section committed; its commit precedes K2 |
| S2 | Q-IND, Q-W, Q-PHYS per mechanism; flags | K2: mechanism table |
| S3 | Q-SURV, Q-RED, Q-CTRL, Q-NS | K3: survival table with co-premise accounting |
| S4 | §6 outcome, §7 tests, §9 trace, report | K4: REPORT; independent non-author result review |

The unit is paper-only: no script, no Lean build and no manuscript change. A computation runs only if the execution approval names it.

## 9. Invariant → checkpoint table (§A.41)

| Invariant | Checkpoint that measures it |
|---|---|
| Controls precede verdicts | K1's commit is an ancestor of K2 (`git merge-base --is-ancestor`) |
| Mechanisms, weakenings, labels and controls as frozen | REPORT cites the plan blob sha256; a diff of §§2–6 against K0 is empty |
| No import in a scored mechanism | K2 records each flag per mechanism; X-IMP and X-RES pass at K1 |
| Native-source stops carried | K2: each mechanism needing a prepared input names the stop as a condition |
| No premise adopted | REPORT premise ledger; every row "not adopted" |
| Off-`main` references traced | §10 table re-checked at K4 |
| Files confined | K4: `git diff --name-only` against K0 lists only the unit directory |

## 10. §A.42 item 8 trace

| Reference | Location | Use | Class |
|---|---|---|---|
| #914 c.7284869131 | Issue comment | planning authorization, quoted | provenance |
| AOP-KIN r1, `442fca84` (`research/aop-kin-914-20261130`, PR #1678) | off `main` | the FP-4 findings and leads L4/L5 that motivate the unit; no verdict rests on them; every FP-4 use is re-located from source texts and the kernel | provenance; reclassified if it lands or is withdrawn |
| COMP-2 r1, `1306366a` (`research/comp2-1220-20261130`) | off `main` | marker AW-COMP2-1, used only to require that read resolution be stated (IM-FIN) | provenance (assumption-watch) |
| Kernel identifiers; Main lines; result notes of EFF-1, K1-BRIDGE-1, KTRANS-DENSE-1, OG-1, DIM-1; O-ACC2; native-source records | `main` at `D` | controls, baseline, preserved results | support on `main` |
| #866, #1143, #1169, #1211, #1217 | Issues | coordination and non-duplication | provenance |
| Literature | external | MM locations, controls | external; confirmed as marked |

No claim of this plan needs content held only off `main`.

## 11. Owner questions

1. **Execution approval.** Approve paper-only execution under this plan (commit to be named), with writer and reviewer designated.
2. **Label 4.** Confirm FP-4-REDUCED-TO-CONTROL as a label distinct from REPLACEABLE, ranked after it.
3. **Q-NS.** Keep Q-NS (AOP-KIN L4) here as a secondary question, or move it to OI-QM-BRIDGE-2.
4. **State space convention.** Confirm the operational-quotient convention for evaluating FP-4.
5. **Literature bound.** Confirm EVIDENCE §5 plus one confirmed source per question.
6. **AOP-KIN r1.** Its independent result review is pending. Should this unit wait for it, or proceed with AOP-KIN held as provenance only?
