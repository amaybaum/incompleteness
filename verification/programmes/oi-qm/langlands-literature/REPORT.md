# What Langlands contributes to OI

**Decision for #2113, 29 December 2026.** Keep the physical research priorities in #1973. The sources support testing which interventions an observer can perform and which records it can retain. This review found no theorem deriving OI's missing physical assumptions from Langlands. The clearest immediate transfer is a way to check that a formal proof answers the intended question.

## Results at a glance

| Question | What transfers | What would change the conclusion |
|---|---|---|
| [A. Complex structure](A-representation.md) | Symmetry can single out multiplication by the imaginary unit on a given real space. | Derive the relevant real sector, symmetry and composition law from physical operations. Show a phase-sensitive distinction. |
| [B. Duality](B-duality.md) | Test whether a translation of descriptions preserves the experiments an embedded observer can actually perform. | Supply a two-way map of the available interventions with matched costs. A visible flip already separates the two illustrative models. |
| [C. Harmonic analysis](C-harmonics.md) | Rank recoverable signals for a specified source, readout and background. | Find a stable, separated sector under physically attainable preparations. Just changing a single background input can erase all statistical access to a signal. |
| [D. Verification](D-verification.md) | Fix the intended theorem apart from the proof and check both independently. | Demonstrate a correct match and rejection of a true but narrower claim, then assess whether the statement matches the manuscript. |

## Where the analogy ends

In [Laurent Lafforgue's Theorem VI.9](https://doi.org/10.1007/s002220100174), the global function-field correspondence matches specified cuspidal automorphic and Galois data, including where ramification occurs. This is an established arithmetic example. A finite alphabet on a lattice does not itself specify such a field, its places or either family of representations. The anonymous [number-field submission](https://github.com/constantterm/gln) is a separate matter. No conclusion here depends on accepting it.

The geometric examples in A and B furnish precise maps between specified objects. The analytic result in C selects a leading space for a specified family of operators. To justify a dedicated Langlands direction, identify the OI objects on both sides, a physically implementable correspondence and a consequence beyond ordinary symmetry, statistics or a change of coordinates. Without these, the mathematical examples serve as comparisons.

## A concrete next decision

**Scientific priority.** Use the same source, available controls and memory budget when comparing two proposed OI descriptions. First ask if an observer can record the initial outcome, intervene and compare with a later outcome. B shows why the entire passive history can still miss a difference. C shows why an actual causal effect can leave no readable trace for a given preparation. Require the record and control to be realized inside the proposed dynamics. A written sequence of external operations cannot settle that question. This directly supports the existing #1973 focus on path marking, reversal and reuse.

**Verification priority.** Consider the small statement audit in D first. A successful run would improve confidence in what Lean checked. The operational meaning of the definitions and the origin of R1–R6 in Main §3.2 would still need separate justification.

## Scope and provenance

Targeted literature review, not a systematic census or a claim of novelty. Three AI readers worked separately on A–C and the coordinator on D. The coordinator recorded D before receiving the other returns, checked key source passages, edited the assessments and wrote this comparison. The four notes are edited accounts, not verbatim transcripts or independent human reviews. Search targets included real representations and complex structures, geometric Satake, gauge duality and probes, cell automaton characters, Hecke spectra, conditional expectation, and independent Lean verification. Sources and result locations appear in each note. The examples are short analytical controls supplied by the review. No OI simulation, proof execution, workflow change or new physical assumption was undertaken.

**Reading the OI references.** Use the 3.2.4 snapshot at `47e1d0f6fad05f4385392663077c627fb72f9ebc`. See [Main](../../../../papers/Main.md), [Standard Model](../../../../papers/SM.md), [verification](../../../README.md) and [the obligations index](../OBLIGATIONS.md). See [the initial plan](README.md) for the prospective criteria.
