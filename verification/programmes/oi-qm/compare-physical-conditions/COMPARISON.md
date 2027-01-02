# What the comparison explains

[Findings](FINDINGS.md) · [Exact two-table argument](ASSESSMENT.md) · [Qualifications after review](review/RESPONSE.md)

**The comparison changes where to look for a physical explanation.** In the examples below, specific restrictions come from the allowed preparations, the rule for composing systems, an equilibrium measure, or the dynamics of an instrument. None of the arguments reviewed takes the OI microscopic law and available material as its only physical input and produces the required family of recording contacts. The demonstrations use published models and mathematical controls. There are no new laboratory observations.

## Assumptions, consequences and transfers

Each row identifies a particular argument. A theory can have other formulations. References in the four linked reports give the source sections and qualifications.

| Source and report | Independent input or assumed structure | Consequence in that setting | What a transfer to OI would cost |
|---|---|---|---|
| [Spekkens · A](A/REPORT.md) | Balance of knowledge and ignorance, allowed questions and update rules | A partition answer can recur while the underlying point changes. Prior knowledge and a later response can identify an old point. | Justify the restriction and update across every accessible record. This toy example does not import complex amplitudes. |
| [Gonda, Fankhauser and De les Coves · A](A/REPORT.md) | Linear symplectic dynamics, a specified subject, manifest access and classes of ready states | With complete manifest access and Poisson readiness, repeatable variables obey the Poisson restriction. Separate recovery and prediction can be much less restricted. | Derive both the allowed transformations and the resource restriction on preparation. A quantum analogy does not fix either. |
| [Dürr, Goldstein and Zanghì · A](A/REPORT.md) | Bohmian guidance and wave dynamics with the quantum equilibrium measure in the conditional-law argument | Given the environment the subsystem distribution is fixed by the conditional wave function. A retained environmental statistic adds no information once that function is known, within the stated time domain. | This step uses a wave function and squared-amplitude measure. It cannot establish that measure from an arbitrary deterministic law. |
| [Höhn and Wever · B](B/REPORT.md) | A calculus of questions, information limits, complementarity, evolution, admissibility and the local tomography principle | The assumptions select the complex branch and its question probabilities. | Explain the questions, dynamics and separation independently. The information limit counts compatible answers. Importing local tomography would assume a conclusion of Main. |
| [Chiribella, D’Ariano and Perinotti · B](B/REPORT.md) | Operational circuits, causality, distinguishability, compression, local discrimination, pure conditioning and purification with uniqueness | Geometry of the capacity-two system and a quantum representation follow in that framework. Separately, product tests discriminating a pure joint candidate from any alternative suffice on the relevant cuts for B's R2 argument. | Derive the discrimination rule, or its restricted substitute for R2. A reversible implementation alone supplies no unique pure extension. |
| [Masanes and Müller · B](B/REPORT.md) | Capacity hierarchy, finite bit dimension, local tomography, equivalence of faces, reversible transitivity and allowed bit effects | Ball geometry and, with the classical branch excluded, the three-dimensional quantum bit | Provide the hierarchy and effects and justify exclusion of the classical branch. For all three reconstruction rows, copying in their completed qubit models checks consistency only. |
| [Müller and Masanes on directions · D](D/REPORT.md) | Directional encoding, composition conditions and continuous reversible interaction | Their theorem constrains directional systems in that class. | Show that the chosen contact records the specified question and preserves it on all pair inputs. A swap can transfer an answer while destroying that preservation. |
| [Loveridge and Busch · C](C/REPORT.md) | Quantum observables and dynamics, additive conservation and the theorem's repeatability or pointer condition | A commutation constraint on exact sharp measurement in its domain | Their constraint uses quantum mechanics. C gives a separate conditional argument from convexity, covariance and compatible conditioning. The effective symmetry still needs a physical derivation. |
| [Woods, Silva and Oppenheim · C](C/REPORT.md) | A quantum clock state and designed interaction | Controlled approximation to a timed operation and bounds on clock disturbance | Supply the clock, interaction and independent reuse. A small marginal error cannot certify absence of correlations with past trials. |
| [Navascués et al. · D](D/REPORT.md) | A specified relaxation of quantum correlations and classical operations on boxes | An example beyond the quantum set satisfying several candidate restrictions | Establish common state, setting and composition assumptions separately. This comparison tests sufficiency of restrictions and supplies no OI recording process. |

## What must be shown on the OI side

