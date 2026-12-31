# OI scientific reassessment before new investigation (revision 1)

**Standing.** This is a reading of existing records for the designated writer under #914. It runs no derivation or computation, adopts no premise, changes no manuscript and authorizes nothing. Every classification, grouping, ranking and recommendation is **the writer's assessment**. Records without an independent non-author review carry that status where cited. "Model review" means review by a separate model context. It is not independent mathematical verification (§A.46 item 8).

Revision 1 implements the independent review of revision 0 (verdict REVISE, findings F1–F12). §9 records each disposition. Where this text states the reviewer's hand argument (§5, Step 2), it is labelled as such. It is a paper argument by the reviewer and by the writer, not checked further.

**Sources read.** All are on `main` at `5cf0e757` (2026-12-05) unless marked otherwise.
- `papers/Main.md`: §1.2–§1.5; §3.1 with the corrected G2 passage; §3.2; §3.3 (lines 418–428 and the Bell paragraph at 786); §3.4; the §4.5 posit and status ledgers; §4.6.
- The AGENTS.md rules named in the request.
- Preserved records on `main`: ACCREC with D1–D3, EMERGENT-LIN, NL-DEPTH, POSIT-MIN, G4-SOURCE, BRIDGE-2, APPROX-2, COMPLEX-PHYS, BELL-PHYS, GRAV-PHYS, ENERGY-INV and LAT-EXP.
- #914: its body, its matrix, and its comments of 2026-12-03 to 2026-12-05.
- Issue and PR bodies: #1245, #1546, #1602, #1634 and #1757.
- Off `main`:
  - R-SEL (#1757, `56d042e9`);
  - PUR and its synthesis (#1758, `3e089db6`);
  - measurement-access (`cee3c859`);
  - H-ARCH (`b8267f8a`);
  - C-MENU (`797884d5`);
  - GR (`15b04e5e`);
  - the BORN-SEL blocker (`e16b7398`), including N3–N5.

Substratum, SM and GR were read only where these records cite them. No statement here says what those papers omit (§A.19).

**Goal link (§A.47).** #914, and through it the research target of §A.29. This record decides which open questions are fundamental and in what order to take them. It decides nothing scientific.

***

## 1. What OI establishes, by evidence layer

### 1.1 Kernel-checked (Lean, on `main`)

- **Finite-horizon equivalence.** S ⇔ D ⇔ Q_fb for every finite stochastic law on a finite alphabet and horizon (`finite_horizon_equivalence`, `S_imp_D`, `D_imp_Qfb`, `Qfb_imp_S`). The representation is exact but universal, Markov laws included. Representability alone therefore singles out no OI sector.
- **History readback.** `pushforward_identity` and `distinguishability_floor`: every faithful completion of a law with conditional memory carries readout-relevant hidden memory. Two steps are not formalized: reading a realization's time-t law as the joint law, and the vanishing criterion for conditional mutual information.
- **All-time realizability** is equivalent to PPer (`finiteRootedRealizable_iff_pper`). **C4r implies P-indivisibility** within the horizon (`c4r_implies_pIndivisible`).
- **Operational completion is a characterization, not a derivation** (`exactAll_iff_physical_general`, `main_result`). With complex matrix kinematics taken as given, a finite carrier's instrument algebra is exactly quantum if and only if five mutually independent conditions hold. Under the substratum's stated interventions, full reversible control fails on the two-state carrier (`substratumGen_not_control`).
- **Negatives for the present interface:**
  - no quarter phase and no dense control (`permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict`);
  - the Route B separation on `Fin 2` (`routeB_target`);
  - QM satisfies the OI core (`qm_implies_oiCore`).

### 1.2 Exact algebra or paper proof in Main, own argument, imports named

- **CP-indivisibility** for the diagonal-preserving channel family, given P-indivisible populations. It fails for general CPTP families (the Hadamard boundary).
- **Necessity and memory.** C1 and C3 necessity. The C3 bound m ≥ 2^{I*}. The persistence form of the physical-memory theorem.
- **Causal cones and Bell screening (§3.3).** For a measurement-independent completion with wing-local one-step setting interventions and readouts outside the other wing's graph cone, CHSH ≤ 2. For setting-dependent ensembles, I_ont ≥ 0.0309 bits.
  - Main adopts giving up ontic parameter independence. The proposed implementation is preparation-indexed state-dependent adjacency (H-Bell), and Main states that its update "is not linear" (Main:428, :786).
  - Main notes that the Corollary does not cover wings inside the graph cone but spacelike with respect to the wave speed c, that is, Δt/√3 < d ≤ Δt/‖n̂‖₁ (Main:428).
  - Main notes that the same response-table construction realizes the PR box once the locality and intervention structure is dropped (Main:368).
- **Classical-dimension obstruction (§3.4).** No *fixed finite* carrier reproduces the exact full qubit theory. The factorization half is proved in Main; unbounded nonnegative rank is imported. The limiting, beyond-fixed-carrier question stays open (Main §3.2: continuous transitivity at the continuum endpoint is a hypothesis).
- **Bloch-ball remark.** On four ontic states, restricted preparations can carry the whole Bloch ball but not the sharp effects.
- **Phase-locking lemma**, conditional on (G1)–(G4). A real-logarithm interpolation forces (G2) and (G4) to fail at three and four levels respectively. No interpolation branch is derived.
- **Unobservability of the deep sector.** A decoupled, independently prepared factor of any cardinality leaves every visible transition probability unchanged.
- **Selection of the identification (Main §3.3 Remark; ledger item viii).** No criterion that depends only on the identification's shape, the coordinate form of the dynamics and the pushforward of a φ-invariant law singles out an identification in which φ couples sites. Selection by other data is open.

### 1.3 Conditional on named hypotheses (Main)

- The slow-bath form of C2 is conditional on the mixing hypothesis.
- §4.6 observer selection holds under (EM) and its rate condition, in the coarse-grained description.
- The compressed representation is conditional on (T).
- The Born form is exhibited because it is part of the definition of Q_fb. The exponent is not selected.

### 1.4 Preserved research records on `main`

These records are model-written, mostly with one independent model review. None is verified beyond model review.

| Record | Scoped result |
|---|---|
| ACCREC | S-AFF (exact algebra). S-COPY rests on O-P2G, which has model review only. S-THR. Part B under AM1: NEGATIVE-SCOPED for the listed placements. D1/D2: register disruption by a resonant second kick, then spill. D3: NEGATIVE-SCOPED for its design. Class gaps G1 and G2 are open; the broader diagnostic is INCONCLUSIVE. |
| EMERGENT-LIN | Q1: exact normalized linear emergence is excluded for scalar, centre-free, O_h-symmetric, nearest-neighbour (xiii) rules under a lattice-valued site readout at d ≥ 2. Q2-R: approximate bounds for R_q inside a window, with the extent of the window open. Q2-A: positive under H-ARCH (provisional). Q4: ME-NEGATIVE-SCOPED under supplied dither. |
| NL-DEPTH | Stage 1: EL, MEM and PROT INCONCLUSIVE. F-COH: under a one-bit current-slice readout, every (xiii) rule gives an entanglement-breaking one-step channel. Two-slice NPT witness: COEXISTS with a level-preserving control. |
| POSIT-MIN | No clause of A2, A3, A4 or A6 is a foundational posit. Observation forces only A2.2 (injectivity on registered records) and A2.3 given the uniform prior. Clauses stated of the whole of φ cannot be established at a fixed interface (AW-PM-2). A6's formal interface equals A5 on local rules [W, the record's own reasoning tag]. |
| G4-SOURCE | Real-log spectral obstruction on the stated class. Interpolation branches give equal joint records for every protocol in the declared native-tick menu; only a supplied fractional-time read distinguishes them. |
| BRIDGE-2 | GAP, PROVISIONAL-ON-INPUTS. "R-CH is the most complete mathematically and has zero explanatory power." |
| APPROX-2 | ONE-DIRECTION (A): coverage at every accuracy, a representation result with no load-bearing principle. **(B) soundness is not obtained:** refuted under the stated access (INTERFACE-DRIFT; M_C ≥ 1/368), and open under extensions (b) and (c). |
| COMPLEX-PHYS | SELECTED-MODULO: complex QT is selected over real and quaternionic QT, on top of the remaining reconstruction axioms, by either energy observability or local tomography with single-factor same-theory composites. OI supplies neither principle. |
| BELL-PHYS | No Tsirelson-selecting principle is supplied for any OI class on `main`. |
| GRAV-PHYS / ENERGY-INV / LAT-EXP | G-REF: OPEN-STEP. G-BD: OPEN-STEP + NO-CONSUMER. "Outside the E3-coupled set U*, every clause citing H-BD is UNCONSUMED, CONE-CARRIED or EXCLUDED." No additive invariant beyond site count in class P. LE-C and LE-F are different realities; which applies is undecided. |

### 1.5 Records not on `main`

| Record | Scoped result |
|---|---|
| R-SEL (#1757) | Lemmas A–D have independent review. Lemma T and the CM results are pending. Outcome: Incomplete. Lemma A covers fragments whose preparations are a finite list or all of Δ(X): such fragments are polytopes with finite reversible groups. Ten ledger rows need an additional premise. C1 places an exact R-B fragment under supplied point-mass preparations. |
| PUR (#1758) | Result reviewed; the synthesis keeps its unreviewed status. Proposition P: purification fails in finite form under (P-a)–(P-d), and the failure does not discriminate. Proposition R: native effects are a proper subset of Fun(X), but this is not a restriction relative to the fragment's own dual. Q2: a sharp ready state with a reversible contact induces a deterministic channel. |
| Measurement-access | Reviewed, with fixes confirmed. Per-class reading. Conditional on R-SEL D1. Incompatible information is acquired only by selection on records. |
| H-ARCH | Preregistered stop at A1(b). Below the gate, findings are conditional and exploratory. F3: distinguishability D and visibility V are set by independent marginals of the ready law. F4: a D² + V² ≤ 1 trade-off would need a ready-class restriction that has not been derived. |
| C-MENU | Character criterion. No quantum-compatible nonclassical fragment on the linear rule in scope. |
| GR | a₀(z) is conditional on L1–L9. GR:472 and GR:56 conflict in scope. No discriminator decides the question within the corpus. |
| BORN-SEL blocker | **Hand-argued and unreviewed.** N1: record laws are pushforwards of the preparation law. N2: flat-closed classes force determinism. N3: symmetric selection returns the counting pushforward, that is, posit (iv). N4: any other law needs a physically fixed, non-symmetric class of hidden resources. N5 screens and rejects observer finite capacity, record redundancy, feedback and restricted non-polytopal preparation domains as selectors. |

**Writer's summary.** OI establishes three things at kernel and exact-algebra level:
- a finite-horizon representation theorem;
- a characterization of what exact operational QM additionally requires;
- sharp negatives for the present interface and the tested lattice classes.

It does not establish a derivation of operational QM, of Born weights, of complementarity, of Bell violation or of the gravitational coupling.

***

## 2. Consequences of existing results not yet recognized

Each item is the writer's reading of what the cited results jointly imply. None is a new derivation. Conjectures are marked as conjectures.

**U1. On any deterministic bijective carrier, probabilities are carried by the initial law.** This is one fact: determinism with a functional readout. It appears as BORN-SEL N1 and PUR Q2, and it is not convergent evidence. Its content is a location, not a selection.

Under posit (iv) on a finite representative, every record probability is a preimage count μ(D_c⁻¹(r)), so dynamics and readout fix it. "Dynamics alone fixes no probability" therefore holds only when μ is left free. BORN-SEL N3–N4 leave two live alternatives:
- (a) the counting or typicality law, with dynamics producing the right preimage measures;
- (b) a non-symmetric class of hidden resources, fixed by physics rather than chosen.

Four questions share this locus: Born selection (row 1e), the observer map (Obs, μ) (row 14), readiness, and the conjugate-spread restriction (H-ARCH F4). They are **different mathematical demands** that can fail separately:
- the Born common law is a constancy and quadratic-dependence requirement;
- complementarity is a joint-spread requirement.

**U2. Access restriction alone does not select the quantum regime.** Restricted classical fragments can be R-C, R-N or R-B (R-SEL C1 under supplied point masses; C-MENU X1; the gbit control). What bounds the overshoot is open.

*Conjecture, not a conclusion:* the bound might come from the preparation side. BORN-SEL N5 and Main's Bloch-ball remark count against the simple form. A restricted preparation domain leaves the laws classical mixtures on the carrier, and it cannot supply sharp effects.

**U3. Lemma A excludes continuity and purification only for fragments whose preparations are finite lists or all of Δ(X).**

*Reviewer's hand argument* (§5, Step 2): on a finite representative with the counting measure of (iv), the laws reachable by conditioning on record events and evolving are finitely many. Their μ-weighted mixtures stay in a polytope.

A non-polytopal preparation domain on a finite X needs infinitely many distinct preparation laws. That requires a **measure beyond the finite representative**, for example a non-atomic law on an infinite carrier. Total finiteness is already off the ledger, but no measure is selected beyond a finite representative (Main §1.2 Remark; PUR Q6). The open question is therefore the measure, not (xiii) alone.

**U4. The G2/G4 failure is a limitation of the method.** At native ticks the interpolation branches are observationally equal (G4-SOURCE). The obstruction concerns structure that no native-tick observer can access unless a physical fractional-time read is sourced.

**U5. Negatives proved only for the linear rule, or only for the present interface, are scoped to that rule or interface.**
- This covers frozen-sourcing, NATIVE-PADIC-1, the GRAV-PHYS uniform-law and H-CONE-EM rejections, measurement-access and C-MENU.
- A5 remains a named conditional assumption.
- EMERGENT-LIN Q1 excludes exact linear emergence for its stated class only. Approximate emergence holds within its window for R_q, and under H-ARCH for RZ.

**U6. H-BD is unconsumed outside U*, and only there.** GRAV-PHYS states that outside the E3-coupled set U* = {U1, U3a, U5a, U10a, U12g}, every clause citing H-BD is unconsumed, cone-carried or excluded. Inside U*, H-BD is needed through the E3 reading. It stays open there while E3 remains an unjustified posit with an open admissibility law (owner decision N on #1245).

**U7. Complex QT is selected modulo the other axioms by one of two independent routes:**
- local tomography with single-factor composites, which belongs to the composite sector;
- energy observability.

Settling composites would supply at most one route. #1217 stays its own item.

**U8. Identifiability as invariance across observationally equivalent realizations at the fixed interface.** The deep-sector remark, POSIT-MIN's decoupled enlargement and G4-SOURCE's native-tick equality share this form. It answers objective 3 of #1634 in part.

**U9. The Bell route is decided in Main; its realization is open.** Main gives up ontic parameter independence through preparation-indexed adjacency (H-Bell), keeps (xiv), and states that the branch is non-linear. Three things are open:
1. constructing that mechanism;
2. the case of wings inside the graph cone but spacelike with respect to c, which the Corollary does not cover;
3. whether no-signalling, the Tsirelson bound and local tomography follow from the mechanism.

Relaxing the screening premises alone admits the PR box (Main:368, :786), so it gives no Tsirelson bound.

**U10. The coupling graph is relative to the identification.** Site factorization (viii) fixes the coupling graph, its cone and therefore the Bell analysis. Main proves that the identification is not selected by shape, coordinate form and invariant-law data. This problem is independent of the preparation sector. It may lie upstream of the Bell sector; that is not presumed here.

***

## 3. Reassessment of the reconstruction strategy

These are interpretive readings of existing evidence, not new investigations. Each is the writer's assessment.

**Is OI reconstructing QM at the wrong level?** In part.
- The native-operation lines (#885 and #910–#912, O-ACC/ACCREC, NATIVE-UNIV, QOPS, BQP on the linear rule, frozen-sourcing, LIFT) look for quantum operations in the full microscopic description.
- The full description of a classical carrier is classical: PUR Q3 finds 8 of 10 rows hold for abstract finite classical theory.
- Nonclassical structure can appear only in a quotient description: what a class of observers, with a class of available preparations, records.
- Main's own Bell route sits at the level of preparation-indexed adjacency, not of native operations.

**Is OI requiring the dynamics to have properties that need only emerge?** Yes, in five places:
1. exact linearity, for the class in U5;
2. continuous reversibility and purification on Lemma-A fragments;
3. phase genericity of an inaccessible interpolation;
4. exact persistent records within one tick;
5. universal reversible control and no-restriction.

In each case the operational form can be required approximately, at the observational level. The approximate forms remain obligations: they are what soundness must deliver (below).

**Is OI deriving universal capability where QM may describe a selected regime?** Yes, with a limit.
- At a *fixed finite* carrier, exact universal QM is excluded by theorem. The limiting form stays open.
- Experiments are finite-accuracy and finite-menu, and R-SEL shows that the regime depends on the restrictions.
- **The target should be finite-accuracy regime selection *with soundness*.** Coverage (APPROX-2 (A)) is universal and explains nothing. The content of the target is that the physically selected regime approximates **only** quantum statistics. Reproducing quantum predictions is not enough if the same regime also permits non-quantum ones, and R-SEL C1 and C-MENU show that restricted regimes can overshoot.

**Do the negatives point to an alternative route?** They point to a **shared locus**, the initial condition and the preparation.
- Born: either the counting law with the right dynamics, or a physically fixed non-symmetric class.
- Complementarity: ready-class spreads.
- Bell: preparation-indexed adjacency, or an initial-law correlation.
- Non-polytopal domains: a measure beyond the finite representative.

The evidence supports neither a common origin nor independence. The strongest possible outcome would be one independently motivated principle that explains three things without separate adjustment for each:
- the measure beyond the finite representative;
- the site identification;
- preparation-dependent adjacency.

That outcome is a target. It is not a finding.

**A common-origin test that is not premature.**
1. Fix the preparation class once, for P1′, under the non-circularity conditions of §5.
2. Then ask, with that class unchanged, whether it fixes the H-Bell edges and their statistics.
3. Agreement would be a hard-to-vary result. Retuning the class for P2′ counts against a common origin.

***

## 4. Obstacle table

Levels:
- **F** fundamental limitation;
- **M** model-specific limitation;
- **U** unnecessary requirement;
- **G** genuine missing principle.

The third column separates E (physical existence), A (observational accessibility) and C (operational controllability). The removal test records what removing the requirement does: ×OI contradicts OI; ×Exp contradicts experiment; Δ only changes the approach.

| # | Obstacle | Level | E / A / C | Removal test | Source |
|---|---|---|---|---|---|
| 1 | Born common law and quadratic dependence not selected | **G** (P1′a). Not F: counting-law alternative (a) is open | E: the law exists. A: frequencies are accessible. C: not needed | Dropping Born statistics: ×Exp. Inserting the weights: fails §A.29 | Main §3.1, §3.4; BORN-SEL N1–N4 (unreviewed) |
| 2 | Complementarity trade-off D² + V² ≤ 1 not derived | **G** (P1′b) | E: whether jointly sharp ready states exist physically | Dropping it: ×Exp. Inserting it as a rule: fails §A.29 | H-ARCH F3–F4, N5 |
| 3 | Finite-accuracy soundness: the regime should approximate only quantum statistics | **G** (P1′c) | — | Dropping soundness: the target becomes empty (coverage is universal) | APPROX-2 (B); R-SEL C1; C-MENU X1 |
| 4 | Current-slice knowledge restriction | **U** | E: conjugate information exists. A: acquirable by selection. C: not required | Δ | Measurement-access; H-ARCH owner ruling |
| 5 | One-tick persistent native record (O-ACC/O-REC) | **M** (listed placements; Q at c; frozen criteria) and **U** (one-tick, exact form) | Records exist experimentally; formation may take many ticks | Δ | ACCREC D1–D3; recform E1 |
| 6 | Purification and continuity on Lemma-A fragments | **F** for that fragment class; **U** as a fixed-carrier demand; approximate form part of 3 | — | Δ, to the measure beyond the finite representative (U3) | R-SEL Lemma A; PUR Proposition P |
| 7 | Exact operational QM | **F** at a fixed finite carrier only; limiting form open | — | Requiring exactness at a fixed carrier: Δ | Main §3.4, §3.2 |
| 8 | Full reversible control; no-restriction; phase and dense control | **M** (present interface) and **U** (universal control) | C is not needed for existence or influence | Δ | Kernel ceilings; five conditions |
| 9 | Exact linear emergence | **F** for the EMERGENT-LIN Q1 class only; **U** as a substratum demand | — | Δ (Q2-R; Q2-A under H-ARCH) | EMERGENT-LIN |
| 10 | Phase-locking G2/G4 under a real-log branch | **U** (method) | A: branches indistinguishable at native ticks | Δ | Main §3.1; G4-SOURCE |
| 11 | Bell: CHSH ≤ 2 under the screening premises | **F** for the screened class. **G**: build H-Bell (P2′) | E: nonlocal correlations. A: statistics only. C: no signalling | Keeping every screening premise: ×Exp. Main gives up ontic parameter independence | Main §3.3; BELL-PHYS |
| 12 | Wings in the graph cone but spacelike with respect to c | **G**, uncovered case (P2′) | — | — | Main:428 |
| 13 | Local tomography and composites (K2, Kₙ) | **G** (P2′) | A: F4 gives no product joint effects | Dropping it: Δ, but real QT then becomes possible | PUR G-C; #914 rows 5, 7 |
| 14 | Complex kinematics | **G**, modulo; two routes (U7) | — | — | COMPLEX-PHYS; #1217 |
| 15 | Selection of the identification (viii) | **G** (P3) | — | Fixes the coupling graph, so it bears on 11 and 12 | Main §3.3 Remark; ledger (viii) |
| 16 | Measure beyond the finite representative; independent repetition | **G** (P1′ core) | — | Δ | Main §1.2 Remark; PUR Q6; R-SEL D2 |
| 17 | Mixing (EM) and slow-bath C2 | **M** (linear rule splits shells); not used by the QM core | — | Δ | Main §4.5 (v), §4.6 |
| 18 | H-BD | **U** outside U*; **open** inside U*, pending E3 | — | Any change to the posited hypothesis is an owner decision under §A.50 item 6 | GRAV-PHYS VERDICT-S5 |
| 19 | E3; G-REF; lattice–expansion link | **G** (gravity track) | — | E3 stays a named, unjustified posit (decision N) | #1245; LAT-EXP; GR record |

***

## 5. Reduced set of fundamental problems

This set follows the reviewer's problem set. The records contradict none of its points; each was checked against the sources listed in §9.

**P1′. The initial-law sector.** The question is the measure beyond the finite representative, together with a derived class of hidden resources that does not depend on the target and is not symmetric. Three obligations are kept separate:
- **(a) Born common law.** A non-degenerate record law that is common across the eligible class and varies with the controlled preparation as the quadratic form does, or alternative (a) of U1 shown to work.
- **(b) Conjugate-spread restriction.** Whether physically available ready classes link conjugate spreads (H-ARCH F4).
- **(c) Finite-accuracy soundness** (APPROX-2 (B)). The selected regime approximates only quantum statistics, including approximate continuous reversibility and purification.

*Why it is fundamental.* Posit (iv) is stated only on a finite representative. Beyond it no measure is selected, and every result that needs one assumes it (NR, IP, IL). This is a gap inside OI's own premise set, not a property of one tested model. The bijective-carrier reasoning behind U1 is one elementary fact. The BORN-SEL classification it draws on is hand-argued and unreviewed.

**Non-circularity conditions on the preparation class.** These are to be preregistered for any P1′ unit.
1. The class is defined from ledger posits, the dynamics and the observer's embedding, before any comparison with a quantum datum.
2. It does not reference outcome frequencies of the experiments it explains. The phrase "compatible with the observer's records" in (iv) must exclude those frequencies.
3. It does not reference Born weights, amplitudes, the Bloch ball, or D² + V² ≤ 1.
4. It is not permutation-symmetric on the fibre (BORN-SEL N3) and it excludes the small flat laws (N2). Both must come out as consequences, not stipulations.
5. It yields a record law that varies with the controlled preparation as the quadratic form does. This must be derived, not read off Main §3.4's exhibition of the Born form.
6. It delivers at least one consequence beyond the target (§A.29), for example a bound tied to P2′.

**P2′. Bell and composites.** The task is to build Main's adopted option, H-Bell: non-linear, preparation-indexed adjacency with (xiv) retained.
- The specification is fixed before any test.
- No-signalling, the Tsirelson bound and local tomography must then be **derived from the mechanism**, not used as filters. A variant adjusted to meet them fails §A.29.
- The case of wings inside the graph cone but spacelike with respect to c is settled within this problem.
- Complex structure is carried modulo, with #1217 kept as a separate item.

*Why it is fundamental.* CHSH ≤ 2 is a theorem for the screened class. Main has already chosen which premise to give up; what remains is to realize that choice.

**P3. Selection of the site identification (viii).** The identification fixes the coupling graph, the cone and therefore the Bell analysis.

*Why it is fundamental.* Main proves that no criterion based only on shape, coordinate form and invariant-law data selects it. The problem is independent of the preparation sector. It may lie upstream of P2′; that is not presumed.

**Gravity (parallel track).** The open items are G-REF, the lattice–expansion link and E3, with H-BD's U* clauses kept open. E3's admissibility law shares P1′'s locus, the measure. Whether one answer serves both is a question for the common-origin test, not an assumption.

**Not counted as problems, with scope stated.**
- Exact QM at a fixed finite carrier is excluded (the limiting form is open).
- Purification and continuity on Lemma-A fragments are excluded.
- Exact linear emergence is excluded for the EMERGENT-LIN Q1 class.

The approximate forms of all three stay inside P1′(c).

**Count.** Three OI–QM problems: P1′ with three separate obligations, P2′, and P3. Gravity is a parallel track.

***

## 6. Shortest credible path

The order is the writer's recommendation. Each step needs its own owner authorization (§A.45 rule 3). No premise is adopted.

**Step 0. Housekeeping already in progress.**
- Land R-SEL and PUR through the existing queue.
- Re-trace measurement-access against the merged D1.
- The R-SEL D2 correction stays deferred, as recorded at c.7438096989.

**Step 1. Owner decision: restate the target.** The target becomes **finite-accuracy regime selection with soundness**. The limiting question stays open, and no requirement on observers is added.
- The requirements identified as unnecessary (obstacles 4, 5 in its one-tick form, 6 and 9 as fixed-carrier demands, 8 and 10) are recorded as not demanded.
- Their approximate forms stay inside P1′(c).
- Nothing in this step touches a posited hypothesis. H-BD is excluded from it.

**Step 2. P1′ framing (paper only).**
- Record the reviewer's hand argument as a one-page paper check: on a finite representative under (iv), the laws reachable by conditioning on record events and evolving form a polytope.
- That check moves P1′'s decisive question to the measure beyond the finite representative. Adopting, extending or replacing (iv) there is a posit question, for the owner under §A.50 item 6.
- Preregister the six non-circularity conditions of §5 for any later unit.

**Step 3. P2′, scoped together with P1′** under the common-origin test of §3:
1. specify the P1′ class first;
2. then ask, with that class unchanged, whether it fixes the H-Bell edges;
3. retuning the class counts against a common origin.

No-signalling, the Tsirelson bound and local tomography are preregistered as consequences to be derived.

**P3 (parallel paper question).** Whether physically motivated data beyond those Main excludes select the identification.

**Gravity (parallel).**
- The #1245 check runs after #1661 (E3-VOL) lands.
- It keeps the E3-linked obligations and the U* clauses open, and presumes no retirement of H-BD.

### The five candidate directions

| Candidate | Placement | Reason |
|---|---|---|
| R-SEL (#1757) | In the path, as the classification instrument once a P1′ class is specified. C2 stays deferred. | Its framing in terms of regimes is right. Access alone does not select the regime (U2). |
| Relational meaning of an observer | **A paper check needing separate approval**, not part of Step 1. Does reading Main's Definition relationally (a system is an observer of another when its state carries accessible information about it) change any result, or replace the externally chosen observation map of row 14? | It may separate "a constructed observer fails" from "OI fails". It adds no premise if it is only a reading, and that has to be checked. |
| Gravity without H-BD (#1245) | **Parallel gravity track.** Not on the QM path. | H-BD is unconsumed outside U* but open inside it (U6). Any change goes to the owner under §A.50 item 6. |
| GR–QM architecture (#1602, Codex writer) | **Deferred.** | It depends on P1′–P3. UNIFY-1A found the separation underdetermined. The Codex writer's scope is unaffected. |
| Epistemic limits (#1634) | **Set aside.** U8 is recorded as a partial existing answer to objective 3; folding the rest into #1558 is proposed. | Its central question is largely covered by results already proved. |

***

## 7. What to close, merge or retire

These are recommendations only. Each closure or retirement needs an owner decision (§A.43 item 6; §A.50 item 3). Branches and evidence are kept.

**Merge (queued or pending).**
- #1757 and #1758, after #1755.
- Preservation of measurement-access, H-ARCH, C-MENU, GR and the BORN-SEL blocker, as c.7435907620 anticipates.

**Regroup under #914, planning records only.**
- **P1′:** rows 1e, 14 and 20, O-RDY, and #1059(b).
- **P2′:** rows 5, 7 and 16, #1060's remainder, and #1546 (BQP-P5, edge generation on the H-Bell route). #1546 is **not** retired: it bears directly on P2′.
- **P3:** a new row for selection of the identification.
- **#1217:** kept as a separate item, cross-linked to P2′ and to energy observability.

**Retirement to Issues as searches specific to the linear rule or the present interface.** The scoped negatives each holds are kept.
- NATIVE-UNIV: #1489, #1499, #1515, #1523, #1549.
- QOPS: #1491, #1501, #1518, #1524.
- NONDIO: #1544, #1547.
- BQP: #1488, #1498, #1514, #1527.
  - #1546 is stacked on #1527. Retiring #1527 must not move #1546's base or branch.

**Recorded restrictions, which the writer may only ask the owner to lift.** The checkpoint at c.7438096989 says to leave #1734, #1735 and #1736 untouched. Any regrouping is therefore a decision to lift that restriction. For example:
- #1734 under P2′;
- #1735 under P1′;
- #1736 retired as covered by the BORN-SEL blocker.

**Kept deferred.** BORN-SEL C1/C2, PUR C2, the C-MENU computations, E-1, and the R-SEL D2 correction.

**Close as answered or deferred.**
- #1634: proposed to fold into #1558.
- #1602: deferred.
- #1245: stays open. Its H-BD line goes to the gravity track under the conditions in §6.

**Not changed.** Main §3.3's H-Bell, the posit ledger, and every existing gate, hold and deferral.

***

## 8. Limits of this reassessment

- No source was re-derived. U1–U10 are readings, not theorems.
- The BORN-SEL N2–N5 arguments are hand-argued and unreviewed.
- The polytope argument in Step 2 is the reviewer's hand argument, restated here.
- R-SEL C1 uses supplied point masses. Whether native selection reaches R-B (C2) is open.
- The common origin of P1′ and P2′ is neither supported nor refuted by the evidence, and the deferrals relevant to it (X8, C1/C2) remain in force.
- Substratum, SM and GR were read only where cited.
- Physical measurement sourcing remains NOT PASSED.

***

## 9. Review disposition

The review returned REVISE with twelve findings. All twelve are accepted. The writer checked the reviewer's citations against the sources:
- Main:368, :428 and :786;
- the Main §3.3 Remark on the identification;
- BORN-SEL N3–N5;
- the GRAV-PHYS U* scope;
- #1546's body;
- the c.7438096989 deferrals and untouched list.

No record contradicts the reviewer's problem set or path, so both are adopted as §5–§6.

| Finding | Disposition |
|---|---|
| F1 | U1 is restated as one fact, not convergence. P1 becomes P1′, the measure beyond the finite representative, and the six non-circularity conditions are added (§5). |
| F2 | U1 now carries alternative (a), the counting law with the right dynamics, and alternative (b). The Born and conjugate-spread demands are kept distinct as P1′(a) and P1′(b). |
| F3 | Step 2 now records the hand argument and moves the decisive question to the measure beyond the finite representative, as a §A.50 item 6 matter. |
| F4 | U3 is narrowed to Lemma A's fragment class. The §5 statement on linear emergence carries the Q1 class scope. |
| F5 | Soundness is P1′(c) and obstacle 3. The exact-QM exclusion is stated for a fixed finite carrier only, with the limiting form open (§3, §4 row 7, §5). |
| F6 | P3 is added, with the dependency of the Bell analysis on the identification. P3 is not presumed upstream of P2′. |
| F7 | U9 and P2′ now take H-Bell as the construction task. The case of wings inside the graph cone but spacelike with respect to c is added. No-signalling, Tsirelson and local tomography are to be derived, not used as filters. |
| F8 | U7 is narrowed to two routes, modulo the other axioms. #1217 is kept. |
| F9 | U6 and obstacle 18 now keep the U* clauses open, pending E3. |
| F10 | #1546 is removed from the retirement list and placed under P2′. |
| F11 | The R-SEL D2 correction is removed from Step 0. #1734, #1735 and #1736 are left as a restriction for the owner to lift. H-BD changes are a §A.50 item 6 matter. The relational-observer reading is a paper check needing approval. |
| F12 | The evidence layers of U1, U2 and §5 are stated. The preparation-side bound is labelled a conjecture. |

The common-origin test and the owner's emphases are carried in §3 and §6:
- soundness is explicit;
- the strongest outcome is stated as a target;
- gravity runs in parallel, after #1661, with no retirement presumed.
