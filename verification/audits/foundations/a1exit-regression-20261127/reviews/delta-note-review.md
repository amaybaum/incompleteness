## Re-review of the revised #1468 delta note and its review files: ACCEPT WITH NITS

Every concrete error from my first report is fixed, and so are the three nits. The seven review files check out, and every 40-hex id in the note resolves. The 1a3d3dc3 check you asked for finds nothing wrong, so Q12 can stand as "satisfied" once that check is on record. What remains are wording nits.

What I checked: `verification/audits/foundations/a1exit-regression-20261127/DELTA-FINAL-H.md` (sha256 `e871ae7b…`; the staged copy is identical) and the 7 files intended for `…/a1exit-regression-20261127/reviews/`. Main is still `7552ec9f`. I re-ran the mechanical row checks on the revised note, and all 96 rows still match `edits.json` on main: kind, file, `row`, H line, and `old`/`new` verbatim. For D483/D484, the two insertions still reproduce `new` exactly.

### 1. The earlier findings
- **Q16 id:** fixed. `1a3d3dc390b84e6c2365825db43ed0f2be2e20aa` resolves and is an ancestor of main.
- **§3 owner-decision sentence:** fixed. It now says the decision is named in `revised` or `reason`, or in the reading. That matches D403 and D410–D442 (named in `reason`) and D251/D252 (Q3 taken from RB).
- **Q12 and support off main:** fixed. The review texts land in `reviews/`, and §8 gains the needed rows. One condition remains, under item 3.
- **The owner's bound:** fixed; it is dated 2026-12-12. I can't verify the bound's text or date beyond your statement.
- **"Neither" wording in §2 and Q8:** fixed. Both now say "no lost token beyond the baseline three (`token_loss_difference` `{}`)".
- **Omitted review notes:** fixed, and each matches its source:
  - D443 carries the Q14-review nit N1, as FR §2 records it.
  - D482 carries RE N7, which FR §6 says carries.
  - D485 and D486 carry FR N-C.
  - D487 carries FR N-A (the baryon fraction named at ch07:14 and GR:12/454) and FR N-B (`part` 3).
- **§5 §3.2 bullet:** fixed.
  - The quoted texts are in the final `new`: "defined for a finite system only" in D202 and D203, and "of a finite substratum" in D251 and D252.
  - D443 is correctly described as a heading.
  - Residual nit: "Every other added record adds a condition" is loose for D402, D418 and D427, and arguably D413. These state the finiteness dependence as open, or narrow an unconditional scope, rather than add a condition. "adds a condition or states its scope" would be exact.
- **X-line labels:** fixed. D487 now reads "Sub:46 at H, Sub:48 in X", and §5 reads "FULL:1575 (FR's lines, in X; FULL:1573 at H)".
- **`4c79be64` wording:** fixed. It is "the frozen plan P of G1", which matches G1's own wording.
- **`12ee265f` wording:** fixed.
- **New §5 site-list sentence:** the facts are correct at H.
  - ch02:192 = FULL:822, and ch04:178 = FULL:1282 (byte-identical lines).
  - D421 is at ch02:190 and D422 at FULL:820, so both are within three lines of ch02:192 = FULL:822.
  - Nit: "REPORT §3.1's other lines" should read "REPORT §3.1's other X-63 lines". §3.1 also names SM:543, Sub:216, Sub:266, Sub:268, gloss:11, FULL:6502 and others. I checked those too, and none is within three lines of any of the 92 records.
- **Off-main table:** done. §8 now lists every off-main reference in §7.

### 2. The review files
- **Byte identity:** five files have the same git blob ids as the branch `tools/a1-evidence-reviews-20261128`, at both `52938705` and `ee2c72c5`:
  - `regression-recheck-1468-at-feca0cd4.md` (`cd1c0d4a`)
  - `regression-recheck-1468-final-12ee265f.md` (`c26b44e8`)
  - `regression-recheck-1468-final-4620565c.md` (`02ee9c71`)
  - `regression-recheck-1468-final-47ab8c0d.md` (`e2ff7bb5`)
  - `regression-recheck-1468-final-d2c8d803.md` (`48a2ae7a`)
- **`regression-audit-c39824cb.md`:** same blob id `dbb01f3a`; sha256 `021cfea7…` equals the re-review digest that #1631 comment 7239250948 records.
- **`review-b05c918c.md`:**
  - It is the text between the "reviewer text begins/ends" markers of #1631 comment 7214761923, read with REST GET, with leading and trailing blank lines stripped and a final newline added.
  - The diff against that extract is exactly one line: "copies under the [redacted]" became "copies under a local work directory".
  - The §8 digests are correct: `3678d65a…` for the extract and `8f3a00a1…` for the landed copy.
  - Optional cross-check: the comment's own stated digest `c663d768…` equals the extract without its final newline, so the extraction matches what the comment published.