| Condition | Disposition and next decisive check |
|---|---|
| Common framework | Additional assumption. Give one state space whose mixtures, preparation labels and conditional readings survive the allowed histories and spectator extensions. Agreement in one experiment is insufficient. |
| R1 | Additional assumption. Derive the sharp questions, uniqueness of their extrema and common midpoint. |
| R2 | Conditional deduction from R1, the stated conditioning rules and restricted pure-versus-arbitrary product discrimination across each cell cut. The discrimination premise remains ungrounded. |
| R3 | Unresolved. Global reversibility, reversible action on accessible states and recording with preservation on every input are separate obligations. A physically restricted family need not contain all mathematical contacts. |
| R4 and R5 | Jointly equivalent to the existential two-table test under the exact setting and R1–R3. This is a paper proof with Lean-checked algebra. No passing OI implementation has been supplied here. |
| R6 | Additional assumption on the main route. Determine separation after allowed continuations on every group size. The alternative half-turn condition in Main is also ungrounded here. |

### Logical and experimental checks on the equivalence

Use the same four preparations on repeated, setting-independent trials. Take three direct yes probabilities p,L,N, with p the designated question, and one other probability j for **both** local yes outcomes after a fixed recording contact with a fixed ready input. Subtract each response on preparation zero from its responses on preparations one through three. There are four response rows in all. The two matrices share the p row. Neither choice of apparatus nor postselection may silently change the population.

- **Tables imply R4 and R5.** The nonzero two-column determinant contradicts the single possible product-mixture interpolation if all sharp inputs admitted it. Identifying only the matching record table uses the certain effect for margins. Concluding R4 uses no equality of hidden states. Only now invoke blank_everywhere, cell_ball and two_or_three. Rank three of the direct differences selects a three-ball. In ball coordinates an affine question attaining both endpoints has constant part one half and linear part of norm one half. Uniqueness fixes its direction, so three orthogonal sharp states satisfy R5.
- **R4 and R5 imply tables.** Failure of the unique mixture for one sharp input gives one fixed pair of effects witnessing it. Their joint response cannot be an affine function of p. R5 rules out the two-dimensional option by strict diagonal dominance. Complete the recording direction to an orthonormal frame. Every affine basis of four states retains both independences. This proves existence. An arbitrary selection of four preparations, a fixed unrelated contact or a finite list of candidate effects can fail.
- **Dependency check.** CellsLinks.lean defines Common, StrongLink and ThreeEven. CellsTwo.lean proves blank_everywhere and two_or_three from Common and StrongLink. CellsRound.lean proves cell_ball using Exact, the resulting records and Unlinked. No use of CountAlike, notes_of_two_facts, two_facts_rules or a qubit representation is needed in either direction. The latter theorems become relevant to the representation only after the additional hypothesis. The quantum controls in the reports are illustrations.

A measured difference error below 1/6 preserves the ranks around the particular ideal tables. This is a deterministic neighborhood of specified numbers, not an estimated laboratory confidence interval. Near-perfect recording may still invalidate the inference from a rank to R4. The separate calibrated bound in D tests one common product-mixture description. Its failure to reject at visibility 2/5, despite the three-direction obstruction, shows why common preparations matter.

### Which recording obstruction matters?

For exact pair covariance moving an endpoint off its axis, the contradiction already follows from testing preservation on the ordinary and rotated ready inputs. The pointer need not be invariant. If a reference breaks covariance, the 9.76% perpendicular-axis component bound cannot be applied unchanged. C's second argument addresses a fixed reversible covariant processor, a finite-dimensional independent program, a connected action and the strengthened full-state conditioning and product assumptions in the corrections. It includes a consumed program. Growing programs, a merely discrete symmetry or a different target require separate analysis. Neither result establishes that the actual OI update induces the relevant symmetry on the effective cell. Excluding an implementation excludes mathematical R3 only if every qualifying candidate for some question is covered.

## Recommendations for owner review

| Proposed parallel line | Decisive output | Guard against a false positive |
|---|---|---|
| I · Complete formal equivalence | A Lean equivalence between the two ranks and StrongLink together with ThreeEven, parameterized by Common | Audit the proof dependencies. Exclude downstream local tomography, quantum representation and unchecked axioms. |
| II · Robust reconstruction | A bound or counterexample connecting imperfect recording and finite sampling to a distance from the competing models | Vary preparation drift, conditioning, common calibration and spectator size. Distinguish rank stability from stability of the reconstruction. |
| III · Physical R3 | An autonomous recorder under the actual microscopic law, or an obstruction over a specified family of constructible devices | Test other ready inputs, correlated spectators, controller preparation, retained records, repair and repeated use. Establish the effective symmetry before invoking C. |
| IV · Coexistence | A common law and resource model supporting two physically characterized families of interactions | Compare full closures under available joint operations. A failed table choice in one family does not prove the absence of any passing choice. |

Give III and I priority in a parallel round. II and IV can begin with counterexamples while the exact bridge and physical model are scrutinized. These are recommendations only.
