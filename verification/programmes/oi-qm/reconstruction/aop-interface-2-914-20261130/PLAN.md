# AOP-INTERFACE-2 under #914: plan (rev2.1)

## Status

- **Kind.** Paper-only preregistered research unit. This is the plan only. Nothing here is a result, and no premise is adopted or proposed for adoption (§A.29, §A.50 item 6).
- **Revision.** rev2.1. It applies three nits of the targeted re-review of rev2 at `6d733e56` (ACCEPT-WITH-NITS) to X-EQ, label 5 and applicability (iii). rev2 revised rev1 at `e48deb16` (PR #1682) in answer to the delta review on that PR (REVISE: R8–R10 and nits), with the owner's added requirement below applied within R8–R10. rev1 revised rev0 at `0e2cdf38` (R1–R7). Nothing else changes.
- **Pin.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `Main:n` is a line of `papers/Main.md` at `D`. Kernel identifiers are cited by name at `D` and not rebuilt.
- **Planning authorization.** [#914 c.7284869131](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7284869131), posted 2026-11-30T16:33:47Z, quotes the owner (`amaybaum`, coordinating session, 2026-11-30): "Approve lightweight planning for all three units, with AOP-KIN-2 and OI-INTERFACE-2 combined into one investigation." and "Planning is authorized immediately. Execution and premise adoption require separate approval." The record lists this unit's objective as: "Physically justify, weaken or replace the no-restriction hypothesis FP-4 through concrete observer–system interactions."
- **Owner scope.** [#914 c.7285179493](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7285179493), posted 2026-11-30T16:45:27Z, records the owner's scope text (`amaybaum`, coordinating session, 2026-11-30), quoted:
  - "Focus on physical mechanisms supporting preparation, control, measurement and accessible records. The objective is not necessarily to justify unrestricted measurement availability. A weaker, physically realizable interface that provides sufficient quantum operations may be preferable."
  - "BRIDGE-2 integrates conditional results. INTERFACE-2 investigates physical operations. COMPLEX-PHYS investigates the physical origin of complex structure."
- **Owner requirement for rev2.** [#914 c.7285526565](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7285526565), posted 2026-11-30T16:58:43Z, records the owner (`amaybaum`, coordinating session, 2026-11-30), quoted: "a physical interface supporting classical measurements does not establish that FP-4 can be replaced in a reconstruction of quantum mechanics. The revised plan must distinguish between: Physical availability of particular measurements. Physical availability of a sufficiently rich measurement class. Sufficiency of that class for the intended quantum reconstruction. A weaker alternative to FP-4 would be scientifically valuable, provided it preserves the relevant quantum reconstruction results without importing equivalent assumptions elsewhere. Keep undetermined cases explicit and correct the AOP-KIN status."
- **Accountable Issue.** #914. **Home:** `verification/programmes/oi-qm/reconstruction/aop-interface-2-914-20261130/` on `research/aop-interface-2-914-20261130`, with guiding draft PR #1682 (§A.43).
- **Roles.** One designated writer, plus an independent non-author reviewer for the plan and again for the report.

## Goal link (§A.47)

The unit serves #914 (Foundational), in four places:
- F2's extension clause (row 21);
- row 4, where DIM-1 consumes the full effect set through `maxCone`;
- rows 6, 8 and 9, the control premises and ceilings;
- row 20 and the O-INS, O-REC and O-PHASE planning rows.

For each mechanism fixed in §3, the unit decides:
- which preparation, effect and reversible-operation sets it induces on its own operational quotient;
- whether that set satisfies FP-4, a named weakening of FP-4 (§2), or neither;
- which frozen selection (§0) survives with that set.

It then decides the labels of §6, for each selection and for the unit. The link names what is decided, not the expected answer.

## Scope and non-duplication

- **In scope.** Physical observer–system interaction mechanisms, and the operation sets they induce: preparation, effects, reversible control, instruments and records. Also how those sets relate to FP-4 and its weakenings, and whether the frozen selections survive.
- **Not here.**
  - Integrating conditional results: OI-QM-BRIDGE-2, #1211.
  - The field or complex structure (KF-C, PK-SYM, H-PF, L3): COMPLEX-PHYS, #1217.
  - Native sourcing of a ready/request producer or a retained record: closed scoped negatives on `main` (EVIDENCE §3), not re-attempted here.
  - Spatial operational no-signalling from causality with a native composition rule: recorded as a lead for #914, not investigated here.
- **Vocabulary guard.** A mechanism's statement and motivation use no Hilbert space, amplitude, density operator, unitary, trace rule or Hilbert tensor product. Quantum statements appear only as comparators, tagged [CMP]. A comparator can pass or fail a control. It cannot justify anything.

## 0. Definitions from primary sources

Nothing in this section is taken from records off `main`. Requirement wordings are confirmed against the source text in S1 before use.

**Framework premises.**
- **FP-1 (mixing).** If preparations $p$ and $q$ are available, so is preparing $p$ with probability $\lambda$ and $q$ otherwise, using an independent random device; states form a convex set. Source: Barrett, quant-ph/0508211, §II.
- **FP-2 (finite dimension).** Masanes–Müller (MM), Requirement 1.
- **FP-3 (composition).** A composite admits product preparations and product effects, and a local operation acts on its own factor. Sources: Barrett, assumptions on composite systems; MM §II.
- **FP-4 (no-restriction).** Every affine functional on the state space with values in $[0,1]$ is the effect of a possible measurement. Source: Janotta–Hinrichsen, arXiv:1402.6562, §3. MM Requirement 5 is its restriction to capacity-2 systems (W-BIT, §2).
- **FP-5 (causality).** "The probability of preparations is independent of the choice of observations" (Chiribella–D'Ariano–Perinotti (CDP), arXiv:1011.6451, Axiom 1).

**Frozen selections.**
- **Σ_MM** (members frozen):
  - MM-1, Requirement 1 (= FP-2);
  - MM-2, Requirement 2 (local tomography);
  - MM-3, Requirement 3 (equivalence of subspaces);
  - MM-4, Requirement 4 (any pure state of a capacity-2 system can be taken to any other by a continuous reversible transformation);
  - MM-5, Requirement 5 (= W-BIT);
  - MM-F, the framework: FP-1, FP-3, and no-signalling as stated in MM §II.

  Conclusion (MM): Requirements 1–5 give classical probability theory or QT; continuity of the reversible group gives QT.
- **DIM-1** (members frozen, `three_of_nativeGate`, CompositeDimension.lean:2748):
  - D-BODY: the body `eball d`;
  - D-LT: the carrier `W d`;
  - D-NOT: `IsNot`;
  - D-GATE: `NativeGate`, with fields `frame`, `posFwd`, `posInv`, `relT`, `relC`;
  - D-ENT: `Entangling`;
  - D-EFF: the positivity clauses and `Entangling` read `maxCone` (line 186), the cone nonnegative on products of all affine effects. This is FP-4 for products.

  Conclusion: $d=3$.
- **Σ_CDP** (members): CDP's causality, perfect distinguishability, ideal compression, local distinguishability, pure conditioning and purification. It enters Q-SURV only once its use or non-use of no-restriction is confirmed in the text. A selection with no located FP-4 use is reported separately and receives no label.
- **Baselines, not selections.** K1-BRIDGE-1 (`three_of_nativeGateOf`) and KTRANS-DENSE-1 (`three_of_nativeGateOf_dense`) show, through `nativeGate_of_cone_eq` and `entangling_of_cone_eq`, that W-CONE suffices in place of D-EFF. Their further hypotheses (OG-1's four, or a dense boundary orbit) are not DIM-1 members.

**Control facts.**
- **J-MIX.** FP-1 holds in every convex theory, classical theory and boxworld included, so FP-1 selects nothing.
- **K-POLY.** If a stage's full configuration space is finite, its state space is the linear image of a simplex, so it is a polytope. An affine automorphism permutes its finitely many vertices and is fixed by its action on them, so the automorphism group is finite. A finite group admits no continuous transitive action on more than one pure state.

**Scoring** (applied clause by clause; the weakest clause governs).
- **Q1 INDEPENDENT** iff all of I-1 to I-6 hold:
  - I-1: the motivation names no quantum target (complex numbers, tensor products, Hilbert space, unitarity, interference, the Born rule, reproduction of QM);
  - I-2: it has a located source, or is a physical property statable without the outcome;
  - I-3: it is the motivation frozen in §3;
  - I-4: it fixes no value by reference to QM;
  - I-5: it does not rest on naturalness or simplicity alone;
  - I-6: its source does not state it as equivalent to the postulate it motivates.
- **Q3:**
  - SUPPORTED: an observation, or a principle with a confirmed consequence other than the target;
  - PARTIAL;
  - ABSENT-AT-BOUND.
- **Q4 (OI supply, from records on `main`):** NATIVE-K, NATIVE-P, NATIVE-COND (with the conditions named), NOT-SUPPLIED, or OPEN.
- **Eligible:** Q1 INDEPENDENT and Q3 at least PARTIAL, in every clause.

**Levels.**
- **Λ-F:** fixed finite interface.
- **Λ-C:** completion or limit over stages.
- **Λ-L:** observer lift, a representation only.
- **Λ-S:** a substratum posit.

## 1. Target: which operations are "sufficient", and who needs them

Notation: the **operational quotient** $(S_M,E_M)$ of a mechanism $M$ is the set of preparations it induces, identified when every effect it induces agrees on them, together with those effects. FP-4 is evaluated on $(S_M,E_M)$. Any other state space used is named, together with the map onto it.

| Structure | Σ_MM | DIM-1 (members in §0) | Main characterization (complex kinematics given) | Location |
|---|---|---|---|---|
| Preparations | state space of each system; FP-1 | product corner states (`frame`); D-BODY | (d) mixed-ancilla preparation | MM §II–III; CompositeDimension.lean:218; Main:574 |
| Effects | MM-5 (W-BIT) | D-EFF (FP-4 via `maxCone`); W-CONE suffices (baselines B-BRIDGE, B-DENSE) | (e) ancilla readout; available families exactly the Kraus instruments | MM §III; CompositeDimension.lean:186; Main:574 |
| Reversible control | MM-4 | D-GATE, D-NOT, D-ENT | (iv) full unitary control | MM §III; Main:574 |
| Instruments | not used | not used | (c), (e), (f); the algebra is open | Main:500, :574 |
| Records | implicit (frequencies) | implicit | (e); the classical comb is constructed | Main:490–496 |
| Composition | MM-2; MM-F | D-LT | (iii), (v) | MM §II; CompositeDimension.lean:97 |

## 2. FP-4 and its named weakenings (fixed in advance)

Each row is evaluated on $(S_M,E_M)$. The closure is in the sup-norm on $S_M$. $\mathrm{Eff}(S_M)$ is the set of affine functionals with values in $[0,1]$ on $S_M$. W-CONE, W-SHARP and W-DENSE are defined only on `eball d` and `W d`.

| ID | Statement | Relation |
|---|---|---|
| FP-4 | $E_M=\mathrm{Eff}(S_M)$ | FP-4 ⇒ FP-4-cl |
| FP-4-cl | $\mathrm{cl}\,E_M=\mathrm{Eff}(S_M)$ | ⇒ W-EXT; W-EPS = FP-4-cl when $E_M$ is the union over stages |
| W-BIT | FP-4 on capacity-2 systems | FP-4 ⇒ W-BIT; MM-5 |
| W-EXT | $\mathrm{ext}\,\mathrm{Eff}(S_M)\subseteq \mathrm{cl}\,E_M$ | FP-4 ⇒ W-EXT ⇒ W-CONE (on `eball d`, with `EffectsOn`); with MIX, W-EXT ⇔ FP-4-cl |
| W-CONE | `maxConeOf` $E_M$ = `maxCone (eball d)` | ⇔ conic FP-4 (S1 item (c)) |
| W-SHARP | every sharp directional effect of `eball d` is in $E_M$ | ⇒ W-DENSE |
| W-DENSE | the available sharp directions are dense in the sphere | ⇒ W-CONE (S1 item (d), paper; the kernel has it only in orbit form, B-DENSE) |
| W-EPS | every effect is within any $\varepsilon>0$ of an effect available at some finite stage | = FP-4-cl for union-over-stages $E_M$ |
| MIX | $0,u\in E_M$; closed under complement $e\mapsto u-e$ and sub-convex combinations $\lambda e+\mu f$ ($\lambda,\mu\ge0$, $\lambda+\mu\le1$) | closure only; never label 3's row |

**S1 exact-algebra items.** These are textbook facts, recorded and checked, and are not gem candidates.
- **(a)** For convex $E_M$: $\mathrm{ext}\,\mathrm{Eff}\subseteq E_M$ ⇔ FP-4. This is Minkowski's theorem for compact convex sets in finite dimension.
- **(b)** For convex $E_M$: $\mathrm{ext}\,\mathrm{Eff}\subseteq\mathrm{cl}\,E_M$ ⇔ $\mathrm{cl}\,E_M=\mathrm{Eff}$.
- **(c)** On `eball d`, let $E_M$ satisfy `EffectsOn`, let $C$ be the cone over `eball d` and $C^*$ its dual, and take closed cones in finite dimension. Then W-CONE ⇔ $\mathrm{cl}\,\mathrm{cone}(E_M)=C^*$.
  - ⇐ by bilinearity and continuity.
  - ⇒: if $K:=\mathrm{cl}\,\mathrm{cone}(E_M)\subsetneq C^*$, take $x\in K^*\setminus C$ and $y\in C$ with $u(y)>0$. Then $x\otimes y\in$ `maxConeOf` $E_M$ but $\notin$ `maxCone`.
- **(d)** On `eball d` with $0<d$, let $E_M$ satisfy `EffectsOn` and contain sharp effects whose directions are dense. Then W-CONE holds, for a bare $E_M$ with no orbit form.
  - The pairing with two sharp effects is continuous in their directions, so these sharp effects have the same `maxConeOf` as the whole sharp family, which is `maxCone` (`maxConeOf_sharpFamily`).
  - Antitonicity and `EffectsOn` then give the equality.

The rev0 claim "FP-4 ⇔ W-EXT and MIX" is false, because W-EXT uses the closure (control C-DISK). It is withdrawn.

## 3. Candidate mechanisms: named provisional hypotheses (§A.29, introduce then challenge)

Each mechanism is introduced as a hypothesis with status **under test, not adopted**. Its physical property comes before its mathematical representation. Each dossier fixes five things:
- (1) the physical property;
- (2) the motivation and its source;
- (3) preserved results, which act as its controls;
- (4) a candidate independent prediction, to be derived or reported as "none located";
- (5) rejection criteria.

**Common preserved results.** Every mechanism must leave these true; a mechanism contradicting any of them is rejected.
- O-2 (Main:558);
- the stated-access ceilings `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict`, `substratumGen_not_control`, `obsTheory_rule_independent`;
- Route B (`routeB_target`);
- `c4r_implies_pIndivisible`;
- Bell factorization under the stated conditions (Main:664);
- operational no-signalling as a requirement (Main:420);
- O-ACC2's preserved paper result (model-reviewed): no independently selected law examined gives a sourced record, for laws invariant under the rule and every translation;
- the native-source stops (EVIDENCE §3).

**Stated access.** Under the stated access the ceilings place every operation in the monomial class. Every mechanism's induced statistics are therefore classical permutation statistics. Each stated-access cell is settled by citing the ceilings in one line, and any non-classical $S_M$ needs a named extension from IM-ORB's admissible list.

**Common rejection criteria.** The mechanism imports (§5 X-IMP), restates FP-4 (§5 X-RES), can be tuned to give any compact group or any effect set (X-TUNE), or needs an operator outside $\varphi$ while claiming the stated access.

**IM-COUP (coupling through the substratum's own dynamics).**
1. **Property.** A finite observer register $R$ and a system region $V_S$ interact for $k$ ticks under the substratum update $\varphi$ alone. The outcome is $R$'s configuration at tick $k$. The induced effect is $e_r=\Pr(R_k=r\mid$ preparation, hidden law$)$.
2. **Motivation.** Registering from a locus (Main:36); (C1) non-zero coupling (Main:74); REV (Main:738 (iii)); the coupling-graph causal cone (Main:370).
3. **Preserved.** The common list.
4. **Prediction to test.** A finite-access bound: the number of distinct effects realizable at depth $k$ is bounded by $|C_R|$ and the radius-$k$ graph ball.
5. **Reject if** an added operator is needed.

**IM-REC (records as persistent correlations).**
1. **Property.** An effect is available only if its outcome is retained, as a register variable that stays correlated with the system variable until it is read (C2-structural, Main:76).
2. **Motivation.** Axiom 1 (registered content); (C2).
3. **Preserved.** O-ACC2's result. The mechanism therefore names its non-invariant law as a sourcing condition.
4. **Prediction to test.** Delay restriction: the fast-bath lemma (Main:167) removes effects whose records erode, so $E_M$ shrinks with read delay.
5. **Reject if** retention is assumed rather than supplied by a stated coupling.

**IM-COND (preparation by conditioning on records).**
1. **Property.** Preparations are the conditional states of the system given IM-COUP outcomes, together with their FP-1 mixtures.
2. **Motivation.** Heralded preparation; the classical comb construction (Main:494).
3. **Preserved.** The native preparation stops.
4. **Prediction to test (Q-DUAL).** Whether conditioning and readout through one reversible coupling relate $\mathrm{cone}(S_M)$ and $\mathrm{cone}(E_M)$ (an inclusion in either direction).
5. **Reject if** the conditioning law is chosen to fit a target state space.

**IM-ORB (measurement = reversible control, then a fixed readout).**
1. **Property.** $E_M=\{r\circ g: r\in R_{\rm nat},\ g\in G_{\rm avail}\}$.
   - $R_{\rm nat}$ is the set of configuration-cell readouts of $R$: the indicators of $R$'s configurations at the read tick.
   - The admissible $G_{\rm avail}$ are only:
     - (a) the stated-access group;
     - (b) each named control premise of #914 rows 6, 8 and 9, taken as a hypothesis: K∞-Trans (`BoundaryTransitive`), `DenseBoundaryOrbit`, (iv) full reversible control;
     - (c) for Σ_MM only, the MM-4 group, which is a member there.
   - V4′ (`SeedOrbitAvailable`) is supplied by this form itself and is not a separate premise.
2. **Motivation.** Measurement-model practice. The [CMP] counterpart is pointer coupling and dilation in finite-dimensional QM.
3. **Preserved.** EFF-1, K1-BRIDGE-1, KTRANS-DENSE-1, OG-1; the ceilings under (a).
4. **Prediction to test.** Measurement resolution is bounded by control resolution: no effect outside the closure of the $G_{\rm avail}$-orbit of $R_{\rm nat}$ is available.
5. **Reject if** TARGET-CHOSEN: $R_{\rm nat}$ or $G_{\rm avail}$ lies outside the sets above.

**IM-RAND (classical randomization of choice and post-processing).**
1. **Property.** An independent random device selects the measurement, and outcomes are coarse-grained. This supplies MIX.
2. **Motivation.** FP-1's.
3. **Preserved.** J-MIX.
4. **Prediction to test.** None is expected beyond MIX; if none is located, that is recorded.
5. **Reject if** the device is not independent of the system.

**IM-FIN (strictly restricted: finite access per stage).**
1. **Property.** At each stage, register capacity $\ell$ and coupling depth $k$ are bounded, so $E_M$ is a finite set. The asymptotic version takes the union over stages.
2. **Motivation.** Finite capacity (Main:48, Lemma 1); finite causal reach per tick; read resolution is stated as an assumption (EVIDENCE §4).
3. **Preserved.** K-POLY; the common list.
4. **Prediction to test.** Fixed-resource statistics are polyhedral, and the gap to FP-4-cl closes only as $\ell,k\to\infty$. Execution states at what rate, or that the rate is undetermined.
5. **Reject if** the limit behaviour is chosen after the outcome.

**Combinations.** A verdict may use only these:
- COUP+ORB+RAND;
- COUP+REC+COND+ORB+RAND, only if Q-IND finds COND needed to supply the preparations a frozen selection consumes;
- ORB without RAND (the second strictly restricted candidate);
- FIN at a fixed stage;
- FIN as a union over stages.

## 4. Questions (fixed in advance)

**Three tiers, recorded separately for every cell (owner requirement).** Each is recorded as yes, no or undetermined. Only tier (γ) can support a replacement.
- **(α) Particular measurements available:** which individual effects are in $E_M$ (Q-IND).
- **(β) A sufficiently rich class available:** which §2 rows $E_M$ satisfies (Q-W).
- **(γ) Sufficient for the reconstruction:** the selection survives on the mapped $S_M$ with the induced row in place of its effect member, and every other frozen member holds there (Q-SURV; §6 applicability).

**Questions.**
- **Q-IND (per mechanism and combination; tier α).** Which $S_M$, $E_M$ and $G_M$ does it induce, at which level, and under which admissible $G_{\rm avail}$? List the individual effects available. Stated-access cells are settled by the ceilings in one line.
- **Q-W (per mechanism; tier β).** For each row of §2: holds, fails (with a witness), or undetermined.
  - Whether $E_M$ is strictly restricted, with a witness: an effect of $S_M$ not in $E_M$.
  - Recorded separately: whether that witness is also outside $\mathrm{cl}\,E_M$.
- **Q-SURV (per frozen selection: Σ_MM; DIM-1; Σ_CDP if confirmed; tier γ).**
  - Locate each use of FP-4, W-BIT or D-EFF.
  - Find the weakest §2 row that suffices at that use.
  - Name the map from $S_M$ onto the state space the selection consumes.
  - Record, member by member, whether each frozen member other than the effect member holds on the mapped state space (§6 applicability).
  - Decide whether the selection survives with the mechanism's $E_M$, and which premises are added relative to its frozen members.
  - Run the no-equivalent-import check of §6.
- **Q-RED (Σ_MM).** Given MM-4 with an **extreme** seed readout and IM-ORB+IM-RAND, is W-EXT, and hence FP-4-cl, implied? Record whether $\mathrm{ext}\,\mathrm{Eff}$ forms one $G$-orbit. If not, record which premise is needed.
- **Q-CTRL.** For each mechanism that reaches FP-4 or a sufficient row only through $G_{\rm avail}$ (b), or through a sourcing condition: which premise, its #914 row and its status.
- **Q-PHYS (per mechanism).** Q1, Q3 and Q4 of each clause; the dossier prediction, derived or recorded as "none located".

## 5. Controls (evaluated and committed before any mechanism verdict)

| ID | Object | Known answer | Support | Voids if failed |
|---|---|---|---|---|
| C-BIT | Classical bit (segment), configuration readouts, trivial group + IM-RAND | $E_M$ = all effects; FP-4 holds; selects nothing | exact algebra | every FP-4 verdict |
| C-GBIT | One gbit (square $[0,1]^2$), fiducial readouts + IM-RAND, trivial group | $E_M$ = all effects (extreme effects $0,u,x,1-x,y,1-y$) | exact algebra | every FP-4 verdict |
| C-DISK | Disk; $E_M=\mathrm{conv}(\{0,u\}\cup$ rational-direction sharp effects$)$ | MIX and W-EXT hold; FP-4-cl holds; FP-4 fails | exact algebra | every §2 relation verdict |
| C-PERM | Any mechanism with the stated access on `Fin 2` | operations in `substratumClass`: no quarter phase, no dense control, no `rot` | `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `substratumGen_not_control` | every stated-access verdict |
| C-CLASS | Stated-access union over stages | classical limit (a simplex, possibly infinite). Tiers: (α) yes, (β) FP-4-cl, (γ) no. The cell is not applicable, so neither label 2 nor label 3 fires | ceilings; exact algebra | every label-2 or label-3 verdict |
| C-AXIS | One-axis family with the unit on `eball 3` | consists of effects; cone is not `maxCone` | `cone_eq_fails_axis` | every W-CONE verdict |
| C-SHARP | `sharpUnitFamily d` | satisfies OG-1's four; strictly restricted; cone equal | `not_fullEffects_of_orbit`, `maxConeOf_sharpFamily` | every W-SHARP verdict |
| C-DENSE | Rational reflections at $d=3$ | countable seed orbit determines `maxCone`; not boundary-transitive | `countable_seedOrbit_cone`, `not_boundaryTransitive_ratRefl` | every W-DENSE verdict |
| C-POLY | A stage whose full configuration space is finite | polytope; finite automorphism group (K-POLY) | elementary | every Λ-F claim |
| C-QM [CMP] | Finite-dimensional QM; Main's characterization | every effect realized by coupling + readout; full Kraus instruments from (i)–(v) | `exactAll_of_physical_general`, `readout_is_localLuders`; literature [M] | IM-ORB's representation |
| X-IMP | "The register's outcome probability is $\mathrm{Tr}(\rho E)$ for every $0\le E\le1$" | flagged IMPORT | vocabulary guard | unit (VOID) |
| X-RES | "The observer can perform every measurement consistent with the state space" | flagged RESTATES FP-4: NOT-INDEPENDENT (I-6) | rule | unit (VOID) |
| X-EQ | (a) An added premise "effects are the whole dual cone" (or self-duality with effects so defined), paired with a weaker induced row. (b) FP-4 dropped, with retained or added premises {MIX, $\mathrm{ext}\,\mathrm{Eff}\subseteq E_M$} | (a) flagged RESTATES-EQ. (b) the premises imply FP-4 by S1 item (a): RESTATES-EQ if no premise is added, label 4 if one is | rule; S1 item (a) | unit (VOID) |
| X-TUNE | A family whose access parameter yields any compact group | rejected (Layer-0 test) | rule | unit (VOID) |

A failed cell voids only the verdict named in its row. A failed X-control voids the unit. A cell that cannot be confirmed within the bound is unmarked, not failed.

**Flags, applied before scoring:**
- **IMPORT:** quantum vocabulary in the statement.
- **RESTATES:** $E_M$ defined as $\mathrm{Eff}(S_M)$.
- **RESTATES-EQ:** see §6, no-equivalent-import check.
- **TARGET-CHOSEN:** membership fails per §3 IM-ORB, or a law is chosen by its outcome.
- **HIDDEN-CONTROL:** a $G_{\rm avail}$ beyond (a) that is not named.

A flagged mechanism or cell is excluded from the §6 case table. Flagged cells, a RESTATES-EQ redundancy finding included, are reported with their flag and finding.

## 6. Outcome labels

- **Uniform qualifier.** The prepared-input stop shared by every mechanism (EVIDENCE §3) qualifies every label. It is not an added premise, unless a selection's frozen members exclude preparation.
- **Added premise.** A premise is added if it is not among the selection's frozen members. The added premises are of two kinds:
  - *control:* K∞-Trans, `DenseBoundaryOrbit`, (iv);
  - *sourcing:* a named native-source condition beyond the uniform qualifier, such as IM-REC's non-invariant law or IM-COND's conditioning law.

**Rule 1: VOID.** An X-control fails, or a control the outcome uses fails, or a mechanism the outcome uses is flagged. VOID precedes everything below.

**Applicability (tier γ's member condition).** A (mechanism, selection) cell, for a selection with a located FP-4 use, enters the case table only if all three of the following hold. Every other cell is recorded as **not applicable**, with its tiers (α) and (β) and the reason, and reaches no label. A cell with only (α) or (β) is never a replacement: it is not applicable, or, where (γ) is undetermined, it stays undetermined.
- (i) The mechanism is eligible and unflagged.
- (ii) Triviality guard: $S_M$, or its image under a stated map, is not a simplex (finite or infinite), and is equal to, or mapped by the stated map onto, the state space the selection consumes: `eball d` with $d\ge2$ for DIM-1, or a state space satisfying MM-4 for Σ_MM.
- (iii) Every frozen member of the selection other than its effect member (D-EFF for DIM-1, MM-5 for Σ_MM) holds on that mapped state space, either induced by the mechanism or granted as the selection's own premise. A member may be granted only where it is not shown false on the mapped state space; the reconstruction then stays conditional on it as a member, not as an added premise. A member that is false there (for example MM-4 on a segment) makes the cell not applicable.

**No-equivalent-import check (cells reaching label 2 or 3).** Two conditions must hold:
- (a) No premise the cell uses (mechanism clause, retained member or added premise) is stated as a closure on available effects at least as strong as the dropped row. A failure flags the cell RESTATES-EQ, extending X-RES.
- (b) The premises other than the mechanism's effect clauses, taken together, do not imply the dropped row (FP-4, MM-5 or D-EFF) on the mapped $S_M$.
  - If they imply it through an added premise, the cell is label 4.
  - If they imply it without one, the cell is flagged RESTATES-EQ, and the implication is recorded as a finding (the row is redundant given the retained members), not as a replacement.

**Case table** (applicable cells with tier (γ) yes, and with the added premise where one is named). Columns:
- **(A)** FP-4 induced;
- **(B)** FP-4 not induced, but a §2 row other than MIX that suffices at every located use is induced;
- **(C)** no sufficient row induced.

| Added premise | (A) | (B) | (C) |
|---|---|---|---|
| none | label 2 if every clause is SUPPORTED, Q4 is NATIVE-* or within the stated access, and the import check passes; otherwise, if the import check passes, label 3, with the verdict text "FP-4-REPLACEABLE (row: FP-4, support PARTIAL)" | label 3 if the import check passes | (C) |
| control | label 4 (control) | label 4 (control) | (C) |
| sourcing (with or without control) | label 4 (sourcing, plus control if present) | label 4 (sourcing, plus control if present) | (C) |

**Labels.**
2. **FP-4-JUSTIFIED.** Requires (γ).
3. **FP-4-REPLACEABLE.** Requires (γ) and the import check. The output names the selection, the induced row, the mechanism and the map, and whether $E_M$ is strictly restricted (with a witness).
4. **FP-4-REDUCED-TO-PREMISE** (sub-type control or sourcing). Requires (γ) with the added premise. The output names each added premise and its #914 row.
5. **FP-4-NEEDED-UNJUSTIFIED.**
6. **INCONCLUSIVE.** The output names the deciding unknown.

**Undetermined cells.** A cell is undetermined when any of its tiers, its applicability, its column, its added premises, its import check or its Q3 cannot be decided within the bound. For each undetermined cell, execution lists the labels it could still reach under every resolution of its undetermined entries. Undetermined cells are reported explicitly for each selection and for the unit.

**Label of a selection σ.**
- Let $k$ be the lowest label (2–4) among σ's determined applicable cells.
  - σ's label is $k$, if no undetermined cell of σ could reach a label below $k$.
  - Otherwise σ is INCONCLUSIVE, naming that cell as the deciding unknown.
- If no determined cell of σ reaches labels 2–4: σ's label is 5 if σ's FP-4 use is located, every cell of σ is determined and either not applicable, in (C) with a witness, or flagged, no undetermined cell of σ exists, and no cell of σ is a redundancy finding.
  - The output counts its not-applicable and (C) cells.
  - If every cell is not applicable, the output states "no mechanism reaches the state space σ consumes".
- If a cell of σ is a redundancy finding and σ has no label 2–4, σ is INCONCLUSIVE, naming the finding.
- Otherwise σ is INCONCLUSIVE.

**Label of the unit.**
- Let $k^*$ be the lowest label (2–4) among the selections' labels.
  - The unit's label is $k^*$, if no undetermined cell in any selection could reach a label below $k^*$.
  - Otherwise it is INCONCLUSIVE, naming that cell.
- If no selection has label 2–4: the unit's label is 5 if every selection's FP-4 use is located and every selection's label is 5. Otherwise it is INCONCLUSIVE, naming the deciding unknown.

**Verdict text** is generated from the recorded cells. It gives each selection's label, the unit's label, the three tiers of each cell, every undetermined cell, and every flagged cell with its flag; σ's verdict text names any redundancy finding. A label is not a derivation of QM, not a no-go beyond the mechanisms and bound, and not an adoption.

## 7. Pressure test, productivity, stop rule

- **Pressure test (§A.31)** on every favourable cell:
  - rerun the flags and the import check;
  - check applicability (i)–(iii) against C-CLASS and C-POLY, member by member;
  - check that $G_{\rm avail}$ is admissible;
  - check that the reading survives the clause-level Q3;
  - check that label 3 cannot fire from EVIDENCE §2 alone, that is, that no baseline hypothesis is counted as a member.
- **Productivity test (gem iff).** The unit yields a fact strictly stronger than the EVIDENCE §2 baseline that constrains a #914 row or exposes a hidden assumption. Candidates are: a Q-RED answer; a mechanism-specific witness; or a selection's survival or failure under a §2 row not previously recorded. S1 items (a)–(d) are not candidates. Otherwise the result is recorded as a non-gem.
- **Fixed point.** Stop after three consecutive passes with no NEW finding.
- **Bound.** EVIDENCE §5, plus at most one confirmed source per question. Every [M] item is confirmed against its text before use, or not used.

## 8. Stages and checkpoints (coordinator commits each)

| Stage | Content | Checkpoint |
|---|---|---|
| S0 | Plan review (independent non-author); owner execution approval naming the plan commit | K0: plan commit; review record; approval quoted with author and time |
| S1 | Confirmation of the §0 wordings; §2 items (a)–(d); every §5 control | K1: committed; its commit precedes K2 |
| S2 | Q-IND, Q-W, Q-PHYS per mechanism (tiers α, β); flags | K2: mechanism table |
| S3 | Q-SURV (tier γ, import check), Q-RED, Q-CTRL | K3: survival table with applicability, added-premise accounting and maps |
| S4 | §6 applicability, case table, labels for each selection and for the unit; §7 tests; §10 trace; report | K4: REPORT; independent non-author result review |

The unit is paper-only: no script, no Lean build and no manuscript change. A computation runs only if the execution approval names it.

## 9. Invariant → checkpoint table (§A.41)

| Invariant | Checkpoint that measures it |
|---|---|
| Controls precede verdicts | K1's commit is an ancestor of K2 (`git merge-base --is-ancestor`) |
| Definitions, mechanisms, weakenings, labels and controls as frozen | REPORT cites the plan blob sha256; a diff of §§0–6 against K0 is empty |
| No import in a scored mechanism | K2 records each flag; X-IMP, X-RES and X-EQ pass at K1 |
| Three tiers kept apart | K4: every cell lists (α), (β) and (γ) separately; no label 2 or 3 without (γ) yes |
| Applicability decided before columns | K4: every cell listed as not applicable (with its reason) or applicable. For each (A) or (B) cell: the map, the simplex check, the frozen members checked by name on the mapped $S_M$, and the import-check result. C-CLASS green at K1 |
| Labels read from the case table | K4: each applicable cell with its column and added premises; each undetermined cell with the labels it could reach; the label of each selection; the unit's label |
| No premise adopted | REPORT premise ledger; every row "not adopted" |
| No support off `main` | §10 table re-checked at K4 |
| Files confined | K4: `git diff --name-only` against K0 lists only the unit directory |

## 10. §A.42 item 8 trace

| Reference | Location | Use | Class |
|---|---|---|---|
| #914 c.7284869131, c.7285179493 | Issue comments | authorization and scope, quoted | provenance |
| #914 c.7285526565 | Issue comment | owner requirement for rev2 (three tiers; no equivalent import), quoted | provenance |
| #914 c.7284442008 | Issue comment | owner acceptance of AOP-KIN at `442fca84` (FP-4 not adopted) | provenance |
| rev0 at `0e2cdf38`; rev1 at `e48deb16`; rev2 at `6d733e56`; PR #1682 | off `main` (unit branch) | the revisions revised | provenance |
| AOP-KIN r1, `442fca84` (PR #1678; owner-accepted) | off `main` | motivation only; no definition, member list or verdict is taken from it (§0 restates from primary sources) | provenance |
| COMP-2 r1, `1306366a` | off `main` | marker AW-COMP2-1, used only to require that read resolution be stated | provenance |
| Kernel identifiers; Main lines; result notes of DIM-1, EFF-1, K1-BRIDGE-1, KTRANS-DENSE-1, OG-1; O-ACC2 PRESERVATION; native-source records | `main` at `D` | definitions, controls, baseline, preserved results | support on `main` |
| #866, #1143, #1169, #1211, #1217 | Issues | coordination and non-duplication | provenance |
| Literature | external | §0 definitions; Q-SURV locations; controls | external; confirmed as marked |

No claim of this plan rests on content held only off `main`.

## 11. Owner questions

1. **Execution approval.** Approve paper-only execution under this plan (commit to be named), with writer and reviewer designated.
2. **Label 4.** Confirm FP-4-REDUCED-TO-PREMISE, with its two sub-types, ranked after REPLACEABLE.
3. **State space convention.** Confirm the operational-quotient convention for evaluating FP-4.
4. **Literature bound.** Confirm EVIDENCE §5 plus one confirmed source per question.

Spatial no-signalling stays out of scope and is recorded as a lead for #914.
