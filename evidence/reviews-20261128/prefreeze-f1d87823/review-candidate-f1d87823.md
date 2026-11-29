# Pre-freeze independent review of the candidate plan head (§31.12.18 item 10, workstream 3)

Reviewer: independent and non-author; I also reviewed Q14 and Q15. Date: 2026-11-29.

The review was read-only: no push, commit, PR, comment, CI or GitHub write, and nothing deleted. I did not read
`SP/wr-q14`, `SP/pfg-1` or `SP/pfg-2`. Python ran as `python3 -I -B`. Objects were read with `git show` and `git
cat-file`, and owner records with `gh api`.

## Binding

| Object | Value |
|---|---|
| P_c | `f1d878235c4d63e5f96eefbb1f40b473c7e100e6`, tree `b9321e29b0cc4f189655cf14e6d1f512aac7475c` (verified) |
| Chain | P_c → `d37a30f2ada0741144d97480262e02d3219f5e2c` → P `4c79be642ca631573f06b444903be75ec4f5e2b6`. Each commit has a single parent. P is the head of `origin/research/a1exit-deletion-20261121`, confirmed by `gh api` |
| Source | `e5fa0b4648997e8fbacc0459c352f4d82721479d`, `…/a1exit-amendment-prep-20261128/g1/` |
| Authorities | G2, #1477 comment 7260950571 (`amaybaum`, 2026-11-29T19:01:53Z), and PFD, #1477 comment 7260996370 (19:05:15Z), both read in full. G2's source, `g2-assessment-e5fa0b46.md` at `7776f3b5`, has sha256 `321be628…` as stated |
| Branch name | The local branch `cand-F-20261129` is not among this repository's refs. I reviewed P_c by its full id |

## Verdict: REJECT for this exact head (two blocking findings, B1 and B2)

Everything the coordinator asked me to measure passes. Two record-completeness defects remain, and the freeze would
make both permanent. Each needs one owner ruling or one mechanical change before F, and neither reopens a scientific
finding.

If the owner rules "keep as is" on both, the head is acceptable with nits, and nothing else in this review blocks.

## 1. Faithfulness

- **PREREG.md.** I applied e5fa0b46's `g1/PREREG-s32.diff` to P's PREREG.md in code (`scripts/apply_prereg.py`):
  - one hunk, `@@ -7569,3 +7569,907 @@`, with 3 context lines and 904 `+` lines;
  - the context equals P's lines 7569–7571, which are P's last lines;
  - there are no `-` lines, so the change is append-only;
  - the result is **byte-identical** to PREREG.md at P_c (sha256 `2ec24474…`);
  - P's PREREG.md is a byte prefix of P_c's;
  - the appended block equals `S32-PROPOSED.md` at e5fa0b46 less its 7-line DRAFT header.
- **Other files.** Each equals its e5fa0b46 source blob for blob (`git ls-tree`):

  | File | Blob |
  |---|---|
  | edits.json | `911bab3b` |
  | ledger.json | `5be65e92` |
  | stale-edit-records.json | `d5bcaba6` |
  | edits_check.py | `7acb81fd` |
  | guards_check.py | `d25b3bda` |
  | item2i_check.py | `fc2707c7` |
  | preserve_check.py | `88cf1ccf` |

  `t0_jobs_44939798305.json` is unchanged from P (blob `f62d01bf`).
- **§32.10 pins**, read from P_c's own PREREG.md, the last `Record pins` subsection (line 8457). All 8 files match their
  pins:

  | File | Pin |
  |---|---|
  | edits.json | `fe3218f5…` |
  | ledger.json | `d3baa034…` |
  | edits_check.py | `1a8cd875…` |
  | guards_check.py | `19385cf7…` |
  | preserve_check.py | `0764a0bc…` |
  | t0_jobs | `8c5edab3…` |
  | item2i_check.py | `e5f99ef6…` |
  | stale-edit-records.json | `1afb334a…` |

  The edits.json and ledger.json pins equal those G2 binds.
