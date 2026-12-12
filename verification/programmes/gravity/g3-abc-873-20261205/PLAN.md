# G3-A/B/C: physical energy, gravitational coupling and vacuum-energy decoupling (#873)

**Status.** Plan, rev4. Accepted by the owner at `314b4e3c`, subject to the A5 correction applied here. Paper-only execution is authorized from Stage 0 under §5's gates and §8's stop rules. Paper-only. No stage runs before the plan is accepted and the owner authorizes execution.

**Revision.**
- rev1 answered the independent review of rev0 at `299c3b21` (REVISE: eight blocking findings R1–R8, four nits R9–R12). It also applied the owner's guidance on the three directions and the division of work with Codex (§1.3).
- rev2 answered the same reviewer's delta re-review of rev1 at `293c2ef4` (REVISE: four blocking findings N1–N4, four nits N5–N8).
- The delta check of rev2 at `f46b268d` returned ACCEPT WITH NITS. rev3 applies its two nits, D1 (A2(ii) bound) and D2 (C-LIN's G3-B label).
- rev4 corrects §2's description of A5 to reflect its completed retirement, at the owner's instruction on acceptance. The scope is unchanged.

**Authority.** Owner `amaybaum`, 2026-12-05, WP-2 writer session chat, recorded at #873 c.7441126093:
- G3 is redirected, not deferred. "G3-A and G3-B are the immediate priorities. G3-C may follow naturally from their resolution."
- "No additional foundational assumptions should be adopted."
- Planning only: "No new premises, computations or manuscript changes are authorized."

Writer: Claude.

**Goal link (§A.47).** #873 (High, owner). For the classes fixed in §2, the plan decides whether OI supplies:
- (A) a physical energy;
- (B) a native response of geometry to that energy;
- (C) a coupling to which arbitrary offsets of the emergent energy are invisible while physical energy differences are not.

Where OI does not supply one, it decides which missing mechanism blocks it. It does not decide the value of Λ, w(z) or any observable.

**Drafting snapshot D.** `main` at `63a7fc6320259a74d290446ee329805c30d468a2`. Line numbers are at D. Paths are under `verification/programmes/` unless they start with `papers/` or `verification/`.

***

## 1. Starting point

### 1.1 Settled on `main`, reused and not repeated

Each entry states its evidence status. "Model-reviewed" means a paper derivation with independent model review; such entries are fixed inputs for planning and are not established claims (§A.46 items 1 and 7).

**On what energy is (G3-A)**

| Result | Source | Status | Use here |
| --- | --- | --- | --- |
| A finite permutation generates no continuous flow. Any one-parameter interpolation is additional structure, chosen rather than derived, and no generator is exhibited. | `papers/Main.md:276` | Main, with kernel results for the continuous path | Excludes the bare "generator of the update" as a candidate. A branch choice is a premise (§3) |
| `U_φ = e^{-iΩ}` has a non-unique Hermitian logarithm, and a conserved classical energy is merely constant on cycles. The configuration-diagonal shell state is not Gibbs for Ω_eff. | `papers/GR.md:84-86` | Main corpus | Control K-A3. Orbit functions are trivial (K-TRIV) |
| Before the action scale is fixed, the physical energy generator can only be `H_phys = a_* Ω_eff` for a universal constant `a_*` | `papers/GR.md:78` | Main corpus | Form of the correspondence criterion E-g |
| A uniform shift of the emergent spectrum leaves every fixed-basis transition probability unchanged | `shift_modsq`, `verification/lean-mathlib/OIBridge/BohrFrequency.lean:235`; `papers/GR.md:581` | Kernel | Control K-C2 |
| Exact linear rule, class P: no real additive conserved quantity beyond N, at any finite range (MOD-Q-ONLY), for d = 3 and d = 2. Class P is nearest-neighbour coupling, α a unit mod q, finite range and the full phase space. The mod-q E has a local mod-q current but is rejected as an energy: "A ℤ/q continuity equation gives no real ordering, no thermal derivative β = s′(E) and no real flux" (F1). | `gravity/energy-inv-873-20261130/VERDICT-S5.md:38-82`, `:96` | Model-reviewed, exact cross-checks | Control K-A1. The mod-q E is a K-TRIV case |
| Exits from class P (AW-EI-1), not tested: quasi-local densities of unbounded range, sector-only invariants, non-additive lifts, and other couplings and site identifications | `gravity/energy-inv-873-20261130/VERDICT-S5.md:91`, `:139` | Model-reviewed | The exits that A2 examines (§5) |
| Physical-energy criteria T4a–T4e, and which of them discriminate: T4b(ii) uniqueness and T4d correspondence do; T4a and T4c do not | `gravity/energy-inv-873-20261130/PLAN.md:70-78` | Accepted plan | The criteria E-a to E-g of §4 are built from them |
| Q2R tori: the bond total spans the real conserved polynomial totals through degree two modulo constants, with a local balance current. Physical energy, higher-degree uniqueness and phase selection are open. A fixed-step discrete Lagrangian gives no exact energy conservation through Noether (P-3). | `substratum/nl-energy-1049-20261201/PRESERVATION.md:9`; `NE-PAPER-RESULT.md:35` | Model-reviewed, independent ACCEPT | Class C-Q2R (§2). The gap between invariant and physical energy is G3-A's question |
| The SM:811 energy fails positive-definiteness on the full space | `substratum/hzm-energy-sourcing-20261126/REPORT-r3.md` §0 | Model-reviewed | Input to A1 |
| The real lift has a conserved quadratic. The RD6 cut has no physically interpreted real energy (SOURCE GAP). | `verification/audits/foundations/a1-07-p7-energy-state/DECISION.md:3`, `:18` | Recorded decision | Input to A1 |
| Any function constant on orbits is conserved. Existence is trivial; locality is the content. | `gravity/drafts/g3-hom-20261119/RESULT.md:82` | Model-reviewed | K-TRIV |
| Rounded rule, 47 tested classes: only λN is conserved and additive | `gravity/drafts/g3-w1-20261120/RESULT.md:3-5`, `:31-50` | WIP / UNVERIFIED, no independent review | Consistency check K-A2 only, not a fixed input |
| Q-P3, a real additive conserved E for the rounded rule, is an existing planning-only lane | `gravity/grav-phys-873-20261130/VERDICT-S5.md:50`; #873 c.7123396974 | Planning lane | Stage 0 decides whether A2(iii) is that lane or replaces it |
| W1 is not derived by any examined argument | `physical-realization/w1-1-20261112/STATUS.md:48-84` | Model-reviewed | Not re-examined. W1 is a forbidden input (§3) |

**On geometry (G3-B)**

| Result | Source | Status | Use here |
| --- | --- | --- | --- |
| The causal cone is defined by one-step dependence "for some state" | `papers/Main.md:370` | Main | B1 |
| M3: under A5, the dispersion of free excitations does not depend on the background state, so a state-dependent scale can live only in the emergent interacting sector, not in the bare dispersion | `gravity/lat-exp-873-20261130/VERDICT-S5.md:162`; `CHECKPOINT-S4b.md:43` | Model-reviewed | Settles B3 at the bare level for C-LIN: no. B3 is aimed elsewhere (§5) |
| Comoving and fixed-spacing lattices differ physically. C-DRIFT, SL, Q-L3 and the metric functional are unowned. | `gravity/lat-exp-873-20261130/VERDICT-S5.md:80`, `:127-133`, `:149` | Model-reviewed | B1 states them and decides none |
| The first missing input is a native local stress/flux map for one complete pair of configurations, from the same (S, φ). This holds after granting continuum geometry and a physically normalized scalar energy. | `gravity/drafts/g3-coupling-feasibility-20261118/G3-COUPLING-FEASIBILITY.md:45-49` | Model-reviewed | Target of B2 |
| UNIFY-1B: compatible with a static weak-field metric when a lapse is supplied. A native branch needs a source-conditioned clock-rate map. | `verification/audits/foundations/unify-capacity-20261128/PRESERVATION.md:9` | Model-reviewed | Target of B3 |
| Off de Sitter, no completion is selected without A-KH | `gravity/drafts/g3-offds-20261122/PRESERVATION.md:11-15` | Model-reviewed | Out of scope |

**On offsets (G3-C)**

| Result | Source | Status | Use here |
| --- | --- | --- | --- |
| Routes R-A to R-F cannot be formulated without import. Earliest imports: 𝓘1 for R-A, R-B, R-E and R-F; 𝓘2 for R-D; 𝓘3 for R-C. This is conditional on E3-VOL and decision N and concerns formulation only. R-B is UNDECIDED. | `gravity/g3-scope-873-20261130/REPORT.md:331-355` | Model-reviewed | Those routes stay closed. 𝓘1–𝓘3 are forbidden (§3) |
| C-OFF: no criterion built from data shared by the completions with and without ρ_C g selects between them | `papers/GR.md:354`; `gravity/g3-scope-873-20261130/REPORT.md:70` | Main corpus; model-reviewed | Control K-C3 |
| Any native additive conserved energy has the zero freedom E → μE + λN. G-REF: no principle tested selects λ. H-EQ is negative in every Q-P3 branch. | `gravity/g3-scope-873-20261130/REPORT.md:212-216`; `gravity/grav-phys-873-20261130/VERDICT-S5.md:43-60` | Model-reviewed | Control K-C1 |
| With complete conserved tensors on one metric, a common offset cancels in ΔT when the physical reference is fixed, and the far field keeps ΔE/c². Controls: binding energy, Casimir energy and a one-region shift. | `gravity/drafts/g3-coupling-feasibility-20261118/G3-COUPLING-FEASIBILITY.md:3`, `:37-43` | Model-reviewed | The continuum target that C1 must reach natively. K-BIND, K-REL-C and K-LOC come from it |
| Offset units: unit 1 (a convention-fixed offset, DZ); unit 2(a) (the K_cpl^free witness, Λ₀ undetermined); unit 2(b) (grounding against co-constraint, B_G) | `gravity/drafts/g3-offset-coupling-20261113/PRESERVATION.md:16-18` | Model-reviewed | C1 starts from them |
| "The value of that reference and the response to a change in the vacuum state require further dynamics" | `papers/GR.md:579` | Main corpus | K-LOC |

### 1.2 The starting assumption (AW-1)

The corpus contains the route "energy from the update itself" as an interpolation or branch choice, and Main:276 calls that additional structure, chosen rather than derived. Every native test of an energy that is not a branch choice required a quantity that is local, additive, real and exactly conserved. Additivity produces the λN freedom, and on the tested linear and rounded classes it leaves only λN.

The open questions are therefore narrower than "is there a generator":
- whether (S, φ) alone selects any branch or phase structure with local content;
- whether any of the remaining exits carries a physical energy: approximate balance, the rounded rule, quasi-local, sector and non-additive structure, and the emergent interface energy `a_* Ω_eff`.

The second question carries the condition that A1 decides which of the required properties observation actually forces. Gem-finding mode (§A.31) applies to A1. (LAT-EXP's "lattice energy unit as the update-conjugate generator", `VERDICT-S5.md:95`, is a condition on an energy unit in its LE-C branch, not a candidate energy, and is not used as one.)

### 1.3 Division of work with Codex (owner, 2026-12-05)

The owner's proposed division, which moves no track:
- Claude leads the fundamental definition of energy.
- Codex leads the formation and stability of structures (#1597), and the physical measurement of thermodynamic work (#1112).
- The relation between clock rates and gravity is coordinated by both; Codex's #1597 covers motion and internal clocks.

So this plan:
- builds no mechanism for structure formation or clocks of its own;
- takes such results from Codex's tracks only where they are on `main`, citing them as inputs;
- takes the measurement of energy as work from #1112's results where they are on `main`.

A sub-question that depends on unlanded Codex work stops and records the dependency. Stage 0 checks the overlap.

## 2. Classes (fixed now; Stage 0 confirms or narrows them)

- **C-LIN.** The exact linear rule of `papers/Main.md` (ledger items (viii), (x) nearest-neighbour range, (xi), (xiii)), with class P as ENERGY-INV fixes it.
- **C-RND.** The rounded rule as `papers/SM.md:298` states the two roles of the dynamics, on the tori the G3-W1 classes use.
- **C-Q2R.** The Q2R tori of NL-ENERGY (d = 2, 3, side ≥ 3). Q2R is a nonlinear rule, different from the selected update of [Main §3.2].
  - Linearity (A5) is not a universal posit of OI: its retirement (#1049, #1692) leaves it a conditional assumption used by particular results, such as C-LIN's. Nonlinear dynamics are therefore not excluded from OI for being nonlinear.
  - C-Q2R is a comparative model. Whether it is admissible as OI's physical rule is a separate question that this plan does not decide.
  - Every C-Q2R label is stated as a result for that model, not for OI's selected update. A positive C-Q2R chain is reported to the owner and is never presented as OI's result. Adopting Q2R, or any other rule, as the physical rule would be a §A.50 item 6 decision that the plan does not take.
- **C-EMG.** The emergent description at the visible interface, restricted to what the transition data fix: the eigenphases of the visible evolution modulo 2π, with `a_*` free. None of the H-* conditions of GR §2–§3 is assumed, and no branch of log U_φ or continuous interpolation is chosen (§3 item 9; Main:276). Wherever a step needs a continuous-time Ω_eff, it stops with NEEDS-PREMISE.

A result is stated for the class it was obtained in and no wider ("Bridge and no-go scope").

**Out of scope:**
- new rules or substratum posits, other than C-Q2R in the comparative role stated above;
- site creation (H-GROW), kept deferred and unadopted by the owner;
- off-de-Sitter completions;
- lensing;
- any E3 reading;
- H-BD;
- the observed value of Λ, w(z) or a₀ (G3-C's table, §5).

## 3. Forbidden inputs

No stage uses any of the following as an input. They may be compared with an output where §4 says so.

1. Einstein's or Friedmann's equations, or any hypothesis of Jacobson's step (𝓘1).
2. The horizon first law (𝓘2), and the calibration `ε = 2√σ l_p` that carries it (`gravity/g3-scope-873-20261130/REPORT.md:421-422`; `papers/GR.md:98`).
3. ρ_vac, Λ, or the dynamics of a supplied metric (𝓘3).
4. A supplied lapse, metric or calibrated clocks.
5. The Newtonian Poisson equation, or G.
6. A presupposed continuum stress tensor or Laue form.
7. H-count, H-slope, H-balance, H-state, H-spectrum, W1, A-KH and H-GROW, as premises of any stage.
8. Any E3 reading, and H-BD.
9. A choice of branch of log U_φ, or of a continuous interpolation, that (S, φ) does not itself select (Main:276). Such a choice is a selection principle (§A.50 item 6).

A stage that needs item 1–8 stops with NEEDS-IMPORT and names the item. A stage that needs item 9, or any other new premise, stops with NEEDS-PREMISE and names it.

## 4. Criteria and controls

### 4.1 Criteria for a physical energy (G3-A)

Built from ENERGY-INV's T4 criteria. A candidate is a function on configurations, or on the interface description for C-EMG.

- **E-a, native.** Defined from (S, φ) and the observer interface alone, with no item of §3.
- **E-b, real.** Real-valued, so it carries an ordering and a β.
- **E-c, local balance.** For every finite region V it has a density and a current with total change on V equal to the boundary flux, exactly or up to a boundary term bounded by c·|∂V| with c independent of the state.
- **E-d, nontrivial configuration dependence (T4a, = K-REL-A).** On a fixed region, its total is not a multiple of N plus the total of a trivial density. Trivial densities are constants plus coboundaries Σ_j (g_j∘σ_j − g_j), as ENERGY-INV defines them (`gravity/energy-inv-873-20261130/PLAN.md:48`). The total takes at least two values over states.
- **E-e, composition (T4c).** Additive over disjoint regions up to a boundary term bounded by c·|∂A ∩ ∂B|, with c independent of the state.
- **E-f, uniqueness (T4b(ii)).** Within the class, every quantity meeting E-a to E-e equals μ·(candidate) + λN up to a trivial density, except for symmetry charges named in Stage 0 before the stage runs. Failure of E-f is the generalized-Gibbs ambiguity.
- **E-g, correspondence (T4d form).** On a set of interface states and a small parameter, both fixed in Stage 0, the candidate's differences agree with differences of `a_* Ω_eff` (GR:78) to leading order, with one universal `a_*`.
  - The comparison is branch-independent: it uses eigenphase differences well below π, so that no branch of log U_φ enters.
  - If Stage 0 cannot fix such a set, E-g leads to NEEDS-PREMISE, and the note says so.

**A1's effect on the criteria.** A property that A1 shows to be forced by observation, or needed by a stated OI result, is mandatory and stays in E-a to E-g. A property A1 shows to be neither is recorded as such and stays mandatory unless the owner decides to drop it. Dropping a property changes what "energy" means, so no stage does it on its own.

### 4.2 Controls

- **K-TRIV (countercontrol).** The rule must reject:
  - orbit functions (period, orbit indicators);
  - SM:296's mod-q E;
  - coboundaries and multiples of N (the trivial densities of E-d).

  A criterion set that any of these also satisfies is defective, and no candidate is accepted under it.
- **K-A1.** Consistency with MOD-Q-ONLY on class P.
- **K-A2.** Consistency with G3-W1's 47 classes, as a consistency check only, given that record's status.
- **K-A3.** No reinstatement of the Gibbs shell identification of GR:84–86.
- **K-C1.** The candidate's behaviour under E → μE + λN is stated, or why that freedom does not arise.
- **K-C2.** A uniform shift of the emergent spectrum stays unobservable in transition data.
- **K-C3.** No selection is claimed from data that C-OFF shows to be shared.
- **K-REL-C.** The coupling keeps configuration-dependent energy differences. This is GRAV-PHYS's C-REL (`gravity/grav-phys-873-20261130/PLAN.md:248`) and G3-CF's Casimir row (`G3-COUPLING-FEASIBILITY.md:42`).
- **K-BIND.** The coupling is to total energy including binding energy, with its sign: G3-CF's binding-energy row (`:41`), anchored in observed mass defects and equivalence-principle data.
- **K-LOC.** A shift applied to one region or one preparation only must change the response (G3-CF:43; GR:579).

## 5. Stages

Stages run in order. Each ends with:
- a result note carrying a control table;
- one independent non-author review;
- a checkpoint on the guiding pull request.

Labels follow the rules below, which are fixed now.

### Stage 0. Duplicate-scope check and class fixing

Check §1 against `main` at the execution base and against open pull requests touching #873, #1245, #914, #1169, #1597, #1461 and #1112. Decide whether A2(iii) on C-RND is the Q-P3 lane (#873 c.7123396974) or replaces it. Fix the symmetry charges of E-f, the interface state set and small parameter of E-g, and the class of each sub-question. Output: the confirmed list. A sub-question already answered becomes a citation; one owned elsewhere is removed and its owner named.

### G3-A. Physical energy (priority)

- **A1. What energy is, how it is measured, why it is conserved, why its zero is invisible.** Treat the four separately, as the owner asked:
  - **(i) Fundamental.** Which properties of E-a to E-g does observation force, and which does a stated OI result need?
  - **(ii) Measured.** How an embedded observer measures energy: as transferred work or frequency at the interface. Codex's #1112 measurement-of-work results are used where they are on `main`.
  - **(iii) Conserved.** Whether observed conservation needs exact conservation of the fundamental quantity, or only of its interface image.
  - **(iv) Zero point.** Why an arbitrary zero leaves ordinary measurements unchanged (K-C2), and whether that invariance must also hold for gravity (G3-C).

  The output fixes, per §4.1, which criteria are mandatory.
- **A2. The remaining exits**, each in the class named:
  - **(i) Phase structure.** C-LIN and C-Q2R. Does (S, φ) alone select a branch or local phase structure with local content? If a choice is needed: NEEDS-PREMISE.
  - **(ii) Approximate balance.** C-RND only. A real quantity whose change on any region V, per step, is its boundary flux plus an error that is o(|V|) on the slowly varying states of E-g. The bound is fixed now and applies to the whole torus as well, so the exit is not reduced to exact conservation (A2(iii)). A candidate found here meets E-c only in this approximate form, and its label says so. On C-LIN this exit is already closed: with V the whole torus, E-c forces exact global conservation, which MOD-Q-ONLY excludes for every finite-range real candidate on class P.
  - **(iii) The rounded rule.** C-RND: Q-P3 as Stage 0 fixes it, on paper.
  - **(iv) Beyond the conserved count.** C-Q2R: whether the bond total meets E-b to E-g, with E-g the open gap.
  - **(v) Interface energy.** C-EMG: whether `a_* Ω_eff` has a local decomposition meeting E-c and E-e at the interface, and what fixes its zero.
- **A3. Quasi-local, sector and non-additive structure** (AW-EI-1's exits), on paper. Specifically, whether a coarse-grained version of a non-additive conserved function meets E-b to E-e. Anything that needs enumeration stops and goes to the owner.

**Rule for G3-A, per class** (first match):
1. **NEEDS-PREMISE:** every route examined needs a new premise, named.
2. **NEEDS-IMPORT:** every route examined needs an item of §3, named.
3. **NATIVE-E:** a candidate meets every mandatory criterion and every control.
4. **PARTIAL-E:** a candidate meets E-a to E-e, K-TRIV and the other controls, and the note names which of E-f and E-g fails.
5. **NONE-IN-CLASS:** a proof that no nontrivial quantity in the class (E-d) meets E-a to E-e.
6. **OPEN.**

### G3-B. Gravitational coupling (priority; uses A's output)

- **B1. What geometry is, natively.** From `main`, for each class: which geometric quantities OI defines without import. These include:
  - the causal cone (Main:370);
  - the site-count-to-distance relation;
  - the clock rate set by the update;
  - the partition boundary.

  Each is classed native, supplied, or dependent on an unowned LAT-EXP input. For C-LIN, M3 is recorded: the bare dispersion does not depend on the state. If G3-A reached label 3 or 4 on C-LIN, B3's bare-level answer there is no, by M3, for the dispersion only; the site-count-to-distance relation and the partition boundary are still classed in B1. Otherwise C-LIN's G3-B label is BLOCKED-BY-A, with M3 recorded. Its emergent sector is treated under C-EMG.
- **B2. Native stress and flux.** If G3-A reached label 3 or 4 in a class: whether its candidate yields G3-CF's local stress/flux map from the same (S, φ).
- **B3. Do structures change the rate of processes or the propagation of information around them?**
  - Asked where M3 leaves room: the interacting emergent sector (C-EMG), C-RND and C-Q2R.
  - The question is whether the local candidate energy, or a structure carrying it, changes the clock rate or the effective propagation speed in its neighbourhood. That is the source-conditioned clock-rate map that UNIFY-1B names.
  - Stable structures and clocks are taken from Codex's #1597 where on `main`, and not built here.
  - The weak-field result is compared, as a check and not an input, against an attractive sign, a monopole proportional to the total ΔE, and universality including binding energy (K-BIND).

**Rule for G3-B, per class** (first match):
1. **BLOCKED-BY-A:** G3-A in this class ended at label 1, 2, 5 or 6.
2. **NEEDS-PREMISE**, or **NEEDS-IMPORT:** as for G3-A.
3. **WRONG-FORM:** a native dependence exists but fails the sign, monopole or universality check. The failure is named.
4. **NATIVE-COUPLING:** a native geometric quantity of B1 depends on the candidate energy through a derived local law, and the weak-field check passes, with K-REL-C and K-BIND.
5. **FORM-ONLY:** a dependence exists, but its coefficient or sign needs an unowned input, named.
6. **NONE-IN-CLASS:** a proof that no native geometric quantity of B1 depends on the candidate energy in the class.
7. **OPEN.**

A G3-B or G3-C label built on a PARTIAL-E candidate carries that candidate's named E-f or E-g failure into its conclusion.

### G3-C. Vacuum-energy decoupling (conditional)

Runs only if G3-B reached label 4 or 5 in some class.

- **C1.** Start from the offset units and G3-CF. For the coupling of G3-B, decide on the owner's distinctions:

| Contribution | Behaviour tested | Standing |
| --- | --- | --- |
| Constant added to the emergent Hamiltonian | Does not change the response | Hypothesis (owner): the question C1 decides. COUPLES is a legitimate outcome |
| Physical energy differences | Change the response | Observation; controls K-REL-C, K-BIND |
| Configuration-dependent vacuum contributions | Are not removed wholesale | Observation and theory; control K-LOC |
| Observed cosmological constant | Out of scope | Needs a separate explanation |

The answer must follow from the coupling law, with the reference it uses.

**Rule for G3-C** (first match):
1. **NEEDS-PREMISE**, or **NEEDS-IMPORT.**
2. **COUPLES:** a constant offset changes the response.
3. **ZERO-CHOICE:** the response depends on differences from a reference that is supplied, or chosen, rather than derived. The note states whether this differs from G-REF.
4. **OVER-DECOUPLES:** a constant offset leaves the response unchanged and the reference is native, but K-LOC, K-REL-C or K-BIND fails. The note names the failed control. This is a closed route, not an open one.
5. **DECOUPLES:** the response depends only on differences of the candidate energy, the reference is derived natively from (S, φ) and the interface, and K-REL-C, K-BIND and K-LOC hold.
6. **OPEN.**

## 6. Questions for the owner (not acted on)

- **GR:342.** The sentence on a native source that "would obtain a local conserved source" collides with λN being the only such quantity in the tested classes (`gravity/g3-scope-873-20261130/REPORT.md:423`). It is recorded only; manuscript changes are not authorized.
- **Computation.** Where A3, A2(iii) or B3 would need enumeration, the stage stops and the computation goes to the owner.
- **Dropping a criterion.** If A1 finds a criterion neither forced nor needed (§4.1), keeping or dropping it is the owner's decision.

## 7. Invariant → checkpoint

| Property asserted of the execution | Checkpoint that measures it |
| --- | --- |
| No forbidden input of §3 is used | Each stage's review checks §3 item by item |
| No premise is adopted | Each stage's review checks the note against the posit ledger (`papers/Main.md:740`) and §3 item 9 |
| Candidates pass §4's controls, K-TRIV included | Control table in each result note, checked by its review |
| Labels follow §5's rules as frozen | Review of each result note |
| No manuscript or other file outside this directory changes | Diff of each checkpoint |
| Duplicated questions are removed and classes fixed before G3-A | Stage 0's confirmed list, reviewed first |
| No dependence on unlanded Codex work | Stage 0 list and each stage's review |

## 8. Budget and stop rules

- One writer (Claude) and one independent non-author review per stage result.
- This plan gets one re-review before acceptance.
- A stage stops on NEEDS-IMPORT, NEEDS-PREMISE, a need for computation, or a dependence on unlanded Codex work, and reports to the owner.
- A route closed is recorded with the same care as a route opened (§A.29).
- Productivity test (§A.31), fixed now: a stage is a gem only if it yields a fact strictly stronger than a restatement of §1, and that fact either constrains a candidate or exposes a hidden assumption.

## 9. Evidence layer

Model-written paper derivation and literature reading, with independent model review. No computation, Lean build or manuscript change. Nothing produced is an established claim (§A.46 item 1) until independently verified.
