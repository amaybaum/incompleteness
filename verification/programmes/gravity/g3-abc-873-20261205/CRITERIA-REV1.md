# G3-A criteria, rev1: E-f replaced by a selection obligation (#873)

**Status.** Record revision r1, answering the independent review of rev0 at `2c59d72a` (REVISE). WIP / UNVERIFIED, for one independent review. Paper-only. The record changes one criterion by owner decision and records the verdicts that result, beside the original ones. It adds no result, adopts no premise and edits no existing record. §1's C-EMG physical-status cap applies the owner decision recorded at #1783 comment 7443138984.

**Goal link (§A.47).** #873, G3-A: decides how the owner's revision of E-f affects the label rules, and which recorded G3-A verdicts it changes. It does not decide any candidate.

**Owner decision** (owner `amaybaum`, 2026-12-05, recorded at #873 comment 7441887622): "For G3-A, retain E-a as a requirement for claiming a native energy derivation. Replace strict E-f uniqueness as a mandatory existence criterion with an explicit physical energy-selection obligation. Multiple qualifying quantities indicate an unresolved selection problem, not the absence of energy. Preserve all existing verdicts under their original criteria. Record any revised verdict separately." The owner also wrote (instruction to the coordinating session, 2026-12-05, received before 17:07Z, recorded in substance at #873 comment 7441887622): "Do not weaken the physical target. Remove unjustified mathematical restrictions on how that target must be achieved."

**Records.** `PLAN.md`, `STAGE0.md`, `A1-RESULT.md`, `A2-i-iv-RESULT.md`, `A2-ii-iii-RESULT.md` and `A2v-A3-RESULT.md` in `verification/programmes/gravity/g3-abc-873-20261205/` at `1575206e`. They are unchanged, and every verdict in them stands under the criteria it was made under. STAGE0 §6 requires a post-acceptance change to be recorded with the outcome that prompted it: here, A1's owner item that E-f is neither forced by observation nor needed by a stated OI result, and that observation shows further additive conserved charges.

***

## 1. Revised criterion set (rev1)

- **Mandatory, unchanged in text and parameters:** E-a, E-b, E-c, E-d, E-e and E-g (PLAN §4.1), with STAGE0 §5's E-g map, state set S_g and comparison.
- **E-f is not a mandatory criterion.** It is replaced by SEL.

**SEL, selection obligation.**
- *The set.* 𝒬 is the set of real quantities in the class that meet E-a to E-e and pass K-TRIV: E-f's original set. STAGE0 §5's admitted-charge set (empty) is kept. "Qualifying" is not defined through E-g.
- *The record.* SEL records a basis of span(𝒬) modulo span{N, trivial densities}, as far as found, states whether that basis is shown to span it (completeness is a statement about the span, not about a list), and marks which basis elements, and where known which elements of the span, meet E-g. Combinations of basis elements, such as tE₁ + (1−t)E₂, are elements of the span and are not counted as independent rivals. It states the selection problem when the span has dimension above one or its dimension is not shown.
- *Discharge.* SEL is discharged only by one of three routes, and every label states its route:
  - (a) a proof that the span has dimension one, which is E-f's uniqueness;
  - (b) a physical selection criterion derived natively from (S, φ) and the interface, stated and recorded in advance, before it is applied and before any G3-B or G3-C stage in the class starts, and not drawn from G3-B or G3-C outcomes (STAGE0 §6);
  - (c) a selection principle the owner adopts (§A.50 item 6). The label names it and carries it as a named hypothesis with status "posited"; a result that uses it is never presented as independently derived (§A.29).
- *C-EMG.* On C-EMG, E-g is applied only to `a_*` Ω_eff and holds by construction (STAGE0 §5). SEL there is not discharged by E-g, nor by the candidate's being defined as `a_*` Ω_eff; only route (a), a route (b) independent of that construction, or a route (c) whose adopted principle is not that construction, discharges it.
- *C-EMG physical-status cap.* Until SEL is discharged on C-EMG, a C-EMG candidate's physical-energy status is capped at PARTIAL-E or OPEN. A NATIVE-E rev1 [SEL open] label there records that rule 3's condition is met; it does not state a physical energy. The cap is separate from the label rules, which are unchanged, and verdicts under the original criteria are unchanged. A physical-content screen for C-EMG candidates is to be preregistered separately, fixed before any candidate is tested. It is a gate on physical status only, outside K-TRIV: it removes no element of 𝒬, changes no label and never discharges SEL. (Owner `amaybaum`, 2026-12-05, recorded at #1783 comment 7443138984, item 5: "Approve a separate physical-status cap on C-EMG until SEL is discharged, and prepare a preregistered physical-content screen. Preserve previous verdicts under their original criteria.")

**Label rules for G3-A (first match), rev1.** Rules 1, 2, 5 and 6, their conditions and their numbering are unchanged.
3. **NATIVE-E rev1 [SEL open | SEL discharged, route (a) | (b): criterion | (c): named hypothesis].** Rule 3's condition is unchanged ("a candidate meets every mandatory criterion and every control"); its label gains the mandatory SEL field. On C-EMG the label also carries the mandatory field [E-g by construction, not evidence of correspondence].
4. **PARTIAL-E rev1 [SEL record].** A candidate meets E-a to E-e, K-TRIV and the other controls; the note names E-g as failing, or untestable (STAGE0 §5), and gives the SEL record.

Labels under the original criteria keep their original form and are not tagged.

**Carry clause, rev1.** A G3-B or G3-C label built on a PARTIAL-E rev1 or NATIVE-E rev1 candidate carries into its conclusion the candidate's E-g failure where it has one, its SEL record and its discharge route: for route (b) the stated criterion, for route (c) the named hypothesis with its status, as a condition of the conclusion. With SEL open, the label is stated for each basis element separately. G3-B rule 1 (BLOCKED-BY-A after G3-A labels 1, 2, 5, 6) and the G3-C rules are otherwise unchanged.

**Why NATIVE-E with a SEL field rather than a distinct label.** Once E-f leaves the mandatory set, rule 3's frozen condition already assigns label 3 to a candidate meeting the rest, so a distinct label would add a rule. The frozen rule 4 does not apply, since it requires a named failure of E-f or E-g, and the owner states that several qualifying quantities do not show an absence of energy. The mandatory SEL field and route keep the uniqueness content of the original label 3 from being read into a rev1 verdict, and the rev1 tag keeps rev1 verdicts apart from original ones. NATIVE-E rev1 [SEL discharged, route (b) or (c)] is not the original NATIVE-E, which required route (a).

**Preserved in advance (controls of the revision).** (P1) Every verdict in the six records, under its original criteria. (P2) STAGE0 §5's E-g parameters and its finding for configuration functions under the chosen map. (P3) K-TRIV and every other control, and A1's classification of each criterion. (P4) NONE-IN-CLASS, defined over E-a to E-e, and so independent of E-f. (P5) STAGE0 §3's Q-P3 map. (P6) The G3-B and G3-C rule conditions and their dependence on G3-A label numbers; the carry clause is the one G3-B/G3-C sentence that changes. A rev1 verdict that contradicts P1–P6 for a reason other than E-f is a defect of this record. No substratum posit changes, so §A.29's Layer-0 prediction requirement is not engaged.

## 2. Verdicts, original and rev1

| Class, unit | Original verdict (quoted) | rev1 verdict | Reason |
| --- | --- | --- | --- |
| All, A1 | "all of E-a to E-g stay mandatory" | E-a–E-e and E-g mandatory; E-f replaced by SEL | Owner decision under PLAN §4.1 and §6. A1's per-criterion findings unchanged |
| C-Q2R, A2(iv) | "PARTIAL-E" ... "E-g is not met (STAGE0 §5). E-f is open beyond degree two; it has not failed." | PARTIAL-E rev1, unchanged in substance | E-g caps the label; E-f was not deciding. SEL record: basis {E} (bond total); E does not meet E-g; the span is shown to be span{E} for conserved multilinear totals of degree ≤ 2 (NE:82-98), not beyond; under F² it would contain E₁ and E₂ (assumption-watch only, φ = F) |
| C-Q2R, C-LIN, A2(i) | Routes need "P-BR, P-OP, P-OR, P-LIFT or P-POL" | Unchanged | Premise-bound routes; E-f not used |
| C-LIN, A2(i)/A3 | "OPEN on current routes" / "C-LIN: OPEN" | OPEN rev1, unchanged | No candidate meets E-a to E-e; E-f never reached |
| C-RND, A2(ii) | "OPEN, pending the reading"; literal under C-some: "PARTIAL-E (E_lin; E-c approximate, tested on uniform states only; E-f and E-g fail)"; under S: "PARTIAL-E" | OPEN rev1, unchanged. Literal under C-some: PARTIAL-E rev1 (E_lin; E-c approximate, tested on uniform states only; E-g fails), SEL open with basis elements E_lin and the domain-wall counter h found, completeness not shown. Under S: PARTIAL-E rev1; every density meeting E-d is in 𝒬, so the SEL record says so and states that the basis is not shown to span 𝒬 | E-g caps; the E-f failure becomes a SEL record. §1.4's limits of the conditional readings are unaffected. C-every governs, with a fixed microscopic rule (owner decision, #1783 comment 7443138984, item 4); the C-some and S outcomes stand as conditional results |
| C-RND, A2(iii)/A3 | "A2(iii) label on C-RND: OPEN"; "C-RND: OPEN" | OPEN rev1, unchanged | No candidate exists |
| C-EMG, A2(v) | "Label, C-EMG: OPEN" | OPEN rev1, unchanged | V1–V3 leave no candidate meeting E-a to E-e |
| C-EMG, hypothetical | A candidate meeting E-a to E-e without proved uniqueness: PARTIAL-E (E-f failing or undecided) | NATIVE-E rev1 [SEL open] [E-g by construction, not evidence of correspondence]; physical-energy status capped at PARTIAL-E or OPEN until SEL is discharged (§1) | E-g passes by construction on C-EMG, so removing E-f moves such a candidate to label 3. This is the one place where rev1 changes a possible verdict; no recorded verdict is affected |

No recorded verdict changes. The class labels are C-Q2R PARTIAL-E (comparative model only), C-LIN OPEN, C-RND OPEN and C-EMG OPEN, under both criterion sets.

## 3. Scope of the Stage 0 E-g finding

STAGE0 §5 fixes one map: "Stage 0 takes the eigenvectors of U_φ as the states ... A candidate is evaluated on a mode by its expectation value. This is one choice of spectral functional. Stage 0 does not show that it is the only native one." Its finding is stated for that map: "under this map, E-g is not met by any configuration function in C-LIN, C-RND or C-Q2R", and "In these three classes NATIVE-E is unreachable under this map." For other maps: "A different map from states to eigenphases, or a candidate that is not a configuration function ... is outside PLAN §4.1's candidate definition. Using one is a new premise and leads to NEEDS-PREMISE, named."

Owner `amaybaum`, instruction to the coordinating session, 2026-12-05, received before 17:07Z, recorded in substance at #873 comment 7441887622: "The Stage 0 finding also deserves attention: its particular correspondence map makes full energy correspondence impossible in three model classes. That establishes a limitation of the chosen map, not necessarily a limitation of OI. The distinction should remain explicit."

The exclusion is therefore a property of the chosen map (per-cycle Fourier-mode expectations) applied to configuration functions. It is not shown for other maps and is not shown to be a property of OI. rev1 does not change the map or this scope; any other map remains a named premise (A2(i)'s P-OP).

## 4. Q-P3 translation

No change. STAGE0 §3's table maps A2(iii)'s labels; A2(iii) is OPEN under both criterion sets, which maps to "None. Q-P3 stays open". The (E) row requires PARTIAL-E with exact conservation and additivity and never used E-f. Under rev1, NATIVE-E stays unreachable on C-RND under STAGE0's map (P2), so no NATIVE-E row is needed. GRAV-PHYS's dependent labels are not re-evaluated.

## 5. Open points for the owner

- **(b) No physical-content screen in SEL.** SEL lists every element of 𝒬, including quantities without energetic content (the domain-wall counter under C-some; every density meeting E-d under S). A screen of SEL's entries would be adopted by owner decision as an explicit addition to K-TRIV, fixed before further stages, and never used to discharge SEL by exclusion. The C-EMG screen is not such an addition: it is a gate on physical status only, outside K-TRIV (§1). A1 found STAGE0's empty admitted-charge set stronger than observation supports; genuine further charges would therefore appear as SEL entries, not as failures.