- **Content cross-check against my Q14/Q15 work.** P_c's edits.json has 477 records, `drafting_base` feca0cd4,
  `previous_base` 53c6601a and empty `retired_ids`. It matches my rebuilt Q15 list in order and in every field except
  two `reason` fields:
  - D443 carries N3, the concatenated Q7+Q14 reason;
  - D487 carries Q15-N1, "ch02:22 (24 in X)".

  `old`, `new` and `part` are identical, so my Q14/Q15 mechanical results carry over. ledger.json has 475 splices,
  49 files and 2 retained.

## 2. Scope

- `git diff --raw --no-abbrev P P_c` touches only `verification/audits/foundations/a1exit-deletion-20261121/`. Every
  mode is 100644. The only additions are `item2i_check.py` and `stale-edit-records.json`.
- **Signatures.** Both commits are signed with ssh-ed25519, namespace `git`, sha512. I verified both signatures
  cryptographically over the commit payload (`scripts/sshsig.py`, Python `cryptography`, because no `ssh-keygen` is
  installed): both VALID. The key is SHA256:32dP45eSMmVSt/G/CGvcxl/P+MO3Nwj9xeTh/GSA2wc, the same key that signs P,
  aea163d3 and 9ba8ef10.
- **Messages.** Both are accurate as to what was done: the byte identity, the 477 records, the bases, 475/49/2, the
  two added files, and "every earlier section of PREREG.md unchanged". d37a30f2's "a blank line and §32 … from its
  line 9" is exact. "§32 as drafted and reviewed" is true of the bytes, but see B1.
- **Shape.** The shape follows §32 "Order" (line 7626) and the §31 precedent:
  - aea163d3 changed PREREG.md only (+342), and d37a30f2 changes PREREG.md only (+904);
  - 9ba8ef10 changed edits, ledger and the checkers, and f1d87823 does the same and adds the two new files.

  One difference is expected: §31's pins entered PREREG in the apply commit, while §32's pins are part of §32 itself,
  as "Order" states.

## 3. Completeness against §32's own text

- **Every path §32 cites "at F" or as "F's …" resolves at P_c:**
  - the frozen `a1exit-ledger-20261120/sitemap.json`, blob `297ce472`, the same at P;
  - F's `edits.json` and F's `stale-edit-records.json`;
  - the checkers at F, extracted with the record directory (§32.6 rule 2);
  - `preserve_check.py --plan F`.
- **Other file names.** Outside the DRAFT notes (see B1), every file name §32 cites resolves in one of three ways:
  - in the record directory or the repository at P_c;
  - as `rows.json` at H;
  - as an evidence-branch file traced in §32.8.

  The one exception is `item2ii-lexical-false-positives.json` (B2).

## 4. Integrity

- **Added-line scan.** I scanned all 4,633 added lines of P..P_c. Every category returned 0: local paths,
  "scratchpad", e-mail addresses, model ids, session URLs, CR, invisible or bidi characters, other control characters
  and tabs. The commit messages contain e-mail and model names only in their `Co-Authored-By` trailers.
- **§32.8 spot-check.** I checked 11 cited digests at their cited commits and all match:
  - hslope `sites.tsv`;
  - adjudication `review.md` and `review-s1-list.md`;
  - the q7 and q8 reviews;
  - the silence sweep;
  - the q10–q11 combined review;
  - delta-final-47ab8c0d;
  - item2ii-47ab8c0d `review.md`;
  - the N1 spec;
  - q14-review.

  The `records/a1-retirement-preservation-20261124` branch exists (`27370bb3`). The rows I sampled are classified.
  The untraced references are those of B1 and B2.

## Findings

**B1 (blocking pending an owner ruling): §32 at P_c keeps 13 bracketed `[DRAFT: …]` notes, against the reviewed
draft's own rule.**

- **The rule.** The header of `S32-PROPOSED.md` (line 5 at e5fa0b46; present since c20f1fb4) says: "Notes in brackets
  marked DRAFT are removed, and values marked PENDING are filled, at the plan commit." There is no PENDING left. All 13
  DRAFT notes remain, at PREREG.md lines 7726, 7760, 7791, 7821, 7869, 7895, 7927, 7955, 7979, 8012, 8051, 8079 and
  8111. P's §1–§31 contain none.
