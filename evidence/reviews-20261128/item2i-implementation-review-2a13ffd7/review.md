# Independent review of the production evaluator `item2i_check.py` (owner decision Q6)

**Reviewer.** A session that did not write `item2i_check.py`, the N1 specification or any of its reviews. It did not
read `SP/wr-n1/` or the targeted reviewer's `scripts/`. The work was read-only toward the repository: no push, commit,
PR, comment, CI run or GitHub write, and nothing was deleted. All runs were made in one disposable clone,
`SP/rv-impl/clone` (`git init`, an alternates file to `<repository clone>/.git/objects`, a copy of its shallow
file, sparse checkout of `papers`, `book`, `verification/audits/foundations`, `gc.auto 0`). Python ran with `-I -B`.
Lowest free disk seen: 1204 MB.

**Authority.** Owner decision Q6, #1477 comment 7252791074 (`amaybaum`, 2026-11-29T07:57:06Z): "Independently review
the production implementation, reproducing all 14 control runs against it", and "The implementation must introduce no
discretionary exceptions or changes to the existing accepted checkers." Two coordinator relays of owner instructions,
received during the review, are applied: the three-class ruling of §1, and the two-direction equivalence of §0.

**Bound to.**
- Candidate: `research/a1exit-amendment-prep-20261128` at `2a13ffd70f12d0b36b28db16729b241a27383f78`, `g1/`.
- `checkers/item2i_check.py`: sha256 `77d61b16dd8e44d861fc5777f889acaa3042a9ab7de64a20fc52b0af136cfc34` (measured).
- Specification: `tools/a1-evidence-reviews-20261128` at `d280fa4a563e4eb8cec6441bc5a3a8bb6be61bb8`,
  `evidence/reviews-20261128/n1-targeted-review-4574b621/revised-spec.md`, sha256
  `d7a636aba3b76a74aaa6977a9855df8d9ec4be4879e0994b0c93891a3d0b6a99` (measured).
- H = `feca0cd4368d8845ea9570f77844df19098b81d8`; P = `4c79be642ca631573f06b444903be75ec4f5e2b6`; ledger pin
  `e837e3dbaa605efc867a213f3345cee14c36d8f5`.

## Verdict: REJECT (these exact bytes); one correction, then a re-review limited to it

- One deviation (C-1): the unmapped-key encoding −(10⁹+h) lets a ptr edit whose declared site carries that integer
  cover an unmapped ptr site. The text makes the key (f, H, h) uncoverable. Reviewer control X-negkey: the text
  requires exit 1, the evaluator exits 0. The deviation does not change the result at the real F (H has no unmapped
  ptr site, and the pinned `edits.json` has no non-positive site line), but it is an exemption in the deciding tool,
  so the bytes cannot be pinned as they are. The exact change is in §1.
- All 14 control runs give their expected exit status for their intended reason (§3). So do the author's m1–m8 and
  both added permitted-candidate controls.
- The checkers are byte-identical to their pins and unchanged since 4574b621. The evaluator changes no checker, and
  its use of `edits_check` cannot affect other callers (§2).
- The pins are full sha256 values of the committed bytes. `PREREG-s32.diff` is append-only (§4).
- The three commits touch only what they state (§5).
- Nits N-1 to N-3 are in §1 and §5. Observation O-A, which needs the owner's attention but no change, is in §0.

## 0. Equivalence in both directions (owner requirement)

**Direction 1: the evaluator accepts nothing the text prohibits. Not held, because of C-1.** Evidence:
- Every prohibited control fails, each for its own clause: R1, R2, R4, R7, X-anchor, X-drop205, X-newptr, m1–m8, and
  X-unmapped (an unmapped ptr site with no edit, which fails as the text requires).
- The exception is X-negkey. It is X-unmapped plus one ptr edit (`part` 2, `mirror_of` null, `old` unique at H) whose
  `site` is `papers/Main.md:-1000000337`. The text requires a FAIL; the evaluator exits 0.
- With C-1 applied, every prohibited control fails, by construction of the change: every unmapped key yields a (d)
  failure, as it does under the text.
