# G3-A criteria, rev1: E-f replaced by a selection obligation (#873)

**Status.** WIP / UNVERIFIED, for one independent review. Paper-only. It changes one criterion by owner decision and records the verdicts that result, beside the original ones. It adds no result, adopts no premise and edits no existing record.

**Goal link (§A.47).** #873, G3-A: decides how the owner's revision of E-f affects the label rules, and which recorded G3-A verdicts it changes. It does not decide any candidate.

**Owner decision** (owner `amaybaum`, 2026-12-05, recorded at #873 comment 7441887622): "For G3-A, retain E-a as a requirement for claiming a native energy derivation. Replace strict E-f uniqueness as a mandatory existence criterion with an explicit physical energy-selection obligation. Multiple qualifying quantities indicate an unresolved selection problem, not the absence of energy. Preserve all existing verdicts under their original criteria. Record any revised verdict separately." The owner also wrote: "Do not weaken the physical target. Remove unjustified mathematical restrictions on how that target must be achieved."

**Records.** `PLAN.md`, `STAGE0.md`, `A1-RESULT.md`, `A2-i-iv-RESULT.md`, `A2-ii-iii-RESULT.md` and `A2v-A3-RESULT.md` in `verification/programmes/gravity/g3-abc-873-20261205/` at `1575206e`. They are unchanged, and every verdict in them stands under the criteria it was made under. STAGE0 §6 requires a post-acceptance change to be recorded with the outcome that prompted it: here, A1's owner item that E-f is neither forced by observation nor needed by a stated OI result, and that observation shows further additive conserved charges.

***

## 1. Revised criterion set (rev1)

- **Mandatory, unchanged in text and parameters:** E-a, E-b, E-c, E-d, E-e and E-g (PLAN §4.1), with STAGE0 §5's E-g map, state set S_g and comparison.
- **E-f is not a mandatory criterion.** It is replaced by:
- **SEL, selection obligation.** Call a quantity *qualifying* if it meets every mandatory criterion and every control. Two qualifying quantities are independent if neither equals μ·(the other) + λN up to a trivial density (E-f's own equivalence). STAGE0 §5's admitted-charge set (empty) is kept. SEL requires the record to name every qualifying quantity found, state whether the list is shown complete, and state the selection problem. SEL is *discharged* only when one quantity is identified as the physical energy (a) by uniqueness in E-f's sense, proved, or (b) by a selection derived natively from (S, φ) and the interface, or (c) by a selection principle the owner adopts (§A.50 item 6). By STAGE0 §6, no G3-B or G3-C outcome may discharge SEL or choose among the named quantities.

**Label rules for G3-A (first match), rev1.** Rules 1, 2, 5 and 6 and their numbering are unchanged. Rule 3's text is unchanged; it applies to the rev1 mandatory set.
3. **NATIVE-E [SEL open | SEL discharged]:** a candidate meets every mandatory criterion and every control. The SEL field is part of the label and is never omitted.
4. **PARTIAL-E:** a candidate meets E-a to E-e, K-TRIV and the other controls; the note names E-g as failing (or untestable, STAGE0 §5) and states the SEL record for the quantities meeting E-a to E-e.

Only one sentence of PLAN's carry clause changes: a G3-B or G3-C label built on a PARTIAL-E or NATIVE-E [SEL open] candidate carries that candidate's E-g failure, where it has one, and its SEL record into its conclusion, and is stated for each named quantity separately. G3-B rule 1 (BLOCKED-BY-A after G3-A labels 1, 2, 5, 6) and the G3-C rules are unchanged.

**Why NATIVE-E with a SEL field rather than a distinct label.** Rule 3 reads "meets every mandatory criterion and every control"; once E-f leaves the mandatory set, its frozen text already assigns label 3 to such a candidate, so a distinct label would add a rule rather than leave one unchanged. The frozen rule 4 is not available: it requires a named failure of E-f or E-g, and under rev1 E-f is not a criterion, while the owner states that several qualifying quantities do not show an absence of energy. The mandatory SEL field keeps the uniqueness content that label 3 carried under the original criteria from being read into a rev1 verdict, and the tag "rev1" keeps rev1 verdicts apart from original ones. NATIVE-E [SEL discharged] by route (b) or (c) is not the original NATIVE-E, which required (a); the record states the route.

**Preserved in advance (controls of the revision).** (P1) Every verdict in the six records, under its original criteria. (P2) STAGE0 §5's E-g parameters and its finding that no configuration function meets E-g under the chosen map. (P3) K-TRIV and every other control, and A1's classification of each criterion. (P4) NONE-IN-CLASS, defined over E-a to E-e, and so independent of E-f. (P5) STAGE0 §3's Q-P3 map. (P6) G3-B and G3-C rule texts and their dependence on G3-A label numbers. A rev1 verdict that contradicts P1–P6 for a reason other than E-f is a defect of this record. No substratum posit changes, so §A.29's Layer-0 prediction requirement is not engaged.

## 2. Verdicts, original and rev1

| Class, unit | Original verdict (quoted) | rev1 verdict | Reason |
| --- | --- | --- | --- |
| All, A1 | "all of E-a to E-g stay mandatory" | E-a–E-e, E-g mandatory; E-f replaced by SEL | Owner decision under PLAN §4.1 and §6. A1's per-criterion findings unchanged |
| C-Q2R, A2(iv) | "PARTIAL-E" ... "E-g is not met (STAGE0 §5). E-f is open beyond degree two; it has not failed." | PARTIAL-E (rev1), unchanged | E-g caps the label; E-f was not deciding. SEL record: one quantity found (bond total E); completeness open beyond degree two; under F², E₁ and E₂ would be two (assumption-watch only, φ = F) |
| C-Q2R, C-LIN, A2(i) | Routes need "P-BR, P-OP, P-OR, P-LIFT or P-POL" | Unchanged | Premise-bound routes; E-f not used |
| C-LIN, A2(i)/A3 | "OPEN on current routes" / "C-LIN: OPEN" | OPEN (rev1), unchanged | No candidate meets E-a to E-e; E-f never reached |
| C-RND, A2(ii) | "OPEN, pending the reading"; literal under C-some and S: "PARTIAL-E (E_lin; E-c approximate ...; E-f and E-g fail)" | OPEN (rev1), unchanged; literal outcomes PARTIAL-E (E-c approximate; E-g fails), SEL open with E_lin and the domain-wall counter h named | E-g caps; the E-f failure becomes a SEL record. A2(ii)'s recommendation that C-some and S are defective is unaffected |
| C-RND, A2(iii)/A3 | "A2(iii) label on C-RND: OPEN"; "C-RND: OPEN" | OPEN (rev1), unchanged | No candidate exists |
| C-EMG, A2(v) | "Label, C-EMG: OPEN" | OPEN (rev1), unchanged | V1–V3 leave no candidate meeting E-a to E-e |

No recorded verdict changes. The class labels are C-Q2R PARTIAL-E (comparative model only), C-LIN OPEN, C-RND OPEN, C-EMG OPEN, under both criterion sets.

## 3. Scope of the Stage 0 E-g finding

STAGE0 §5 fixes one map: "Stage 0 takes the eigenvectors of U_φ as the states ... A candidate is evaluated on a mode by its expectation value. This is one choice of spectral functional. Stage 0 does not show that it is the only native one." Its finding is stated for that map: "under this map, E-g is not met by any configuration function in C-LIN, C-RND or C-Q2R", and "In these three classes NATIVE-E is unreachable under this map." For other maps it says: "A different map from states to eigenphases, or a candidate that is not a configuration function ... is outside PLAN §4.1's candidate definition. Using one is a new premise and leads to NEEDS-PREMISE, named."

The exclusion is therefore a property of the chosen map (per-cycle Fourier-mode expectations) applied to configuration functions. It is not shown for other maps, and it is not shown to be a property of OI. In the owner's words, it "establishes a limitation of the chosen map, not necessarily a limitation of OI." rev1 does not change the map or this scope; any other map remains a named premise (A2(i)'s P-OP).

## 4. Q-P3 translation

No change. STAGE0 §3's table maps A2(iii)'s labels; A2(iii) is OPEN under both criterion sets, which maps to "None. Q-P3 stays open". The (E) row requires PARTIAL-E with exact conservation and additivity and never used E-f; under rev1 NATIVE-E stays unreachable on C-RND under STAGE0's map (P2), so no NATIVE-E row is needed. GRAV-PHYS's dependent labels are not re-evaluated.

## 5. Open points for review

- On C-EMG, E-g holds by construction (STAGE0 §5). A future C-EMG candidate meeting E-a to E-e would reach NATIVE-E [SEL ...] with no discriminating test beyond E-a to E-e, where the original rules also required E-f. STAGE0's statement that "a pass of E-g there is not evidence of correspondence" must be carried in any such label.
- SEL does not screen quantities without energetic content (the domain-wall counter is named under SEL in A2(ii)'s literal readings); that screening stays with E-d and K-TRIV.
