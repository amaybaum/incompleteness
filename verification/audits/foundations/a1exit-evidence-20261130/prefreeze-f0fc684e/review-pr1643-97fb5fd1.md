# Independent review: PR #1643 — A1-EXIT trial workflow: build, check and upload papers/Juno.pdf

Reviewer: independent non-author agent, read-only. Head 97fb5fd19d49065f3480145efffed95e13671c00
(single parent feca0cd4368d8845ea9570f77844df19098b81d8 = H = main). Authority: owner decision B3 (a),
#1477 comment 7261486569 (not re-read by this reviewer; taken as stated in the brief).

## Verdict: ACCEPT (merge once required checks are green)

## 1. Narrow scope — PASS
- `git diff --stat H 97fb5fd1`: one file, `.github/workflows/a1exit-trial-verify.yml`, 6+/5-.
- Hunks: header comment "nine"->"ten"; build step name "nine"->"ten"; `Juno` inserted in the
  build.sh paper list, `papers/Juno.tex` in the TeX-equality `git diff` list, `papers/Juno.pdf` in the
  page-count loop, `${{ runner.temp }}/build/papers/Juno.pdf` in the upload list.
- Line-for-line the same shape as precedent 556cfb08 (Complexity: "eight"->"nine", same four lists,
  same 6+/5- footprint). Alphabetical placement (GR < Juno < Main) consistent with existing order.
- Nothing else changed.

## 2. Correctness — PASS
- At H: papers/Juno.md (b21036f2), papers/Juno.tex (b3e5ede3), papers/Juno.pdf (f8b9838d) exist.
- build.sh: named-paper mode loops `build_paper "$n"` over its arguments; `build_paper` requires
  `papers/<name>.md`, so `./build.sh Juno` is a valid target.
- Four lists consistent: 9 papers (Complexity Computation GR Juno Main Methodology SM Structure
  Substratum) in build/TeX/PDF/upload lists, plus the book in TeX, page-count and upload = ten PDFs,
  each in all places. `Juno` appears exactly 4 times in the file.
- YAML parses (PyYAML). Trigger: `workflow_dispatch` only (inputs trial_sha, plan_sha), unchanged;
  no diff line touches `on:`.
- No check removed or weakened: only additions to lists; `set -e`, `test ! -s tex-diff.txt`, the page
  regex and ALLOW_MISSING_GLYPHS '0' unchanged.

## 3. Need — PASS
- At plan head P = f1d878235c4d63e5f96eefbb1f40b473c7e100e6, ledger.json `base` = feca0cd4 (H) and
  `files` includes papers/Juno.md (splices D419, D427). The ledger at H does not list Juno.md, so it
  is newly ledgered by the §32 re-cut.
- Executing P's `preserve_check.tex_sources(ledger)` (isolated import of P's preserve_check.py on P's
  ledger) returns 10 entries: book FULL plus Complexity, Computation, GR, Juno, Main, Methodology, SM,
  Structure, Substratum. These match the workflow's ten PDFs exactly. `compare()` derives its PDF
  set from `tex_sources`, so without this PR Juno.pdf would be absent from the CI build passed to
  `--pdf-compare`.

## 4. Side effects — none blocking
- Outside verification/, only tools/ledger_coverage/adapters/a1_conformance.py and a1_controls.py
  name the workflow path; nothing at H names blob bca44ac0. Both adapters pin the workflow by
  reading its blob at a commit they are given (fixed constant M = 8e9b8334..., or `a.main` / `--main`,
  computed dynamically), never at the current head and never by a hardcoded hash. Changing the blob
  on main does not break them; a later execution measured against a new main will see it as the
  classified `trial-workflow` side change, as with the Complexity precedent (RT-X / RT-L design).
- verification/ hits are frozen records citing earlier dispatches at fixed commits; unaffected.
- No release-gate step, guard or census pins the workflow text.

## 5. CI (as observed 2026-11-29, not waited out)
- PR #1643: open, not draft, mergeable=true, mergeable_state=blocked (required checks pending).
- check-runs on 97fb5fd1: 26 total. Completed success: Lean kernel check and 15 Numerical-probe
  jobs; 1 skipped (`A42 exclusion (${{ matrix.part }})` matrix template row — normal). In progress:
  Mathlib bridge (required) and 9 probe jobs (A42 census01, A41 independent, A41 hulls, A42 witness,
  A41 production, core A, core B, A38 escape, A36 hierarchy). No failures.

## Notes (non-blocking)
- N1: P is not a descendant of H (merge-base 1c7eedc4); that is expected, since the workflow runs
  from main and executes P's checkers from a worktree of P. It does not affect this PR.
- N2: Merge is conditional on the required checks, per the authority; Mathlib bridge was still
  running at review time.
