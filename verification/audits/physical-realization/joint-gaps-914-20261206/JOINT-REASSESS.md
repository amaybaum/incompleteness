# Joint reassessment of the three selection gaps: operations, probability and amplitude, gravitational source

**Status.** Paper-only joint reassessment under #914; model-written; adopts no premise; changes no manuscript or status; nothing here is established (§A.46 item 1). Revision r2. One independent non-author reviewer reviewed r0 (REVISE: blocking findings B1–B8, nits 1–10) and r1 (REVISE: blocking findings R2-B1 and R2-B2, nits 1–5), and stated that r1 with its replacement wording applied is acceptable with nits. That wording and the nits are applied here. Three short phrases were worded by the author where the review gave no exact text (the §5 fourth bullet, and the G3a and G2b consequences in §6, "What it would decide"); they are not separately reviewed. Preserved on `main` by owner decision (`amaybaum`, 2026-12-06T05:03Z, recorded at #914 comment 7451973148: "I approve preservation of #1790 under the existing review and CI requirements."). The review is evidence of review, not independent mathematical verification. The questions this record leaves open stay with #914 (gravity with #873), and a further independent review would raise its evidence layer; none is planned.

**Authorization.** Owner `amaybaum`, 2026-12-06, recorded at #914 comment 7449497751 (created 2026-12-06T01:51:22Z, posted from the account `amaybaum` by the coordinating session), quoted verbatim: "I authorize a bounded paper-only joint reassessment under #914. Investigate whether the three remaining scientific gaps share a common origin: - The physical selection of accessible operations. - The physical selection of probability measures and amplitude structure. - The physical selection of gravitational sources and coupling. Start from the existing OI manuscripts, principles and established results, including the card-table game, observational equivalence, embedded observation, the operational characterization and the read-write equilibrium mechanism. Determine whether these gaps are independent or whether resolving one could help resolve the others. In particular, investigate whether OI already contains an overlooked principle governing the relationship between underlying reality and observable physics. Distinguish genuine logical connections from superficial similarities. Do not force a unified explanation if the evidence does not support one. Conclude with a recommendation for the shortest and most scientifically promising research path. No new premises, simulations, manuscript changes or additional verification infrastructure. Use minimum-sufficient verification."

**Goal link (§A.47).** #914. Decides whether the three gaps should be pursued jointly or separately, and which research path is next. It does not fix the outcome expected of that path.

**Sources.** Read at `origin/main` `9ca97f0394b5a88c555e8887d80b4484ab252641`. Short names:
- QM-E = `verification/programmes/oi-qm/qm-ext-e-914-20261205/RESULT.md`;
- MIX = `verification/programmes/oi-qm/born/born-mix-1059-20261205/RESULT.md`;
- RW = `verification/programmes/oi-qm/born/bs-nl-1059-20261201/c1/RECONCILE-18-2.md`;
- GS = `verification/programmes/gravity/grav-src-873-20261205/RESULT.md`, GS-P = its `PLAN.md`;
- G3/ = `verification/programmes/gravity/g3-abc-873-20261205/` (STAGE0, A2-i-iv-RESULT, CRITERIA-REV1, PLAN);
- CC = `verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md`, standing in its `PRESERVATION.md`;
- LIFT = `verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md`, standing in its `PRESERVATION.md`;
- HZM = `verification/programmes/substratum/hzm-energy-sourcing-20261126/REPORT-r3.md`, standing in its `PRESERVATION.md`;
- METH = `papers/Methodology.md`.

**Evidence tags.** [M] manuscript statement on `main`; [K] kernel declaration on `main`, at its stated scope; [R] preserved result record on `main` (model-reviewed paper derivation, not established; for CC, LIFT and HZM the review and acceptance are recorded in their `PRESERVATION.md`); [P] paper reasoning in this record, checked by hand.

**Label set (§2, and the only labels §5 counts).**
- GENUINE: a formal map, cited, by which resolving the source node supplies part of the target node.
- CONDITIONAL: such a transfer holds only under a named further premise or for a named class.
- SUPERFICIAL: no map found; analogy or shared vocabulary only. Not a proof of impossibility.
- CLOSED: a cited result shows that resolving the source node cannot supply the target node, at the stated scope.

***

## 1. Gap statements

The owner's three gaps split into five nodes whose dependencies differ: G1; G2a, G2b; G3a, G3b.

### G1. Physical selection of accessible operations

