# Execution record: A1 retirement

| Object | Id |
|---|---|
| Plan F | `f0fc684e19319f1ed8a725c84d2d7cc415f97fbd` |
| Base H | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| Tested head T1″ | `8c7a5baf8e99126207f3a36c4ba5174dc3cbbcdf` (tree `88605218609f8e2850afa80c6fc5603d2994ac41`) |
| Main at execution, M | `41aeeec3fe99c3ff7b90a3891bd77c8792a2064c` |
| Edit list | `edits.json` sha256 `fe3218f5f5493aa18bcfa1221b690947fb0f6a4587ca31544c22a65c5614eafc`, 477 records |
| Ledger | `ledger.json` sha256 `d3baa034851045696de5e5111ac8f3cd5fdf90c62abd4726caeb94238ec2f4e0`, 475 splices in 49 files |

The execution commit is a single-parent child of H. Its tree is the tree of T1″ with this directory added. The
outputs below were measured at T1″ (§25.2, "Evidence"). Every check was run with the checker bytes of F, pinned in
§32.10, in a disposable clone (§32.6). A verdict is the exit status of the check that computed it.

## Results of §11 at the tested head

| Item | Check | Exit | Output |
|---|---|---|---|
| 1 | established as owner decision X1–X2 item 1 states: items 14, 2 (iii) and 11 below, and the residual scan of `edits_check.py --commit H --simulate` | see those rows | |
| 1 | `edits_check.py --commit <T1″>`, retained | 1 | `edits_check-commit.txt` |
| 2 (i) | `ledger_check.py build` at H, then `item2i_check.py --plan F` | 0, 0 | `item2i-result.json`, `item2i-result.json.d-map.json` |
| 2 (i) | `edits_check.py --static` on the rebuilt map; exit status recorded only (§32.3 (i) (a)) | 1 | `edits_check-static.txt` |
| 2 (ii) | the classification of §32.3 (ii), with its eleven lexical false positives in `item2ii-lexical-false-positives.json` | reused | |
| 2 (iii) | `preserve_check.py --commit <T1″> --plan F`: 0 findings | 0 | `preserve_check-commit.json` |
| 3 | CI build of the ten ledgered PDFs on the pinned toolchain, run 46312190640 (page counts and median characters per page against H below) | 0 | `pdf-stats.json` |
| 4 | `tools/coverage_check.py` on T1″, with the seven fingerprints of §32.4 re-affirmed | 0 | `coverage_check.txt` |
| 5, 6, 8, 10 (docstring-only) | the register, infinity-assertion, mirror-parity and Lean docstring-only scans: clause (a) of `item2i_check.py` finds no element in any of them | 0 | `item2i-result.json` |
| 7 | the greps of §32.5 | reused | |
| 9 | census registry notes: the splices of `verification/lean-manuscript-census.json` are among those `preserve_check.py --commit` finds applied | 0 | `preserve_check-commit.json` |
| 10 | Lean kernel check, Mathlib bridge and every job of `verify.yml` on T1″, run 46312192635 | success | |
| 11 | `edits_check.py --repo-scan --final --commit <T1″>`: 0 unexplained lines | 0 | `edits_check-repo-scan-final.txt` |
| 12 | `edits_check.py --pins --commit H` (§32.4) | 0 | `edits_check-pins-H.txt` |
| 12 | `guards_check.py --mutants` | 0 | `guards_check-mutants.json` |
| 13 | SC-42 checker on a clean worktree of T1″: `--verbose`, `-O`, `-O --verbose`, `--self-test` and `-O --self-test`; the results equal the committed result file and the self-tests the committed controls | 0 | `sc42.json` |
| 14 | `preserve_check.py --commit <T1″> --plan F` | 0 | `preserve_check-commit.json` |
| 14 | `preserve_check.py --commit <T1″> --plan F --base M`, retained | 1 | `preserve_check-commit-base-M.json` |

The residual scan of `edits_check.py --commit H --simulate` (`edits_check-commit-H-simulate.txt`, exit 0) reports
477 records unique at H, residual pointer lines 6, each allowed as listed, 0 unscoped criterion-5 hits, 0 preservation
findings and 0 identifier findings.

**Record and splice mapping** (`record-splice-map.json`). Each of the 477 records of `edits.json` at F has the same id
as exactly one of the 475 splices of `ledger.json` at F, with the same file, the old bytes at the splice's span at H
hashing to the record's old text, and the same new text, except D032 and D039. Those two are the ledger's
`retained_unchanged` records: their old text equals their new text and they have no splice. No splice lacks a record.

