**Verdict: REVISE.** All four findings are wording fixes. Neither verdict changes. Independent non-author review of REV-FR (#1741), branch `research/rev-fr-1741-20261206`, head `123b66f9305e4ce3bd79715066295d9a5d69b074`, one commit on `2f8544bbd`. Read-only: I made no commits, pushes or GitHub writes, and touched no `.lake`. My worktree is at `[local path redacted]`.

## What I re-ran

- **Lean.** I ran the toolchain's `lean` (v4.33.0) on `ForwardRootedReturn.lean`. `LEAN_PATH` pointed at the main clone's package builds and at the writer's worktree `.lake/build`, whose head is the same commit.
  - Exit 0, no errors, no warnings, about 8 s.
  - All 22 `#print axioms` lines are within {propext, Classical.choice, Quot.sound}. FR-1/2/3, C1–C4 and the PPer identification theorems print all three. `c2Step_iterate_fst/succ` and `c4Step_iterate_three` print [propext, Quot.sound].
  - There is no `sorry`, `admit` or `native_decide`.
  - This matches RESULT §2.
- **R29 enumeration.** `python3 -I r29_class_enum.py` exited 0 in 3:49. Its output is byte-identical to the block in RESULT §5. The totals check out: 25,582 members, 14,821 with `M` singular.
- **PLAN.md** equals #1741 comment 7461641276 once the preface and footer are removed.
- **Owner approval.** The quote matches #1741 comment 7461858109 and #914 comment 7461857781, both from `amaybaum` at 2026-12-06T17:43Z.

## Statement-level audit (passes)

- **FR-1 (`fr1_support_return`).** The hypothesis `ReturnsOnSupport` means exactly "every `(a,h)` with `0 < prior h` lies on a cycle", which is the plan's "W2 on `V × supp p`". `L` is the lcm of `minimalPeriod` over the prepared states, as preregistered. The conclusions are `0 < L`, return at `L`, `Γ_L = 1` and `Γ_{t+L} = Γ_t`.
  - The hypothesis is not vacuous: C3 satisfies it with a non-bijective step.
  - It matches the audit's R15→ row (all-time periodicity, forward).
- **PPer identification.** `forwardReturnRealizable_iff_pper` and `…_iff_finiteRootedRealizable` use the existing definitions `PPer`, `PeriodicFamily` and `FiniteRootedRealizable` unchanged. `forwardRootedMap_toForward` holds by `rfl`.
- **FR-2.** Its first part has W4 as `∃ n ≥ 1, Γ_n = 1` together with `¬PeriodicFamily` (C4). Its second part is `PPer ∧ ¬ReturnsOnSupport` (C2). Both are as preregistered.
- **FR-3.** `∀ h, 0 < prior h` gives `ReturnsOnSupport ↔ Bijective step`, as preregistered.
- **C1–C4.** The maps and priors are the plan's, with `h₀,h₁ ↦ 0,1` and `h1,h2,h3 ↦ 0,1,2`. Each plan statement is proved, and the strengthenings are only added conjuncts. C4's "row 0 is δ₁" is stated as entries (0,1) = 1 and (0,0) = 0 on `Fin 2`, which is equivalent.
- **Lean verdict.** It is generated as the §6 rule prescribes, and the quoted positive text is verbatim.
- **R29 paper proof (RESULT §5).** I checked every step independently.
  - `D` cancels in the inner product `⟨Ci'+Dh|Ci+Dh⟩`.
  - Trace preservation reduces to `ker A ∩ ker C = 0`, which `A` invertible gives.
  - In (iii), the substitution `j = Ai+t` and the character sum give `[Bᵀ A^{-T} b = 0]` with no phase. I also checked `V_A X^a Z^b V_A† = X^{Aa} Z^{A^{-T}b}` directly.
  - The normal form is `Φ_G(X^aZ^b) = [(A⁻¹B)ᵀb = 0][Ca = 0] X^aZ^b`. Steps 1–4 use only `A` invertible.
  - In (iv), the cross-pairing is `yᵀ C A⁻¹ B x`, so `S` is isotropic iff `C A⁻¹ B = 0`, and `|G| = 2^{w+s−κ}`.
  - Corollary 1 uses the kernel theorems `entanglementBreaking_twirl` and `not_entanglementBreaking_twirl`, whose hypotheses (isotropic submodule, its cardinality) are those used.
  - Outcome (i) follows. Restricting the claim to the class, and treating Corollary 2 as out of scope, is correct.
- **Countercontrols are not vacuous.**
  - X1 (`A=B=C=1`, `s=r=1`) gives `ω = 1`, so the commutation check fails as it should.
  - X2 is triggered by members with `B ≠ 0`.
  - X3 has `ker A ∩ ker C = F₂`, so trace preservation fails.
  - X4: I checked the block encoding of Main's update on the path 0–1 by hand; κ = w = 1.
  - E1 is independent of Lemma 2: commutative range ⇒ measure-and-prepare; partial-transpose failure ⇒ not entanglement-breaking. Both branches run on many members.
  - DI checks that Φ is the same for every `D`.
- **Checker fix.** It is sound and not a fit to the outcome. I reproduced the breakdown: the old index-level overlap `im(A⁻¹B) ∩ im Cᵀ ≠ 0` occurs on exactly 12 of the 120 members at (2,1). Lemma 2(iv) needs only that `(α,β) ↦ X^αZ^β` is injective modulo phases, which the replacement checks directly.
- **Scope.** There is no overclaim about manuscripts, posits, full-carrier rows or infinite carriers. The §A.42 item 8 trace table is accurate.
- **Hygiene.** No local paths, model names, e-mails, `!!` or `![`; no CR or invisible characters; no caps emphasis (only quoted output tokens and file names).

## Findings

**1. The replaced check needs its §A.41 handling recorded (RESULT §5, "Checker defect found and corrected").**
- §A.41 allows a failed check to be replaced only "with the owner's approval", and "the failed result kept". The record keeps neither the owner's approval nor the first run's output.
- The replacement itself is correct. The affected sub-check was not part of the preregistered rule (PLAN §6 fixes Lemma 2(iv), not how it is checked).
- Append after "…the script is unchanged.":
  > "The replaced sub-check was not part of the preregistered decision rule, which fixes Lemma 2(iv) and not its implementation; the property it tested, disjointness of the index sets `im(A⁻¹B)` and `im Cᵀ` in `F₂^s`, is not asserted by Lemma 2(iv), whose count uses only that distinct `(α, β)` give Weyl operators distinct modulo phases. Main's sentence 'The translation and phase families intersect only in the identity' holds for the operator families on every member; the index sets are disjoint for Main's displayed update (X4) but meet nontrivially on 12 of the 120 members at `(s, r) = (2, 1)`. The first run's output was: [verbatim lines]. Owner approval of the replacement (§A.41): [record, author, time]."
- If no first-run log survives, say so instead of the verbatim lines. If owner approval is not yet recorded, it should be obtained with the acceptance of this review.

**2. The recipe as written was not the command that was run (RESULT §1–§2, §A.42 item 1).**
- §2 says "**Outcome of the recipe.**", but the check was run with plain `lean` and a `LEAN_PATH` over modules compiled with `lean -o`. The recipe also never gives the build step for the imported modules. Both runs, the writer's and mine, used plain `lean` with `LEAN_PATH`, not `lake env lean`.
- In §1, after the `lake env lean` block, add:
  > "Prerequisite: `lake build OIBridge.CausalReadback OIBridge.RecurrenceHorizon OIBridge.RootedRecurrenceBridge OIBridge.RootedClassification OIBridge.RootedClassificationAllTime`. The module lies outside the Lake project, so CI does not build it."
- In §2, replace "**Outcome of the recipe.** Exit status 0," with:
  > "**Outcome.** Run as the toolchain's `lean` on this file with `LEAN_PATH` set to the pinned Mathlib package builds and to the imported `OIBridge` modules compiled from the base, which is what `lake env lean` supplies: exit status 0,"

**3. An audit classification is stated in the record's own voice (RESULT §4; claim/evidence boundary).**
- "P-indivisibility for H12-2 and R28b stays at W4; only H12-2's bound `s ≤ L−1` needs periodicity." This comes from the audit's unreviewed paper derivations; the unit does not test it.
- Replace with:
  > "The positive text also carries, unchanged and not re-examined here, the audit's paper classification: P-indivisibility for H12-2 and R28b stays at W4, and only H12-2's bound `s ≤ L−1` needs periodicity."

**4. The owner's authorization is quoted without its author and time (Standing; §A.42 item 7).**
- After "#1741 comment 7461858109", insert "(owner `amaybaum`, 2026-12-06T17:43:52Z and 17:43:54Z)".

## Nits

- `r29_class_enum.py`: X3 recomputes trace preservation inline instead of reusing `analyse`'s K0 expression. The variable `zero_rs` and the line `_ = zero_rs` are dead code.
- RESULT §5 "wall time 229 s": it is not a deterministic output. It is fine as information, and my rerun took 229 s as well.
- RESULT §4 "R15→ moves … to kernel-checked": consider adding "(this record; the audit's row text is not changed)" so the status move is not read as already propagated.