- **Established, at scope.**
  - $S\iff D\iff Q_{\rm fb}$ on every finite horizon [M `papers/Main.md:560`; K `finite_horizon_equivalence`].
  - Within complex matrix kinematics taken as given, exact finite operational QM is equivalent to five completion conditions, none supplied by bare finite OI [M `papers/Main.md:576`, `:596`; K `oi_alone_not_qm`, `OIBridge/GeneralCarrier.lean:160`]. Layered form: OI⁺ ⇔ exact finite endomorphic operational QM [M `papers/Main.md:598-602`].
  - Layer-flow form: with the phase intervention stated, QM holds exactly when a continuous layer flow of an involution is available at every level and intermediate time [M `papers/Main.md:602`]. Executability requires a non-monomial admissible operator [K `OIBridge/ExecSource.lean:52`]. The observer's read and write access does not source it [K `OIBridge/ExecSource.lean:129`]. Every stated observer-level lift that lands in the operational interface derives neither; the site-space wave-operator formulation is unresolved, not excluded [M `papers/Main.md:602`].
  - At the configuration-level interface, every available operation preserves nonnegative entries and is ones-normal, for every invariant probability μ and any carrier cardinality (R1), and under restricted access (R2) [R QM-E:84-107, :115-126; K `obsTheory_nonnegBounded`, `OIBridge/FrozenSourcing.lean:84`]. An amplitude-reading interface Θ is not selected by A5, (xiii), (x): α and the complex structure are free [R QM-E:139-146]; whether any Θ can be selected without a free coefficient is open [R QM-E:168].
- **Posited or taken as given.** Complex matrix kinematics, "whose derivation from operational premises is open" [M `papers/Main.md:576`]; the phase intervention as a stated principle [M `papers/Main.md:602`].
- **Missing selection.** *Object:* the set of observer-available operations at the interface (Obs, μ). *Class:* finite operational theories on the carrier under the six rules [M `papers/Main.md:576`]. *Absent fact:* a native, untuned source of one non-monomial admissible operation (for the layer-flow form, intermediate-time availability), together with the complex kinematics and the global orientation [M `papers/Main.md:596`].

### G2. Physical selection of probability measures and amplitude structure

**G2a, the probability measure on configurations.**
- **Established, at scope.** The counting law is invariant and of maximal entropy among invariant laws on a finite representative; this is a selection principle, not uniqueness [M `papers/Main.md:56`]. Invariance alone does not select [K `OIBridge/CanonicalMeasure.lean:242`]; under A5 the ensemble is undetermined [K `OIBridge/StochasticInterface.lean:117`]. All readout-mixing arrows are labelled; (iv) ⇏ (v); (v) ⇏ (iv) is open once the counting reference is fixed; no measure route is SOURCED [R MIX:118-134].
- **Posited.** (iv) maximal-entropy measure selection and (v) hidden-sector mixing [M `papers/Main.md:740`]. The read-write equilibrium reading of Book §18.2 rests on invariance, (iv) and (v), and is a proposal [M `book/ch18-beyond.md:34-36`, `:52`; R RW:69-70].
- **Missing selection.** *Object:* the hidden prior or preparation law μ, physically confronted through its record pushforward $(D_c)_\#u_{K_c}$ [R RW:297-305]. *Class:* invariant laws, mixtures of cycle-uniform laws with free cycle weights [R MIX:112]. *Absent fact:* why physical preparations follow counting (W4), and the typicality bridge (W5) [R RW:316-323; R MIX:134].

**G2b, amplitude structure and exponent.**
- **Established, at scope.** The Born dictionary is part of the definition of $Q_{\rm fb}$; the supplied unitaries are permutations, so $|U|^p=|U|^2$ and the exponent is not selected [M `papers/Main.md:18`, `:568`]. Every object of the measure and mixing analyses carries no amplitude (B-a, NOT-BEARING) [R MIX:140]. A non-monomial linear map preserving $\sum_x|\psi_x|^p$ for every ψ forces p = 2, within complex linear kinematics (B-b2) [R MIX:142].
- **Missing selection.** *Object:* the complex linear amplitude kinematics, the exponent, and W6, the identification of $(D_c)_\#u_{K_c}$ with $|\langle x|\psi\rangle|^2$ [R MIX:160-162; R RW:325-330]. *Absent fact:* a sourced P6, P7 in its all-state form, and W6. W6 is where measure and exponent meet [R MIX:160], and B-a's NOT-BEARING "is not a statement that the measure and exponent questions are independent" [R MIX:162].

### G3. Physical selection of gravitational sources and coupling

**G3a, a native energy and its correspondence with emergent energy.**
- **Established, at scope.** Transition data fix the emergent Hamiltonian only up to a diagonal-unitary gauge, an energy origin and one global antiunitary [M `papers/GR.md:20`, `:294`]. No OI class on record has a native energy meeting the mandatory criteria: C-LIN, C-RND and C-EMG OPEN; Q2R, a comparative model, PARTIAL-E [R G3/CRITERIA-REV1.md:53]. Under the Stage 0 cycle-mode map, no configuration function meets E-g in C-LIN, C-RND or C-Q2R [R G3/STAGE0.md:84-86]. A candidate is a function on configurations (or on the interface description for C-EMG) [R G3/PLAN.md:141]; any other candidate or state-to-eigenphase map is a new premise [R G3/STAGE0.md:92]. E-g is branch-independent [R G3/STAGE0.md:93]. Branches of log U_φ are distinguished only by supplied operations that use the interpolation [R G3/A2-i-iv-RESULT.md:30].
- **Missing selection.** *Object:* a real conserved local quantity with ΔE = a_* Δθ on interface states [R G3/PLAN.md:143-150]. *Class:* the set 𝒬 with its selection obligation SEL [R G3/CRITERIA-REV1.md:16-22]. *Absent fact:* a native candidate meeting E-a to E-e, and, for E-g, either a configuration-function candidate under another map or an admitted non-configuration candidate; both are new premises (P-OP and the related P-BR, P-OR, P-LIFT, P-POL) [R G3/A2-i-iv-RESULT.md:80-86].

