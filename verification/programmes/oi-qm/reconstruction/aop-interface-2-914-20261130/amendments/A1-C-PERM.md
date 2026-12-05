# AOP-INTERFACE-2 under #914: amendment A1, control C-PERM

## Status

- **Kind.** An amendment to the frozen plan at `9ed622123ee92d417912f29baf67600b3f74b3e9` (PR #1682), made under §A.41 and §A.50 item 5. It replaces one control and records one owner instruction for S3. Nothing else in the plan changes, and PLAN.md and EVIDENCE.md are not edited.
- **Owner decision.** [#914 c.7286848840](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7286848840), posted 2026-11-30T17:47:26Z, quotes the owner (`amaybaum`, coordinating session, 2026-11-30):
  - "Approve both recommended control corrections. Preserve the original failed controls and document the amendments to the frozen plans under §A.41 and §A.50 item 5."
  - "1. AOP-INTERFACE-2 — Approve option (b). Split C-PERM into two controls, each testing the correct kernel object." With the table: "permTheory | No quarter phase and no dense control." and "substratumClass | Quarter phase available, but no rotation."
  - "Keep the original failed result on record. Obtain a targeted independent confirmation of the replacement controls before continuing."
  - "Approve recording the ambiguity concerning stated access on #914 as an open scientific finding. Determine eventually which kernel object represents the physically intended observational interface. Mathematical inclusion of phase interventions does not itself establish their physical availability."
- **Basis.**
  - §A.41: a failed check that shows only that the checker cannot apply may, with the owner's approval, be replaced by a check establishing the same requirement directly, with the failed result kept.
  - §A.50 item 5: amending a frozen plan needs the owner's approval each time. It is given above.
- **Stage.** S1 is committed at `967c561e70874a80031c4789cc95fa607ec1ff69`. S2 does not start until a targeted independent confirmation of C-PERM-a and C-PERM-b is recorded.
- **Evidence level.** A model-written paper evaluation against kernel statements read at `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. No Lean build was run. Nothing here is established on `main`, and no premise is adopted.

## 1. The original control and its result (kept on record, unchanged)

The frozen row, PLAN §5:

| C-PERM | Any mechanism with the stated access on `Fin 2` | operations in `substratumClass`: no quarter phase, no dense control, no `rot` | `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `substratumGen_not_control` | every stated-access verdict |

Its result, S1.md §3 at `967c561e`:

| C-PERM | "operations in `substratumClass`: no quarter phase, no dense control, no `rot`" | `substratumClass` = `IsMonomial` (StructuralClosure.lean:162), and the stated phase interventions are supplied in it (`phaseOperator_supplied`, :315). `phaseGate a` (LieRankSource.lean:209) is diagonal, hence monomial (`monomial_diagonal`), so the quarter phase **is** in `substratumClass`. "No `rot`" holds (`substratumGen_not_control`, :330). "No quarter phase" and "no dense control" hold for FrozenSourcing's `permTheory`, the scaled partial permutations (`permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict`), not as stated for `substratumClass` | kernel statements at `D` | **FAIL** → every stated-access verdict void (DV-0) |

The failure was a defect in the expected value frozen by the plan writer, not in the execution (S1.md DV-0). It stays on record as it stands.

## 2. Replacement controls

These replace C-PERM in PLAN §5 from this amendment on. Each tests one kernel object.

| ID | Object | Known answer | Support (at `D`) | Voids if failed |
|---|---|---|---|---|
| C-PERM-a | `permTheory A` = `genTheory permClass permClass_arch A`, the scaled partial permutations (SubstratumInterfaceAudit.lean:236, :606) | no quarter phase (every nonempty `A`); no dense control (`Fin 2`) | `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict` | every verdict that cites the `permTheory` ceilings for the stated access |
| C-PERM-b | `genTheory substratumClass substratumClass_arch A`, the monomial operators including the stated phase interventions (StructuralClosure.lean:162) | quarter phase available; no `rot` (`Fin 2`, level 1) | `phaseOperator_supplied`, `phaseGate_unitary`, `genTheory_avail_conj`; `substratumGen_not_control` | every verdict that cites `substratumGen_not_control` or the monomial (diagonal-preserving) reading of the stated access, including the classical-statistics statement of PLAN §3 "Stated access" when phase interventions are counted as stated |

## 3. Evaluation against the kernel at `D`

**C-PERM-a: PASS.**
- **No quarter phase.** `permTheory_phase_ceiling [Nonempty A] : ¬ PhasesAvailable (permTheory A)` (FrozenSourcing.lean:106). It follows from `permTheory_nonnegBounded` (:79) and `nonnegBounded_not_phasesAvailable`: the quarter phase does not preserve nonnegative entries.
- **No dense control.** `permTheory_dense_ceiling : ¬ DenseUnitaryControl (permTheory (Fin 2))` (:187).
- **Combined.** `frozen_sourcing_verdict` (:318) states both, together with `¬ DerivedOI (permTheory (Fin 2))`.
- **Layer.** Named kernel theorems.

**C-PERM-b: PASS.**
- **Quarter phase available.** `PhasesAvailable T` is defined as: for all `n` and `a : A × Fin n`, `T.availExt n Unit (fun _ => conjChannel (phaseGate a))` (RouteB.lean:134). For `T` = `genTheory substratumClass substratumClass_arch A`:
  - `phaseGate a` = `Matrix.diagonal (fun p => if a = p then I else 1)` (LieRankSource.lean:209), which is `phaseOperator` of that weight function (SubstratumInterface.lean:58). So `substratumClass (A × Fin n) (phaseGate a)` holds by `phaseOperator_supplied` (StructuralClosure.lean:315).
  - `phaseGate_unitary a : (phaseGate a)ᴴ * phaseGate a = 1` (LieRankSource.lean:222).
  - `genTheory_avail_conj` (SubstratumSource.lean:103) turns class membership plus the isometry identity into availability of the conjugation.

  So the quarter phase is available at every level. **Layer:** a composition of three named kernel statements, written here on paper. The kernel at `D` contains no single theorem stating `PhasesAvailable` for this theory, and none was built.
- **No `rot`.** `substratumGen_not_control : ¬ HasCompositeUnitaryControl (genTheory substratumClass substratumClass_arch (Fin 2))` (StructuralClosure.lean:330). Its proof applies the control hypothesis to `rot` (DiagonalTheory.lean:368) at level 1, realizes that conjugation by monomial Kraus operators, and contradicts `rot_not_preservesDiag` (:381) through `preservesDiag_conj_of_monomial` (SubstratumInterface.lean:101). So conjugation by `rot` is not available at level 1. **Layer:** a step of `substratumGen_not_control`'s proof, read on paper; no named theorem states it. That step implies the theorem's stated conclusion, ¬`HasCompositeUnitaryControl`, which is the weaker statement.

**Consequence for S1.**
- The void that S1.md DV-0 recorded for stated-access verdicts is lifted, subject to the targeted independent confirmation.
- In S2, a stated-access cell names the model it uses: `permTheory` (C-PERM-a), `substratumClass` (C-PERM-b), or both. Where the answer could differ between the two, the cell records both.
- Both models are monomial and preserve diagonals, so the classical character of stated-access statistics, which is all C-CLASS uses, holds in both. S1.md's C-CLASS result stands.

## 4. Open scientific finding (recorded under the owner decision)

- Which kernel object represents the observer's stated access for phases is unresolved in the corpus.
  - #914 row 8 records the phase source from the stated access as settled through `permTheory_phase_ceiling`.
  - StructuralClosure counts phase interventions among the stated interventions (`phaseOperator_supplied`).
- The finding is recorded at [#914 c.7286848840](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7286848840). This unit does not resolve it.
- **Mathematical inclusion is not physical availability.** That phase interventions belong to `substratumClass` is a statement about a mathematical class. It does not establish that an embedded observer can physically perform them. No S2 or S3 cell treats C-PERM-b's "quarter phase available" as a physical availability result.

## 5. Owner instruction for S3 (recorded; it does not change the PLAN §6 labels)

The owner decision says (quoted): "However, distinguish: Eliminating FP-4 as an explicitly stated assumption. Deriving FP-4 from another assumption. Replacing FP-4 with a genuinely weaker physical principle. Deriving FP-4 from perfect distinguishability could provide explanatory progress if perfect distinguishability has stronger independent physical justification, even if the logical requirement is not eliminated."

In S3, every finding about FP-4, W-BIT or D-EFF records one or more of these classes, or none, each with its test, beside its PLAN §6 cell:

| Class | Meaning | Test recorded with the finding |
|---|---|---|
| ELIM | FP-4 is removed as an explicitly stated premise of a selection | Whether the remaining premises still imply FP-4 on the mapped state space (PLAN §6 import check (b)). If they do, the finding is also DERIV |
| DERIV | FP-4 follows from another stated premise or set of premises | The premise, the derivation and its location (for example MM Lemma 9: Requirement 5′ with Requirements 1–4 gives Requirement 5). It counts as explanatory progress only if the deriving premise's independent physical support (Q1, Q3, scored per PLAN §0) is stronger than FP-4's; the comparison is recorded |
| WEAKER | FP-4 is replaced by a principle that is strictly weaker and is a physical principle | A witness that the principle holds where FP-4 fails, on a state space the selection consumes (PLAN §2 "strictly restricted"), and the selection's survival with it (tier γ) |

Perfect distinguishability (MM Requirement 5′, CDP Axiom 2) is recorded as DERIV wherever the S3 analysis shows that, with the selection's other members, it implies FP-4 (S1.md §1 records MM Lemma 9's proof to that effect). It is recorded as WEAKER only on a witness meeting the WEAKER test.

## 6. §A.42 item 8 trace

| Reference | Location | Use | Class |
|---|---|---|---|
| #914 c.7286848840 | Issue comment | owner decision, quoted; open finding | provenance |
| Plan at `9ed62212`; S1 at `967c561e`; PR #1682 | off `main` (unit branch) | the plan amended; the failed result kept | support off `main`; lands with this record in the same unit |
| Kernel statements cited by name and file at `D` | `main` | C-PERM-a and C-PERM-b evaluations | support on `main` |
