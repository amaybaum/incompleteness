# GRAV-PHYS (#873, #1245): physically justified gravitational coupling and energy-reference selection (plan, rev0)

## 0. Standing

- **Unit.** GRAV-PHYS, lightweight planning. Accountable Issues #873 (G-REF) and #1245 (G-BD). Writer: Claude.
- **Authority.** Owner `amaybaum`, recorded at #873 comment 7285204073 (2026-11-30T16:46:25Z), quoted:
  - "Confirmed. Authorize lightweight planning for OI-QM-APPROX-2, SUBSTATE-1 and GRAV-PHYS."
  - "GRAV-PHYS (#873 and #1245): Investigate physically justified gravitational coupling and energy-reference selection, building on G3 and H-BD."
  - "Apply the amended §A.29 physical-first methodology to all three. Independent plan acceptance and separate execution approval remain required."
- **Earlier queueing.** #914 c.7282543616 (owner, 2026-11-30T15:08:10Z): "GRAV-PHYS | Queue as a future candidate, starting from the unresolved energy-reference problem identified by G3." and "E3-ADM | Remain closed under decision N."
- **What this plan does not do.**
  - It authorizes no execution. Execution needs owner approval, a lane within the eight-lane cap, and the #1169 question (OQ-1).
  - It adopts, weakens or proposes no premise (§A.50 item 6).
  - It makes no manuscript, Lean or registry change.
