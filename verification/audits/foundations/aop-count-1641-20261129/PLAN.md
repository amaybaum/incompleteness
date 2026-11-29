# AOP-COUNT-1 paper-only investigation plan

Accountable issue [#1641](https://github.com/amaybaum/incompleteness/issues/1641).
[Paper-only authorization](https://github.com/amaybaum/incompleteness/issues/1641#issuecomment-7258647005) and [investigator designation and plan record](https://github.com/amaybaum/incompleteness/issues/1641#issuecomment-7258820586).

The plan is ready for independent non-author review. The source snapshot is `feca0cd4368d8845ea9570f77844df19098b81d8`. The investigator designated on #1641 is the exclusive author. This checkpoint contains the six planning sections from the issue record.

### 1. Exact primary source and existing OI results

Carcassi and Aidala, How Quantum Mechanics Requires Non-Additive Measures, Entropy 25(12), 1670 (2023-12-18), DOI 10.3390/e25121670; arXiv:2311.01951v1 (2023-11-03): https://arxiv.org/abs/2311.01951v1. Published version: https://doi.org/10.3390/e25121670. Sections 3-5 and 7 are the primary reading; equation (2) and the three-state example in section 7 are quantitative benchmarks. The published article was read in HTML. Its quantum count is constructed from the von Neumann entropy of a specified mixture; uniqueness, operational meaning and composition are open research questions in section 7. The 2026 Reverse Quantum Mechanics preprint could not be retrieved during this pass and is excluded from the deciding sources.

OI dependencies: #1169 and #914 (existing conditional operational QM reconstruction, not a native derivation of its assumed mathematical setting); #1603's independently reviewed capacity result (geometry alone does not bound ideal timing-record capacity); #1634's epistemic compatibility criterion. Read the exact linked proof artifacts at D or their preserved immutable revisions before claiming any premise is established; the issue descriptions are preliminary source leads.

### 2. Goal and exact question

Can a native OI preparation/control/readout interface produce a well-defined operational analogue of the AoP entropy-based state count, and which extra conditions would be needed to make that analogue quantum-specific? The target is a diagnostic and assumption ledger, not full QM reconstruction.

### 3. Objects and candidate quantities

Fix an admissible physical model, resource budget, preparation domain P, accessible selectable protocol family M and finite retained record spaces (for each chosen protocol). Identify preparation producers and all apparatus/environment correlations; if stipulated rather than sourced, mark them as assumptions. The record law K_m(r|p) for preparation p and protocol m must include failures and any relevant retained metadata. No A1 or universal record-capacity premise.

Distinguish:
(a) cardinality of underlying states and physically selectable preparation requests;
(b) operational equivalence across all m in M (equality of complete record laws);
(c) maximal single-shot perfectly distinguishable subset D_M(U), with one common selectable protocol and decoder for each tested subset, and optional explicitly fixed error tolerance;
(d) ensemble-dependent effective counts, including exp(H(R)) for a stipulated deterministic classical record map with an ensemble law, and exp(I(P;R)) as a separate candidate when records are noisy (natural logarithms). Neither is identified with (c) by definition;
(e) the quantum benchmark Q(U)=exp(S_vN(rho_U)) for a finite set of pure quantum states with an explicitly specified uniform preparation law. Quantum states, density matrices, Born probabilities and von Neumann entropy occur only in the benchmark, not as native OI premises.

Keep context labels, preparation weights, hidden variables, apparatus noise and resource budgets explicit. Empty-set conventions must be separate. A change of available set must not silently change the interface or resource budget.

### 4. Controls and comparisons (to execute only after plan acceptance)

C1. Fully readable finite classical register: verify singleton normalization, additivity over jointly distinguishable alternatives, and comparison with ordinary cardinality.

C2. Deterministic many-to-one classical record map on distinct underlying alternatives: test image cardinality and the Shannon effective record count for equally weighted inputs, including the three-input two-record pattern (a,b,a). Determine whether boundedness, non-additivity and ensemble non-monotonicity can already occur classically while all event probabilities remain Kolmogorovian. A context-dependent coarse-graining is not by itself Kochen-Specker or Bell contextuality.

C3. Noisy classical channel: distinguish output entropy contributed by apparatus noise from input information and zero-error distinguishability; test singleton normalization and effect of changing the preparation prior.

C4. Quantum benchmark: compare orthogonal and nonorthogonal pure-state pairs using the published equation (2); compare the two- and three-state sets in section 7. Distinguish the uniform-on-listed-states convention from maximizing entropy over allowed weights, and both from accessible information and maximal jointly distinguishable subset. Do not claim these quantities coincide without proof.

C5. If supported by the fixed interface, compare independent product preparations and correlated preparations. Scope to one simple example; do not derive tensor structure or general composability from a scalar count.

### 5. Decision and deliverable

One report: a premise matrix (exact source, statement/domain, OI counterpart, native/conditional/imported/unresolved classification, reason or counterexample) and the minimal control calculations. Establish whether a fixed-interface classical diagnostic already defeats any proposed implication from count non-additivity alone to quantum probability. Identify what, if anything, the AoP benchmark adds beyond incomplete accessibility and the existing #1169 source gaps.

Possible outcomes: a genuinely sourced restricted bridge; a conditional analogue with explicit missing physical premises; a scoped obstruction/counterexample; or inconclusive/no advance. A negative result for this interface is not a universal no-go. Do not identify a scalar capacity with quantum state geometry, Born probabilities, contextuality, dynamics or tensor composition. No new posit adoption.

### 6. Review and operational boundaries

The exact text of this plan is proposed for independent non-author review. The earlier record requires an independently accepted exact committed plan before substantive argument: a comment review alone does not waive that requirement. Once repository preflight is available, publish the plan-only commit to the isolated branch and open a linked guiding draft PR, then obtain independent acceptance of that exact head. Independently review the report before relying on it. Use minimal sufficient checks. No A1 artifacts, other scientific investigations, manuscript/Lean changes, CI dispatch, merge, board mutation, issue creation or framework adoption. Do not report an independent review or worker as running unless verified.
