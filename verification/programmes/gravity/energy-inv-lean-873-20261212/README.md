# ENERGY-INV algebraic core, Lean Module 1 (#873)

This directory preserves the kernel-checked algebraic core of the ENERGY-INV conservation obstruction (D2, D4). It holds the approved plan, the module, its build record, its result note, and the independent plan and result reviews.

**Outcome of the plan: PARTIAL-M1.** Every authorized Module 1 target succeeded: A-1 to A-7, with A-5p, and controls C-1 to C-3, all kernel-checked. Module 2 (B-1 to B-9a, C-4 to C-8) was not authorized and remains deferred. It stays paper. The plan's SUCCESS label requires both modules.

**Scope.** The result establishes a mathematical implication about Laurent-polynomial matrices. It does not identify physical energy, state a gravitational sourcing condition, or change any manuscript, label or posit. Its axis is consistency only (§A.23). A-7 may be used for the corresponding A3-Q orbit step only after its exact hypotheses (`ZMod q`, q ≥ 1, α a unit, d ≥ 2) and the identification of A3-Q's objects with this module's have been confirmed. The remaining paper bridges and the full periodic-constancy theorem are not kernel-checked.

## Owner decisions

- Execution approval, Module 1 only (`amaybaum`, coordinating session, 2026-12-12): "I approve Module 1 alone, subject to recording the exact independently accepted plan digest and confirming its precise hypotheses and overlap boundary." Plan SHA-256 `786029fd13ff9ec8bd1e25b447e820560490ba367e96932cd889cee94f5711c3`.
- Acceptance and preservation (`amaybaum`, coordinating session, 2026-12-12, about 21:40Z): "I accept the ENERGY-INV Module 1 result", together with the confirmed instruction "I accept the independently reviewed ENERGY-INV Module 1 result within its precise mathematical scope. Accepted Lean source SHA-256: `d0fd5972d00eb64c840071dc49685dda91247efcdefc37922fd97b017abe72d0`."
- Coordination: the shared algebraic statements (A-3 to A-5) are implemented once, here, for reuse by other programmes. The owner relayed Codex's confirmation (`amaybaum`, coordinating session, 2026-12-12): "Codex confirmed, proceed with Module 1".

## Files

| File | SHA-256 |
|---|---|
| `PLAN.md` (approved plan) | `786029fd13ff9ec8bd1e25b447e820560490ba367e96932cd889cee94f5711c3` |
| `INVENTORY.md` (candidate inventory cited by the plan) | `1a6b076ac645526cf8b6bcfd33eebd4b03f4530c2511d06330ab908d67e655a4` |
| `PLAN-REVIEW.md` (plan review: ACCEPT WITH NITS) | `12f967246cd8491889b2ad58d356ba3241f6237d14732b98a43f4d2ec6d31b28` |
| `PLAN-REVIEW-2-DELTA.md` (delta review: ACCEPT WITH NITS) | `c43002dd7fd5b8c4f346f22484350bb619812371a3af81f84f19dce7471cf25f` |
| `checks/c8_check.py` (C-8 integer countercontrol for Module 2, cited by the plan reviews) | `7fb9366ad645562ffafd8e51bc76bd196440d17634618ccf659f818e48c70832` |
| `EXECUTION-RECORD.txt` (the execution record exactly as sent as #873 comment 7658185516) | `ab115ca32daa6bfa878db93c16930e376a7d830960fd9db47597f03b58519f62` |
| `EnergyInvCore.lean` (Module 1, 595 lines, Mathlib only) | `d0fd5972d00eb64c840071dc49685dda91247efcdefc37922fd97b017abe72d0` |
| `BUILD.md` (toolchain, recipe, package revisions, `#print axioms`) | `141efe8a6c32fa92b509c3d4a71027ca0a678ef7545087521eb4773ad55757bd` |
| `RESULT.md` | `f8cd16620c55a9bc00fab60002efb785b51939f21ecc8e9da267c5f9751cf2b6` |
| `RESULT-REVIEW.md` (result review: REVISE, one blocking citation finding in `BUILD.md`; redacted copy) | `33cbcbded01b763b6a5060d8f20a7b27ba62b0cc8cc7cab3d109e7d75e98a1be` |
| `RESULT-REVIEW-2-DELTA.md` (delta review: ACCEPT; redacted copy) | `2d56b44175851418994f4e3c2a203d917e47c800b49bbe509b4e9db12ab1c942` |

**Verification.**
- The kernel check of the module is the build recorded in `BUILD.md`, at Lean `v4.33.0` with Mathlib `v4.33.0`. The independent result review rebuilt the module from the same source with the same pins.
- The repository's ordinary CI does not compile programme-local Lean files, so it does not verify this module.
- To re-establish the check, run the recipe in `BUILD.md` from the repository root. Expect exit 0 and, for every theorem, the `#print axioms` lines that `BUILD.md` lists, each naming only `propext`, `Classical.choice` and `Quot.sound`.

## Deviations, redactions and evidence boundary

- **Statements header (plan §11).** The plan asked for a definitions-and-statements header to be committed before proving. This was not done, because the run had no repository writes. The independent result review compared every statement with the plan's §3 signatures instead and found no departure that changes A-1 to A-7 (`RESULT.md`, `RESULT-REVIEW.md`).
- **Departures 1 to 4 from the §3 signatures** are listed in `RESULT.md`. The review classified them: 1 to 3 are notational, and 4 adds two conjuncts that only strengthen control C-3.
- **Plan §7 files.**
  - The planned `LEAN-CHECK.txt` and `lake-manifest.snapshot.json` are not separate files. The `#print axioms` report and the full package revisions are in `BUILD.md`, which the delta review accepted.
  - `verification/lean-mathlib/lake-manifest.json` is not tracked in the repository, so `BUILD.md` cites the tracked pins `lean-toolchain` and `lakefile.toml` instead.
  - `EnergyInvTorus.lean`, `EnergyInvBridge.lean` and their controls belong to Module 2 and are absent.
- **Execution record.**
  - `EXECUTION-RECORD.txt` is the exact text sent, kept as plain text: it embeds the plan, so it repeats the plan's statement paragraphs, which the repository's duplicate-paragraph check rejects in Markdown files. The stored GitHub comment 7658185516 differs from it only by the removal of the four `!!` prefixes of the Lean matrix literals.
  - That difference was handled as an automated-write incident under §A.49 and resolved by owner decision.
  - This file, not the stored comment, is the authoritative text.
- **Redactions.**
  - In each of `RESULT-REVIEW.md` and `RESULT-REVIEW-2-DELTA.md`, one quoted word in a sentence stating that no local paths appear was replaced by "the local working-directory name". Nothing else changed.
  - The originals have SHA-256 `fee1d6d82ff3afafed78f49622121c9dea10b31e4bda77cd21b0df056229d65b` and `5d9360869ba2a707483380027a077db506626b68b56ee73ad4c49c7587a7e227`. Each differs from the landed copy only in that phrase. Both originals were delivered to the owner and are kept with the result's working records.
- **Reviewer's probe file.**
  - `RESULT-REVIEW.md` cites a probe (`review/Probe.lean`). It confirmed the definitions by `rfl` and printed the elaborated statements. It is not landed.
  - The accepted claims do not depend on it: the definitions and statements it checked are the text of `EnergyInvCore.lean` in this directory, and can be re-established by reading the module or by re-running `BUILD.md`'s recipe.
  - References to the probe, and to the review's local build directory, are provenance only (§A.42 item 8).