**G3b, the source map and coupling.**
- **Established, at scope.** The descriptive distinction between the zero-point sum and the effective cosmological constant is established; dynamical decoupling is conditional on G3 [M `papers/GR.md:354`]. All four frozen P+K pairs are CIRCULAR on c4 [R GS:123-130]; the per-region form of (B) fails without c4 by a geodesic-dust counterexample [R GS:111-114]; the uniform λN form is ZERO-CHOICE [R GS:105-109]. Whether a per-region offset gravitates is decided by whether the source map reads description data (AW-GS1) [R GS:154].
- **Missing selection.** *Object:* the source map Γ. *Class:* maps from preparations under a description to conserved symmetric tensors [R GS:48-52]. *Absent fact:* a principle fixing Γ below the description that derives A2, A4 and A5 through the same Γ, which GS records as not ruled out [R GS:154, :158; R GS-P:120]; the physical justification of P-CONS [R GS:159]; emergent Lorentz invariance for the CM import [R GS:67].

***

## 2. Dependency map

One ordered pair per row; all 20 ordered pairs of the five nodes.

| # | Edge | Label | Map, premise or obstruction |
|-|-|-|-|
| 1 | G1 → G2a | SUPERFICIAL | No map found. An operational theory carries its preparations as data; the hidden prior is a realization datum [M `papers/Main.md:60`]; W4 rests on (iv) whatever operations exist [R RW:305]. Not proved impossible |
| 2 | G1 → G2b | GENUINE | Layer-flow executability implies a non-monomial admissible operator [K `ExecSource.lean:52`], which is the content of P6 [R MIX:147-149]. It supplies P6 only: P7 (all-state) and complex kinematics remain [R MIX:142, :145]. W6 also needs the coherent operational extension [R RW:327], so G1 is necessary for W6, not sufficient |
| 3 | G1 → G3a | CONDITIONAL, on P-OP | A non-configuration candidate is a new premise because PLAN §4.1 restricts candidates to configuration functions [R G3/PLAN.md:141; R G3/STAGE0.md:92]. A sourced non-monomial interface element would supply such a candidate only if the criteria were revised to admit P-OP [R G3/A2-i-iv-RESULT.md:83]. E-g is branch-independent [R G3/STAGE0.md:93], so branch selection does not bear on it |
| 4 | G1 → G3b | CLOSED | No completion of G1 that adds only operational data decides G3b. Exact equality of coherent channels fixes the generator up to a scalar E_0 [M `papers/GR.md:749-751`; K `ad_eq_scalar`, `phase_families_shift`, `OIBridge/AntiunitaryInvariance.lean:201`, `:244`]; completions with the same complete operational data agree up to gauge and orientation [M `papers/Main.md:596`; K `sameData_unitary_or_transpose`, `OIBridge/JordanClassification.lean:1109`]. GR:354 itself separates invisibility to QM from gravitational decoupling. A G1 resolution that brings non-operational structure is not covered |
| 5 | G2a → G1 | CLOSED | R1 holds for every invariant μ, R2 under (iv) [R QM-E:84-107, :115-126]. No choice of invariant measure moves the configuration interface outside the two invariants |
| 6 | G2a → G2b | CONDITIONAL, on W6 | W6 identifies the counting pushforward $(D_c)_\#u_{K_c}$, G2a's object, with $\lvert\langle x\mid\psi\rangle\rvert^2$ [R RW:325-330; R MIX:160-162]. Resolving G2a supplies one of W6's two inputs. It supplies no exponent and no amplitude kinematics |
| 7 | G2a → G3a | SUPERFICIAL | Counting supplies no conserved quantity |
| 8 | G2a → G3b | CLOSED | GR consumes (iv) through its prerequisite (ii) [M `papers/GR.md:20`], but the energy origin is a global phase for every μ [M `papers/GR.md:294`], so no measure selection decides how a per-region offset is sourced |
| 9 | G2b → G1 | SUPERFICIAL | B-b2 takes P6 as input; p = 2 supplies no operation [R MIX:142] |
| 10 | G2b → G2a | CONDITIONAL, on W6 | Given W6, an amplitude structure fixes the record weights of preparations, which is W4's content [R RW:297-305]. Without W6, no map was found |
| 11 | G2b → G3a | SUPERFICIAL | E-g is a linear correspondence of energy differences with eigenphase differences [R G3/STAGE0.md:84-93]; no exponent enters. The lift-internal fact S2 below is not an edge |
| 12 | G2b → G3b | CLOSED | [P] $\lvert e^{i\theta}u\rvert^p=\lvert u\rvert^p$ for every p, so no exponent or amplitude rule read through probabilities detects a global phase, the form the origin takes [M `papers/GR.md:294`] |
| 13 | G3a → G1 | SUPERFICIAL | A selected generator gives a continuous path; a path already exists [M `papers/Main.md:276`, `:602`]. G1 lacks availability at intermediate times [K `ExecSource.lean:129`] |
| 14 | G3a → G2a | CLOSED, for selection without (iv) | [P] The set of φ-invariant laws depends on φ's cycles alone; a conserved E is constant on cycles and adds no constraint to it. A nonconstant E has two disjoint nonempty invariant level sets, so two invariant laws [K `CanonicalMeasure.lean:242`]. With (iv), E yields a shell-conditional law, which GR keeps as the auxiliary H-shell, not load-bearing [M `papers/GR.md:86`]; identifying the configuration-diagonal shell state with the Gibbs state of the emergent generator is excluded [M `papers/GR.md:84`]. Closed here is only "a native energy explains why preparations follow counting" |
| 15 | G3a → G2b | SUPERFICIAL | No map from a native energy to the complex matrix kinematics of [M `papers/Main.md:576`] is on record (S2 below) |
| 16 | G3a → G3b | CONDITIONAL, on a principle not on record | A native local density is a candidate input to a source map fixed below the description, the route GS records as not ruled out [R GS:154; R GS-P:120]. No record derives partition-independence from such a density. The λN part remains ZERO-CHOICE [R GS:105-109] |
| 17 | G3b → G1 | SUPERFICIAL | A source map acts on preparations; it generates no operation |
| 18 | G3b → G2a | SUPERFICIAL | Fixing Γ's domain selects no preparation law |
| 19 | G3b → G2b | SUPERFICIAL | No map found |
| 20 | G3b → G3a | SUPERFICIAL | Fixing Γ's domain does not produce a native candidate |