**Simulated text** (`simulated-text.json`). The predicted tree of `guards_check.py --predict` at F and T1″ agree on
every ledgered file and on every file under `papers/` and `book/` except the ten ledgered PDFs, which T1″ carries
as built by run 46312190640. The in-memory application of the edit list to H equals T1″ in every edited file except
`verification/coverage/LEDGER.json`. There they differ only in the fingerprint fields of the seven entries of §32.4.

**Build** (`pdf-stats.json`). The build log of run 46312190640 reports every PDF built and no dropped glyph, and its
TeX equals the committed TeX (`tex_files_differing` empty).

| PDF | Pages at H | Pages at T1″ | Median characters per page at H | at T1″ |
|---|---|---|---|---|
| `papers/Complexity.pdf` | 31 | 31 | 2369 | 2369 |
| `papers/Computation.pdf` | 21 | 21 | 2822 | 2822 |
| `papers/GR.pdf` | 84 | 84 | 2972.5 | 2972.5 |
| `papers/Juno.pdf` | 17 | 17 | 2149 | 2149 |
| `papers/Main.pdf` | 109 | 109 | 3211 | 3239 |
| `papers/Methodology.pdf` | 53 | 53 | 3058 | 3058 |
| `papers/SM.pdf` | 149 | 149 | 2981 | 2986 |
| `papers/Structure.pdf` | 94 | 95 | 2788 | 2785 |
| `papers/Substratum.pdf` | 54 | 54 | 3111 | 3132 |
| `book/The-Incompleteness-of-Observation-FULL.pdf` | 490 | 491 | 2901.5 | 2905 |

## The two retained results and owner decision X1–X2

Owner `amaybaum`, 2026-11-30T02:47:53Z,
[#1477 comment 7267326066](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7267326066), quoted in
part:

> 1. §11 item 1 is established by "preserve_check --commit X --plan F", the "--simulate" residual scan and "--repo-scan --final --commit X".
> 2. §32.7 item 1's "--base M" check is applied to L. X remains subject to the original preservation check against H.

- `edits_check.py --commit <T1″>` exits 1, reporting 458 of 477 records "old string not unique (old=0)". Its
  `--commit` path tests only that each record's old text occurs exactly once, which is the condition before execution.
  The 19 records it does not report keep their old text in the executed tree: D032 and D039, whose old text equals
  their new text, and 17 whose old text is contained in their new text.
- `preserve_check.py --commit <T1″> --plan F --base M` exits 1 with the single finding
  ".github/workflows/a1exit-trial-verify.yml: unauthorized change in a file the ledger does not touch". H and M differ
  only in that file, which the ledger does not touch, and the 49 ledgered files are byte-identical at H and at M. The
  tested head is a child of H and carries H's copy of the file.

## Reused results

- **Item 2 (ii).** The non-author classification of the 477-record edit list (`edits.json` sha256 `fe3218f5…`),
  verdict PASS, in the consolidated final scientific review of `e5fa0b46` on `tools/a1-evidence-reviews-20261128` at
  `252e28e4754e5977c1c06a0d1ccfa63e946eec46` (`evidence/reviews-20261128/scientific-final-e5fa0b46/review.md`), with
  the eleven lexical false positives of `item2ii-lexical-false-positives.json` (§32.3 (ii)). It applies here because
  F carries the same edit list and the same ledger, and the edit list determines the files under `papers/` and
  `book/` of T1″ apart from the ten PDFs.
- **Item 7.** The rule-1 result of the §32.5 greps (4 ledger false positives, the count grep 0 hits, the pattern
  controls 8 of 8) on the tree `guards_check.py --predict` builds at the candidate plan head `f1d87823`, recorded
  outside this directory (§31.12.17) in `evidence/reviews-20261128/prefreeze-f0fc684e/` at the same commit. It applies
  here because the 46 `papers/*.md` and `book/*.md` files of that tree are byte-identical to those of T1″.
- **Items 3 and 10.** The CI results of runs 46312190640 (`a1exit-trial-verify.yml`, trial T1″, plan F) and
  46312192635 (`verify.yml` on T1″), each judged with `preserve_check.py --verify-run`, `--expect-trial T1` and
  `--expect-verify` of F: RUN VALID, and the expectation of §31.12.13 met.
