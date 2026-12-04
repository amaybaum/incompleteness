# OI supplies the probability axioms and finite dimension of Gleason–Busch; the effect-space premises are represented, not derived

Paper execution of the accepted [plan](02-OBSERVATIONAL-QUOTIENT-PLAN.md) (blob `ce2621e8`) under #914. Owner `amaybaum`, coordinating Claude session, received by 2026-12-04 19:22 UTC, recorded at [#914 c.7421781699](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7421781699): "Execute the independently accepted observational-quotient plan, blob ce2621e8, and obtain one independent result review." "Treat classical agreement as a valid scientific outcome." "Introduce no new foundational premises." Goal link: as frozen in the plan. Model-written, reading and `git grep` only, no computation; awaiting the independent result review, so every class below is provisional until that review. No premise is adopted. Physical measurement sourcing remains **NOT PASSED**.

Paths are at commit `02aa9b11`. `M` is `papers/Main.md`, `OB/` is `verification/lean-mathlib/OIBridge/`, `R/` is `verification/programmes/oi-qm/reconstruction/`, and `GEO` is `R/hobs-operational-purification-914-20261202/1-GEOMETRY.md`.

## Outcome

Generated from the table after the controls. Of twelve rows (eleven premises, with I4 split into finite dimension and σ-additivity), none is contradicted, one follows (I4, finite dimension), two are conditional (G3, B2), eight are represented (G1, G2, B1, NC, I1, I2a, I2f, I3) and one is open (I4σ). OI derives the probability axioms of both theorems for whatever effects the observer's quotient has, and finite dimension on a finite representative. It derives none of the premises that fix the effect space as a Hilbert-space effect algebra. Every derived row holds equally in the classical simplex N1, so the derived premises do not separate quantum from classical behaviour.

## Search

`git grep -n -i -E "gleason|busch|effect algebra|noncontextual|frame function|born"` over `papers/`, `verification/` and `book/`, then the plan's source list, all read. Findings beyond the cited rows:

- Reference [54] (Gleason; Busch) is cited nowhere in Main's body: `M` line 915 is its only occurrence, as already recorded at `R/born-sel-measure-1059-20261130/EVIDENCE.md` line 117.
- Ontological noncontextuality (recorded, not classified): Main disclaims Spekkens noncontextuality (`M` line 584), and `R/measurement-record-formation/amendments/MR-star.md` line 61 records it as not held. Kochen–Specker value contextuality is stated conditionally on the operational bridge at `papers/Methodology.md` line 399 and `book/ch03-structural-realism.md` lines 168–170, mirrored in the FULL book at lines 1031–1033. These sites concern value assignments, not the quotient's NC.
- Two records on the source list are unreviewed (`verification/programmes/oi-qm/interface/autonomous-projection-1742-20261203/RESULT.md` line 3; `verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md` lines 7–9). Neither bears on a row, and neither is used.

## The procedure set

No record on `main` derives the procedure set from the observer's physical capabilities. Main's characterization takes the available outcome families as the specification of an input theory (`M` line 576). The #1721 quotients use two declared ideal menus, $\mathcal M_0$ and $\mathcal M_1$ (`GEO` lines 9 and 41). The frozen-sourcing audit fixes a sourced class from the stated interface and its availability rules. For that class it proves that every available one-outcome operation preserves nonnegative entries, that no phase gate is available and that dense unitary control is absent (`OB/FrozenSourcing.lean` lines 65, 318 and 327). It does not characterize the class's effect space. Every quotient-dependent row therefore carries the open hypothesis "procedure set = supplied menu", except where its derivation holds for every procedure set.

**Exclusion check: passed.** The shear that reveals the hidden parity is reported as separating mixtures that $\mathcal M_0$ identifies (`GEO` line 23). Its physical availability is left unevaluated (`R/hobs-operational-purification-914-20261202/SYNTHESIS.md` line 17). No record presents a quotient obtained by excluding a revealing procedure as the physical one.

## Premise table

Every row is traced in one direction: OI posits or results ⇒ premise for the physical quotient. The failing models are the plan's (`02-OBSERVATIONAL-QUOTIENT-PLAN.md` lines 9–21). Review standing: kernel = kernel-checked; Main = manuscript text; GEO = independently reviewed (`SYNTHESIS.md` line 3); the preserved records carry independent non-author model review.