**Shared premises and lift-internal facts (not edges, not counted in §5).**
- **S1, shared premise of G1 and G2b.** Both take complex matrix kinematics as given [M `papers/Main.md:576`; R MIX:142]. A derivation of that kinematics would serve both.
- **S2, lift-internal, CONDITIONAL on LIN and LIFT.** On the observer-level real lift, a tamed commuting complex structure on the lift's phase space exists, and is then unique ($J_F$), exactly when the lift's quadratic energy is positive definite [R CC:93-100; LIN and LIFT at CC:506-507, :519]. No map from $J_F$ to the complex matrix kinematics of the operational characterization [M `papers/Main.md:576`] is on record [R CC:528-535]. The lift energy is not a native energy in G3's sense [R G3/PLAN.md:143].
- **S3, shared premise of the negative results of G1, G2b and G3a.** See F-1 (§4).

**Superficial similarities set aside.**
- All five nodes are "selection" problems with an unsourced posit. That is shared vocabulary; no row rests on it.
- The H-ZM question (whether the constant field mode is gauge) uses the word "offset" [R HZM:360-372]. Its object is a constant shift of field values, which changes registered records at the configuration interface [R HZM:363-366]. The gravitational offset is an additive constant of the emergent energy, invisible to every operational datum (row 4). No map links them.
- The partition-relativity triple $T=T(\varphi,\mathcal P,\mu_H)$ [M `papers/Main.md:86-92`] invites the pairing operations ↔ partition, measure ↔ μ_H, gravity ↔ φ. Only μ_H is an input of T among the three gap objects.

***

## 3. Common-origin test

**Candidate objects and the nodes they bear on.**

| Candidate | G1 | G2a | G2b | G3a | G3b |
|-|-|-|-|-|-|
| Observer partition V/H with its read and write interface | yes, by definition | no: R1 for every invariant μ (row 5) | partly (row 2) | only under P-OP (row 3) | no (row 4) |
| Trace-out map (φ, 𝒫, μ_H) [M `papers/Main.md:90`] | no: the interface is not an input | contains μ_H, does not select it [K `CanonicalMeasure.lean:242`] | no | no | no (row 4) |
| Hidden-sector measure | no (row 5) | yes, by definition | through W6 (row 6) | no | no (row 8) |
| Observational-equivalence classes [M `papers/Structure.md:618-621`] | quotients only | quotients only | quotients only | quotients only | circular (§4, P3) |
| Continuous-time generator | no (row 13) | no (row 14) | no | partly (P-BR) | no |
| Observer-level linear lift $\varphi\to L_{\rm obs}$ [M `papers/SM.md:232`] | only via the site-space wave-operator formulation [M `papers/Main.md:602`] | no | only via S2 and H-PF [R CC:528-535] | only under P-LIFT and P-POL for C-LIN [R G3/A2-i-iv-RESULT.md:85-86] | no |
| Relating-evolution selection [M `papers/Main.md:660`; `book/ch19-open-problems.md:254-317`] | bears on which coherent evolution relates times; availability of operations is separate (Main:660 keeps the two statuses apart) | no: the visible law is the diagonal and is given | bears on the off-diagonal fibre-Gram data, a coordinate on the space of lifts and not a physical quantity [M `papers/Main.md:660`]; no map from it to W6's operational ψ is on record; the diagonal already carries the quadratic form, so no exponent is selected | bears on which emergent generator E-g compares against, in dilated cases; no map on record | no |

