# Response to the plan review of `6d753481`: δ-sourcing plan, rev1

The independent plan review of `EVIDENCE.md` and `PLAN.md` at `6d753481` returned REVISE, with
required changes R1–R12 and nits 1–10. This revision applies every item against its acceptance
criterion. It makes no other change.

Every line reference added in rev1 was re-verified at pin `73341899`.

## Required changes

| Item | Acceptance criterion | Change in rev1 |
| --- | --- | --- |
| R1 | E3 unconditional for kernel objects; H-obs named and classified at N1; K-perm void clause in terms of H-obs | EVIDENCE §3.1: (G) holds by definition. `permTheory` is an `abbrev` for `genTheory permClass` (:606), `genTheory_generated` is `Iff.rfl`, and `obsTheory_eq_permTheory` is `rfl`. E3 is restated as unconditional for these objects, and H-obs is named. PLAN §2.2 defines H-obs, §6 N1 classifies it, and the §7 K-perm "Red if" clause reads "drops H-obs from a statement about OI" |
| R2 | N1 classifies (G→) and (G←) separately; the class is fixed before V; C-1 lists (G→) with an unfixed class | EVIDENCE §3.1 records the uses by direction and the reviewer's reading of the equivalence with `KrausSoundExt`. PLAN §2.2 splits (G→) from (G←) and fixes the class from the stated access (`permClass_le_of_exchanges`, :464; `substratumClass`). C-1 lists (G→) with an unfixed class. N0 confirms the reading, and the §10 table has a checkpoint that the class is fixed before N3 |
| R3 | On-`main` provenance tightened; kernel definitions count as "new" unless N1 finds them stated; Main:600, GR:225, audit docstring and FrozenSourcing:291 added; outcome re-disclosed | PLAN §3 defines on-`main` provenance as a ledger item or a named posit with stated status. Kernel definitions, theorem hypotheses and interface readings count as new for D1. EVIDENCE §2, §3.1 and §3.3 and PLAN N1 add Main:600, GR:225, OB/SubstratumInterfaceAudit.lean:5–9 and :35, and FrozenSourcing:291. PLAN §8 re-discloses D1 (RELOCATED) as the most likely outcome |
| R4 | D3 requires the theory to be shown outside 𝒞; a derivation inside 𝒞 with N-ceil open prints D5 | PLAN §8 D3 requires "shown outside 𝒞". D5 lists derivations inside 𝒞 with N-ceil open, and theories whose position relative to 𝒞 is not shown |
| R5 | E6 and F2 record (ii) and (v); unit titled "O5 restricted to V and I"; unit 2's O5 open for L, C, U | EVIDENCE §3.1 cites `genTheory_embeddedObservation` (:904), `systemToLevelOne_of_embeddedObservation` (:223) and `closure_of_embeddedObservation` (:211). E6 now covers (i), (ii), (iii) and (v) against Main:82, :788 and GR:225, and F2 records the point. Both files are titled "O5 restricted to V and I". PLAN §0 and §11 state that L, C and U remain open |
| R6 | (a) Infimum over available G; (b) correlated μ defined or dropped; (c) status of μ preregistered; (d) admissible (P, t) and level m′ defined | PLAN §2.3 makes four changes. (a) I_δ^dyn is the infimum over available G at level m′, and REFUTED and the dichotomy concern the infimum. The same-protocol δ_I^{P} is an upper bound under H-ref only, and N4 must address H-ref's access conflict. (b) Correlated priors are dropped and recorded as OPEN. (c) The product prior is DUNH, with provenance ledger item (iv) (Main:738; :56, :60). (d) Admissible steps (a)–(d) are defined and H-acc is named; levels and the realization of m′ on register sites are defined |
| R7 | Collar results cited as support for S2; clause (1) compared and credited; gem bar raised | EVIDENCE §4.2 adds Substratum:56 and :62, GR:132 and :138, Substratum:257 (Theorem 24(iii)) and #1659. The stale "collar" reading is replaced (§4.2, §7), and F9 is added. PLAN §2.3 credits clause (1) to these results, the S2 row cites them, and the §9 gem bar sits above them. Search terms are added in EVIDENCE §7 |
| R8 | Every cited `path:line` re-verified | The following references were corrected: Main:58→:60, Main:50→:54, Main:290→:286 (formula with a general ρ_H), GR:215→:217 (well-formedness) and GR:225 ("(iii) and (v)… open"), SM:228→SM:224, Main:44→Main:42, and Main:754–766→Main:766. All other references were re-checked |
| R9 | Authorization cited with author and time; F1 resolved to #1216 | Both files cite #1216 comment 7275950959 (`amaybaum`, 2026-11-30T10:41:47Z; "Writer: Claude"). F1 is resolved: the home is #1216, with #1169 and #1211 related, and unit 2's routing is noted in EVIDENCE |
| R10 | K-diag, K-cm, a K-ins case off C-1's list, a positive countercontrol; citation-only rows marked | PLAN §7 adds K-diag (`diag_validity`, `diag_inert`, `diag_not_control`) and K-cm (`countermodel_validity`, `countermodel_not_inert`, `countermodel_not_implementationGenerated`). K-ins (c) (GR:229 / `HasParallelReferenceExtension`) is caught through the kernel iff, and C-1 now tests equivalence rather than list membership. PC is added in two parts: (a) (G→) with the class fixed, and (b) a product-prior single protocol. K-perm, K-s, K-alg and K-L are marked as citation checks that do not count toward the gate. EVIDENCE §1.3 adds `diagTheory` and `countermodel` |
| R11 | D0 records explicit counterexamples; an N0 break is a finding about E3; an early stop prints D5 and names unvisited nodes | PLAN §8 D0 and D5, §6 N0, §9 stop, and the §10 table row "No counterexample is hidden" |
| R12 | E8 states its level requirement; the restricted-Λ case is marked conditional on Theorem S | EVIDENCE §6 and F6, and PLAN §5. `krausSoundExt_of_implementationGenerated` covers R-int only. R-dyn at δ = 0 needs `krausSoundExt_of_validity_inert` (OB/OperationalValidity.lean:124) with V and I at every level. On a restricted Λ, the result runs through Theorem S in the limit δ → 0 and is conditional on it |

## Nits

| Nit | Change |
| --- | --- |
| 1 | PLAN §2.2 separates T_perm (inside `NonnegBounded`) from T_sub (inside diagonal preservation). EVIDENCE §3.2 says the same, and the expected outcome names both ceilings |
| 2 | EVIDENCE §1.1 writes out the δ = 0 identification argument and attributes it to the plan review |
| 3 | EVIDENCE §1.2 restates n ≥ 1 and N = d·n |
| 4 | The SM citation is now SM:224, the lemma that displays the form |
| 5 | EVIDENCE §1.3 and the PLAN §7 controls use "holds" or "fails" for the control theories |
| 6 | PLAN §8 D1 states how a class of REFUTED or OPEN on one reading counts |
| 7 | PLAN §8 D2's fourth bullet reads "no route of §4" |
| 8 | The SD-1 grep in PLAN §10 also allows "does not use Theorem S" |
| 9 | PLAN §2.3 (levels) and N5 include register sizes q^k, and whether a spectator of size N can be realized |
| 10 | PLAN §0 names the writer as Claude, per the authorization record |

## Unchanged

The following are unchanged:

- the three-way distinction;
- the SD-1 conditionality;
- the no-postulate boundary;
- the paper-only scope;
- the node order, apart from the steps R1–R12 add;
- the outcome names and their first-match order.