### 3. Q12's chain: the REPORT changes made in 1a3d3dc3
`git diff b05c918c 1a3d3dc3` touches only REPORT.md (+4/−2). Each change faithfully applies a review nit:
- **Nit 3:** a new §3.1 row for SM:543 (a hypothesis added to Theorem 13) and Sub:266 (the proof of Theorem 24(iii) extended to classical factors), classed "changed, justified" with the review's own justifications.
- **Nit 5:** the reasons for M:362 and M:784 are added to §4. The observation stays an observation, as the review agreed.
- **Nit 5, second request:** the two clauses are listed in §7, "Recorded for the owner".
- **Nit 7:** a §8 step 2 sentence stating the change key and when it must be extended. This is the review's second option.

None of these changes alters a conclusion, a count or a status. The added §3.1 row classes items the review had already confirmed as justified; it is a row, not a reclassification. Nits 1, 2, 4, 6, 8 and 9 asked for no change.

After 1a3d3dc3, the only REPORT change up to `a9d827a7` and main is c39824cb, a one-line rewrite of §8 step 2 to describe the whole-record key. The re-review in `reviews/regression-audit-c39824cb.md` reviews that line. REPORT's blob is `95cc00d1` at `a9d827a7`, at `2f87b6db` and on main; the two merge commits on the audit branch do not touch it.

**Can Q12 stand as "satisfied"?** Yes, given this check, with one condition: this check must itself be recorded on main beside the note, for example in the landing review. Q12 currently states that the nits "are applied in 1a3d3dc3" with no review of that application cited.

Optional for completeness: c39824cb also applied the nits of an earlier review of `da883076`/`b6751e37`. That is `regression-audit-b6751e37.md` on the same branch (sha256 `56b670cf…`), and the c39824cb re-review calls it "my first review". It is not landing. That is acceptable, because it reviewed no REPORT text.

Nit on Q12's last sentence: "reproducible from main by its §2 recipe" holds only with `PLAN_DIR` taken at `4c79be64`, an ancestor of main. On main the plan directory now holds the final 477-record list and the new checker, which would not give REPORT's 301-edit results.

### 4. Off-main references and ids (§A.42 item 8)
- **Ids:** all 30 full 40-hex ids resolve.
  - Commits reachable from main: `0fa90db1`, `13f5c66a`, `1a3d3dc3`, `2f87b6db`, `4c79be64`, `5968531f`, `9af64292`, `a9d827a7`, `b05c918c`, `c39824cb`, `d7794dc9`, `da883076`, `f0fc684e`, `feca0cd4`; `7552ec9f` is main itself.
  - Commits that exist but are classed provenance: `12ee265f`, `4620565c`, `47ab8c0d`, `d2c8d803`, `e5fa0b46`, `fb524cac`, `52938705`, `ee2c72c5`.
  - Blobs: `911bab3b` and `ec384fdf` are on main. `cd1c0d4a`, `c26b44e8`, `02ee9c71`, `e2ff7bb5`, `48a2ae7a` and `dbb01f3a` will exist on main once `reviews/` lands, since the files are byte-identical.
  - There are no 41-hex or malformed ids.
- **Classification:** every off-main reference in the note is in the §8 table and correctly classified:
  - #1631 comments 7214761923 and 7239250948;
  - #1169 comments 7048255658, 7057297534, 7058783437 and 7061485446. All exist and support the stated objectives; 7061485446 item 3 is "zero unauthorized differences and zero unsupported strengthening".
  - #1638, the amendment-prep branch, and the r5 reconstruction;
  - the candidate lists;
  - PR #1483 and its branch;
  - the owner decisions;
  - the #1477 Q-comments.

  The support entries become "on main" when `reviews/` lands with the note, which closes the earlier gap. No claim depends only on off-main content, given the Q12 condition in item 3.

### 5. Register and hygiene
- The note and all seven review files contain no local filesystem paths, no [redacted], no e-mail addresses, no model ids, no IP addresses and no token-like strings.
- The review files contain workspace placeholders such as `<workspace>/rv-1468…`, `<SP>/rv-1468b/` and `…/workspace/rv-1468e/`. These are placeholders, not paths, and are reported only.

### Remaining nits (none blocking)
1. **Q12:** record the 1a3d3dc3 application check (item 3) on main with the note, or cite where it lands.
2. **Q12:** "reproducible from main by its §2 recipe" should add "with `PLAN_DIR` at `4c79be64`, an ancestor of main".
3. **§5:** "REPORT §3.1's other lines" should read "other X-63 lines".
4. **§5 §3.2 bullet:** "adds a condition" should read "adds a condition or states its scope", to cover D402, D418, D427 and D413.
5. **Optional:** note the `c663d768…` cross-check for the redacted review, and the unlanded b6751e37 review that c39824cb's re-review calls "my first review".

**Overall: ACCEPT WITH NITS.**