- **Base.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3` is the drafting snapshot D. Line numbers are at D. EVIDENCE.md holds sources, layers and the off-`main` trace.
- **Method at execution.** Paper derivation and hand-checkable exact algebra only. Any computation needs OQ-3.
- **Named conditions on every verdict.**
  - Decision N (#1245 c.7276768866): E3 remains a named, unjustified posit, and no count, entropy or admissibility reading is privileged.
  - E3-VOL stays closed and is not reopened.

## 1. Targets and what each consumes

### G-REF: what physically selects the energy reference (λ in λN)

**Statement.** For a native additive conserved quantity E of the substratum rule, E + λN is also additive and conserved for every λ, because the site count N is conserved (C-ZERO, §4). G-REF asks:

> Does a stated physical principle, independent of the target values (§4, D-IMP), fix λ? Equivalently, does it fix the gravitating coefficient of the uniform site-count density λ/ε³, and so how the λN term enters a covariant source?

**Consumes (not re-analysed).**
- E1 and E2 [K]: a common shift is invisible to every transition probability.
- GR:354: the two completions G = 8πG T^cl and G = 8πG(T^cl − ρ_C g) share all OI data.
- GR:342, :358 and :581: the native stress map, the reference and the vacuum response are open.
- G3-W1 (E10 on `main`): in 47 tested classes of the published rounded rule, every additive conserved quantity is trivial (λN).
- SM:296: the exact linear rule conserves its quadratic energy E only over ℤ/qℤ.
- SM:160: the conditional Jacobson implication, with Λ free.

**What G3 left open** (provenance, accepted at #873 c.7282169876; restated here, not re-derived):
- Route R-B is UNDECIDED. The open steps are two: whether a nontrivial conserved local real E exists for the published rule outside the tested classes, and how its λN freedom enters the covariant source.
- Every other route is IMPORT-DEPENDENT. The owner noted that this "does not establish that an OI-native gravitational coupling is impossible".

**Not repeated.**
- G3's six-route classification R-A to R-F, and its strip and R/P criteria.
- G3-HOM's attribution rules.
- G3-CF's continuum algebra.

### G-BD: the deep-to-boundary influence bound

**Statement.**

> Is there a physically justified bound on how much the deep sector D, beyond a boundary layer, influences the visible-plus-boundary statistics? It must be stated in a measure or coarse-grained form, since the counting form fails, with its thickness and constant fixed independently of the 10^-32 target (#1245 success criteria). And does any non-E3 result consume it?

**Consumes.**
- GR:112–:132, which gives the cone, H-BD (:122) and the linear criterion (:128).
- The H-BD derive record on `main` (`h-bd-derive-1245-20261130`):
  - Part 1: every non-E3 consumer is carried exactly by the collar form, as landed in a063286f.
  - Part 2: in φ_sel at the GR cut, W fails for every fixed k′ with 8k′+14 ≤ N_acc, through R-tri, R-low and B-up.
  - K1–K8.
- Main:426: the graph cone and the emergent wave speed 1/√3 differ off the body diagonals, and which of them is physical c is not derived.

**What H-BD left open.**
- L10, measure-form H-BD with a non-uniform normalized deep law.
- The E3-coupled set U* = {U1, U3a, U5a, U10a, U12g}. Decision N blocks it, and it is not a target here.
- Cuts other than the GR cut, and q > 2.

**Not repeated.** The consumer trace, the Part 2 proofs, and the r5 non-derivability analysis.

**Consumer statement, fixed in advance.** After the collar correction, G-BD has no consumer on `main` outside U*. G-BD is therefore pursued only:
- (a) as #1245's physical question in its L10 form; and
- (b) where a G-REF hypothesis needs a boundary-exchange bound (Q-X, §3).

If neither yields a consumer, G-BD records NO-CONSUMER (§3). It does not manufacture one.

### Coordination

- **SUBSTATE-1 (#1014)** owns finite boundary capacity with an infinite substratum. Its outcome enters this plan only as the named open input SUB-CAP. No capacity analysis is done here.
- **MIX-PHYS AW-3** (provenance) is used as motivation for H-EQ. The facts it rests on are on `main`: SM:122 and SM:124 (the uniform state class) and Sub:407 (the low-entropy branch is an input).
- **STRING-2 and OI-STRING** are not consumed.

## 2. Candidate principles (named provisional hypotheses; none adopted)

Each dossier gives, in order: the physical property, stated before its representation; the representation; motivation independent of the target; support levels M/P/E (mathematical, physical, empirical) at planning; preserved results, which become controls; an independent prediction; rejection criteria; import risk; and E3 contact.

**Layer-0 flag.** A hypothesis that needs a change to the substratum rule (a new conserved real energy, site creation) is marked L0. If such a hypothesis is pursued, it is judged under the Layer-0 test of §A.29.

### H-NULL: no selection (baseline)
- **Property.** Gravity couples to energy differences only, and nothing in the substratum fixes the zero.
- **Representation.** λ is a free integration constant, as in trace-free gravity (EvEMU11).
- **M/P/E.** Consistent / standard (J95) / compatible with every Λ.
- **Role.** Comparison only. Any hypothesis that does no better than H-NULL is labelled NO-SELECTION.

### H-COV: local conservation of the gravitating source (G-REF)
- **Property.** Energy is conserved locally. What gravitates is a density whose change in a region equals the flux through its boundary.
- **Representation.**
  - S_μν is the coarse-grained density and current of a native additive conserved E, with ∇^μS_μν = 0.
  - λN contributes the uniform density λ/ε³.
  - The question is whether conservation forces that contribution into the form λ′g_μν and fixes λ′.
- **Motivation.** Local conservation is a property of reversible local rules (bijective update, finite reading sets, Main:370). It is not taken from cosmology.
- **M/P/E.** Open: existence of a nontrivial real E (G3 R-B) / motivated / not tested.
- **Preserved.** E1, E2, GR:354, C-REL, and the Newtonian limit as consistency only (GR:699).
- **Independent prediction (preregistered form).** If the reference term is fixed by conservation alone, it is constant in space and time, so w = −1 exactly with no running. The plan fixes the form, not the value.
- **Rejection.**
  - The principle selects λ only through additivity and conservation, which is contradicted by C-ZERO.
  - The source has no configuration dependence for the published rule, so C-REL fails. This is G3's B2′ case restated as a test.
  - A nontrivial E exists only through a rule change. Then L0 applies, and the hypothesis needs §A.50 item 6 before it is pursued further.
- **Import risk.** 𝓘1, the response law G_μν. The response is supplied and labelled as such.
- **E3.** None.

### H-BI: boundary-interaction reference (G-REF)
- **Property.** An observer can register energy only through exchange across its partition boundary. The gravitating energy of a region is what can be exchanged with its exterior. Energy that no process can transfer (the site count) has no exchange channel.
- **Representation.**
  - The source is the integrated boundary flux, in Gauss or quasilocal form.
  - The reference is the state of zero net exchange.
  - The test is whether λN, which carries no flux because N is conserved and uniform, gravitates.
- **Motivation.** Operational: OI's observables are trace-out projections (§A.24). It is not taken from the cosmological-constant value.
- **M/P/E.** To be stated at S2 / motivated / not tested.
- **Preserved.** C-REL: the Casimir and binding energies are exchange-dependent and must gravitate. Also GR:352's open completions, which must stay open.
- **Independent prediction.** A uniform, non-exchangeable density does not gravitate, while every exchange-dependent energy difference does. The plan then asks what the principle says about energy that is exchangeable but uniform, such as a change of vacuum phase (GR:575).
- **Rejection.**
  - The result reduces to the null-Clausius drop (C-NULL) and yields only "λ free", which is NO-SELECTION.
  - It contradicts C-REL.
  - It needs a supplied horizon energy functional (𝓘2 or 𝓘3).
- **Import risk.** 𝓘2 and 𝓘3.
- **E3.** None. The boundary capacity enters only through SUB-CAP.

### H-EP: equivalence-principle reference (G-REF)
- **Property.** Every form of energy has equal inertial and gravitational mass.
- **Representation.**
  - For a Lorentz-invariant vacuum, T^vac = −ρ g, so the inertial mass density is ρ + p = 0 (C-EP).
  - The question is whether the equivalence principle, applied to OI's substratum, where the lattice frame is preferred and the emergent cone has speed 1/√3, fixes ρ or only ρ + p.
- **Motivation.** Observation (Eötvös-class universality).
- **M/P/E.** Consistent / independently motivated / supported for ordinary matter; untested for vacuum.
- **Preserved.** C-REL, F07's E_c/c² for both masses, and C-EP.
- **Independent prediction.** If the lattice frame gives the vacuum a nonzero ρ + p, the vacuum has a preferred-frame inertial density. The plan states its sign and form, not its value.
- **Rejection.**
  - It fixes only ρ + p, which is NO-SELECTION.
  - A nonzero ρ + p conflicts with stated Lorentz-invariance results. The conflict is named.
- **Import risk.** Low. Any use of 8πG as more than a label of the supplied response is 𝓘1.
- **E3.** None.

### H-EQ: equilibrium reference (G-REF; picks up AW-3)
- **Property.** Energy at equilibrium cannot drive any process. What gravitates is energy relative to the hidden sector's equilibrium (invariant) state. The observed universe is a low-entropy history out of that state (Sub:407 branch input).
- **Representation.**
  - λ is fixed by requiring the invariant state class (SM:122, H-µ(φ,Θ)) to carry zero gravitating density.
  - The residual density is a functional of the departure from that class.
  - Whether the history reaches the class on the windows concerned needs a route: AW-3's axis-T route, or noise. This is named open input MIX-ROUTE, and no further diffusivity investigation is made (#914 c.7284538982).
- **Motivation.** Thermodynamic. It is independent of ρ_crit.
- **M/P/E.** To be stated / motivated / not tested.
- **Preserved.** SM:122's area-law input, used only in its stated class; C-REL; the second-law cascade (Sub:407).
- **Independent prediction.** The sign of the residual density and its time dependence follow the entropy deficit. Specifically, the plan asks whether w departs from −1 with a sign fixed by the relaxation direction.
- **Rejection.**
  - The magnitude scales only as H² by dimensions (G3 criterion R3 restated; C-FRW).
  - The functional has a free coefficient (R4).
  - It needs E3 to bound the deficit (G-E3).
- **Import risk.** 𝓘3 (the supplied Friedmann scale) and 𝓘5 (a chosen scale).
- **E3.** A deficit bounded by entropy is E3-BLOCKED.

### H-CONE-EM: emergent-cone influence bound (G-BD)
- **Property.** Signals propagate at a finite emergent speed. Deep influence outside the emergent cone is physically suppressed even where the graph cone reaches.
- **Representation.**
  - A measure-form bound on the V×B update's dependence on d beyond the emergent cone, with speed 1/√3 per update (Main:426).
  - It is stated for the coarse-grained real lift, not the exact rule over ℤ/qℤ.
- **Motivation.** The wave equation's characteristic speed (SM §4.1).
- **M/P/E.** Open / motivated / not tested.
- **Preserved.** The collar statement, which is exact; K1 and K7; Part 2.
- **Independent prediction.** A thickness ratio 1/√3 relative to the graph cone along the axes, so the influence region is anisotropic.
- **Rejection.**
  - The exact Green's function over ℤ/qℤ (K7: binomial mod q) has support outside the emergent cone whose fraction is bounded below, so the counting form fails. The coarse-grained form then needs a stated measure, which becomes H-MEAS.
- **E3.** None.

### H-MEAS: physically selected deep law (G-BD; L10)
- **Property.** The deep sector is not uniformly distributed. Its law is the physically realized one: invariant, equilibrium, or the low-entropy history.
- **Representation.** Measure-form H-BD under a deep law ν selected by H-EQ's equilibrium class or by SUB-CAP.
- **Motivation.** Only from the physics of the selected law, never from τ_BD.
- **M/P/E.** Open / to be stated / not tested.
- **Preserved.** K1 to K8, and GR:128's linear criterion, which holds for every measure with full support on a coset.
- **Independent prediction.** τ_BD, expressed through the selected law's parameters.
- **Rejection.**
  - ν is chosen to make the fraction small (C-DIRAC).
  - τ_BD lands at 1/H only by choice (C-TUNE).
- **E3.** None.

### H-BX: boundary-exchange bound (G-BD; shares H-BI's property)
- **Property.** As in H-BI: the deep sector acts on the visible sector only through energy exchanged across B.
- **Representation.** Influence is bounded by the exchangeable energy flux through B, given the boundary capacity.
- **Motivation.** As H-BI.
- **M/P/E.** Open; conditional on SUB-CAP.
- **Preserved.** The collar statement and Part 2.
- **Independent prediction.** The bound scales with the boundary's area, not with D's volume.
- **Rejection.** A frozen deep configuration drives the boundary (K1) with zero energy flux. This is the known obstruction, and the dossier must state how H-BX meets it before analysis.
- **E3.** SUB-CAP may touch E3. Any step that needs it is E3-BLOCKED.

**Recorded and not tested.** H-GROW, in which Λ is set by site creation (L0 posit; ADGS04-type). It is outside lightweight scope (OQ-6).

### G-E3 guard
- No step uses E3 as a premise.
- No step bounds a zero-point sum or a mode count by an E3 count or entropy.
- No step selects, privileges or reopens an E3 reading.
- A node that needs any of these stops and is labelled E3-BLOCKED with the step named.
- Decision N's words are carried into every verdict.

## 3. Questions and first-match outcome labels

**Questions.**
- **Q-R1** (for each G-REF hypothesis): does it fix λ, or the coefficient λ′ of the reference term, with D-IMP silent?
- **Q-R2:** does it put the λN term in the form λ′g_μν, and under which named condition? This is G3 R-B's open step, answered on paper. If it needs the computation of a native E, it is UNDECIDED.
- **Q-R3:** does it deliver its preregistered independent prediction, as a form?
- **Q-B1** (for each G-BD hypothesis): does it give a measure-form or coarse-grained bound with thickness and constant fixed independently of 1/H?
- **Q-B2:** does any result on `main` outside U* consume it?
- **Q-X:** does one boundary property (H-BI and H-BX) serve both targets? If yes, that counts as one independent prediction toward hard-to-vary status.

**Labels per hypothesis** (first match):
1. **VOID**: a control it relies on failed.
2. **E3-BLOCKED**: its decisive step needs an E3 reading.
3. **REJECTED**: a preregistered rejection criterion fired.
4. **REFORMULATION**: it reaches a value only through an import item (D-IMP fires) or G3's criteria R1–R4.
5. **NO-SELECTION**: it is consistent but leaves λ, or the bound, free. This is H-NULL's outcome.
6. **UNDECIDED**: a named step lies outside scope (a computation, an L0 posit, SUB-CAP, MIX-ROUTE).
7. **SELECTED-CONDITIONAL**: it fixes the target given named open inputs, with D-IMP silent and its prediction delivered.
8. **SELECTED**: it fixes the target with no open input, with D-IMP silent and its prediction delivered.

**Headline per target** (first match):
- **(i)** Any applicable control failed: VOID.
- **(ii)** Some hypothesis is SELECTED, after the §A.31 pressure test: SELECTED-PROVISIONAL. Not adopted; it goes to the owner under §A.50 item 6.
- **(iii)** Some hypothesis is SELECTED-CONDITIONAL: CONDITIONAL, with its inputs named.
- **(iv)** Some hypothesis is UNDECIDED: OPEN-STEP, with each step named.
- **(v)** Every non-negative path is E3-BLOCKED: E3-BLOCKED.
- **(vi)** Otherwise: NOT-SELECTED-BY-TESTED-PRINCIPLES. This is scoped to these hypotheses and states no impossibility.
- **G-BD only:** if Q-B2 is negative for every hypothesis, append NO-CONSUMER.

**Productivity test (§A.31).** A gem is either a fixed λ or λ′ form, or a bound with an independently fixed thickness, or an exposed hidden assumption on `main`. Anything else is record-only. A branch favourable to the framework gets maximum skepticism: the planted-import countercontrol is rerun on its exact chain.

## 4. Controls (known answers; committed before any hypothesis is analysed)

| Control | Known answer | Pass condition |
|---|---|---|
| C-ZERO | E + λN is additive and conserved for every λ (N conserved on a fixed site set) | Any "selection" via conservation and additivity alone is flagged |
| C-NULL | g_μν k^μk^ν = 0 for null k, so ρg drops out of null-flux relations [EA] | A purely null-flux principle returns NO-SELECTION |
| C-EP | T = −ρg gives ρ + p = 0 | The equivalence principle alone is shown not to fix ρ |
| C-REL | F07 (source text): Casimir E_c has inertial and gravitational mass E_c/c² | Any principle that removes configuration-dependent energy is flagged |
| C-UNIV | Representability is universal (Main:16–:18; E4) | A principle whose every ingredient is universal is flagged as non-selecting |
| C-FRW | ρ_s = ρ_crit at every H (GR:422–:432) is an identity | Flagged as REFORMULATION (R3) |
| K1, K7 | H-BD derive record: fraction ½ for φ_0; L-obs fires for Main:298 | Reproduced; any bound contradicting them is flagged |
| C-LIN | GR:128: under (vii), H-BD fails iff L ≠ 0 | Any linear-rule bound contradicting it is flagged |
| C-DIRAC | A deep law concentrated on one d gives fraction 0 trivially | H-MEAS flags a law chosen for smallness |
| C-TUNE | τ_BD set to 1/H to get 10^-32 | Flagged as ad hoc (#1245) |

**D-IMP, the import detector (run on every chain's premise ledger).**

Target list T:
- ρ_vac, Λ, Ω_Λ, H₀ and ρ_crit = 3H²/(8πG);
- the ratio 10^122 and S_dS;
- 8πG in the response, the coefficient ¼, and w = −1 as an input;
- ε = 2√σ l_p.

Import categories 𝓘 (restated):
- 𝓘1: GR dynamics or the response law;
- 𝓘2: the horizon first law or the action calibration;
- 𝓘3: the dynamics of a supplied metric;
- 𝓘4: an imported numerical factor;
- 𝓘5: a chosen scale.

The detector fires when:
- a T item or 𝓘 item enters before the output;
- or an output equals a T item up to an O(1) factor by dimensions alone, such as H²/G.

Countercontrols:
- **Planted.** A chain that inserts ρ_crit through the Friedmann equation, and one that inserts 8πG through dE = c²κdA/8πG. The detector must fire on both.
- **Clean.** F07's difference chain. The detector must stay silent.

If either countercontrol fails, every verdict is VOID.

## 5. Invariant → checkpoint

| Invariant | Checkpoint (who checks; when) |
|---|---|
| I1 Authority: execution approved; #1169 resolved; lane assigned | CK-1, coordinator, before S2: owner records quoted with author and time |
| I2 Plan frozen | CK-0: accepted plan's commit and SHA-256 recorded in the report header |
| I3 Re-pin | CK-2, S2: `main` at execution compared with D; changed cited lines listed; any change to a cited line triggers amendment and re-review |
| I4 Source confirmations before first use | CK-3, S2: literature and SUB-CAP status committed in a commit strictly earlier than the first commit that uses them (lesson of G3 I18) |
| I5 Controls and D-IMP before analysis | CK-4, S3: controls and countercontrols committed, all green, before any hypothesis label commit (lesson of FACT-PHYS D-1); verified by ancestry |
| I6 Dossiers unchanged | CK-5, S4: dossier text in the report diffs empty against the plan |
| I7 E3 guard | CK-6, S4 and S6: every node with E3 contact carries an explicit E3-BLOCKED or "none" |
| I8 No premise adopted | CK-7, S5: verdict text contains no adoption; any SELECTED label routed to the owner |
| I9 Off-`main` trace | CK-8, S5 and before landing: §A.42 item 8 table re-run |
| I10 Independent review | CK-9, S6: non-author review of the report; owner acceptance at S7 |

Coordinator stages:
- S0: plan acceptance.
- S1: execution approval (I1).
- S2: re-pin and sources.
- S3: controls.
- S4: analysis by target, G-REF then G-BD.
- S5: verdict.
- S6: result review.
- S7: owner acceptance.

A checkpoint not met in its form is recorded as unmet. A substitute check needs owner approval (§A.41).

## 6. §A.42 item 8 trace, Goal link, stop conditions, owner questions

**Trace** (detail in EVIDENCE §4).
- G3 report (31c181ff) and MIX-PHYS (13929ede) are not on `main`. Every element the plan uses from them is restated self-contained: C-ZERO, the 𝓘 list, the R-B open step and the AW-3 facts with their sources on `main`. Both are therefore provenance.
- The H-BD records, GR, SM, Main and Sub are support on `main`.
- E10 is support on `main` at the [EC, P-rec] layer. It is used as a named input, not as a premise of an established claim (§A.46 item 7).

**Goal link (§A.47).**
- **Items served.** #1245 (High, owner-ranked) and #873 (High, provisional).
- **What the work decides.** Whether any of the seven preregistered physical principles fixes the gravitating energy reference or a deep-to-boundary bound without importing target values, and, if none does, which named input is missing. Whatever the result, it is not presented as an expected outcome.

**Stop.** Every hypothesis has a label, each target has a headline, and the productivity test has been applied. Nothing is extended beyond its dossier.

**Owner questions.**
- **OQ-1.** Execution falls under the ban "No new gravitational-mechanism unit is authorized" (#1169 c.7044998279). G3's lift covered only G3. Is a scoped lift for GRAV-PHYS granted with execution approval?
- **OQ-2.** Should G3's records land on `main` before GRAV-PHYS's report lands, or is the self-contained restatement sufficient?
- **OQ-3.** Execution is paper-only by default. Is a bounded exact computation authorized? Candidates: the support fraction of the ℤ/qℤ Green's function outside the emergent cone (H-CONE-EM), or the existence of a nontrivial real E outside G3-W1's classes (Q-R2).
- **OQ-4.** SUBSTATE-1: proceed with SUB-CAP as a named open input (default), or wait for its outcome?
- **OQ-5.** Which rule governs Q-R2: the published rounded rule, the exact linear rule (SM:296), or both, labelled separately (default)?
- **OQ-6.** Is H-GROW, an L0 posit, in scope?
- **OQ-7.** Home: `verification/programmes/gravity/grav-phys-873-20261130/` on `research/grav-phys-873-20261130` (proposed).
