# A1 retirement: consolidated final scientific review of the 477-record candidate

Independent, non-author, consolidated final scientific reviewer. Date 2026-11-29. Read-only: no push, commit to any
shared ref, PR, comment, CI or GitHub write; `gh api` reads only. Nothing deleted. Python ran as `python3 -I -B`. I did
not read `SP/wr-q14`, `SP/rv-q14` or `SP/vf-*`. One disposable clone, `SP/rv-final-477/clone` (git init, alternates to
the repository's objects, copy of its `shallow` file), holds a local simulated F; nothing in it was pushed.

Goal link (§A.47): A1 retirement (#1169, #1477). This review decides whether X(e5fa0b46) gives every A1-touched result
the status the owner's rule requires, and supplies clause (f) of §32.3 item 2 (i). It authorizes nothing.

## Binding

| Object | Value |
|---|---|
| Candidate | `e5fa0b4648997e8fbacc0459c352f4d82721479d`, `…/a1exit-amendment-prep-20261128/g1/` |
| `edits.json` | sha256 `fe3218f5f5493aa18bcfa1221b690947fb0f6a4587ca31544c22a65c5614eafc` (= §32.10 pin), 477 records, `drafting_base` = H, `retired_ids` empty |
| `ledger.json` | sha256 `d3baa034851045696de5e5111ac8f3cd5fdf90c62abd4726caeb94238ec2f4e0` (= pin); 475 splices, 49 files, `retained_unchanged` D032, D039 |
| H / P | `feca0cd4368d8845ea9570f77844df19098b81d8` / `4c79be642ca631573f06b444903be75ec4f5e2b6` |
| Prior candidate | `d2c8d8037dffb6b779b5a25bedda59181fbe7571` (474 records, `ebb56097…`) |
| Prior evidence | `tools/a1-evidence-reviews-20261128` at `8db3fa7e14507f8b7f45a0b0924af710a9c25b85`: `scientific-delta-final-d2c8d803.md`, `item2ii-classification-d2c8d803/`, `regression-recheck-1468-final-d2c8d803.md`, `q14-review-36902b97.md`, `q15-confirmation-9a8267e5.md` |
| Owner records | Q14 #1477 c.7258108657 (`amaybaum`, 2026-11-29T15:27:51Z), Q15 c.7258995293 (`amaybaum`, 2026-11-29T16:33:20Z), Q13 c.7256896938, G1 c.7243278198, each read in full |
| Pinned checkers at the candidate | all four and `stale-edit-records.json`, `t0_jobs` equal their §32.10 pins; `checkers/` is byte-identical between d2c8d803 and e5fa0b46 |

## Verdicts

| Item | Verdict |
|---|---|
| 1. Applicability of the prior reviews | **PASS** |
| 2. The changed lines | **PASS-WITH-NOTES** |
| 3. Consolidated scientific delta | **PASS-WITH-NOTES** |
| 4. Item 2 (ii) classification | **PASS** |
| 5. Cross-document equivalence | **PASS-WITH-NOTES** |
| 6. #1468 regression re-check | **PASS-WITH-NOTES** |
| 7. Clause (f) | **PASS** |
| **Overall** | **PASS-WITH-NOTES** |

No blocking defect found. Every note below is justified as non-blocking against the adopted G2 requirements (the
classification rule, §32.3 item 2, Q13–Q15).

## 1. Applicability of the prior reviews — PASS

**Construction.** `scripts/buildx.py` builds X from H by the ledger's byte splices, checking each `old_sha256`,
`new_sha256`, every file's `base_sha256` and `expected_sha256`, no overlap, and that every record is either a splice or
retained. X(e5fa0b46): 49 files, 475 splices, 0 expected-digest mismatches. X(d2c8d803): 48 files, 472 splices, 0
mismatches.

**`diff -r X(d2c8d803) X(e5fa0b46)`** gives exactly:
- `papers/Main.md:226` — heading only: "Continuous spectra and finite configuration spaces." → "Continuous spectra and finite substrata." (rest of the line byte-identical);
- `papers/Substratum.md:48` — sentence 2 only (D487);
- `book/appendix-b-derivations.md` — only in e5 (new 49th file); against H it differs in line 32 only (D485);
- `book/The-Incompleteness-of-Observation-FULL.md:5713` (D486), byte-identical to appendix-b:32 in X.

No line is added or removed anywhere, so every other line keeps its number and bytes. Nothing else differs.

**Record level** (field-by-field, d2c8d803 → e5fa0b46): D443 changes `new`, `reason`, `revised`; D472, D473, D477, D478,
D480, D481 change `part` only (no text); D485, D486, D487 are appended. No other record and no top-level field changes.
`git diff` between the two g1 directories touches only README, S32-PROPOSED, PREREG-s32.diff, edits, ledger, q10/q11/q12
records (parts), and adds q14-edit-records, q14-trace, q15-trace. No checker or manuscript-facing file outside the edit set.

**Why each reused conclusion still applies.**
- *scientific-delta-final-d2c8d803* (FAIL on G1 only): every criterion-1–6 conclusion concerns lines byte-identical in
  X(e5fa0b46), except Sub:48, which I re-reviewed (item 2). Its only defect, G1, is the line D487 now rewrites. Its notes
  N1–N4 and carried notes concern unchanged lines and stand as notes. Its FAIL stays recorded (Q14).
- *item2ii-classification-d2c8d803* (FAIL on D-2 only): its scope is lines outside every splice. The 477 splices cover
  exactly the 474 spans plus Sub:48 s2 (already inside a spliced line), Main:226 (already spliced) and appendix-b:32 /
  FULL:5713. So its 382 criterion-5 entries and 536 S-finiteness entries are unchanged in bytes, except D-2's two lines,
  which leave the out-of-splice scope and are now corrected (item 2). Its dependent lines appendix-b:30/34/40/48/52 (+FULL)
  were classified "scoped by reference to the Setup", which the Setup now supplies. The eleven lexical false positives are
  re-verified below (item 4). Its FAIL stays recorded.
- *regression-recheck-1468-final-d2c8d803* (PASS-WITH-NOTES): re-run in full on the 477 list (item 6), not merely inherited.
- *q14-review-36902b97* / *q15-confirmation-9a8267e5*: their 477-list reconstructions differ from the pinned list only in
  non-edit fields (D443 `reason`/`revised` as N3 asked; D487 `reason` with "ch02:22 (24 in X)" as Q15-N1 asked). Their X
  equals mine: X(e5fa0b46) vs X474 differs in the four lines they report. Their mechanical checks I re-ran (`--simulate`
  exit 0, RESULT PASS; `--static` exit 1 from the two known site-map findings only, which item 2 (i) (d) admits).

## 2. The changed lines — PASS-WITH-NOTES

**G1 closed (D487, Sub:48).** X text: "Under the same conditions, the dark-sector budget is proposed to be the
gravitational effect of the unreadable storage; the proposed account of its structured component further requires the de
Sitter temperature, heat input and imported factor of [GR §7.3]." Byte-equal to Q15's quoted wording (sha256 `e5813872…`).
- "The same conditions" are the preceding sentence's (D463): H-count [GR §2] and the coupling step of [GR §6.2]. The
  finiteness premise (H-count: "the total system is finite", GR:58) is named, so the sentence is conditional as the rule
  requires.
- GR:452 ("would require the proposed coupling between boundary entropy and the bulk metric") and GR:454 ("On that proposed
  identification") support exactly "budget … proposed", under the coupling step.
- GR:466 is the §7.3 heading; GR:470 lists the T_dS conditions (H-count, H-slope, H-frame, H-Hawking, boost structure,
  symmetric rates), Q = M_Bc² resting on the open coupling map, and Verlinde's imported factor. The structured clause names
  these three inputs and points to §7.3, and it says "requires", not "is established".
- ch02:24 in X (= ch02:22 at H, byte-identical; FULL:656): "proposed interpretation … depend on the open native
  gravitational source". ch07:14: "Interpreting the dark-sector budget requires a physical source and the supplied baryon
  fraction. The MOND scale and crossover require the de Sitter temperature, heat input and the imported factor from
  Verlinde." Sub:48 now agrees with both in status (proposed/conditional) and in the structured-component inputs.
- Not stronger than its support. Note **N-A** (baryon fraction) below.

**D-2 closed (D485/D486).** appendix-b:32 and FULL:5713 read "(hidden sector, on a finite representative, Chapter 1 §1.2)",
exactly the reviewer's insertion (Q14 item 4). The twin Main:270 reads "(Lemma 1 for C_V; C_H on a finite representative,
§1.2)". C_V needs no scope (Lemma 1, ch01 §1.2). ch01 §1.2 is "The starting point", leaves the cardinality of S open
(ch01:30) and states Lemma 3 "On a finite representative" (ch01:40); the glossary (glossary:137) defines the term. The
uniform prior I_m/m (:48) and Theorem B.2.3 (:52) now rest on the stated finite representative. Correct, not stronger.

**D443 heading accurate.** "**Continuous spectra and finite substrata.**" The paragraph locates the finite emergent
Hilbert space in Lemma 1's finite C_V and delimits which §2–§3 results need a finite hidden sector (a finite representative,
§1.2 Remark), which take a measurable hidden space, and which are assembled from finite stages. On a finite representative
"the map acts on a finite S" (Main:44), so a finite representative is a finite substratum; the corpus uses "finite
substrata" for exactly that class ("the class of finite substrata satisfying A2–A6", ch02:122 = FULL:754; Methodology:345;
Structure:646). The heading is a topic label in the generic plural, asserts no finiteness of S, and is consistent with
Main:46 ("S may be finite or infinite") and Main:62. It drops no scope the body carries. Accurate. It has no twin (the
phrases "continuous spectr…", "infrared limit of the discrete" and 10^183 occur only at Main:226). Q14-review nit N1
(Lemma 1's C_V is the load-bearing finiteness, which the heading does not name) remains a style note.

**Notes (non-blocking).**
- **N-A. Sub:48 omits the supplied baryon fraction that ch07:14 and GR:12/454 name for the dark-sector budget.**
  Non-blocking: (i) the baryon fraction is an empirical input (class E), not a finiteness condition, so its omission is not
  reliance on global finiteness and no premise was removed by the retirement (the H sentence named none); (ii) it is needed
  only for the quantitative split 1−Ω_B ≈ 0.95 (GR:454), and Sub:48 states no value; (iii) the sentence states the
  identification as *proposed*, which is the status GR:454 gives it; (iv) ch02:24 omits it too, and the wording is the
  owner's verbatim Q15 text after the Q15 confirmation recorded the same reading. No G2 requirement (classification rule,
  item 2) is engaged.
