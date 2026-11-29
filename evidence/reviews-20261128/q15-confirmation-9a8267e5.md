# Independent confirmation of the Q15 re-cut of D487

Reviewer: the independent non-author reviewer of the Q14 corrections. Date: 2026-11-29. Read-only: no push, commit,
PR, comment, CI or GitHub write. Nothing deleted. `SP/wr-q14/` not read. Python ran as `python3 -I -B`. The checker ran
in the same disposable clone as the Q14 review.

## Binding

| Object | Value |
|---|---|
| Commit | `9a8267e5e8ebba6b549a2fc10765b8e77fe903cc`, whose single parent is `36902b97cdca93003b6bc2a490f9264eb8e59575` |
| Authority | Q15, #1477 comment 7258995293 (`amaybaum`, 2026-11-29T16:33:20Z), read in full (`q15-comment.txt`) |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| Rebuilt list | `q15/edits-477b.json`, sha256 `2fc9f07c026f4a6b08c8d636fb85afae728763c337f28345dacabc8fd31d8cd7`. It is built by the same script as the Q14 review, from the pinned `edits.json` (`ebb56097…`) and the record files at `9a8267e5`. It differs from my Q14 `edits-477.json` only in D487's `new`, `reason` and `revised` |
| Reused | The Q14 measurements of every other record. The commit changes no other record, and q10/q11/q12 at `9a8267e5` are byte-identical to the copies I measured |

## Verdict: CONFIRM-WITH-NITS

D487's `new` is the owner's wording, and it closes F1. The mechanics hold, and the scope is what Q15 authorizes. The
one nit is a line number in D487's `reason`. It has no effect on any check or on the manuscript.

## 1. D487

**Bytes.** The `new` was extracted from the quoted decision and compared programmatically: it is byte-equal to the
owner's wording. Its sha256 is `e5813872a2b0cfa7870d975749a82c7072575d3679c3ddbee7d91b747a15ca42`, the value
recorded. The `old` and its span are unchanged.

**Scientific correctness.**

- **The budget clause.** "Under the same conditions, the dark-sector budget is proposed to be the gravitational effect
  of the unreadable storage" states the budget-level identification as proposed, under H-count and the coupling step.
  The corpus says the same:
  - GR:452: "would require the proposed coupling between boundary entropy and the bulk metric";
  - GR:454: "On that proposed identification";
  - ch02:24 (X; ch02:22 at H): "a proposed interpretation … depend on the open native gravitational source";
  - ch07:14: "Interpreting the dark-sector budget requires a physical source …".
- **The structured clause.** "The proposed account of its structured component further requires the de Sitter
  temperature, heat input and imported factor of [GR §7.3]" names the three inputs that GR:470 and ch07:14 ("The MOND
  scale and crossover require the de Sitter temperature, heat input and the imported factor from Verlinde") give.
  GR:466 is the §7.3 heading, so the pointer resolves. The full conditions of T_dS listed at GR:470 are carried by
  "the de Sitter temperature … of [GR §7.3]".
- **F1 is closed.** All three of F1's points are answered: the conditions now reach the structured component, the
  structured inputs are named, and the identification is stated as proposed.
- **No residual gap.** Two inputs from F1 go unstated, and neither leaves a gap:
  - the open matter-like/vacuum-like split (GR:456) is not stated, but the sentence makes no claim about the split;
  - the supplied baryon fraction is not stated, but the sentence quotes no 1−Ω_B value.

  Both were noted in F1 as non-claims.

**The corrected `reason`.**

- Read at H, its GR sites are correct, and GR:452, :454, :466 and :470 are the same lines at H and in X:
  - the T_dS conditions (H-count, H-slope, H-frame, H-Hawking, boost structure, symmetric rates);
  - Q = M_B c² resting on "the same coupling map G3 names as open";
  - "Verlinde's, not derived here";
  - "proposed" (GR:454).
- ch07:14 is the same line at H and in X.
- Nit Q15-N1 below.

## 2. Scope

`git diff 36902b97 9a8267e5` touches five files under `g1/`:

- `q14-edit-records.json`: D487 only. The fields that change are `new`, `new_sha256`, `reason`, `revised`, `finding`
  and `authority`. D443, D485 and D486 are field-identical.
