# Formal verification record

**Status — 26 December 2026.** The final clean run succeeded. Lean checked 105 named theorems in 15 new modules and 36 named theorems in nine archived files. The three end-to-end operational claims are **partially formalised**. The formal implications below are kernel-verified with their exact hypotheses. The written bridges are for owner review. No physical realisability claim has been formalised.

## 1. How to audit

The source modules are in [lean](lean/). [replay.py](replay.py) lists them in build order. [logs/final/axioms.tsv](logs/final/axioms.tsv) is a complete per-statement index. To check any entry in module M, open `logs/final/AuditM.txt` for its type and axiom printout and `lean/M.lean` for the definitions and proof. The archived module numbers are listed in section 5. All named modules were replayed with the Lean distribution's own checker. This is a second kernel pass under the same trust base. It supplies no independent implementation of the kernel.

| Axioms actually reported | Theorems |
|---|---:|
| None | 6 |
| `propext` | 13 |
| `propext`, `Quot.sound` | 10 |
| `propext`, `Classical.choice`, `Quot.sound` | 112 |

These standard axioms are propositional extensionality, quotient soundness and classical choice. No project axioms, proof placeholders or native decision oracles occur in the audited dependencies. All executable checks are separate from Lean proofs. The final run has only four linter warnings in two unmodified legacy files (three unused simplification arguments in Legacy1 and an unused binder in Legacy3).

**Conventions.** The formal scalar types are abstract ordered commutative rings or ordered fields, with the indicated type classes in each signature. `Space` is a duplicate-free exhaustive finite list. `Arch` says that for an arbitrary positive step and bound, some natural multiple of the step exceeds the bound. `Roots` requires a square root for each nonnegative scalar. The matrix parameter satisfies r² = 3. These conditions hold for the real numbers used in the written proofs. No construction of the real field is imported. A variable such as a menu, a root hypothesis or a protocol map is a theorem input. The axiom inventory cannot by itself validate that input.

## 2. Exclusion

| Source and checked statements | Exact role | Limits |
|---|---|---|
| [Exclusion](lean/Exclusion.lean) · `logs/final/AuditExclusion.txt` | For any finite additive abelian group, two arbitrary signed weights u,v and natural m, equality after convolution with m+1 copies of u and separately m+1 copies of v implies u = v. The proof constructs the adjoint and removes all powers by normality. | The inputs are equalities of convolution laws. The link from independent preparation and an observed sum to convolution is written. |
| [Contacts](lean/Contacts.lean) · `logs/final/AuditContacts.txt` | The block pairing identity when the list length plus two vanishes in the coefficient ring, recovery of all coordinates, the exchange identity, one reference for a scalar sum, binary self-only failure and the two trit contact calculations. | Choosing the coefficient ring modulo q, applying the block map at every position and compiling the unimodular basis are written. |
| [Projection](lean/Projection.lean) · `logs/final/AuditProjection.txt` | `one_companion` derives equality from the two projected convolution settings at every frequency. `Phases` requires preservation of subtraction, unit at zero, a cosine addition identity and separation of every nonzero vector by some phase. The summation and inversion are proved. | The real cosine and cyclic pairing instantiate these conditions on paper. |

The restricted-menu equivalence test, the worst-case companion lower bound, the multi-valued score corollary and the signed example have written proofs. `logs/final/check-exclusion.txt` independently exercise these boundaries. The physical contact menu for a particular microscopic law was neither assumed to equal the formal menu nor determined.

## 3. Three-valued classification

The array type is `Fin 3 → Fin 3 → R`. For normalised arrays `Family.O` is entrywise nonnegativity. `Family.Q` is the pair of inequalities in technical section 2.1. Positivity of all outputs is tested on **unnormalised** branches. The proof never needs to throw away a zero-chance branch.

| Source and checked statements | Exact role |
|---|---|
| [Dichotomy](lean/Dichotomy.lean) · `logs/final/AuditDichotomy.txt` | Growth past the isotropic ratio four contradicts a fixed negative witness at some finite iterate. The real spectral sign test is also proved. |
| [Join](lean/Join.lean) · `logs/final/AuditJoin.txt` | `pair_id` and `triple_id` give centre, two symmetries and total for literal joins with the reflected y coordinate. The same formulas connect ordinary seeds to growth. |
| [Family](lean/Family.lean) · `logs/final/AuditFamily.txt` | `classification` takes a normalised family inside a common class with D, T, averaging, averaged agreement, one nonnegative row and nonnegative offset comparisons. It concludes that every member is ordinary or that every member satisfies both quantum inequalities. |
| [Quantum](lean/Quantum.lean) · `logs/final/AuditQuantum.txt` | Finite sums of positive rank-one matrices are closed under tensor products and linear maps A ↦ KAK†. Their diagonals are nonnegative. A point obeys the trace bound. |
| [Wigner](lean/Wigner.lean) · `logs/final/AuditWigner.txt` | Twice the Gross operator is given by explicit pairs of real entries. The trace, real trace of the square, real determinant and centre identity are verified. `criterion` takes three real numbers with the matching trace, sum of squares and product. |
| [Factor](lean/Factor.lean) · `logs/final/AuditFactor.txt` | `positive` derives a finite Gram decomposition of the actual matrix from the two inequalities and normalisation. The proof covers the zero-coefficient case directly. This direction bypasses the spectral theorem. |
| [Maximal](lean/Maximal.lean) · `logs/final/AuditMaximal.txt` | Incomparability via explicit witnesses. `maximal` proves the inclusion-maximal alternatives assuming the six-rule reduction and that the two complete sets pass. |
| [Tests](lean/Tests.lean) · `logs/final/AuditTests.txt` | `classification_iff` and `maximal_iff` discharge both sufficiency hypotheses under an event description. Each chance has an expression in entries using 0, 1, sums and products, and is a diagonal of a matrix branch. Passing families must give the six rules. Neither inclusion nor maximality is supplied as a hypothesis. |

