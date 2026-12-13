# Result review: ENERGY-INV algebraic core, Lean Module 1 (#873, Workstream B)

Independent non-author result review (plan §11, "After proving"). Reviewer did not write the module, BUILD.md or RESULT.md.

**Verdict: REVISE (one blocking finding, text only, in BUILD.md).** The kernel result is accepted as it stands: no change to `EnergyInvCore.lean` or to the outcome label PARTIAL-M1 is required. Re-review is limited to the BUILD.md correction.

## Inputs (SHA-256 verified)

| File | SHA-256 | Match |
|---|---|---|
| PLAN.md | `786029fd13ff9ec8bd1e25b447e820560490ba367e96932cd889cee94f5711c3` | yes |
| EnergyInvCore.lean | `d0fd5972d00eb64c840071dc49685dda91247efcdefc37922fd97b017abe72d0` | yes |
| BUILD.md | `b58f044cfcbc70731abf23ce159fa80bcac8369e89f0d0f819e4b536c7d6d671` | yes |
| RESULT.md | `cbd38b977d4ee369207fd7341a637b9090b9c08ea15cbb342b63f7a74ea5dd56` | yes |

## Blocking finding

**B-1. BUILD.md cites a file that does not exist at the cited commit.** BUILD.md says the Mathlib and dependency revisions are those "of `verification/lean-mathlib/lake-manifest.json` at the source commit `9cf23044…`". That file is gitignored (`.gitignore:10`) and is in neither `9cf23044` nor current `origin/main`; `git show <commit>:verification/lean-mathlib/lake-manifest.json` fails for both. What `main` pins is `verification/lean-mathlib/lean-toolchain` (`leanprover/lean4:v4.33.0`) and `lakefile.toml` (`mathlib`, `rev = "v4.33.0"`). The toolchain actually used is consistent with that pin: the prebuilt Mathlib checkout is at `db584cd6d46c92f209a44c0f1c829460d327499d`, which carries tag `v4.33.0`, and its manifest's nine `name`/`rev` pairs equal those of the local untracked manifest. Only the record's citation is wrong, but a landed record must not cite an object that does not exist at that commit (§A.42 items 1 and 3).
*Fix:* restate the pin as `lean-toolchain` and `lakefile.toml` (`rev = "v4.33.0"`) on `main` at the source commit; state that the tag resolved to Mathlib `db584cd6…`; and either list the nine resolved dependency revisions in BUILD.md or add the plan §7 file `lake-manifest.snapshot.json`, with its digest.

## Nits (non-blocking)

1. **RESULT.md, "Kernel-checked" paragraph.** "For m < n and κ ≠ 0, F̂ⁿκ ≠ xʸF̂ᵐκ" follows a sentence covering both domains, but A-7 is proved only over `ZMod q` with α a unit. Say "Over `ZMod q` with α a unit, for m < n …".
2. **RESULT.md, departures.** "None changes a hypothesis or conclusion" is not exact for departure 4: C-3's conclusion gains two conjuncts. It is a strengthening of a control, which is harmless. Say so.
3. **C-8 script sentence.** RESULT.md and BUILD.md report `checks/c8_check.py` "from the plan folder". Plan §7 does not land `checks/`, so after landing this is an off-`main` reference supporting a stated PASS (§A.42 item 8). C-8 is Module 2 material. Either land the script with the plan or drop the sentence.
4. **Plan §7 file set.** `LEAN-CHECK.txt` is absent. Its content, the axiom report, is in BUILD.md, which is adequate if the plan's file list is updated at landing. See B-1 for the manifest snapshot.
5. **C-2** asserts the relation for every κ but exhibits no nonzero κ. Over any nontrivial K one exists (for example `![1, 0]`), so the control is not vacuous. An explicit witness conjunct would make it self-contained.
6. **§11 header step skipped** (RESULT departure 5). This is harmless here, because no departure changes a definition, hypothesis or conclusion of A-1 to A-7 (below), and this review covers them. Record it as a procedural deviation, not as compliance.

## What was checked