- `q15-trace.md`: new.
- `README.md`: one index entry.
- `S32-PROPOSED.md` and `PREREG-s32.diff`: the Q15 block, the class line and two §32.8 rows. The changes in the two
  files are line-for-line identical.

The commit changes no checker, pin, `edits.json`, `ledger.json`, other record or manuscript.

- **Re-cut in place: sound.**
  - D487 is in no pinned `edits.json`; the 474 list ends at D484.
  - The re-pin appends D487 from `q14-edit-records.json`. A separate q15 re-cut record would have to be applied to a
    record that is itself only appended, which adds a builder step and gains nothing.
  - The D443 and D457 re-cuts went to later files because those records were already pinned.
  - Precedent holds: `810fd76f` corrected `q11-edit-records.json` in place, and it is an ancestor of the 471-record
    rebuild `85955466`.
  - `revised` keeps the history: "new at amendment §32 (Q14); re-cut at amendment §32 (Q15)".
- **The §32.8 rows: in scope.**
  - The Q15 authority row extends the existing owner-record row.
  - The new row classifies the off-main reference to `q14-review-36902b97.md` as support off `main` for F1, which
    §A.42 item 8 requires of every off-main reference that a record makes.
  - I checked the cited object. `d6788be2` exists, and the blob's sha256 is `af01e9ab5f1f18bcc9ebd72dc43e4d2f0404172f334f98dd8b3c0c15b07be0b8`
    as stated. It differs from my file (`c92b71c9…`) in exactly one line: the local repository path is replaced by
    `<repository clone>`, which is a redaction.

## 3. Mechanics, on the rebuilt 477 list

- **`old` unchanged and unique.** `old` is unchanged (`5d1f6085…`) and occurs once at H, bytes 18919–18989 of
  Substratum:46. The new text occurs 0 times at H.
- **No overlap.** D463 is 18820–18918 and D482 is 18990–19169, with single spaces between, so D487 neither overlaps nor
  abuts either. Across the whole list:
  - all 477 `old` values are unique at H and in order;
  - no span overlaps (D317/D318 abut, as before);
  - the in-order build and the splice build are byte-identical;
  - 475 records change text, in 49 files.
- **`mirror_parity`**: 0.
- **`edits_check --commit H --simulate`**: exit 0. Uniqueness 477/0, residual pointer lines 6 (all allowed),
  UNSCOPED 0, preservation 0, identifiers 0, `RESULT PASS`.
- **`--static`**: output identical to the Q14 run (exit 1, from the 2 known site-map findings only).
- **One line of X changes.** `diff -r X477 q15/X477b` gives exactly one line, Substratum:48.
- **PREREG-s32.diff is append-only.** It is one hunk, `@@ -7569,3 +7569,899 @@`: 3 context lines equal to PREREG.md
  lines 7569–7571 at `4c79be64`, and 896 `+` lines, with no `-` lines. The added block equals `S32-PROPOSED.md` less
  its 7-line DRAFT header, and the same relation held at `36902b97`.

## 4. Cross-document consistency

- **ch02:24** frames the storage picture as a proposed interpretation that depends on the native source. Sub:48 now
  says "proposed" and adds H-count, so the two agree.
- **GR §7.3** (GR:470): Sub:48 names its three inputs and points to it, so the two agree.
- **The budget-level sites** agree with Sub:48's budget clause: ch07:14 (physical source), ch00:83 ("require the
  coupling and matter inputs"), ch19 §19.2.11 ("If boundary entropy accounts …"), GR:12/452/454, and GR:545 ("if the
  proposed boundary source accounts …").
- **No new inconsistency.** Sub:534 and ch04:148 (with FULL) speak of "the framework's dark-sector account" in a
  falsifiability list. They point to GR §7.3 and Chapter 7, and they are unchanged and compatible with a proposed
  account.

## Finding

**Q15-N1 (nit, no owner decision needed).** D487's `reason` reads "ch02:24 and ch07:14 condition the same
identification". The record's sites use H line numbers (Substratum:46), but at H the dark-sector sentence is ch02:22;
ch02:24 is its line in X. The lines are byte-identical (H ch02:22 = X ch02:24).

The citation was carried over unchanged from the Q14 `reason`, and I did not flag it in the Q14 review. It has no
effect on any check or on the manuscript. The re-pin may write "ch02:22 (24 in X)", or leave it as is, at the writer's
discretion.