No single object fixes all five nodes. G3b is outside every candidate, and G2a is reached only by the measure itself and, through W6, by amplitude structure.

**Two competing shared objects.** The lift and the relating-evolution selection each touch G1, G2b and G3a; neither carries a transfer map to any node's missing selection (§1). The lift's contacts are conditional (row 3, S2; Main:602). The relating evolution is a status of its own, kept apart from operational QM by Main:660, with its G2b and G3a contacts [P] and untraced (§7).
- *Relating-evolution selection.* Rule-independent and stated in Main as an open frontier of the correspondence [M `papers/Main.md:660`]. Its one-time freedom is classified exactly: the visible law is the diagonal of the fibre-Gram data and every compatible off-diagonal family occurs; the fixed-basis correspondence acts on the quotient by visible equality [M `papers/Main.md:660`; K `bridge_traj`, `rooted_eq_iff_slice_eq`]. By the gauge-invariance no-go, a selection of that freedom cannot be made from the fixed-basis data; it needs a finer interface or information outside the visible law [M METH:499-503]. The cross-time question is open in both parts [M `book/ch19-open-problems.md:298-300`]. [P] The native realization supplies one specific unitary, the permutation $U_\varphi$ [M `papers/Main.md:560`]; whether, and in what sense, it fixes a point of the space of lifts of Main:660 is not settled here (§7).
- *Lift.* Model-specific (the linear cubic rule), with its bridge unproved [M `papers/SM.md:232`]; α belongs to an observer-level operator after trace-out [M `papers/SM.md:232`]; exact deterministic measurable lifts of the binary cubic rule with finite second moment under product Haar are excluded, while approximate and stochastic lifts remain open [R LIFT:22, :108; LIFT `PRESERVATION.md:15`]; its complex structure fails on the null sector at the gapless normalization [R CC:258-261].

**Strongest counter-arguments (§A.31).**
1. The common premise of the negative results (F-1) is the framework's definition: a classical bijective substratum read through configuration records has a monomial Koopman representation by construction [M `papers/Main.md:560`], and the level-placement principle predicts it (P13). Its content as a "common origin" is low.
2. Leaving the monomial class is proved necessary for G1 only [K `ExecSource.lean:52`]. For G2b, B-b2 uses P6 as a sufficient input [R MIX:142]; for G3a, P-OP is an alternative premise [R G3/STAGE0.md:92].
3. Each candidate leaves further independent choices: α and the complex structure [R QM-E:142-146], P7 [R MIX:142], orientation [M `papers/Main.md:596`], SEL [R G3/CRITERIA-REV1.md:16-22], P-BR and P-OR [R G3/A2-i-iv-RESULT.md:82-84].
4. Admitting an amplitude-reading interface is the premise H-Θ that QM-E flagged and did not adopt [R `qm-ext-e-914-20261205/PLAN.md:48`, `:97`]. Unification through it is a Layer-0 revision under §A.29.

**Result of the test.** No common origin. G1, G2b and G3a share a premise of their negative results and two candidate shared objects, neither of which carries a transfer map to G3a. G2a is coupled to G2b through W6. G3b is not decided by any observer-level selection.

***

## 4. Existing principles search

Searched across `papers/`, `book/` and the cited records (§A.19). Productivity test (§A.31): a finding counts only if it is a directional statement stronger than the gap descriptions of §1.