- **Build.** The module was recompiled read-only with the pinned Lean 4.33.0 (`d8b18978…`) and the shared prebuilt packages. Exit 0, no errors, no warnings, 7.2 s. The 11 `#print axioms` lines match BUILD.md verbatim: `propext`, `Classical.choice` and `Quot.sound` only.
- **Source scan.** There is no `sorry`, `admit`, `axiom`, `native_decide`, `set_option`, `implemented_by`, `extern`, `unsafe`, `opaque`, attribute, macro, elab or `#eval`. `decide` appears only on `Fin 2` index inequalities (lines 332–333) and on closed `ZMod 6` facts in C-3.
- **Imports.** The module imports Mathlib only: 11 targeted modules and no OI import.
- **Definitions.** Each was confirmed by `rfl` in `review/Probe.lean`:
  - `mono y = AddMonoidAlgebra.single y 1` and `e j = Pi.single j 1`; `e 0 = ![1,0]` and `e 1 = ![0,1]` by `decide`;
  - `axisA α = ∑ j, (single (e j) α + single (-e j) α)` and `Fhat α = !![0,-1;1,axisA α]`, with `F̂ *ᵥ ![a,b] = ![-b, a + A b]` proved;
  - `c • κ` is componentwise multiplication;
  - `coeff` is faithful.

  The signs and `e j` match plan §2.
- **A-1 to A-7 and A-5p.** The elaborated statements (`#check`) were compared with plan §3 term by term. The hypotheses are identical: `IsDomain`, `2 ≤ d`, `α ≠ 0` or `IsUnit α`, `1 ≤ n`, `NeZero q`, `Fact p.Prime`, `m < n` and `κ ≠ 0`. The conclusions are identical. No item has an extra hypothesis or a weakened conclusion. The hypotheses are jointly satisfiable, shown by an instance over ℚ with d = 2, α = 1 and n = 1.
  - Departure 1 (`trace.coeff`) is spelling only, since `coeff` is faithful.
  - Departure 2 (`mono (K := …)`) is the same term.
  - Departure 3 (α implicit in A-5) does not change the statement, because α is determined by `hα`.
  - The A-6 proof writes κ′ = k·λ with q = p·k and reduces λ mod p. This is equivalent to the plan's θ⁻¹ route.
- **Controls.** Each matches plan §8. C-1 is κ = (1, −x) at d = 1 with α = 1. C-2 is F̂⁴ = 1 at α = 0. C-3 is κ = (3, 0) over `ZMod 6` with α = 2 and d = 2. In C-3, `mono 0 = 1`, and the added `2 ≠ 0 ∧ ¬IsUnit 2` makes the control self-certifying. Mutation probes confirmed that the controlled properties bite:
  - the C-1 pattern at d = 2 is not an eigen-pattern, by A-5;
  - the C-3 pattern with the unit α = 1 in `ZMod 6` fails the relation, by A-6;
  - `ZMod 6` is not a domain.
- **RESULT.md.** No claim exceeds the kernel, apart from nit 1. Paper items, including Module 2, D1, Lemma C, D1′, Lemma P and E-a to E-g, are kept as paper. The physical-scope caveat and the consistency-axis statement are present. The outcome label PARTIAL-M1 is correct under plan §9.
- **Register.** There is no local path, the local working-directory name, e-mail address or model name in the `.lean` file, RESULT.md or BUILD.md.
- **Overlap.** The module does not formalize C-ENV Prop. 4.1, its Cor. 1.2 or any rank-one submodule statement. It contains no C-ENV, rank or submodule content.

## Not checked

- Module 2 and C-4 to C-8, which were not authorized.
- The `lake env lean` form of the recipe.
- A build of Mathlib from source.
- A rerun of `c8_check.py`.
- The paper record's own D2 and D4 derivations, beyond comparing them with the plan signatures.
- Whether the owner's G-QL deferral covers Module 1 (owner question (a)).

Lean time used by this review: about 14 s, in three invocations: the recompile, an olean copy in `review/build/`, and `review/Probe.lean`.
