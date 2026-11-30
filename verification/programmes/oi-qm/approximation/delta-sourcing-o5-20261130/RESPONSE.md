# Response to the re-review of `802e7cca`: δ-sourcing plan, rev2

The re-review of rev1 returned REVISE, with two required changes and five nits. rev2 applies each
of them and changes nothing else. This file maps the rev2 changes only. The rev1 map is kept in
rev1's `RESPONSE.md`.

## Required changes

| Item | Change in rev2 |
| --- | --- |
| 1. PC(a) presupposes N1 | PLAN §7, row PC: the required output for (a) is now only "not caught by C-1: with the class fixed to `permClass`, the route is not a restatement of V". Its final class follows N1's classification of H-obs and is not required to be DUNH(H-obs). It is red only if C-1 catches it. PC(b) is unchanged. |
| 2. The induced-family formula | PLAN §2.3, "Induced family and the theory T_dyn". The family is now indexed by outcome histories a = (a_1, …, a_k). The segment permutations W_j^{(a_1…a_{j−1})} are chosen by feed-forward, Π_{a_j} are the record projectors, and K_a is their alternating product. At level n the register sites outside G_n are prepared in a fixed configuration r_0, which is part of P, and are traced out with H. N2 gains two checks: that this formula is well defined for every feed-forward rule, and that the preparation and trace of G_reg \ G_n are fixed at every level. |

## Nits

| Nit | Change in rev2 |
| --- | --- |
| 1 | EVIDENCE §3.1 and PLAN N0: `krausSoundExt_of_implementationGenerated` takes the full biconditional as its hypothesis and uses `.mp` in its proof. For (G→) alone, N0 uses the proof-level `.mp`, or `cp_of_instAvail` (:541), `instAvail_trace` (:317) and `isKrausFamily_of_cp_of_factorization` (OB/DimensionalCountermodel.lean:473) directly. Both files note that `genTheory` needs an `Architecture` (:506). |
| 2 | PLAN §2.3 now says that steps (c) and (d) "are not among Main:82's stated interventions; N1 traces whether Main's Definition and C1–C4 (records and readback) supply them". N1's trace list adds the Definition (Main:42), C1–C4 (Main:74–80) and rule (e) of Main:574 for H-acc. |
| 3 | PLAN N7 adds a check that a premise shared by R-int and R-dyn is not counted as two independent derivations. H-acc overlaps H-obs through `InstAvail`'s readout and feed-forward constructors. |
| 4 | PLAN §3, C-1: equivalence is checked against "kernel iff statements, or a paper equivalence confirmed at N0". |
| 5 | EVIDENCE (Method, §3.1, §3.2): each "The plan review confirmed…" now reads as a non-author model review, which is evidence of review and not verification (§A.46 item 8). |

Revision labels are updated to rev2 in both files.
