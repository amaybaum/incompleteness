# What survives a finite causal past?

**Goal link.** Issue #2136 serves #1973 M1–M4. Determine which restrictions on records and their production recover finite-state results, and where a return assumption enters. Codex investigation on main 47e1d0f6fad05f4385392663077c627fb72f9ebc. This is an exploratory audit. No change to any premise.

## Breadth first

The proof index #914 and guide #1958 distinguish implementing a memory, preparing it and reusing it. The results below use the following sources on the base.

| Question | Starting check | Decisive fork |
|---|---|---|
| A. Finite causal capacity | Main §§1.2, 3.4 and verification/audits/foundations/fincap-min-914-20261206/RESULT.md distinguish finite support from bounded entropy | Does limiting the messages a device decodes bound the number of response patterns over alternative settings? |
| B. Physical origin | verification/audits/foundations/unify-capacity-20261128/REPORT.md §2 leaves clock accuracy and storage open. GR §5 separately counts modes. | Can robust reusable records and bounded energy enforce a bound independent of the apparatus, and which noise and resource assumptions matter? |
| C. Recurrence | Main §2.3 uses visible near-return. GR Appendix B supplies a finite dependence patch over a finite window. | Can an embedded observer repeatedly register and use changes while all memory of a chosen initial visible state escapes? |

## First calculation

For one fixed deterministic readout with r outputs, a record can label at most r classes. For m alternative binary readouts of a common preparation the complete response vector instead has up to 2^m classes. Every vector occurs when the preparation is an m-bit word and setting j reads bit j. A fixed query still returns a single bit. This calculation assumes only one query is permitted. Allowing repeated queries on the same word changes the bound. Test how this distinction affects a common deterministic realization.

## Depth and checks

A finding counts if it strengthens the starting result and constrains a recovery claim or exposes an assumption. Walk the three forks in parallel. At each fork try a counterexample, test a sufficient replacement and vary its assumptions. Record the numbered checks and unsuccessful routes. Use standalone Lean for decisive discrete implications, with explicit paper arguments for any remaining physics or probability claims. Separate fixed experimental limits from uniform limits over devices and times. Keep the final results and replay instructions on this draft.
