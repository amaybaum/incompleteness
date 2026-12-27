# Pre-freeze independent review of the corrected candidate plan head (§31.12.18 item 10, workstream 3 re-run)

Reviewer: independent, non-author; the same reviewer as for f1d87823. Date: 2026-11-29.

Read-only: no push, commit, PR, comment, CI or GitHub write, and nothing deleted. I did not read `SP/wr-q14` or
`SP/pfg-*`. Python ran as `python3 -I -B`.

## Binding

| Object | Value |
|---|---|
| P_c2 | `f0fc684e19319f1ed8a725c84d2d7cc415f97fbd`, tree `6e47f2ec25f90781991e79d094b13337402af188` (verified) |
| Chain | P_c2 → `ee6ae7fbae7373a33570b2534a4c0f79f8e1fa06` (PREREG) → P `4c79be642ca631573f06b444903be75ec4f5e2b6`. Each commit has a single parent |
| Authority | Owner decision B1–B3, #1477 comment 7261486569 (`amaybaum`, 2026-11-29T19:42:06Z), read in full. "B1 (a), B2 as proposed and B3 (a)" |
| W | `41aeeec3fe99c3ff7b90a3891bd77c8792a2064c`, merge of #1643 |
| Reused | My review of f1d87823 (`pfr/review.md`), for every byte left unchanged |

## Verdict: ACCEPT-WITH-NITS. Nothing blocks the freeze.

B1, B2 and B3 are applied exactly as the owner decided. Nothing else changed relative to f1d87823. The nits below are
informational and need no change to the candidate.

## 1. B1

- **Exact reconstruction.** I rebuilt PREREG.md at P_c2 from PREREG.md at f1d87823 in code (`scripts/b1.py` plus an
  inline check):
  - delete each of the 13 `[DRAFT: …]` blocks together with the blank line after it;
  - replace the §32.1 Trials text (item 3).

  The result is byte-identical to P_c2's PREREG.md. Deleting each block with the blank line before it gives the same
  bytes. The unified diff after the deletions has exactly one hunk: the Trials bullet.
- **No markers remain.** `[DRAFT` and `PENDING` each occur 0 times in PREREG.md, and 0 times in the added lines of
  P..P_c2.
- **No content added**, apart from the B3 bullet. P's PREREG.md remains a byte prefix of P_c2's, so no earlier section
  changed. §32 has no triple blank lines and no paragraphs merged.
- **No dangling references.**
  - No sentence left in §32 depends on a removed note. I searched for "measurement", "measured", "as above", "below",
    "companion record", "plan commit", "drift" and the class-count phrasing.
  - Every remaining "below" or "above" refers to text that is still present: the **added** class, the stated `new`
    values, Item 2 (i) and the pin table.
  - The note's promise "The plan commit lists each splice here, as §31.2 did" is gone together with the note.
- **Completeness of §32.2 without the per-decision class counts.**
  - Those counts were drafting measurements of intermediate lists, which the later lists superseded.
  - The body keeps the normative content: the five class definitions, the membership of the re-cut and added classes,
    and the edit-list and ledger totals stated after each decision ("grows from … to …").
  - It also keeps the preregistered procedure: `preserve_check.py --reconcile 4c79be64` at H; its structured result is
    kept; "every drift entry it lists is matched to its class above; an entry that no class explains stops the
    amendment".
  - The procedure decides the class of every splice and can be reproduced from F. The removed counts are not a rule
    and decide nothing.
  - §32.2 is therefore complete. Restoring the counts would be "additional plan content", which B1 rules out.

## 2. B2

- **The file.** `item2ii-lexical-false-positives.json` at P_c2:
  - has blob `f4aa27c2257b6a73ea8eb035858b7a241269a8fb` and mode 100644, the same as `e5fa0b46:…/g1/`;
  - is valid JSON, with the keys `schema`, `authority`, `rule`, `source`, `X` and `patterns_source`;
  - is not in the §32.10 table.
- **The reference resolves.** §32.3 item 2 (ii) (PREREG lines 8276–8277 at f1d87823; same text at P_c2) names the file
  by bare name. Like the other bare-named record files, the name now resolves in F's record directory.