| # | Principle (site) | Applied to the five nodes | Class |
|-|-|-|-|
| P1 | Partition-relativity: the visible law is fixed by dynamics, partition and hidden prior, separate inputs [M `papers/Main.md:86-92`, `:60`] | Makes μ_H an input independent of the interface (rows 1, 5); does not bear on G3 | POSITIVE |
| P2 | Factoring argument [M `papers/GR.md:364`; `papers/Substratum.md:389`; `book/ch07-gravity.md:195`] | Quotients every node by accessible data; selects nothing. For G2a it confines (iv)'s physical content to record pushforwards [R RW:297-305]. For G3b gravitational response is itself accessible data, so it does not decide | CONFIRMING |
| P3 | Observational equivalence and universality classes [M `papers/Structure.md:124`, `:618-637`] | A class-invariant source cannot see a per-region origin; as a clause for (B) it states invariance under the emergent origin and is CIRCULAR under the frozen rule [R GS-P:106]; GR keeps the two apart [M `papers/GR.md:354`] | BORDERLINE (G3b); CONFIRMING elsewhere |
| P4 | Invariance does not select [K `CanonicalMeasure.lean:242`; M `papers/Main.md:56`]; selection of the identification [M `papers/Main.md:372`; `papers/SM.md:68`] | Same argument form for cycle weights and site identification; with row 14, a conserved energy adds no constraint. Invariance-type principles quotient; used to select, they relocate the selection (M-c [R MIX:113]) or are circular (P3) | ELABORATING |
| P5 | Relabelling invariance in the supplied structural architecture [M `papers/Main.md:602`] | Supplied; does not supply drivability | CONFIRMING |
| P6 | "Group structural, couplings emergent" [M `papers/SM.md:428`; `book/ch04-methodology.md:72`] | Gauge-sector rule; fixes no source map, measure or operation | does not bear |
| P7 | Projections of (S, φ): three projections, visible, boundary-thermodynamic and arrow-of-time [M `papers/Substratum.md:371`]; the wave function belongs to the observer's description, the metric to the boundary [M `papers/Substratum.md:383-389`]; the proposed coupling reads pre-trace-out configurations [M `papers/GR.md:342`] | Predicts that G3b is not decided at the visible interface (rows 4, 8, 12). E-g ties the boundary source to visible spectral data [R G3/PLAN.md:149], so the visible and boundary projections meet at G3a, under P-OP (row 3) | POSITIVE (G3b); ELABORATING (G3a) |
| P8 | Card-table game [M `book/ch01-observation.md:267`, `:271`, `:286`] | Its operations are deck permutations and reveals, inside both invariants; its odds are counts over deals, which presupposes (iv); its moral matches (iv) as an epistemic posit [M `papers/Main.md:740`] and does not make preparations follow it | CONFIRMING |
| P9 | Read-write equilibrium [M `book/ch18-beyond.md:34-36`, `:52`] | Confined to G2a; rests on invariance, (iv), (v) [R RW:69-70]; stability needs W3, not a causal cycle [R RW:205-240]; read and write access does not source executability [K `ExecSource.lean:129`] | CONFIRMING |
| P10 | Embedded observation: an embedded representation cannot close over the whole [M `papers/Main.md:38`] | Explains why invisible data of the G2a (unread weights [R MIX:120-123]) and G3b (origin) kinds exist; selects nothing | CONFIRMING |
| P11 | Operational characterization and its uniqueness up to gauge and orientation [M `papers/Main.md:596-602`] | Fixes coherent structure up to gauge and orientation once G1 is supplied; leaves E_0 (row 4) | CONFIRMING |
| P12 | Relating-evolution selection and the fibre-Gram classification [M `papers/Main.md:660`; `book/ch19-open-problems.md:254-317`] | G1: which coherent evolution relates times, with operation availability a separate status. G2a: the diagonal, given. G2b and W6: W6's right-hand side is a squared modulus, as the fibre-Gram diagonal is; no map identifies W6's operational ψ with a lift's fibre-Gram data; at one time every compatible off-diagonal family occurs, so the record law alone fixes no amplitude data beyond it. G3a: the emergent generator E-g compares against is fixed only up to this freedom in dilated cases; no map on record. G3b: no bearing | ELABORATING; a competing shared object (§3, §6) |
| P13 | Gauge-invariance no-go [M METH:499-507] and category-error finding [M METH:513-521], with the level-placement statements: a continuous interpolation of a finite permutation is additional structure, chosen rather than derived [M `papers/Main.md:276`]; α belongs to an observer-level operator, and Methodology Part V warns against demanding emergent objects at substratum level [M `papers/SM.md:232`] | G1: intermediate-time availability is a continuous-interpolation object, so by Main:276 its native absence is expected, not anomalous. G2b: an output that varies across a fixed-data class "can acquire empirical content with a finer interface" [M METH:503], which is G1's object. G3a: a generator is chosen, not derived (P-BR); a conserved configuration function is well-typed at substratum level, its correspondence with emergent energy is a cross-level relation, which the category-error finding neither forbids nor supplies. G3b: the origin is a datum outside every operational interface (row 4). G2a: the record pushforward is the interface-level content of μ | ELABORATING; predicts S3 |
| P14 | Gauge freedom as a species of observational incompleteness [M METH:459-471] | On its delimited class (data-preserving transformations at a fixed interface), the unread weights of G2a [R MIX:120-123] and the per-region origin (row 4) are invisible at the operational interface. The off-diagonal fibre-Gram freedom (P12) is invisible to the visible law and to the trivial-ancilla fixed-basis data [M `papers/Main.md:660`; K `bridge_traj`], but an ancilla carried between steps can separate two lifts [M `papers/Main.md:660`], and the corpus does not classify it as gauge [M `book/ch19-open-problems.md:302-305`]. Whether gravity reads the origin is a question of whether gravity makes the interface finer, which GR leaves open [M `papers/GR.md:354`] | CONFIRMING |

