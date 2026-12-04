# Which Gleason–Busch premises does OI supply for the embedded observer?

Bounded paper plan under #914: a dependency audit, not a derivation attempt. Gleason (1957, J. Math. Mech. 6, 885) and Busch (2003, PRL 91, 120403) assume an effect structure and a probability assignment. The audit asks which of these premises the corpus derives for the observer's quotient, which it only represents, and which remain open. Physical measurement sourcing remains NOT PASSED.

**Goal link (§A.47).** #914, Born-rule objective, required result "Observational quotient and Born rule". It decides the class of each premise below. It does not decide whether the Born rule holds.

## The premises

| ID | Premise | Source | Named failing model |
|---|---|---|---|
| G1 | dimension ≥ 3 (no restriction for Busch) | Gleason | a two-outcome carrier |
| G2 | outcomes are the projections of a Hilbert space | Gleason | N1, N3 |
| G3 | nonnegative, normalized, additive frame function | Gleason | a nonlinear response functional |
| B1 | outcomes are all effects $0\le E\le I$ | Busch | a proper subset of effects (N3) |
| B2 | normalization and finite additivity over every POVM decomposition | Busch | a nonlinear response functional |
| NC | one effect, one probability, in every measurement containing it | both | a context-dependent ontic assignment read before quotienting |
| I1 | the outcome set is a convex effect space, with mixtures and coarse-grainings physically realized | implicit | a menu without an available mixer (#1721) |
| I2a | that space is the full effect algebra of some Hilbert space | implicit | N1, N3 |
| I2f | the scalar field is ℂ; this is needed for the complex Born form but is not a premise of either theorem | implicit | N2 |
| I3 | states act as separating functionals on effects | implicit | an unquotiented ontic state space |
| I4 | audit scope: finite dimension; any continuum endpoint also needs σ-additivity, which is classified separately | scope | an infinite-dimensional limit without σ-additivity |

Composition is omitted: no listed premise needs it, and Main takes the tensor-product composite as given ([line 220](https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L220)).

## The observational quotient

A carrier $(S,\varphi)$ with observation map; preparations are laws $\mu$ the embedded observer can physically produce; procedures are policies $\pi$ (adaptive, with stopping, failure and retained records) it can physically implement. With $F(\mu)=(\Pr(r\mid\mu,\pi))_{\pi,r}$, set $\mu\sim\mu'$ iff $F(\mu)=F(\mu')$. An effect is a class of pairs $(\pi,r)$ with equal response on every preparation class. The construction is that of [the #1721 operational geometry](https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/verification/programmes/oi-qm/reconstruction/hobs-operational-purification-914-20261202/01-operational-geometry.md#L11), whose quotients are relative to stated menus.

Preregistered: NC holds for this quotient by definition, so it classifies (c). The open content sits in I1 and I2a.

NC here is operational noncontextuality: one equivalence class, one probability. It is definitional and says nothing about whether operationally equivalent procedures share an ontic representation. Ontological (Spekkens) noncontextuality of the substratum model is not a Gleason–Busch premise and receives no class. Main disclaims it (`papers/Main.md` line 584 at `02aa9b11`); the audit records that site and any other the grep finds.

Even if every premise held, Gleason–Busch would give $p(E)=\operatorname{Tr}(\rho E)$ for some $\rho$. It would not say which $\rho$ a physical preparation selects. That question, tied to the measure-selection posit (iv), is outside the audit's classification. The report lists it as an open question outside the classification.

The audit records whether any record fixes the procedure set from the observer's physical capabilities, and checks explicitly that the set was not obtained by excluding procedures that would reveal hidden information. If no record fixes it, every premise that depends on the quotient carries the named open hypothesis "procedure set = supplied menu" and classifies at most (b). The exception is a derivation that holds for every procedure set.

## Sources

`git grep -n -i -E "gleason|busch|effect algebra|noncontextual|frame function|born"` over `papers/` and `verification/`, then at least:

- Main: the abstract, the [dependency scope](https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L362), the [operational-reconstruction route](https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L364), the [classical-dimension obstruction](https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L572), the [operational-extension boundary](https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L576) (`exactAll_iff_physical_general`, with complex matrix kinematics taken as given), the [posit ledger](https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/papers/Main.md#L740), and the sites that cite reference [54];
- [`OIBridge/Equivalence.lean`](https://github.com/amaybaum/incompleteness/blob/02aa9b112f0c5c15baea0b3672aaa2da298c4b03/verification/lean-mathlib/OIBridge/Equivalence.lean#L190): `QfbReal`, whose `born` is defined as $\lVert U_{b'b}\rVert^2$, together with `Qfb_imp_S`, `D_imp_Qfb`, `S_imp_D` and `finite_horizon_equivalence`;
- `verification/programmes/oi-qm/reconstruction/` records `hobs-operational-purification-914-20261202`, `aop-kin-914-20261130`, `complex-phys-1217-20261130` and `born-sel-measure-1059-20261130`, together with `verification/programmes/oi-qm/reconstruction/sourcing-criteria-audit-914-20261203/RESULT.md`, `verification/programmes/oi-qm/interface/autonomous-projection-1742-20261203/RESULT.md` and `verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md`.

## Classification rule

Each premise is traced in one direction only: OI assumptions or results ⇒ premise for the physical quotient (§A.34). Its first matching class:

- **(e) contradicted**: a result on `main` refutes it for the physical quotient in a stated scope. The scope is recorded.
- **(a) follows**: a kernel theorem, exact algebra, or an independently reviewed paper proof derives it from ledger posits. The proof uses no representation that contains the premise. The location, layer and posits used are recorded.
- **(b) conditional**: as (a), from named hypotheses, each with its status (justified, posited or open). No such hypothesis may contain or be equivalent to the premise, a Hilbert-space structure or a quantum-calibrated response rule. A premise that needs one classifies (c) or (d).
- **(c) represented**: it holds in a representation the corpus constructs, but the construction supplies it. Examples: a defined Born weight, given complex kinematics, assumed completion conditions, the quotient's definition. Existence of a representation, such as $D\Rightarrow Q_{\mathrm{fb}}$, places a premise here unless a map from the observer's effects onto $\mathcal{E}(H)$ is proved.
- **(d) open**: none of the above.

A row with no named failing model cannot exceed (c). A record without an independent review yields only a provisional class flagged "unreviewed", never (a) (§A.46 item 7). A premise classified (c) or (d) is not refuted.

## Controls

- **Positive.** B2 restricted to one fixed procedure: normalization and additivity over its own outcomes follow as the push-forward of the posited initial measure through the policy. This (a) is relative to the measure-selection posit (ledger item (iv)). `Qfb_imp_S` is the representation direction and is not cited. If the control does not classify (a), the audit is void.
- **Negative.** Each (a) or (b) derivation is rerun on the row's failing models: N1, a classical stochastic model with a simplex effect space, which $S\Leftrightarrow D$ guarantees; N3, the square or tetrahedral #1721 polytope (for G2, B1 and I2a); N2, real and quaternionic quantum theory (for I2f only). If the derivation applies to a model where the premise fails, it is invalid and the premise drops to (c) or (d).
- **Countermodel control.** Every premise classified (a) must hold in each of Main's independence countermodels, the qubit theories that each fail one completion condition. A failure voids that classification. §A.29's prediction clause does not apply, because the audit introduces no posit.

## Preserved results

The audit preserves $S\Leftrightarrow D\Leftrightarrow Q_{\mathrm{fb}}$, the characterization and its five independent conditions, the classical-dimension obstruction, born-sel-measure's label (ii), and complex-phys's finding that complex structure is available, not selected.

## Decision rule and output

The output is one table: premise, class, location, evidence layer, hypotheses, review standing, direction traced. For each (c) or (d) premise, it names the single missing physical condition, stated as a capability of the embedded observer rather than as an exclusion of measurements. If several are missing, it names the first in dependency order and lists the rest.

## Invariants and checkpoints (§A.41)

| Invariant | Checkpoint |
|---|---|
| One direction per trace | each row names its direction |
| No representation counted as derivation | each (a) or (b) proof is checked for definitions that contain the premise |
| No circular hypothesis | each (b) hypothesis is checked against the premise, Hilbert-space structure and quantum-calibrated response |
| Quotient not obtained by excluding revealing procedures | the quotient section records the source of the procedure set and the result of this check |
| Menu cap | rows that depend on a menu-relative set carry "procedure set = supplied menu" and are at most (b) |
| A failing model for each row | the premise table's last column is filled before classification |
| Non-vacuous (a) and (b) | N1–N3 are rerun before the table is final |
| Unreviewed cap | each row records review standing; unreviewed rows are provisional |
| Positive control green | B2 per procedure is classified first |
| Verdict follows the table | verdict text is generated from the table after the controls |

## Stop and scope

Stop when the table is complete, when the positive control fails, when a row's negative control is vacuous, or when a needed source cannot be read, which is recorded. The audit introduces no axioms, memory limits, external randomness or quantum-calibrated response rules. It changes no manuscript, posit or status.