- **Why it matters.**
  - The notes cite 21 prep-branch files by bare name: `q2`…`q15` `-edit-records.json` and `-trace.md`. None exists in
    F's tree, none is traced in §32.8 (§A.42 item 8), and nothing in the plan lands them on `main`.
  - The last note (line 8111) promises "The plan commit lists each splice here, as §31.2 did." P_c does not do this.
    §31.2 at aea163d3 carried a 60-row splice table. §32.2 carries only the decision tables (73 D-rows), not the 475
    splices.
  - A frozen preregistration would then label part of its own text as draft, and make claims about "the plan commit"
    that the plan commit does not meet.
- **What it does not affect.** No checker reads these notes: `item2i_check.py` and `preserve_check.py` read only the
  pin table. The bytes the notes describe are in F's edits.json, so the q*-records references are provenance.
- **The cause.** The writer chose byte identity with `PREREG-s32.diff`, and this review's item 1 tests that identity.
  The draft's rule, however, requires the diff less the DRAFT notes.
- **Owner ruling needed, (a) or (b):**
  - **(a)** Re-cut d37a30f2 so that §32 is the diff with exactly the 13 `[DRAFT: …]` blocks deleted. This is mechanical
    and checkable. The P_c/F chain changes, so the item 9 diagnostic and the ref naming follow the new head.
  - **(b)** Rule that the notes stay as record text. Then they need §32.8 rows, which change §32's bytes, or an owner
    note that their prep-branch references are provenance only. The line-8111 promise stays unmet.

  (a) is the minimal, rule-following option.

**B2 (blocking pending an owner ruling): `item2ii-lexical-false-positives.json` is cited at F but is not at F.**

- **The reference.** §32.3 item 2 (ii) (PREREG line 8276, not inside a DRAFT note) says the eleven lexical false
  positives "are recorded individually, each with its location in X, its text, its matching pattern and its reason,
  in `item2ii-lexical-false-positives.json`". §32 names record files by bare name, and the file is not in F's record
  directory. It exists only on the prep branch (e5fa0b46 `g1/`, blob `f4aa27c2`), and it is unpinned.
- **Why §32.8 does not cover it.** §32.8 attaches "the eleven lexical false positives of
  `item2ii-lexical-false-positives.json`" to the 47ab8c0d classification on the evidence branch. That file is not the
  same record: the cases 4 and 9 wording corrections were made in the prep-branch file after that classification.
- **Effect at F.** The final-candidate item 2 (ii) run uses the file. At F the reference dangles, and no §A.42 item 8
  row gives its location or says when it lands.
- **Answer to the coordinator's question.** §32 does not state that the record directory carries the file, so its
  absence is not a breach of an explicit carriage rule. It is, however, a dangling reference that the freeze makes
  permanent.
- **Minimal remedy.** Carry the file byte-identical from e5fa0b46 `g1/` into the record directory in the apply commit,
  unpinned like the other unpinned g1 files. PREREG.md does not change.
- **Alternative.** The owner rules that the prep branch's copy is the cited record, and that it lands on `main` no
  later than the records. That is non-blocking for F but leaves the reference untraced in §32.8.

**Nits (non-blocking):**

- **N1.** `cand-F-20261129` is not a ref in this repository. The objects are present, so the review binds by id.
- **N2.** d37a30f2's message says "§32 as drafted and reviewed". If B1 is resolved under (a), it should say "less its
  DRAFT notes, as the draft's header prescribes".

## Files in `SP/rv-q14/pfr/`

- `review.md` (this file).
- The owner records, `owner-7260950571.txt` and `owner-7260996370.txt`.
- `PREREG-P.md`, `PREREG-Pc.md` and `s32.md`.
- `edits-Pc.json`, `ledger-Pc.json` and `added.txt`.
- The signature extracts.
- `scripts/apply_prereg.py` and `scripts/sshsig.py`.