**Written connections.** Isotropic extension, the stabiliser/projector correspondence and closure of full transcripts imply the two event expressions and the six-rule reduction. Protocol branches allow sums, independent products and arbitrary linear maps. This is an upper bound on the operations used for the quantum converse. Positivity of the operator implies the polynomial tests by standard spectral theory. For the all-finite-limits example, `Edge.support_unique` checks the crucial support argument. The stabiliser support theorem, overlap and operator-norm bounds are written. The scripts include `logs/final/check-trits.txt` through three copies.

## 4. Ordinary distillation

| Source and checked statements | Exact role |
|---|---|
| [Agreement](lean/Agreement.lean) · `logs/final/AuditAgreement.txt` | `x_step` and `y_step` prove pairing, recovery and the agreement event with any number of trailing coordinates. |
| [Distill](lean/Distill.lean) · `logs/final/AuditDistill.txt` | `distill` starts from a nonnegative seed with first row (P,b,b), equal other row masses A and P−b>A. For any K ≥ 3 it produces positive natural widths with positive final mass and K times the off-centre mass at most three times total mass. `support` preserves positivity under repeated row convolution. |
| [Threshold](lean/Threshold.lean) · `logs/final/AuditThreshold.txt` | `triangle_identity`, `determinant_only` and `triple_suffices` prove that the determinant decides the ordinary boundary and T alone supplies a seed. The signed counterexample in the technical review shows the scope of this reduction. |
| [Protocol](lean/Protocol.lean) · `logs/final/AuditProtocol.txt` | `stable` proves closure of Gram representations by structural induction. `converse` bounds every centre by a third of total mass. `distillation_iff` proves arbitrary accuracy iff the determinant is negative for a normalised ordinary source. |

The last theorem quantifies over a relation recording raw output mass and raw centre. **Completeness** requires that each positive pair of widths for T, X and Y is an available output. **Soundness** requires each permitted output to have a table obtained by an operator branch from the input. Neither assumes the desired accuracy or the characterisation. Technical sections 3.3 and 3.4 prove those links on paper using independent products, the two basis measurements, reversible split maps and discarded cells. Conversion of the K bound to arbitrary positive error, full-support impossibility for arbitrary finite branches, the passive bound and cost formulas are written. `logs/final/check-costs.txt` include storage, boundary examples and a grid of schedules.

## 5. Original proofs replayed without edits

The source path is relative to the handover's `rounds/`. The original SHA-256 values are in [legacy/SOURCES](legacy/SOURCES). Several files use global theorem names, so the driver compiles them as separate modules. Replaying a relevant file also checks its other declarations. This adds no investigation beyond the requested three.

| Module | Source | Theorems | Relevance |
|---|---|---:|---|
| `logs/final/AuditLegacy1.txt` | `4-regime/E2/Copies.lean` | 6 | Sum, parity and score controls |
| `logs/final/AuditLegacy2.txt` | `4-regime/D2/Triple.lean` | 5 | Record checks, root and join bounds |
| `logs/final/AuditLegacy3.txt` | `4-regime/D3/Core.lean` | 4 | Seed and growth identities |
| `logs/final/AuditLegacy4.txt` | `4-regime/D3/Grow.lean` | 2 | Agreement and triple factors |
| `logs/final/AuditLegacy5.txt` | `4-regime/C3/Cross.lean` | 2 | Independent growth identities |
| `logs/final/AuditLegacy6.txt` | `2-discovery-2031/K/Qutrit.lean` | 4 | Purity and determinant |
| `logs/final/AuditLegacy7.txt` | `2-discovery-2031/E2/Shape.lean` | 8 | Iteration estimates and boundary controls |
| `logs/final/AuditLegacy8.txt` | `2-discovery-2031/F/Three.lean` | 2 | Signs of three integer spectral values |
| `logs/final/AuditLegacy9.txt` | `3-negativity/E1/core.lean` | 3 | Parity and score logic |

**Critical corrections.** Commuting rows alone are an incomplete construction over a composite ring. A repeatable supply of both mixtures is sufficient and can be weakened. In the triple test, reversal of one coordinate cannot be removed by central inversion symmetry. Static maximality is not exclusivity. A zero-mass branch must be handled before any normalisation. In the previous log-odds schedule the stopping rule must include initial odds already meeting the target. The alternate proof avoids logarithms. No principal theorem failed under its precise conditions.