- **No contradiction with the pins.**
  - §32.10 pins eight named files, and its text speaks only of those.
  - `preserve_check.py --verify-pins` iterates over `PINNED` only.
  - The candidate-tree rule compares every record file in the plan byte for byte ("record file differs from the plan
    (or is missing)") and forbids extra files outside `execution/`. An unpinned plan record file is therefore allowed
    and checked by identity.
  - `item2i_check.py` reads only its three named pins.

## 3. B3

- **The bullet.** PREREG.md has exactly one other change: §32.1 Trials now reads "the workflow base W is the merge
  commit of #1643, `41aeeec3…` (owner decision B3, #1477 comment 7261486569), with blob `d57fbb07…` of
  `.github/workflows/a1exit-trial-verify.yml`; H is unchanged."
- **The ids, checked in the store:**
  - `41aeeec3` is a commit with parents `feca0cd4` and `97fb5fd1`, "Merge pull request #1643".
  - `gh api` shows #1643 merged into `main` at 2026-11-29T19:52:14Z with that merge sha.
  - `git diff --raw feca0cd4 41aeeec3` touches one file, `.github/workflows/a1exit-trial-verify.yml`, changing blob
    `bca44ac0` to `d57fbb07bd53449b3081c83517738e88f1381e2f`.
  - H is an ancestor of W.
  - The diff adds Juno to the build list, the TeX-equality list, the page-count loop and the upload list, and changes
    "nine" to "ten" in the comment and the step name.
  - The workflow is not a ledgered file (ledger `files` has 49 entries, none under `.github/`). §32.7's `--base M`
    therefore still holds once M contains W.
  - The merge is the one that B3's approval names, so it is within the O-4 clause of §32.1.
- **No other false statement.** No other §32 sentence now says anything false about W or the PDF count. §32 mentions
  W, the workflow, the blob and PDF counts only in the Trials bullet and in the step-1 table rows (#1590, #1613, which
  are "PDFs only" merges before H). The superseded text "blob `bca44ac0…` unchanged (that blob is also H's)" is gone.
  §31.12.7's W = 413b0bb8 and its "nine-PDF" description are part of the frozen §31 record, and §32.1 supersedes them
  under §32 "Order".
- **The `--workflow-base` default** (`preserve_check.py` line 657, `WORKFLOW_BASE = '413b0bb8…'`; line 1621) is **not
  a defect**:
  - §31.12.7 preregisters the check as `preserve_check.py --verify-run RESULT.json --workflow-base W --main REV`. That
    is, W is passed explicitly, and §32.1 now fixes W. §31.12.16 (line 7333) passes the same `--workflow-base` to the
    expectation check.
  - The default fails closed. `verify_run` requires the run's workflow blob to equal the blob at the given base. A
    trial dispatched under W runs blob `d57fbb07`, while 413b0bb8 carries `bca44ac0`, so an omitted argument yields
    `RUN VOID`, never a false `RUN VALID`.
  - Changing the default would change the pinned `preserve_check.py` (0764a0bc) and so require a re-pin, which nothing
    requires.
  - The self-test uses `WORKFLOW_BASE` only as an object that must exist in the store, and 413b0bb8 is present.
  - See N1.

## 4. Everything else, unchanged from f1d87823

- **Files and pins.** These blobs are identical at f1d87823 and P_c2, so all eight §32.10 pins still match:
  `edits.json`, `ledger.json`, `edits_check.py`, `guards_check.py`, `preserve_check.py`, `t0_jobs_44939798305.json`,
  `item2i_check.py` and `stale-edit-records.json`. The §32.10 table at P_c2 is unchanged.
- **Scope.** `git diff --raw P P_c2` touches only `verification/audits/foundations/a1exit-deletion-20261121/`. Every
  mode is 100644. The additions are `item2i_check.py`, `stale-edit-records.json` and
  `item2ii-lexical-false-positives.json`. Against f1d87823 the only differences are PREREG.md and the added JSON.
- **Signatures.** I verified both commits cryptographically (ssh-ed25519, namespace `git`, sha512): VALID, with the same
  key SHA256:32dP45eSMmVSt/G/CGvcxl/P+MO3Nwj9xeTh/GSA2wc as P and the earlier candidate.
- **Messages** are accurate: B1 says "each with the blank line after it", which matches the reconstruction, and B2 and
  B3 are described correctly. The shape follows §32 "Order": a PREREG-only commit, then the apply commit.
- **Added-line scan** of all 4,780 added lines of P..P_c2: 0 hits for local paths, "<workspace>", e-mail addresses
  (outside the trailers), model ids, session URLs, CR, invisible or control characters, tabs, `[DRAFT` and `PENDING`.

## Nits (none blocks the freeze, and none needs a change to the candidate)

- **N1 (operational).** When the T0″/T1″ runs are verified, pass `--workflow-base 41aeeec3fe99c3ff7b90a3891bd77c8792a2064c`
  explicitly, as §31.12.7 preregisters, to both `--verify-run` and the expectation check, and record the argument with
  the result. The checker's built-in default and help text ("the merge of #1543") name §31's base. They fail closed,
  but they are not §32's base.
- **N2 (informational, pre-existing, in the pinned checker).** The self-test mutant at `preserve_check.py:1152` is
  labelled "MT-tex-untouched (papers/Juno.tex, whose source is not ledgered)", but D419 and D427 make `papers/Juno.md`
  ledgered. The mutant still fails as intended: the finding for a hand-edited ledgered TeX also names `papers/Juno.tex`,
  which is the substring the mutant expects. Only the label is stale. Changing it would mean re-pinning a checker.
- **N3 (for the trials).** The trial trees must carry `item2ii-lexical-false-positives.json` byte-identical, because the
  candidate-tree rule requires every plan record file. The T0″ run checks this.

## Files in `SP/rv-q14/pfr2/`

- `review.md` (this file).
- `owner-7261486569.txt`.
- `PREREG-c1.md`, `PREREG-c2.md` and `s32.md`.
- `preserve_check.py` (the P_c2 copy, as read).
- `added.txt`.
- `scripts/b1.py`.
