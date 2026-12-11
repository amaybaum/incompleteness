I am the independent non-author reviewer who wrote `reviews/REVIEW-RESULT-r1.md`. This note checks how its required changes were applied. It checks the diff only and is not a new review.

Commits checked, on `research/lean-consolidation-914-20261211`:
- `ae7449e6` to `be2f8f1847161e801e3a6b93ba06e88892ca6c03`: the review's changes;
- `be2f8f18` to `74a80a128f4fbdafd05d1c3e9554c44d80f1a57a`: the CI heading fix.

Paths below are relative to `verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/`.

**Overall: APPLIED, with one record-wording correction required (C-1).** No other change was introduced.

## Rebuild

- I rebuilt `TheoremG`, `TheoremGBridge` and `TheoremGControls` from `be2f8f18`, in that order, with my own `TheoremG` output and the prebuilt dependency libraries as before.
- All three compilations exit 0 with empty standard error.
- `TheoremGBridge` prints 11 lines and `TheoremGControls` prints 7. Both outputs are byte-identical to the committed `.out` files, and `TheoremG`'s 14 lines are as well. Every line is `[propext, Classical.choice, Quot.sound]`.
- `lean/TheoremG.lean` and all three `.out` files are unchanged from `ae7449e6`.
- The new SHA-256 values in `RESULT.md` for `TheoremGBridge.lean` (`6bce586a…`) and `TheoremGControls.lean` (`7c737560…`) match the committed files.
- `74a80a12` changes no Lean file.

## Per item

- **A-1: applied.** The new conclusion of `theorem_G_original` (`lean/TheoremGBridge.lean`) adds exactly three things:
  - for every `x ∈ supp`, the conclusion of `posterior_form` and the conclusion of `posterior_line` at `x`;
  - `∀ g, gain ≤ pFix` for `ZS` (from `gain_le`);
  - `∀ g, gain ≤ pFix` for `XS` (from `gain_le`).

  Each is proved by the existing lemma applied to the derived hypotheses. It is no stronger than requested. The hypotheses are unchanged. The code block in `STATEMENTS.md` is identical to the Lean signature.
- **A-2: applied.**
  - `commuting_record_needed`, `diagonal_needed` and `bound_attained` now state `BranchClause`, `hDD` and `hDZX`.
  - The controls paragraph in `STATEMENTS.md` and the docstrings in `lean/TheoremGControls.lean` now say what each control proves. Checked against the Lean: all controls except `diagonal_needed` state alternation, and the four named controls state `p = 1`.
- **A-3: applied.**
  - `STATEMENTS.md`: the `omegaS` and `bracket_ZX` rows and the `κ` section variable.
  - The two docstrings in `lean/TheoremGBridge.lean`.
- **A-4: applied.** `STATEMENTS.md` L4 now has a "What the kernel certifies" paragraph carrying the R4.7(11) sentence, and point 11 points to it.
- **B-1: applied as worded,** with its last clause filled in after A-1.
- **B-2: applied as worded.**
- **B-3: applied as worded.** It adds "Its conclusions are the source's (Finding 1)", which is accurate after A-1.
- **B-4: applied,** by the option of adding a line to the `RESULT.md` file row. `PLAN.md` is unchanged.
- **B-5: applied as worded.**
- **B-6: applied as worded.**
- **B-7: applied.** The off-`main` references are classified per claim, and the gap is recorded as open, to be closed before any landing. Closing it remains a precondition of landing.
- **O-2: applied.** **O-1: not applied,** as stated in `RESULT.md` §4. It was optional.

## Other changes in the diff

- `reviews/REVIEW-RESULT-r1.md` is my review verbatim. The one addition is the record note after its first line.
- The other changes are new status text in the `RESULT.md` standing block, its §1, §3 and §4, and the header of `STATEMENTS.md`. They are accurate except for C-1.
- `74a80a12` changes two files:
  - `reviews/REVIEW-STATEMENTS-r0.md`: one disclosed sentence added after the redaction note, and each third-level heading prefixed with its target. No other line changed.
  - The matching file row in `RESULT.md`.

  Nothing else changed.

## Required

- **C-1.** The `RESULT.md` standing block says: "Like the first review, the verdict asked for no further review once they are applied as worded." My review made no such statement. Replace that sentence with: "Their application was checked against the diff by the same reviewer (`reviews/REVIEW-RESULT-r1-check.md`)." Then add this note to the record.

## Optional

- The docstring of `lean/TheoremGControls.lean` still opens with "Each control drops one hypothesis". `bound_attained` drops none.