| ID | Class | Location and layer | Hypotheses | Missing physical condition: first; further |
|---|---|---|---|---|
| G1 | (c) | The $Q_{\mathrm{fb}}$ carrier of `D_imp_Qfb` has dimension $\lvert V\times H\rvert$ (`OB/Equivalence.lean` line 294; kernel). This is a representation with no map onto $\mathcal E(H)$. | menu | C-SHARP (G1 presupposes G2) |
| G2 | (c) | $Q_{\mathrm{fb}}$ reads one fixed basis, a commuting family (`M` line 18). The characterization takes complex matrix kinematics as given (`M` lines 364 and 576; `exactAll_iff_physical_general`, `OB/GeneralCarrier.lean` line 100; kernel). | menu | C-SHARP |
| G3 | (b) | Push-forward: $\Pr(r\mid\mu,\pi)=\sum_s\mu_sK_\pi(r\mid s)$ (`GEO` line 9; reviewed paper), and the sum identity `sum_marg` (`OB/FiniteEntropy.lean` line 136; kernel). It holds for every procedure set. The domain is G2's. | posit (iv); H-IMP: every counted outcome family is a policy of the embedded observer on the carrier (justified for the physical quotient by its definition) | none |
| B1 | (c) | As I2a. | menu | C-MIX; C-SHARP |
| B2 | (b) | As G3, with effect classes as the domain. The domain is B1's. | as G3 | none |
| NC | (c) | Holds by the quotient's definition (plan line 29). | menu | none beyond C-MENU |
| I1 | (c) | Randomized policies are declared in $\mathcal M_0$ and the convex hulls are mathematical controls (`GEO` lines 9 and 19–21). Coarse-graining is a rule of the input theory (`M` line 576, rule (b)). There is "no qualified arbitrary-weight, untagged mixer" (`GEO` line 25). | menu | C-MIX |
| I2a | (c) | $D\Rightarrow Q_{\mathrm{fb}}$ is existence only (`OB/Equivalence.lean` line 294). Kraus instruments are exact iff conditions (i)–(v) hold, given complex kinematics, so the hypothesis contains Hilbert structure and the row cannot be (b) (`M` line 576). | menu | C-MIX; C-SHARP |
| I2f | (c) | `QfbReal.U` is complex by definition (`OB/Equivalence.lean` line 190). Complex structure is available but not selected: energy observability, or local tomography with single-factor composites, selects ℂ, and neither is supplied by the present access (`R/complex-phys-1217-20261130/PRESERVATION.md` lines 11–14). | menu | C-MIX; C-SHARP, C-FIELD |
| I3 | (c) | Effects are classes with equal response on every preparation, so they are separated by definition (plan line 27). | menu | none beyond C-MENU |
| I4 | (a) | Every behaviour of a fixed finite realization factors as $B=\Xi M$ through $N$ ontic states (`M` line 572; exact algebra). It holds for every procedure set. | posit (xv); finite-representative scope (`M` line 740) | none |
| I4σ | (d) | No record. A continuum endpoint needs a compatible closure (`M` line 364). | none | C-LIMIT |

**Not (e).** Main's classical-dimension obstruction (`M` line 572) excludes I2a only when it is joined to the full qubit state space on a fixed finite carrier. I2a with restricted preparations survives it. Take four qubit states $\rho_i$ spanning the Hermitian matrices and set $\xi_E(i)=\operatorname{Tr}(\rho_iE)\in[0,1]$. This is an injective, affine, unit-preserving map of $\mathcal E(\mathbb C^2)$ into the response functions of a four-state model (exact algebra). The frozen-sourcing ceiling concerns operations, not effects, so it refutes no row.