**Findings that pass the productivity test.**
- **F-1, ELABORATING (assumption-watch cross-reference).** The negative results recorded for G1, G2b and G3a are each obtained under the premise that records and candidates are configuration-diagonal and that the native operations are permutations or record projections [R QM-E:150; R MIX:140; R G3/STAGE0.md:85, :92]. For G1, leaving the monomial class is necessary [K `ExecSource.lean:52`]. For G2b and G3a, no record shows it necessary: G3a has an alternative premise P-OP (a different state-to-eigenphase map) [R G3/STAGE0.md:92], and G2b's B-b2 uses P6 only as a sufficient input [R MIX:142]. The QM-E basis-relativity marker [R QM-E:154] should name G3-A's E-g question among its propagation targets. The level-placement principle (P13) predicts this premise's recurrence.
- **F-2, POSITIVE (route closed).** No observer-level selection decides G3b: not one that adds only operational data (row 4), not a measure (row 8), not an exponent or amplitude rule read through probabilities (row 12).
- **F-3, POSITIVE (route closed, narrow).** A native conserved energy does not explain why preparations follow counting (row 14).
- **F-4, ELABORATING.** The measure and amplitude halves of G2 are coupled in both directions, conditionally on W6 (rows 6, 10), as MIX:160-162 states. Resolving either supplies one input of W6; neither supplies the other alone.

No principle in the corpus closes any node. The principles that bear on the reality-to-observable relation (P2, P3, P4, P12, P13, P14) state what the observer's data cannot fix and that such content needs a finer interface or a choice; none selects.

***

## 5. Verdict

Generated from the §2 labels:
- GENUINE (1): row 2, G1 → G2b.
- CONDITIONAL (4): row 3, G1 → G3a (on P-OP); row 6, G2a → G2b (on W6); row 10, G2b → G2a (on W6); row 16, G3a → G3b (on a principle not on record).
- CLOSED (5): row 4, G1 → G3b; row 5, G2a → G1; row 8, G2a → G3b; row 12, G2b → G3b; row 14, G3a → G2a (narrow scope).
- SUPERFICIAL (10): rows 1, 7, 9, 11, 13, 15, 17, 18, 19, 20.

With S1 and S3, and §3's result, the verdict is: **partly coupled; no common origin.**
- G1 and G2b are coupled: G1 supplies P6 (row 2), and both rest on the complex kinematics (S1).
- G2a and G2b are coupled through W6, in both directions, conditionally (rows 6, 10).
- G3a shares the configuration-basis premise of its negative result with G1 and G2b (S3, F-1). Its only transfer from them is conditional on P-OP (row 3); no transfer from G3a to the quantum nodes is on record (rows 13, 15, no map found; row 14, closed at narrow scope).
- G3b is not decided by operational, measure or amplitude selection (rows 4, 8, 12). Its one open route passes through a native local energy (G3a, row 16) and a further principle not on record [R GS:154, :158].
- No transfer to G2a from G1 or G3a is on record (row 1, no map found; row 14, closed at narrow scope); G2a does not reach G1 (row 5).

***

## 6. Recommendation

The verdict places the strongest couplings at G1 → G2b and at the W6 junction between G2a and G2b. Two candidate shared objects bear on G1, G2b and G3a (§3). Compared:
- *Relating-evolution selection.* Stated in Main, rule-independent, sharply posed at one time and classified exactly [M `papers/Main.md:660`]. It is the one open selection that Main states at the reality-to-record interface itself. Its contacts with G1, G2b and G3a are not transfer maps: Main keeps it apart from operational availability (G1), no map links the fibre-Gram data to W6 (G2b), and its relation to GR's generator reconstruction is untraced (G3a, §7).
- *Lift.* Bears on G1 only through the site-space wave-operator formulation, on the complex kinematics only through H-PF and a map not on record, and on G3a only under P-LIFT and P-POL for C-LIN (§3). It continues QM-E's open item [R QM-E:168], which already stopped at a free coefficient [R QM-E:146].