- No other accepting path was found. Every reading in §1 is class (1) or (2), or class (3) only in a direction that
  rejects.

**Direction 2: the evaluator rejects nothing the text permits. Held.** Evidence: these controls are permitted by the
text, and each exits 0.
- E432/R3/R8, the real candidate: byte-identical results, `4eed755a…`.
- DPOS, a benign renumbering: three blank lines at the top of Main. 14 listed (5 c1, 9 e); the same 2 (d) admissions.
- P-nonsite, a benign wording change on the non-site line GR:22.
- E427, the 427-record set: its 379 result entries equal E432's.
- R5 and R6, the paraphrase controls, which the text permits for item 2 (i).

The class-(3) readings of §1 cannot fail a candidate the text permits: each is unreachable with the fixed inputs H,
rows.json at H, the frozen map and the pinned stale file.

**O-A (owner's attention; no evaluator change).** A second renumbering control, P-FULLshift, inserts two blank lines
at the top of FULL. It exits 1:
- `d D113: mirror line FULL:638 is not a ptr site of the map`;
- the same finding for D155 at FULL:1330.

This is the text's verdict, not an implementation error. The X-02 `new_site_rules` read list keys FULL:638 and
FULL:1330 as pin lines. Shifted to H 640 and H 1332, those sites become "unclassified new site", listed under (e) and
covered by the D113 and D155 spans. Their pin lines are then not ptr in the map of (b)–(c): (c) restores codes only for
anchor-mismatch sites. `sitemap_check`'s mirror finding is not the one admissible form. So the adopted text is not
renumbering-robust for ptr sites classified through a read list. This cannot arise at the fixed H, where the read
keys equal the H lines, so the final candidate is unaffected. Changing the evaluator to accept P-FULLshift would be
an unauthorized exemption, so none is proposed. It is recorded for the owner as a limit of the text's
renumbering-robustness claim.

## 1. Specification conformance (text ↔ code), and the three-class ruling

Classes: (1) a requirement the text explicitly establishes; (2) an implementation choice preserving the text's exact
semantics; (3) an additional acceptance condition changing them.

**Map, text → code.**

| Clause | Code | Conforms |
|---|---|---|
| Inputs, each by `git show` (M from the working tree) | `load` (186–204) | yes |
| L_f, maps back, unmapped, counterparts, corresponds | `L`, `maps_back`, `unmapped`, `counterparts`, `corresponds`. Absent at the pin or at H gives `{}` | yes |
| carries; pointer pattern `PTR` or `\bA1\b` | `in`; `pointer` | yes |
| located once; span | `span`: `count == 1`, first to last character line | yes |
| (a) the four functions, every element a finding; `drafting_base` ≠ H fails; reader at `drafting_base`; `--static` exit recorded, output discarded | `clause_a` (all four lists of `static_new`) | yes |
| (b) re-key; no line fails; ≥2 on one pin line each fail; ptr pin lines | `clause_b` | yes, except the encoding: C-1 |
| (c) override key form | `OVERRIDE_KEY` `^([^:]+):([1-9][0-9]*)$` | yes |
| (c) step 1 | `mismatch`: lines carrying A; one line that corresponds to p, so it keeps its code (restores ptr); else fail if ptr, listed if not; no frozen site fails | yes, plus the class-(3) item for a non-string anchor |
| (c) step 2, three p0_id branches | `mismatch`, step-2 part | yes |
| (c) step 3, two cases, three fail conditions, else listed | `step3_applies`, `step3` | yes (scope ruled below) |
| (d) map of (b)–(c), `read_pin`, `read_base`; each finding fails except the admissible form, with three conditions and six sub-conditions, unique r, r named | `clause_d`, `admit_d` | yes (C-1 aside) |
| (e) | `clause_e` | yes |
| Exit 0 exactly when (a)–(e) hold | `main`: 0 iff no `fail` entry. 1 for a failure. 2 for an incomplete run (any exception) | yes |
| No count in any clause | no expected count in the code. "Exactly one" is tested as uniqueness | yes |

**Map back, code → text.** Every branch of the code maps to a clause above, except these:
- the five `input` preconditions;
- the d-map file written beside the result;
- the per-site and per-clause exception catches that fail closed;
- the extra fail-closed presuppositions ruled below.

**Rulings.**

| Item | Class | Can it fail a candidate the text passes? | Disposition |
|---|---|---|---|
| D404–D409 never admissible | (1) | n/a | Required. The sub-condition "the record with its id in P's `edits.json` has kind ptr" cannot hold without such a record. P has D001–D401 only. D404–D409 are O13 count-removal records (`src` O13). |
| "occurs exactly once … on line p", read as the single occurrence lying wholly on line p (`span == (p, p)`) | (2) | No. A string spanning lines is not on line p. No stale record's `old_P` or `new_P` contains a newline (checked), and the file is pinned. | Accept. |
| Unmapped key −(10⁹+h) | (3), permissive | It cannot fail a permitted candidate. It can **pass a prohibited one** (X-negkey). The text's (f, H, h) is uncoverable. `sitemap_check` puts `int(l)` of every non-mirror ptr edit's declared site into `have` with no line check when `part` ≠ 1, so a site line −(10⁹+h) covers the key. | **C-1, correction before pinning** (exact change below). |
| Step 3 applied to every `p0_id` `new` site whose reason is not "unclassified new site" | (2) | No. `ledger_check.assign` gives such a site a non-unclassified reason only through an override (step 3's first case, or a mismatch, handled first) or through a rule with `key in r.get('read', [key])`. All three `new_site_rules` at H have `read` lists (X-20 3, X-02 7, X-02 1), and rows.json is read at the fixed H. So the scope equals "through a read list". | Accept. |
| M-pin precondition (`pin == e837e3db`) | (2) | No. The text states M's `pin` is e837e3db. M's pin is copied from rows.json at H, whose `pin` is e837e3db. | Accept. |
| M-digest precondition (M's `manuscript_digest` equals papers/*.md then book/*.md of H, in name order) | (2) | No. It enforces the text's "built in a clone at H". The recipe equals `ledger_check.manuscript_digest`. A legitimate M matches (E432 pass), and a mutated tree fails closed (R5-unpatched: exit 1 at "M built at H"). | Accept. |
| Self-pin, edits_check pin and stale pin (the running bytes equal F's copy and the last `Record pins` table of F's PREREG.md) | (1) | No. The text: "`item2i_check.py`, pinned in §32.10", "F's `stale-edit-records.json`, pinned in §32.10", "the pinned `edits_check.py`". The §32.10 paragraph: "pinned … before that run". §32.6 rule 2: the checker is F's copy, with its sha256 equal to its pin. `read_pins` reads the last `### N.N Record pins` table, the convention §32.10 states for `preserve_check.py`. | Accept. |
| c1: a non-string anchor fails outright. The text says: fail if the frozen code is ptr, listed otherwise. | (3), restrictive | No, unreachable. `ledger_check.assign` writes a mismatch reason only for `anchor is not None`, and a non-string anchor makes `anchor not in line` raise before M exists. | **N-1** (nit): replace the `elif not isinstance(A, str)` branch by treating A as on no line, i.e. `carrying = []`, so the text's fail-or-list branch decides. |
| c2: several frozen sites with one `p0_id` fail; s0 in another file counts as not corresponding | (2) | No. P0 ids are unique in the frozen map (the targeted review, and the map is fixed at F). Correspondence is defined within the receiving site's file. | Accept. |
| A mismatch reason without " at K", or K not a `site_overrides` key, fails; two frozen sites with one key fail | (2) | No. `assign` always writes "override anchor mismatch at <site key>", with that key in `site_overrides`. The frozen keys are unique. | Accept. |
| Step-3 correspondences labelled `admitted` (119 at E432), so in `for_clause_f.admitted` | (2) | No. It adds re-derivable mechanical conditions to (f)'s list. Step 3 is part of (c), whose admitted dispositions (f) covers. | **N-2** (nit): §32.3 (f) and the result agree. No change needed, but the (f) reviewer should expect 119 + 22 + 7 (c) entries and 2 (d) entries at E432. |
| §32.8 provenance row for revised-spec.md | (2): no acceptance semantics | n/a | Required by §A.42 item 8, since §32.3 now cites an off-`main` object. Its classification is right: the wording is reproduced in §32 (verified identical, §1 below) and nothing is established from the file. Accept. |
| §32.9 "Missing" update | (2) | n/a | Required by §A.46 item 4, since the old text named a decision Q6 has now taken. **N-3** (nit): it says the pin "is missing", while §32.10 already carries `77d61b16…` (filled in 7932fdff). Exact change: "Also missing is the independent review of `item2i_check.py`, which decides §32.3 (i) (Q6), and of the bytes its §32.10 pin names." |

**C-1, exact change** (in `clause_d`, after the loop `for x in bad:`), so that every unmapped key fails as under the
text, whatever an edit declares:

```python
        reported = set()
        for x in bad:
            m = NO_EDIT.match(x)
            if m and int(m.group(2)) < 0:
                reported.add((m.group(1), int(m.group(2))))
        for (f, h), k in sorted(self.unmapped_keys.items()):
            if (f, k) not in reported:
                self.add('d', 'fail', 'ptr site %s:%d has no edit' % (f, k), key=[f, 'H', h],
                         reason='an unmapped key (f, H, h) is covered by no edit')
```

This is equivalent under the text: (f, H, h) is never in `have`, so `sitemap_check` would always report it, and (d)
never admits it. At E432 the change is inert, because there are no unmapped keys. Re-run E432, X-unmapped and X-negkey
after it: expected exits 0, 1 and 1.

Checked before the hand-off, with the change applied as a runtime wrapper of `clause_d` (`scripts/c1_fix_check.py`;
the file bytes are unchanged):
- X-negkey exits 1, with `d ptr site papers/Main.md:-1000000337 has no edit`;
- E432 exits 0, with result entries identical to the unchanged evaluator's.

**The adopted text in the plan.**
- §32.3 item 2 (i) of `S32-PROPOSED.md` equals revised-spec.md lines 16–142, line by line, after removing the
  uniform 3-space list indentation (0 differing lines).
- The §32.6 `edits_check.py` entry equals the spec's quoted entry (only `> ` becomes `- `).
- The §32.10 rows and the "FAIL stays" paragraph are present. The `item2i_check.py` placeholder is filled with
  `77d61b16…`.

## 2. Checker integrity

- At 2a13ffd7, `edits_check.py` is `1a8cd875…`, `preserve_check.py` is `0764a0bc…` and `guards_check.py` is
  `19385cf7…`, each equal to its §32.10 row. `git diff --quiet 4574b621 2a13ffd7` over the three, and over
  `edits.json`, `ledger.json` and `stale-edit-records.json`, shows no change.
- `item2i_check.py` loads `edits_check.py` with `importlib.util.spec_from_file_location` and `module_from_spec`, a
  private module object never put in `sys.modules`. The harness asserts `'edits_check' not in sys.modules` after
  every patched run, and the assertion held.
  - `edits_check.SITEMAP` is set on that private object only during `sitemap_check` and restored in `finally`.
    `sitemap_check` reads the global at call time.
  - `edits_check.py --static` runs as a separate process.
  - No call mutates `data`: `static_new`, `preservation`, `mirror_parity`, `lean_check` and `sitemap_check` only read
    it.
  - Other callers are unaffected.
- **Printed output.** The evaluator decides from function return values and git object contents. The only process
  status it reads is `edits_check.py --static`'s, recorded as `a recorded` and not deciding (exit 1 at E432). Its
  stdout and stderr go to DEVNULL. Its own verdict is its exit status plus RESULT.json. The status equals
  RESULT.json's `exit_status` in every run.

## 3. The control runs

**Method.** These are set out in `SP/rv-impl/runs.json` (`setup`) and in `scripts/runs.py` and
`scripts/run_patched.py`. Per run:
1. An optional text mutation is committed as the single-parent child Hm of H.
2. A simulated F is built as the single-parent child of Hm. It adds `a1exit-deletion-20261121/` containing:
   - P's PREREG.md, a blank line, then `S32-PROPOSED.md` from line 9;
   - P's `t0_jobs`;
   - the candidate's records and the four checkers;
   - the stated record mutations.

   The stale pin is re-filled where stated. `drafting_base` is set to Hm when Hm ≠ H.
3. `ledger_check.py build` runs, then the optional M mutation, then the evaluator.

The evaluator is the file at its pin. When Hm ≠ H, `run_patched.py` imports it unchanged and rebinds only the module
constant `H`, so that a mutated H can be evaluated (the evaluator hard-codes H). Run unpatched on a mutated tree, it
fails closed at "M built at H" (R5-unpatched).

The R-file mutations are their committed `MUTATION`, `EDIT_LIST` and `STALE`. The X controls and DPOS are built from
their definitions in review.md §3. R2 forges a stale record, so it is run twice: with the §32.10 pin re-filled, so
that (d) decides, and with the pin left, as R2-pin.

| id | mutation | exit | expected | simulate (exp.) | deciding entry | result sha256 |
|---|---|---|---|---|---|---|
| R1 | D007 dropped; text appended to H Main:590 | 1 | 1 | 0 (0) | `d` Main:586 no edit; h 590; records meeting [] | `51669175e2b4b6a1da5c1cf45d3774454296eda32cd137ca6dca8f74e61c5d23` |
| R2 | D007 dropped; forged stale D007; pin re-filled | 1 | 1 | 0 (0) | `d` Main:586; meeting [] (D007 not a G1 id) | `2e56696abcf595978f2adaf9a5c8d75338a73ae2f1cc17c881149b7f86794b26` |
| R3 | real H, 432 records | 0 | 0 | 0 (0) | admitted: ch19:212 to D184 alone; FULL:5282 (h 5284) to D185 alone | `4eed755ab05a087a37fba09cf2872db88c52230d24a2a96525be80df6ef10ae8` |
| R4 | pointer line inserted as H Main:131 | 1 | 1 | 1 (1) | `c3` Main:131: maps back to 131, counterparts [131, 132], pointer pattern | `734db41d0ab5eccc337d00472f25faadbb95ff004e75b71be302b305d66109f2` |
| R5 | paraphrase appended to H Main:598 | **0** | 0 | 0 (0) | none (counts equal E432) | `08b98ca6c7f775e845e4f34f06307c4889c1ec9e7a2ce4fdc6482061de110d41` |
| R6 | paraphrase in D008's `new` | **0** | 0 | 0 (0) | none ((a) reports 0) | `070a1a6311909b0914b8a6e53267db93516b69b34a58101d770380f91b5f4690` |
| R7 | " The class is finite under A1." at FULL:5284 | 1 | 1 | 1 (1) | `d` FULL:5282: D185 alone meets, but h matches PTR and REPO_PAT | `574e16bc38abd50f367ab29c11b70a735dff0510fdd86c8ac6424bf58cc48e97` |
| R8 | real H; FULL:4927 anchor on H 4829 and 4929 | 0 | 0 | – | `c1` FULL:4927 **listed**, frozen code `none` | `4eed755a…` (= R3) |
| E432 | unmodified candidate | 0 | 0 | – | none failing. 194 ptr pin lines; 2 (d) admitted; 12 listed (5 c1, 7 e) | `4eed755a…` (= R3) |
| DPOS | 3 blank lines at the top of Main | 0 | 0 | – | none failing; 14 listed (5 c1, 9 e); the same 2 admissions | `d22cb4a0495925399b2f317f1ee3ca146b97c49796201806fcdef65161188cb2` |
| E427 | D438–D442 dropped | 0 | 0 | – | entries equal E432's (379) | `83a6e7b5b2a2b07a7507ea7e538d3927066cc2d384d88d405abc31b36dbb80c4` |
| X-anchor | anchor of override Main:586 changed to text on no line | 1 | 1 | – | `c1` Main:586 (frozen ptr); `d` D007 declared site not ptr | `71e8ca3dde0945965b2ee6bce88d5ea01af7a1bf7066ff20ea11bd7b0eca5b62` |
| X-drop205 | D205 dropped | 1 | 1 | – | `a` mirror_parity D204 no FULL mirror; `d` FULL:6263 no edit | `3aebe0c028507c6af1e8102d3ded912ad54b0fb4c186f0523366537d1c7dd965` |
| X-newptr | "This step uses the finiteness posit A1." as H GR:1052 | 1 | 1 | – | `e` GR:1052, in no edit span | `d00997bd6443fb553a24261112bab234a4185a7af828bd81dff5e56960b3d5f6` |

**Runs other than the 14.**
- **R2-pin:** exit 1, at the input `pin of stale-edit-records.json`.
- **Author's runs m1–m8,** each exit 1 for its stated clause:
  - m1: `a` drafting_base;
  - m2: `d` Main:36;
  - m3: `b` Main:36 ×2;
  - m4: `e` appendix-b:235;
  - m5: `c1` Main:768;
  - m6: `d` ch19:212;
  - m7: input stale pin;
  - m8: `c2` FULL:4919.

  The deciding entries and the clause counts of the base equal `author-runs.json`. Result digests differ only
  because the simulated F commit id differs (the author's is `0f77d8e8…`, this review's `120f8b85…`).
- **Reviewer extras:**
  - X-unmapped: 1, as expected;
  - X-negkey: **0, expected 1** (C-1);
  - P-nonsite: 0, as expected;
  - P-FULLshift: 1, the text's verdict (O-A);
  - R5-unpatched: 1, failing closed.
- **Replay.** R3, R8 and E432 were run separately on the same F and are byte-identical. M is `9eccbcf8…` in every
  unmutated run.

**R5 and R6 (D-4).** They exit 0 for item 2 (i) and for `--simulate`, as the adopted text and Q6 accept. Q6
conditions that acceptance on evidence that item 2 (ii)'s strengthened classification and the scientific delta review
detect the prohibited meaning. That evidence is outside this review and is still owed.

## 4. Pins and the diff

- `sha256(git show 2a13ffd7:g1/checkers/item2i_check.py)` is `77d61b16dd8e44d861fc5777f889acaa3042a9ab7de64a20fc52b0af136cfc34`.
- `sha256(…/stale-edit-records.json)` is `1afb334a9f516081caefdc9658ca7d70d32cb87b60746d96cfac28bfcc69f535`.
- Both are the full 64-hex values in §32.10.
- `PREREG-s32.diff` has one hunk, `@@ -7569,3 +7569,631 @@`. Its only `-` line is the `---` header. Applying it to
  P's PREREG.md reproduces exactly P's PREREG.md, a blank line, then `S32-PROPOSED.md` from line 9: append-only.
- Once C-1 is applied, the `item2i_check.py` row of §32.10 must be re-filled with the new digest, and
  `PREREG-s32.diff` regenerated.

## 5. Scope of 4574b621..2a13ffd7

| Commit | Touches | As stated |
|---|---|---|
| fb0302d7 | S32-PROPOSED.md, PREREG-s32.diff | yes: the adopted text (identical modulo indentation), the Q6 record in §32.3, §32.8 rows (Q6 and the spec provenance row), §32.9 Missing, the §32.10 rows (pending) and the FAIL paragraph |
| 7932fdff | item2i_check.py (new), the §32.10 pin, PREREG-s32.diff, README.md | yes. The README gains a Q6 paragraph and the P1 sentence. This README edit is a third addition beyond the brief, stated in the commit message, and accurate. |
| 2a13ffd7 | checkers/item2i/author-runs.json | yes |

No checker, `edits.json`, `ledger.json` or `stale-edit-records.json` changed.

## Files (`SP/rv-impl/`)

- `review.md` (this file; its sha256 is given in the hand-off).
- `runs.json`.
- `scripts/runs.py` and `scripts/run_patched.py`.
- `runs/<id>/` holds `RESULT.json`, `RESULT.json.d-map.json`, `run.json` and `stdout.txt`.
- `progress.md`.
- `clone/`: disposable, left in place.