**Open question outside the classification.** Even with every premise in place, Gleason–Busch would give $p(E)=\operatorname{Tr}(\rho E)$ without fixing $\rho$. The measure selection is posit (iv), which is not derived (`M` line 740). The dynamics constrains the law to the invariant laws without selecting one (label (ii); `R/born-sel-measure-1059-20261130/PRESERVATION.md` line 15). The Born weight of $Q_{\mathrm{fb}}$ is defined as $\lVert U_{b'b}\rVert^2$ (`OB/Equivalence.lean` line 205; `M` line 18).

## Controls

- **Positive: green.** B2 for one fixed policy: nonnegativity, normalization and additivity over its outcomes follow as the push-forward of the posited initial law (`GEO` line 9; `OB/FiniteEntropy.lean` line 136). The class is (a) relative to posit (iv). `Qfb_imp_S` is not cited. A nonlinear response functional is not a push-forward, so the derivation does not apply to it.
- **Negative: no vacuous control.** G3 and B2 also fail to apply to a nonlinear functional. I4 does not apply to an infinite-dimensional limit, which has no finite $N$. G3 and B2 hold in N1 and N3, but those models are not their failing models. The representation results apply to N1: $S\Leftrightarrow D\Leftrightarrow Q_{\mathrm{fb}}$ covers every finite stochastic law (`finite_horizon_equivalence`, `OB/Equivalence.lean` line 462). This confirms that G2, B1, I2a and I2f are represented, not derived. N3: in the #1721 square and tetrahedron (`GEO` line 19), G2, B1 and I2a fail while the represented constructions are unaffected. N2 for I2f: real and quaternionic QT are the alternatives that the selecting properties exclude only when supplied (`R/complex-phys-1217-20261130/PRESERVATION.md` line 12).
- **Countermodel.** I4 holds in all five independence countermodels, which are finite-dimensional qubit theories (`five_way_minimality`, `OB/RankGapTheory.lean` line 702). The positive control's procedure has a counterpart in each countermodel: the family realizing the shared C1–C4 core, with the same valid law. G3 and B2 were first drafted as (a) and are voided by the validity countermodel `everywhereAvailable` (`OB/KrausSoundness.lean` line 197; `OB/PhysicalCharacterization.lean` line 332). Every linear family is available there, including non-normalized ones. That countermodel violates H-IMP, so G3 and B2 classify (b).
- **Invariants.** Each row names its direction. No (a) or (b) proof uses a definition that contains its premise: the push-forward assumes no additivity of effects. H-IMP is checked against the premise, Hilbert structure and quantum response, and contains none of them. The procedure-set source and the exclusion check are recorded. Menu-dependent rows carry "menu". Failing models were fixed before classification. N1–N3 were rerun. Review standing is recorded per row. The positive control was classified first. This verdict was written after the table.
- **Stop rule.** Not triggered. The table is complete, the controls are green and every source was read.

## Roadmap: missing physical conditions

Each condition is ranked by the number of non-(a)/(b) rows that require it. Each is necessary for those rows and is not shown to be sufficient.

1. **C-MENU (9 rows).** A derivation, from the dynamics and the observer's coupling, of the procedures the embedded observer can implement, including adaptive, randomized and stopped policies and their record processing. It underlies every represented row. For NC and I3 it is the only missing step.
2. **C-SHARP (5: G1, G2, B1, I2a, I2f).** A continuum of distinct sharp tests, each repeatable and perfectly distinguishing, not all jointly measurable. Polytopes (N3) have finitely many sharp tests, and in the classical simplex (N1) all tests are jointly measurable. Under the substratum's stated interventions, full reversible control is not supplied (`M` line 218), and the present interface sources no phase gate and no dense control (`OB/FrozenSourcing.lean` line 318). Joined to the full state space, C-SHARP exceeds any fixed finite carrier (`M` line 572), which ties it to C-LIMIT.
3. **C-MIX (4: B1, I1, I2a, I2f).** Arbitrary-weight choice among preparations and procedures, from a source internal to the substratum, with the selector record screened from every continuation (`GEO` line 25).
4. **C-FIELD (1: I2f).** Native observability of energy: the observer can measure the generator of its own reversible dynamics. This is the selector of `R/complex-phys-1217-20261130/PRESERVATION.md` line 12 that needs no added premise.
5. **C-LIMIT (1: I4σ).** Compatible preparation, policy and marginal maps across finite stages, with uniform record control (`GEO` line 39).

## Scope

This is a dependency audit of the corpus at `02aa9b11`. A row classified (c) or (d) is not refuted. Its missing condition states what an embedded observer would need, not that it is unavailable. The audit introduces no premise and changes no manuscript, posit or status. It does not address whether the Born rule holds, which $\rho$ a preparation selects, or composition.