- **N-B.** D487 `part` 3 on a line whose other records (D463, D482) carry part 1 (Q14-review N2). No checker reads paper
  parts; recorded, unchanged by Q15.
- **N-C.** D485/D486's pointer "Chapter 1 §1.2" resolves to a section that uses but does not define "finite
  representative"; the glossary defines it (Q14-review N4). Owner-exact wording.

## 3. Consolidated scientific delta — PASS-WITH-NOTES

- The retirement as pinned is the 474-record retirement, whose delta review found exactly one defect (G1), plus D487
  (closes G1), D485/D486 (close D-2) and a heading re-cut. All three new records only add conditions or scope; none
  removes a premise; none strengthens a claim.
- **Statuses under the rule** (re-read at X): ħ and BH 1/4 conditional on H-count via [GR §8.5(b)] (Sub:48 s3 D482, GR:12,
  GR:627, SM:1394, appA:117, Structure:467, ch07:14); E3 A1-independent (Sub:268, :216; appC:108); D402 option (a) (bytes
  unchanged since d2c8d803; equal to §32.2's row); SM/Juno entries "not established whether … require finiteness"
  (independence not established); dark-sector identification now conditional on H-count and the coupling step, as proposed
  (D487); CC compression ratio conditional on H-count and the coupling step (Sub:48 s1, SM:1550). Each follows the rule.
- `edits_check.py --commit H --simulate` on the pinned 477 list in the clone: exit 0; uniqueness 477/0; residual pointer
  lines 6, all allowed; UNSCOPED 0; preservation 0; identifiers 0; RESULT PASS.
- Census (`verification/lean-manuscript-census.json`): unchanged from d2c8d803; its A1 occurrences in X are the kernel's
  finiteness predicate `A1` in kernel-only notes (manuscript `[]`), the family name "manuscript axioms A1-A6" (an
  identifier; renaming is a §A.48 migration) and a quoted PROGRAMME.md line; none is a manuscript reliance on global
  finiteness, as the prior reviews concluded.
- No surviving unscoped reliance on global finiteness found in papers/, book/ (chapters and FULL) or the census beyond what
  the reused reviews classified. Notes N-A and the carried notes of the d2c8d803 delta review (N1 ch18:268, N2 Sub:115/117,
  N3 ch06:54, N4 D483 placement, and carried N1, N3–N8) stand unchanged on unchanged lines.

## 4. Item 2 (ii) classification — PASS

- With D-2 corrected, every line of the d2c8d803 classification outside the splices is byte-identical in X(e5fa0b46) and
  keeps its kind; the only DEFECT lines (appendix-b:32, FULL:5713) are now inside D485/D486 and finite-scoped; their
  dependent lines are scoped by reference. D-1 stays resolved (D483/D484 bytes unchanged).
- **Eleven lexical false positives**: for each entry of `item2ii-lexical-false-positives.json` (unchanged between d2c8d803
  and e5fa0b46) I checked in X(e5fa0b46): text equal, `text_sha256` equal, each recorded pattern matches, the H line equals
  the X line, and no splice of the 477-record ledger touches the line. All 11 hold (appendix-b:235, :246; ch05:73, :77;
  Methodology:106; SM:210; Substratum:459; FULL:1390, :1394, :5916, :5927). Their rulings (anomaly label, A4 lattice,
  bijectivity definition, illustrative single cycle) are unaffected by the changed lines and stand.
  The file's own `X` description names the 471/474 lists; with 477 records no line moves, so it remains accurate in
  substance (note only).

## 5. Cross-document equivalence — PASS-WITH-NOTES

Mechanical: all 87 changed chapter lines (X vs H, README excluded, which has no mirror) occur verbatim in FULL at X, and
every changed FULL line occurs in a chapter (`scripts/mirror.py`); `mirror_parity` 0 findings (item2i clause (a)).

| Statement | Sites in X | Status/conditions | Agree? |
|---|---|---|---|
| Dark-sector budget as hidden/unreadable storage | Sub:48 s2; ch02:24 = FULL:656; ch07:14; GR:12, 452, 454; ch00:83; ch19 §19.2.11 | proposed; needs the native source/coupling; Sub:48 adds H-count | yes (N-A: baryon fraction named at ch07:14/GR only) |
| Structured (MOND) component | Sub:48 s2; GR:12, 470; ch07:14 | T_dS (H-count etc.), heat input, imported factor | yes |
| CC ratio as total/readable storage | Sub:48 s1; SM:1550; ch02:24 (= FULL:656, in §2.2 on the finite representative, "proposed") | H-count + coupling step | yes |
| CC ratio as horizon entropy / compression ratio of the trace-out | GR:364; ch07:191–195 (= FULL); appC:321 (= FULL:6480); preface (FULL:66) | coupling step; dimensional identity; no H-count | see **N-D** |
| ħ and BH storage | Sub:48 s3 [GR §8.5(b)]; ch02:24 "With the stated calibration conditions"; GR:12/627; ch07:14; glossary; appA:117 = FULL:5568 | conditional on the horizon calibration incl. H-count | yes |
| Main §3.2 Setup and book twins | Main:270; appendix-b:32 = FULL:5713 | C_H on a finite representative | yes (N-E) |
| Continuous spectra / finite representative | Main:226 only (no twin); Main:44, 46, 62 | finite C_V by Lemma 1; finite C_H on a finite representative | yes |
| Reciprocity (SM Thm 19) | SM:641; ch06:10, :62 = FULL:1575; FULL:4929 | counting prior on a finite C_H | yes |
| Chapter records with mirrors among the 477 | every chapter/FULL pair | byte-identical | yes |

- **N-D (owner-ruled, non-blocking).** GR §6.3 (GR:364) reads the ratio "as the Bekenstein-Hawking entropy in its role as
  the information compression ratio of the trace-out … conditional on the coupling step", without H-count, while SM:1550
  (which cites [GR §6]) and Sub:48 state "the trace-out's information compression ratio between the substratum's full
  information content and the observer-accessible … projection" / "between total storage and readable storage" under
  H-count. The two are different claims under Q13's distinction: the GR/ch07/appC/preface passages are horizon-entropy
  readings (dimensional identity up to a convention-dependent factor; S_dS recovered "under the §3 calibration"), which Q13
  retained unchanged; the SM/Sub passages assert the total-storage interpretation and carry H-count, as Q13 requires. The
  disparity is principled, not a retirement defect; GR:364's phrase "information compression ratio of the trace-out" is
  the closest of the horizon-entropy passages to the total-storage reading and is recorded so the owner can see the pair.
- **N-E.** appendix-b:48 ("The observer's ignorance of the hidden sector corresponds to the maximally mixed state") and
  Main:284 ("The default hidden prior of a constructed realization (Lemma 3) corresponds to ρ_H = I_m/m") word the prior
  differently; both now sit on a finite C_H, so status and conditions agree. Pre-existing interpretive wording, optional
  alignment (as the D-2 classification noted).

No pair disagrees in status or in a finiteness condition.

## 6. #1468 regression re-check — PASS-WITH-NOTES

Re-run, not inherited: `sh recheck.sh H <F record dir> prev-edits.json <audit dir at a9d827a7> OUT` in the clone,
audit tools at `a9d827a7bdb4f07ce160fcc0466bc5ba4b4ba9aa` (`delta.py` sha256 `801d48d1…2dda`, as before), PREV_EDITS
sha256 `528f146d…`. **Exit 0, CLEAN.** 377 manuscript edits, 377 applied, 0 not applicable; `token_loss_as_baseline`
true, difference `{}` (lost: Substratum {'4':1}, glossary {'10^122':1}, FULL {'10^122':1}); 0 prediction/status table
rows; drift `d7794dc9..H` empty (`drift.json` sha256 `7c8890df…`, byte-identical to the predecessor's); `site_edits` [],
`h_independent` true. `read.added` gains D485–D487; removed and changed lists unchanged. Output digests: recheck.json
`8cba0698…`, delta.json `09bce805…`, delta.out `218c0f66…`, drift.out `4dcabfbf…`.
RUNBOOK §3 by-line reading: REPORT §§4–6 name no line of Main:224/226, Sub:46/48, appendix-b or FULL:5711/5713. D487
carries row X-70 (as D482); the X-70 calibration-chain lines (GR:58, GR:88, ch07:42, FULL:1907, Sub:157) are untouched.
PLAN §3 findings 1–4: no number, unit or comparison changes; no status label or table line; nothing made unconditional (all
three records add conditions or scope); no lattice/L→∞ statement. The d2c8d803 notes N1 (conditional on F's bytes; the
attestation now binds `fe3218f5…`), N3 (writer's delta note owed), N4, N5 (off-main support), N6 carry; N7 (D482 reason
line numbering) carries; D487's reason now writes "ch02:22 (24 in X)".

## 7. Clause (f) — PASS

**Run.** Simulated F `76aea271f800b733e836cf74743d2d9c0df31235` (local, single-parent child of H, Claude dates
2026-11-29T00:00:00Z) adds `a1exit-deletion-20261121/` with P's PREREG.md + blank line + S32-PROPOSED.md from line 9
(byte-identical to P's PREREG.md with PREREG-s32.diff applied, verified by `patch`), P's t0_jobs, and the candidate's
edits.json, ledger.json, stale-edit-records.json and four checkers, all equal to their §32.10 pins.
`ledger_check.py build` exit 0, M sha256 `9eccbcf8ac960b0289c921a124e610a73ecded651caebb0c85592ca5fa0bbccf` (704 sites).
`python3 -I -B …/item2i_check.py --plan 76aea271… --out item2i-result.json`: **exit 0**, clauses (a)–(e) hold; result
sha256 `ab404a5f62de639ba2c6e86b20db8559f31bc0905915e54527d7e830797e2916`, d-map `3e5ee276…`. Inputs all pass (M pin,
M built at H, pins of edits_check.py, item2i_check.py `e5f99ef6…`, stale-edit-records.json). (a): no finding;
`--static` exit 1 recorded only. Entries: b pass 191; c1 admitted 22, listed 5; c2 admitted 7, recorded 20; c3 admitted
119; d admitted 2; e listed 7. **150 admitted, 12 listed, 0 failing.**

**Independent re-derivation** (`scripts/rederive.py`, imports nothing from item2i_check.py): L_f re-implemented and
equal to the pinned `edits_check.line_map` on every file used (0 mismatches, control); the admitted sets re-derived from M
independently equal the checker's (c1 22, c2 7, c3 119; no extra, none missing); inputs read from the objects the result
names (frozen site map blob `297ce472…` at H = F, rows `5efa2ac1…`, edits `911bab3b…`, stale records `d5bcaba6…`, P edits
`ec384fdf…`, pin `e837e3db…`). Every condition of every admitted disposition re-derives. 34 admitted correspondences (c3 29, c1 4, c2 1) join
an H line whose text differs from the pin line (renamings and scope insertions landed after the pin); the clause condition
is correspondence under L_f, which holds for each, and the texts are recorded in clause-f.json.

**(d) reasons confirmed.** ch19:212 (D184) and FULL:5282 (D185): pin line has one H counterpart (212 / 5284); exactly one
stale record meets all six conditions; the H line matches neither PTR nor REPO_PAT. G1 item 4 reason ("#1591 rewrote
ch19:212; the clause at H reads exactly as D184's new text … so the A1 pointer the edit removes is gone"): at h the line
carries "classical probability — constrain the class." and no "A1"; `old_P` occurs 0 times in the file at H; at the
#1591 merge `9af64292` (an ancestor of H) `old_P` goes 1 → 0 against its first parent `13f5c66a` and `new_P` is present.
Confirmed for both.

**Listed sites classified** (#1169 c.7092885251 (a)): 8 finite-scoped, 4 carrying no finiteness statement (Main:748
heading; FULL:774 and ch02:144 generator (iii); Substratum:262 Theorem 24(iii) extension); none interrogative, open or
scoped by reference; none a defect.

Per-entry table (162 rows; the full evidence per row, with object ids and H lines, is in `clause-f.json`):

| # | Entry | Clause | Subject | Re-derived conditions (object ids in clause-f.json) | Verdict |
|---|---|---|---|---|---|
| 1 | 197 | c3 admitted | book/README.md:100 | via site_overrides; maps back to 100; sole H counterpart [100]; received ptr, frozen ptr | confirmed |
| 2 | 198 | c3 admitted | FULL:167 | via site_overrides; maps back to 167; sole H counterpart [167]; received ptr, frozen ptr | confirmed |
| 3 | 199 | c3 admitted | FULL:436 | via site_overrides; maps back to 436; sole H counterpart [436]; received none, frozen none | confirmed |
| 4 | 200 | c3 admitted | FULL:454 | via new_site_rules; maps back to 454; sole H counterpart [454]; received none, frozen none | confirmed |
| 5 | 201 | c3 admitted | FULL:464 | via site_overrides; maps back to 464; sole H counterpart [464]; received none, frozen none | confirmed |
| 6 | 202 | c3 admitted | FULL:494 | via site_overrides; maps back to 494; sole H counterpart [494]; received unit, frozen unit | confirmed |
| 7 | 203 | c3 admitted | FULL:617 | via site_overrides; maps back to 617; sole H counterpart [617]; received none, frozen none | confirmed |
| 8 | 204 | c3 admitted | FULL:638 | via new_site_rules; maps back to 638; sole H counterpart [638]; received ptr, frozen ptr | confirmed |
| 9 | 205 | c3 admitted | FULL:672 | via site_overrides; maps back to 672; sole H counterpart [672]; received none, frozen none | confirmed |
| 10 | 206 | c3 admitted | FULL:712 | via site_overrides; maps back to 712; sole H counterpart [712]; received unit, frozen unit | confirmed |
| 11 | 207 | c3 admitted | FULL:822 | via site_overrides; maps back to 822; sole H counterpart [822]; received unit, frozen unit | confirmed |
| 12 | 208 | c3 admitted | FULL:999 | via site_overrides; maps back to 999; sole H counterpart [999]; received none, frozen none | confirmed |
| 13 | 209 | c3 admitted | FULL:1087 | via site_overrides; maps back to 1087; sole H counterpart [1087]; received ptr, frozen ptr | confirmed |
| 14 | 210 | c3 admitted | FULL:1152 | via site_overrides; maps back to 1152; sole H counterpart [1152]; received unit, frozen unit | confirmed |
| 15 | 211 | c3 admitted | FULL:1220 | via site_overrides; maps back to 1220; sole H counterpart [1220]; received none, frozen none | confirmed |
| 16 | 212 | c3 admitted | FULL:1250 | via site_overrides; maps back to 1250; sole H counterpart [1250]; received unit, frozen unit | confirmed |
| 17 | 213 | c3 admitted | FULL:1270 | via site_overrides; maps back to 1270; sole H counterpart [1270]; received none, frozen none | confirmed |
| 18 | 214 | c1 listed | FULL:1282 | **finite-scoped**: The only finiteness on the H line (FULL:1282) is "An exact finite permutation has recurrent compressions", a property of a finite permutation used to delimit the exclusion to the iterated coarse description; it attributes no finiteness to S. Byte-identical twin of ch04:178. | classified |
| 19 | 216 | c3 admitted | FULL:1330 | via new_site_rules; maps back to 1330; sole H counterpart [1330]; received ptr, frozen ptr | confirmed |
| 20 | 217 | c3 admitted | FULL:1380 | via site_overrides; maps back to 1380; sole H counterpart [1380]; received unit, frozen unit | confirmed |
| 21 | 218 | c3 admitted | FULL:1510 | via site_overrides; maps back to 1510; sole H counterpart [1510]; received none, frozen none | confirmed |
| 22 | 219 | c3 admitted | FULL:1521 | via site_overrides; maps back to 1521; sole H counterpart [1521]; received none, frozen none | confirmed |
| 23 | 220 | c3 admitted | FULL:1573 | via site_overrides; maps back to 1573; sole H counterpart [1573]; received unit, frozen unit | confirmed |
| 24 | 221 | c3 admitted | FULL:1605 | via site_overrides; maps back to 1605; sole H counterpart [1605]; received unit, frozen unit | confirmed |
| 25 | 222 | c3 admitted | FULL:1719 | via site_overrides; maps back to 1719; sole H counterpart [1719]; received unit, frozen unit | confirmed |
| 26 | 223 | c1 admitted | FULL:3990 | frozen site exists (code unit); anchor on exactly one H line [3992]; it corresponds to p (H counterparts [3992]) | confirmed |
| 27 | 225 | c1 admitted | FULL:4919 | frozen site exists (code unit); anchor on exactly one H line [4921]; it corresponds to p (H counterparts [4921]) | confirmed |
| 28 | 226 | c2 admitted | FULL:4919 | p0_id FULL:4916; unique frozen s0 at The-Incompleteness-of-Observation-FULL.md:4917 (code unit); h corresponds to it | confirmed |
| 29 | 227 | c1 listed | FULL:4927 | **finite-scoped**: H counterpart FULL:4929: the only finiteness is "reciprocal transition counts under the counting hidden prior of a finite model in Chapter 6 §6.3", attributed to a stated finite model (the D483/D484 wording). The second anchor-carrying line, FULL:4829, states determinism of the bijection on S and no finiteness. | classified |
| 30 | 229 | c1 admitted | FULL:5150 | frozen site exists (code none); anchor on exactly one H line [5152]; it corresponds to p (H counterparts [5152]) | confirmed |
| 31 | 231 | c1 admitted | FULL:5222 | frozen site exists (code unit); anchor on exactly one H line [5224]; it corresponds to p (H counterparts [5224]) | confirmed |
| 32 | 233 | c1 admitted | FULL:5268 | frozen site exists (code unit); anchor on exactly one H line [5270]; it corresponds to p (H counterparts [5270]) | confirmed |
| 33 | 235 | c1 admitted | FULL:5477 | frozen site exists (code unit); anchor on exactly one H line [5479]; it corresponds to p (H counterparts [5479]) | confirmed |
| 34 | 237 | c1 admitted | FULL:5532 | frozen site exists (code unit); anchor on exactly one H line [5534]; it corresponds to p (H counterparts [5534]) | confirmed |
| 35 | 239 | c1 admitted | FULL:5664 | frozen site exists (code unit); anchor on exactly one H line [5666]; it corresponds to p (H counterparts [5666]) | confirmed |
| 36 | 241 | c1 admitted | FULL:5769 | frozen site exists (code unit); anchor on exactly one H line [5771]; it corresponds to p (H counterparts [5771]) | confirmed |
| 37 | 242 | c2 admitted | FULL:5769 | p0_id FULL:5766; unique frozen s0 at The-Incompleteness-of-Observation-FULL.md:5767 (code none); h corresponds to it | confirmed |
| 38 | 243 | c1 admitted | FULL:6092 | frozen site exists (code none); anchor on exactly one H line [6094]; it corresponds to p (H counterparts [6094]) | confirmed |
| 39 | 245 | c1 admitted | FULL:6265 | frozen site exists (code ptr); anchor on exactly one H line [6267]; it corresponds to p (H counterparts [6267]) | confirmed |
| 40 | 246 | c2 admitted | FULL:6265 | p0_id FULL:6262; unique frozen s0 at The-Incompleteness-of-Observation-FULL.md:6263 (code ptr); h corresponds to it | confirmed |
| 41 | 247 | c1 admitted | FULL:6428 | frozen site exists (code unit); anchor on exactly one H line [6430]; it corresponds to p (H counterparts [6430]) | confirmed |
| 42 | 249 | c3 admitted | book/appendix-a-prediction-status.md:30 | via site_overrides; maps back to 30; sole H counterpart [30]; received unit, frozen unit | confirmed |
| 43 | 250 | c3 admitted | book/appendix-a-prediction-status.md:85 | via site_overrides; maps back to 85; sole H counterpart [85]; received unit, frozen unit | confirmed |
| 44 | 251 | c3 admitted | book/appendix-a-prediction-status.md:217 | via site_overrides; maps back to 217; sole H counterpart [217]; received unit, frozen unit | confirmed |
| 45 | 252 | c3 admitted | book/appendix-b-derivations.md:92 | via site_overrides; maps back to 92; sole H counterpart [92]; received unit, frozen unit | confirmed |
| 46 | 253 | c3 admitted | book/appendix-b-derivations.md:415 | via site_overrides; maps back to 415; sole H counterpart [415]; received none, frozen none | confirmed |
| 47 | 254 | c3 admitted | book/appendix-c-objections.md:110 | via site_overrides; maps back to 110; sole H counterpart [110]; received ptr, frozen ptr | confirmed |
| 48 | 255 | c3 admitted | book/appendix-c-objections.md:273 | via site_overrides; maps back to 273; sole H counterpart [273]; received unit, frozen unit | confirmed |
| 49 | 256 | c3 admitted | book/ch01-observation.md:103 | via site_overrides; maps back to 103; sole H counterpart [103]; received none, frozen none | confirmed |
| 50 | 257 | c3 admitted | book/ch01-observation.md:121 | via new_site_rules; maps back to 121; sole H counterpart [121]; received none, frozen none | confirmed |
| 51 | 258 | c3 admitted | book/ch01-observation.md:131 | via site_overrides; maps back to 131; sole H counterpart [131]; received none, frozen none | confirmed |
| 52 | 259 | c3 admitted | book/ch01-observation.md:161 | via site_overrides; maps back to 161; sole H counterpart [161]; received unit, frozen unit | confirmed |
| 53 | 260 | c3 admitted | book/ch01-observation.md:284 | via site_overrides; maps back to 284; sole H counterpart [284]; received none, frozen none | confirmed |
| 54 | 261 | c3 admitted | book/ch02-substratum.md:8 | via new_site_rules; maps back to 8; sole H counterpart [8]; received ptr, frozen ptr | confirmed |
| 55 | 262 | c3 admitted | book/ch02-substratum.md:42 | via site_overrides; maps back to 42; sole H counterpart [42]; received none, frozen none | confirmed |
| 56 | 263 | c3 admitted | book/ch02-substratum.md:82 | via site_overrides; maps back to 82; sole H counterpart [82]; received unit, frozen unit | confirmed |
| 57 | 264 | c3 admitted | book/ch02-substratum.md:192 | via site_overrides; maps back to 192; sole H counterpart [192]; received unit, frozen unit | confirmed |
| 58 | 265 | c3 admitted | book/ch03-structural-realism.md:138 | via site_overrides; maps back to 138; sole H counterpart [138]; received none, frozen none | confirmed |
| 59 | 266 | c3 admitted | book/ch03-structural-realism.md:226 | via site_overrides; maps back to 226; sole H counterpart [226]; received ptr, frozen ptr | confirmed |
| 60 | 267 | c3 admitted | book/ch04-methodology.md:48 | via site_overrides; maps back to 48; sole H counterpart [48]; received unit, frozen unit | confirmed |
| 61 | 268 | c3 admitted | book/ch04-methodology.md:116 | via site_overrides; maps back to 116; sole H counterpart [116]; received none, frozen none | confirmed |
| 62 | 269 | c3 admitted | book/ch04-methodology.md:146 | via site_overrides; maps back to 146; sole H counterpart [146]; received unit, frozen unit | confirmed |
| 63 | 270 | c3 admitted | book/ch04-methodology.md:166 | via site_overrides; maps back to 166; sole H counterpart [166]; received none, frozen none | confirmed |
| 64 | 271 | c1 listed | book/ch04-methodology.md:178 | **finite-scoped**: Byte-identical to FULL:1282: "An exact finite permutation has recurrent compressions" is a property of a finite permutation, not of S. | classified |
| 65 | 273 | c3 admitted | book/ch05-gauge-structure.md:15 | via new_site_rules; maps back to 15; sole H counterpart [15]; received ptr, frozen ptr | confirmed |
| 66 | 274 | c3 admitted | book/ch05-gauge-structure.md:65 | via site_overrides; maps back to 65; sole H counterpart [65]; received unit, frozen unit | confirmed |
| 67 | 275 | c3 admitted | book/ch05-gauge-structure.md:195 | via site_overrides; maps back to 195; sole H counterpart [195]; received none, frozen none | confirmed |
| 68 | 276 | c3 admitted | book/ch06-matter-content.md:10 | via site_overrides; maps back to 10; sole H counterpart [10]; received none, frozen none | confirmed |
| 69 | 277 | c3 admitted | book/ch06-matter-content.md:62 | via site_overrides; maps back to 62; sole H counterpart [62]; received unit, frozen unit | confirmed |
| 70 | 278 | c3 admitted | book/ch06-matter-content.md:94 | via site_overrides; maps back to 94; sole H counterpart [94]; received unit, frozen unit | confirmed |
| 71 | 279 | c3 admitted | book/ch06-matter-content.md:208 | via site_overrides; maps back to 208; sole H counterpart [208]; received unit, frozen unit | confirmed |
| 72 | 280 | c3 admitted | book/ch15-quantum-engineering.md:113 | via site_overrides; maps back to 113; sole H counterpart [113]; received unit, frozen unit | confirmed |
| 73 | 281 | c3 admitted | book/ch18-beyond.md:188 | via site_overrides; maps back to 188; sole H counterpart [188]; received unit, frozen unit | confirmed |
| 74 | 282 | c3 admitted | book/ch18-beyond.md:196 | via site_overrides; maps back to 196; sole H counterpart [196]; received none, frozen none | confirmed |
| 75 | 283 | c3 admitted | book/ch19-open-problems.md:80 | via site_overrides; maps back to 80; sole H counterpart [80]; received none, frozen none | confirmed |
| 76 | 284 | c3 admitted | book/ch19-open-problems.md:152 | via site_overrides; maps back to 152; sole H counterpart [152]; received unit, frozen unit | confirmed |
| 77 | 285 | c3 admitted | book/ch19-open-problems.md:198 | via site_overrides; maps back to 198; sole H counterpart [198]; received unit, frozen unit | confirmed |
| 78 | 286 | c3 admitted | book/glossary.md:105 | via site_overrides; maps back to 105; sole H counterpart [105]; received unit, frozen unit | confirmed |
| 79 | 287 | c3 admitted | book/readers-guide.md:79 | via site_overrides; maps back to 79; sole H counterpart [79]; received ptr, frozen ptr | confirmed |
| 80 | 288 | c3 admitted | papers/Complexity.md:374 | via site_overrides; maps back to 374; sole H counterpart [374]; received none, frozen none | confirmed |
| 81 | 289 | c3 admitted | papers/Complexity.md:474 | via site_overrides; maps back to 474; sole H counterpart [474]; received unit, frozen unit | confirmed |
| 82 | 290 | c3 admitted | papers/GR.md:90 | via site_overrides; maps back to 90; sole H counterpart [90]; received none, frozen none | confirmed |
| 83 | 291 | c3 admitted | papers/Introduction.md:67 | via site_overrides; maps back to 67; sole H counterpart [67]; received none, frozen none | confirmed |
| 84 | 292 | c3 admitted | papers/Introduction.md:135 | via site_overrides; maps back to 135; sole H counterpart [135]; received unit, frozen unit | confirmed |
| 85 | 293 | c3 admitted | papers/Main.md:60 | via site_overrides; maps back to 60; sole H counterpart [60]; received ptr, frozen ptr | confirmed |
| 86 | 294 | c3 admitted | papers/Main.md:131 | via new_site_rules; maps back to 131; sole H counterpart [131]; received none, frozen none | confirmed |
| 87 | 295 | c3 admitted | papers/Main.md:159 | via site_overrides; maps back to 159; sole H counterpart [159]; received unit, frozen unit | confirmed |
| 88 | 296 | c1 admitted | papers/Main.md:356 | frozen site exists (code unit); anchor on exactly one H line [360]; it corresponds to p (H counterparts [360]) | confirmed |
| 89 | 298 | c1 admitted | papers/Main.md:358 | frozen site exists (code unit); anchor on exactly one H line [362]; it corresponds to p (H counterparts [362]) | confirmed |
| 90 | 299 | c2 admitted | papers/Main.md:358 | p0_id Main:352; unique frozen s0 at Main.md:354 (code none); h corresponds to it | confirmed |
| 91 | 300 | c1 admitted | papers/Main.md:564 | frozen site exists (code unit); anchor on exactly one H line [568]; it corresponds to p (H counterparts [568]) | confirmed |
| 92 | 301 | c2 admitted | papers/Main.md:564 | p0_id Main:558; unique frozen s0 at Main.md:560 (code none); h corresponds to it | confirmed |
| 93 | 302 | c1 admitted | papers/Main.md:568 | frozen site exists (code unit); anchor on exactly one H line [572]; it corresponds to p (H counterparts [572]) | confirmed |
| 94 | 304 | c1 admitted | papers/Main.md:586 | frozen site exists (code ptr); anchor on exactly one H line [590]; it corresponds to p (H counterparts [590]) | confirmed |
| 95 | 306 | c1 admitted | papers/Main.md:588 | frozen site exists (code unit); anchor on exactly one H line [592]; it corresponds to p (H counterparts [592]) | confirmed |
| 96 | 308 | c1 admitted | papers/Main.md:606 | frozen site exists (code unit); anchor on exactly one H line [610]; it corresponds to p (H counterparts [610]) | confirmed |
| 97 | 310 | c1 admitted | papers/Main.md:664 | frozen site exists (code none); anchor on exactly one H line [668]; it corresponds to p (H counterparts [668]) | confirmed |
| 98 | 311 | c2 admitted | papers/Main.md:664 | p0_id Main:658; unique frozen s0 at Main.md:660 (code none); h corresponds to it | confirmed |
| 99 | 312 | c1 admitted | papers/Main.md:732 | frozen site exists (code ptr); anchor on exactly one H line [736]; it corresponds to p (H counterparts [736]) | confirmed |
| 100 | 314 | c1 listed | papers/Main.md:748 | **carrying no finiteness statement**: H line 752 is the heading "### 4.6 Structural Exclusion of Observers from Fast-Mixing Regions"; no sentence states or uses finiteness of the substratum, the universe, S or the total configuration space. | classified |
| 101 | 316 | c1 admitted | papers/Main.md:780 | frozen site exists (code unit); anchor on exactly one H line [784]; it corresponds to p (H counterparts [784]) | confirmed |
| 102 | 318 | c3 admitted | papers/Medicine.md:35 | via site_overrides; maps back to 35; sole H counterpart [35]; received unit, frozen unit | confirmed |
| 103 | 319 | c3 admitted | papers/SM.md:14 | via site_overrides; maps back to 14; sole H counterpart [14]; received unit, frozen unit | confirmed |
| 104 | 320 | c3 admitted | papers/SM.md:30 | via new_site_rules; maps back to 30; sole H counterpart [30]; received ptr, frozen ptr | confirmed |
| 105 | 321 | c3 admitted | papers/SM.md:36 | via site_overrides; maps back to 36; sole H counterpart [36]; received none, frozen none | confirmed |
| 106 | 322 | c3 admitted | papers/SM.md:60 | via new_site_rules; maps back to 60; sole H counterpart [60]; received ptr, frozen ptr | confirmed |
| 107 | 323 | c3 admitted | papers/SM.md:202 | via site_overrides; maps back to 202; sole H counterpart [202]; received unit, frozen unit | confirmed |
| 108 | 324 | c3 admitted | papers/SM.md:242 | via site_overrides; maps back to 242; sole H counterpart [242]; received none, frozen none | confirmed |
| 109 | 325 | c3 admitted | papers/SM.md:286 | via site_overrides; maps back to 286; sole H counterpart [286]; received unit, frozen unit | confirmed |
| 110 | 326 | c3 admitted | papers/SM.md:302 | via site_overrides; maps back to 302; sole H counterpart [302]; received unit, frozen unit | confirmed |
| 111 | 327 | c3 admitted | papers/SM.md:434 | via site_overrides; maps back to 434; sole H counterpart [434]; received unit, frozen unit | confirmed |
| 112 | 328 | c3 admitted | papers/SM.md:440 | via site_overrides; maps back to 440; sole H counterpart [440]; received unit, frozen unit | confirmed |
| 113 | 329 | c3 admitted | papers/SM.md:456 | via site_overrides; maps back to 456; sole H counterpart [456]; received unit, frozen unit | confirmed |
| 114 | 330 | c3 admitted | papers/SM.md:535 | via site_overrides; maps back to 535; sole H counterpart [535]; received unit, frozen unit | confirmed |
| 115 | 331 | c3 admitted | papers/SM.md:539 | via site_overrides; maps back to 539; sole H counterpart [539]; received unit, frozen unit | confirmed |
| 116 | 332 | c3 admitted | papers/SM.md:543 | via site_overrides; maps back to 543; sole H counterpart [543]; received unit, frozen unit | confirmed |
| 117 | 333 | c3 admitted | papers/SM.md:645 | via site_overrides; maps back to 645; sole H counterpart [645]; received unit, frozen unit | confirmed |
| 118 | 334 | c3 admitted | papers/SM.md:711 | via site_overrides; maps back to 711; sole H counterpart [711]; received unit, frozen unit | confirmed |
| 119 | 335 | c3 admitted | papers/SM.md:713 | via site_overrides; maps back to 713; sole H counterpart [713]; received unit, frozen unit | confirmed |
| 120 | 336 | c3 admitted | papers/SM.md:751 | via site_overrides; maps back to 751; sole H counterpart [751]; received unit, frozen unit | confirmed |
| 121 | 337 | c3 admitted | papers/SM.md:783 | via site_overrides; maps back to 783; sole H counterpart [783]; received unit, frozen unit | confirmed |
| 122 | 338 | c3 admitted | papers/SM.md:801 | via site_overrides; maps back to 801; sole H counterpart [801]; received unit, frozen unit | confirmed |
| 123 | 339 | c3 admitted | papers/SM.md:803 | via site_overrides; maps back to 803; sole H counterpart [803]; received none, frozen none | confirmed |
| 124 | 340 | c3 admitted | papers/SM.md:813 | via site_overrides; maps back to 813; sole H counterpart [813]; received unit, frozen unit | confirmed |
| 125 | 341 | c3 admitted | papers/SM.md:817 | via site_overrides; maps back to 817; sole H counterpart [817]; received unit, frozen unit | confirmed |
| 126 | 342 | c3 admitted | papers/SM.md:1138 | via site_overrides; maps back to 1138; sole H counterpart [1138]; received unit, frozen unit | confirmed |
| 127 | 343 | c3 admitted | papers/SM.md:1140 | via site_overrides; maps back to 1140; sole H counterpart [1140]; received unit, frozen unit | confirmed |
| 128 | 344 | c3 admitted | papers/SM.md:1144 | via site_overrides; maps back to 1144; sole H counterpart [1144]; received unit, frozen unit | confirmed |
| 129 | 345 | c3 admitted | papers/SM.md:1261 | via site_overrides; maps back to 1261; sole H counterpart [1261]; received unit, frozen unit | confirmed |
| 130 | 346 | c3 admitted | papers/SM.md:1267 | via site_overrides; maps back to 1267; sole H counterpart [1267]; received unit, frozen unit | confirmed |
| 131 | 347 | c3 admitted | papers/SM.md:1300 | via site_overrides; maps back to 1300; sole H counterpart [1300]; received unit, frozen unit | confirmed |
| 132 | 348 | c3 admitted | papers/SM.md:1302 | via site_overrides; maps back to 1302; sole H counterpart [1302]; received unit, frozen unit | confirmed |
| 133 | 349 | c3 admitted | papers/SM.md:1520 | via site_overrides; maps back to 1520; sole H counterpart [1520]; received none, frozen none | confirmed |
| 134 | 350 | c3 admitted | papers/SM.md:1536 | via site_overrides; maps back to 1536; sole H counterpart [1536]; received unit, frozen unit | confirmed |
| 135 | 351 | c3 admitted | papers/SM.md:1546 | via site_overrides; maps back to 1546; sole H counterpart [1546]; received none, frozen none | confirmed |
| 136 | 352 | c3 admitted | papers/SM.md:1582 | via site_overrides; maps back to 1582; sole H counterpart [1582]; received none, frozen none | confirmed |
| 137 | 353 | c3 admitted | papers/SM.md:1656 | via site_overrides; maps back to 1656; sole H counterpart [1656]; received unit, frozen unit | confirmed |
| 138 | 354 | c1 listed | papers/Structure.md:718 | **finite-scoped**: H line 718: "the overall recurrence time of a finite representative"; finiteness is attributed to a finite representative, and the conclusion is conditioned on the effective-mixing hypothesis and C2 in its timescale form. | classified |
| 139 | 355 | c2 admitted | papers/Structure.md:718 | p0_id Structure:718; unique frozen s0 at Structure.md:718 (code unit); h corresponds to it | confirmed |
| 140 | 356 | c3 admitted | papers/Structure.md:730 | via new_site_rules; maps back to 730; sole H counterpart [730]; received ptr, frozen ptr | confirmed |
| 141 | 357 | c3 admitted | papers/Structure.md:732 | via new_site_rules; maps back to 732; sole H counterpart [732]; received ptr, frozen ptr | confirmed |
| 142 | 358 | c3 admitted | papers/Structure.md:734 | via site_overrides; maps back to 734; sole H counterpart [734]; received unit, frozen unit | confirmed |
| 143 | 359 | c3 admitted | papers/Structure.md:1000 | via site_overrides; maps back to 1000; sole H counterpart [1000]; received none, frozen none | confirmed |
| 144 | 360 | c3 admitted | papers/Structure.md:1110 | via site_overrides; maps back to 1110; sole H counterpart [1110]; received none, frozen none | confirmed |
| 145 | 361 | c3 admitted | papers/Structure.md:1165 | via site_overrides; maps back to 1165; sole H counterpart [1165]; received none, frozen none | confirmed |
| 146 | 362 | c3 admitted | papers/Structure.md:1224 | via site_overrides; maps back to 1224; sole H counterpart [1224]; received unit, frozen unit | confirmed |
| 147 | 363 | c3 admitted | papers/Substratum.md:56 | via site_overrides; maps back to 56; sole H counterpart [56]; received unit, frozen unit | confirmed |
| 148 | 364 | c3 admitted | papers/Substratum.md:60 | via site_overrides; maps back to 60; sole H counterpart [60]; received none, frozen none | confirmed |
| 149 | 365 | c3 admitted | papers/Substratum.md:98 | via site_overrides; maps back to 98; sole H counterpart [98]; received unit, frozen unit | confirmed |
| 150 | 366 | c3 admitted | papers/Substratum.md:401 | via site_overrides; maps back to 401; sole H counterpart [401]; received unit, frozen unit | confirmed |
| 151 | 367 | c3 admitted | papers/Substratum.md:415 | via site_overrides; maps back to 415; sole H counterpart [415]; received none, frozen none | confirmed |
| 152 | 368 | c3 admitted | papers/Substratum.md:533 | via site_overrides; maps back to 533; sole H counterpart [533]; received unit, frozen unit | confirmed |
| 153 | 369 | c3 admitted | papers/Substratum.md:542 | via site_overrides; maps back to 542; sole H counterpart [542]; received unit, frozen unit | confirmed |
| 154 | 370 | d admitted | ptr site FULL:5282 has no edit | pin line 5282, one H counterpart [5284]; exactly one stale record meets all six conditions: ['D185']; no PTR, no REPO_PAT; G1 item 4 reason holds at h (old_P 1→0 at #1591 merge 9af64292, new_P present) | confirmed |
| 155 | 371 | d admitted | ptr site book/ch19-open-problems.md:212 has no edit | pin line 212, one H counterpart [212]; exactly one stale record meets all six conditions: ['D184']; no PTR, no REPO_PAT; G1 item 4 reason holds at h (old_P 1→0 at #1591 merge 9af64292, new_P present) | confirmed |
| 156 | 372 | e listed | FULL:770 | **finite-scoped**: "For a finite set of hidden configurations C_H with the uniform hidden prior and any bijection σ of C_H ..."; the \|C_H\|!-element subgroup is stated under that explicit hypothesis. Byte-identical twin of ch02:140. | classified |
| 157 | 373 | e listed | FULL:774 | **carrying no finiteness statement**: Generator (iii): a decoupled ancillary factor "of any dimension"; the only finiteness-related clause is that an infinite factor under uniform counting has no normalization and is not covered, a scope limit on the factor, not a statement or use of finiteness of S. Twin of ch02:144; at X the line is spliced by D371/D373 (= D370/D372), which keep that limit. | classified |
| 158 | 374 | e listed | book/ch02-substratum.md:140 | **finite-scoped**: Byte-identical to FULL:770: explicit "For a finite set of hidden configurations C_H" hypothesis. | classified |
| 159 | 375 | e listed | book/ch02-substratum.md:144 | **carrying no finiteness statement**: Byte-identical to FULL:774 at H: factor of any dimension; the infinite-factor clause is a normalization limit on the factor, not a finiteness statement about S. Spliced at X by D370/D372. | classified |
| 160 | 376 | e listed | papers/Main.md:768 | **finite-scoped**: Observer-selection corollary: its one finiteness statement is "For an equilibrium macrostate of a finite representative of (S, φ), canonical typicality ..."; finiteness is attributed to a finite representative, and the selection rule is conditional on (EM) at the stated rate. | classified |
| 161 | 377 | e listed | papers/SM.md:122 | **finite-scoped**: Area-law lemma for the mod-q wave equation in the uniform state class under H-μ(φ,Θ), "assumed as a hypothesis and not adopted"; "a finite carrier's counting law" is named only as the finite alternative that finite-window data cannot distinguish. No finiteness of S is stated or used. | classified |
| 162 | 378 | e listed | papers/Substratum.md:262 | **carrying no finiteness statement**: Theorem 24(iii) extension: "a fixed-interface result for a factor of any cardinality"; an unnormalizable infinite factor is excluded by normalization, not by finiteness of S. Spliced at X by D362/D364, which add "the uniform hidden prior on a finite C_H" as the theorem hypothesis (finite-scoped at X). | classified |

## Findings

| Id | Site | Class |
|---|---|---|
| N-A | Sub:48 s2 (D487) vs ch07:14, GR:12/454: supplied baryon fraction not named | note, non-blocking (empirical input, not finiteness; no value stated; "proposed"; owner-verbatim Q15) |
| N-B | D487 `part` 3 | note (bookkeeping; no checker reads paper parts) |
| N-C | D485/D486 pointer "Chapter 1 §1.2" | note (term used there, defined in glossary; owner-exact wording) |
| N-D | GR:364 / ch07:191 / appC:321 / preface vs SM:1550 / Sub:48 on H-count | note, owner-ruled (Q13 horizon-entropy vs total-storage distinction) |
| N-E | appendix-b:48 vs Main:284 prior wording | note (same status and condition; interpretive wording) |
| — | Q14-review N1 (heading style), d2c8d803 delta notes N1–N4 and carried notes, #1468 notes N1, N3–N7 | carried notes on unchanged lines |

No blocking finding. G1 and D-2 are closed; the D443 heading is accurate; D487 is correct against GR:452/454/466/470,
ch02:22 (24 in X) and ch07:14.

## Limits

- X is my reconstruction from the pinned files, not a designated commit. The simulated F is local and not F.
- For lines unchanged since d2c8d803 I rely on the reused reviews through byte identity, as stated in item 1; my own
  cross-document check targeted the listed topics and every changed line.
- I ran item2i_check, ledger_check build, edits_check --simulate/--static and the #1468 recheck; I did not run
  preserve_check, guards_check, Lean or CI, which belong to the final mechanical verification.

## Files (`SP/rv-final-477/`)

`review.md`, `clause-f.json`, `progress.md`; `item2i-result.json` (+ `.d-map.json`), `rederive.json`, `ledger-build.out`,
`item2i.out`, `sim.out`, `static.out`; `r1468/`; `scripts/` (buildx.py, rederive.py, clausef.py, mirror.py); `X-e5/`,
`X-d2/`, `src/`, `prior/`, `clone/`, `wt-audit/`; owner records `g1-comment.txt`, `q13.txt`.