**Primary path: the cross-time constraint on the relating evolution, against what the corpus already contains (paper-only).**
- *What it would decide.* Whether any item already in the corpus (the native dynamics and its permutation unitary, the record and read-write interface, C4 readback, recurrence, causal cones, posits (iv) and (v)) constrains the trajectory of fibre-Gram data across times, or the relating evolution within a trajectory, beyond the visible law [M `papers/Main.md:660`; `book/ch19-open-problems.md:298-300`]. Consequences are scored separately for G1 (coherent dynamics, kept apart from availability), G2b and W6 (the off-diagonal fibre-Gram data, with no map to W6's operational ψ on record), and G3a (which emergent generator E-g compares against; conditional on the §7 fourth-bullet trace against GR's hypotheses (G1)–(G4) and H-BG).
- *Why it is the shortest.* It is rule-independent, its one-time freedom is already classified in Main, and its first stage is a corpus audit of a fixed item list, with no premise and no computation. A negative outcome records that the corpus does not constrain the relating evolution, so that any selection of it is a premise (§A.29). A positive outcome is scored per node, with each node's transfer to be shown separately; it supplies no node's missing selection by itself.
- *Stop condition.* Stop when every listed item has been checked; record each as constraining or not, with its scope. An item that constrains only through a choice made after its consequences are seen counts as not constraining. An item that fixes a lift, such as the native permutation $U_\varphi$, is recorded as fixing it; whether that fixing is physical or a gauge fixing is left open [M `book/ch19-open-problems.md:302-305`] and is not scored as a node consequence.
- *What it must not assume.* Born weights or cos²(π/8); W6; a selection condition chosen to reproduce quantum statistics; that a gauge fixing is physical, or that it is not [M `book/ch19-open-problems.md:301-305`]; that representing a lift is deriving it.
- *Premise status.* Any selection condition beyond the listed items is a new premise, judged under §A.29 and adopted only by owner decision (§A.50 item 6).

**Alternate path: the site-space wave-operator lift, at its corrected scope (paper-only).** Whether any lift class not excluded by LIFT (approximate or stochastic lifts; LIFT's exclusion covers exact deterministic measurable lifts of the binary cubic rule under product Haar with finite second moment [LIFT `PRESERVATION.md:15`]) lands in the operational interface with a non-monomial admissible operator [K `ExecSource.lean:129`; M `papers/Main.md:602`]. Any criterion that fixes α, the real lift or the complex structure is a premise judged under §A.29 and adopted only by owner decision (§A.50 item 6). The path continues QM-E's open item [R QM-E:168]. Its success branch is a conditional result under that premise, never a sourcing. Stop if no lift class survives at that scope, or if α or the complex structure needs a free coefficient.

**Considered and not selected.** The G2a-internal question whether (v) implies (iv) once the counting reference is fixed, with K1 [R MIX:126, :171; R RW:450-458], is bounded and needs no premise, but it bears on G2a only. G3b has no short path: its open route needs a native local energy and a principle not on record (row 16).

This recommendation authorizes no work (§A.45 rule 3).

***

## 7. Limits

- Every [R] record cited is a model-reviewed paper derivation and establishes nothing (§A.46 items 1 and 8); CC, LIFT and HZM carry WIP headers in their reports, with review and acceptance recorded in their `PRESERVATION.md`. Rows built on them inherit that standing.
- Not traced across the whole corpus: the `book/` mirrors and `FULL.md` of the cited Main and GR passages; Lean modules beyond the cited declarations; the `unified-ledger` drafts; Substratum Theorem 24 in full; GR §8.5 in full; METH Parts II–III.
- §3's statement that the native realization supplies the permutation unitary is from Main:560. Whether that unitary fixes a point of the space of lifts of Main:660, which is defined for coherent unitary lifts of a visible family, was not checked; the primary path's first item addresses it.
- P12's reading for G3a (the emergent generator is fixed only up to the relating-evolution freedom in dilated cases) is [P]; GR's reconstruction of the generator from transition data uses hypotheses (G1)–(G4) or H-BG [M `papers/GR.md:20`] whose relation to Main:660 was not traced.
- Row 12 is elementary; its value is that it closes the amplitude route to G3b.

***

## 8. §A.42 item 8 trace

| Reference | Claim it is attached to | Classification |
|-|-|-|
| `papers/Main.md`, `papers/GR.md`, `papers/SM.md`, `papers/Substratum.md`, `papers/Structure.md`, `papers/Methodology.md`, `book/ch01-observation.md`, `book/ch04-methodology.md`, `book/ch07-gravity.md`, `book/ch18-beyond.md`, `book/ch19-open-problems.md` at `9ca97f03` | §1–§4 | support on `main` |
| Kernel declarations cited [K] under `verification/lean-mathlib/OIBridge/` | §1; rows 2, 4, 5, 13, 14; §3 | support on `main` |
| QM-E, MIX, RW, GS, GS-P, G3/ records, CC, LIFT, HZM and their `PRESERVATION.md` | §1–§4 | support on `main`, at their own standing |
| #914 comment 7449497751 | Authorization | provenance; quoted with author and time |
| #873, #1059, #1169, #1217 and comments, PRs #1585, #1783, #1786, #1787, #1788, as named inside the cited records | none of this record's claims | provenance |
| Off-`main` branch content named inside cited records (QR-LAW at `64909ad0`, C1 branch, BORN-SEL BLOCKER) | none | provenance; not used |

No claim in this record rests on content off `main`.
