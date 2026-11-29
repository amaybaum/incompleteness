# DRAFT: the G1 amendment of the frozen A1 plan (not the plan commit; not adopted)

This directory drafts the amendment that owner decision G1 authorizes (#1477 comment 7243278198, `amaybaum`,
2026-11-28T17:46:36Z). It amends the frozen plan P = `4c79be642ca631573f06b444903be75ec4f5e2b6` at
H = `feca0cd4368d8845ea9570f77844df19098b81d8`. The changes come from the route assessment's list ("what P's amendment
must say", #1477 comment 7243245360). The files here are inputs to an independent review. The plan commit itself is
written later, on the plan branch.

- `S32-PROPOSED.md`: the full proposed text of the one changed section, §32, which is appended to PREREG.md. No earlier
  section changes.
- `PREREG-s32.diff`: the same text as a unified diff against `4c79be64:…/a1exit-deletion-20261121/PREREG.md`.
- `stale-edit-records.json`: the 17 edit records of G1 item 4 at H.
- `q2-edit-records.json` and `q2-trace.md`: the records of owner decision Q2 (D413–D426 and the D251/D252 re-cut)
  and the trace of each to its finding of the scientific delta review.
- `q3-edit-records.json` and `q3-trace.md`: the records of owner decision Q3 (D427–D437) and the trace of each to its
  finding and to the record it is worded as.
- `q4-edit-records.json` and `q4-trace.md`: the records of owner decision Q4 (D438–D442) and the trace of each to its
  finding and to the conditions of GR §8.5(b).
- `q7-edit-records.json` and `q7-trace.md`: the records of owner decision Q7 (D443–D464 and the re-cuts of D070,
  D202, D203 and D243) and the trace of each to its site in the adjudication of `4620565c`.
- `q8-edit-records.json` and `q8-trace.md`: the records of owner decision Q8 (D465–D468) and the trace of each to
  ruling (c) of the independent review of the Q7 correction unit.
- `q10-edit-records.json` and `q10-trace.md`: the records of owner decision Q10 (D469–D473) and the trace of each to
  findings F1 and F2 of the independent review of the Q8 records.
- `q11-edit-records.json` and `q11-trace.md`: the records of owner decision Q11 (D474–D478 and the re-cut of D457) and
  the trace of each to findings N1–N3 and the ch14:184 note of the completeness sweep.
- `q12-edit-records.json` and `q12-trace.md`: the records of owner decision Q12 (D479–D481) and the trace of each to
  finding R1 of the combined independent review of the Q10 and Q11 corrections.
- `q13-edit-records.json` and `q13-trace.md`: the records of owner decision Q13 (D482–D484) and the trace of each to
  finding F1 of the final scientific delta review and defect D-1 of the item 2 (ii) classification of `47ab8c0d`.
- `q14-edit-records.json` and `q14-trace.md`: the records of owner decision Q14 (D485–D487 and the re-cut of D443), the
  part corrections of D472, D473, D477, D478, D480 and D481 (made in their record files), and the trace of each to its
  source: the mechanical verification of `47ab8c0d`, finding G1 of the final scientific delta review of `d2c8d803` and
  defect D-2 of the item 2 (ii) classification of `d2c8d803`.
- `q15-trace.md`: the re-cut of D487 under owner decision Q15, made in place in `q14-edit-records.json`, and its trace
  to finding F1 of the independent review of the Q14 corrections.
- `item2ii-lexical-false-positives.json`: the eleven lexical false positives of §32.3 item 2 (ii), as clarified by
  owner decision Q13, each with its location in X, its text, its matching pattern and its reason.
- `at-h-uniqueness.json`: the uniqueness of every other record at H.
- `edits.json` and `ledger.json`: the final edit list (477 records) and its ledger at H (475 splices in 49 files),
  pinned in §32.10. The plan commit carries them in the plan's record directory.
- `splice-classes-at-h.json`: the class of each of the 399 splices.
- `RECONCILIATION-H.md`: the merges since `53c6601a`, O-14, and a summary of the three files above.
- `scripts/`: `recut.py`, `check_at_h.py` and `reconcile_sim.py`. They only read git objects. Set `OI_REPO` to a clone,
  then run `python3 -I scripts/recut.py stale-edit-records.json`, `python3 -I scripts/check_at_h.py
  at-h-uniqueness.json` and `python3 -I scripts/reconcile_sim.py splice-classes-at-h.json`.

## Open points for the independent review

Some of the frozen checkers were run at H as probes. Each probe ran P's checkers on P's record directory with
`edits.json` replaced by the list re-cut as `stale-edit-records.json` states (402 records), on a scratch checkout. The
outputs are not retained. The re-cut ledger was built by `preserve_check.py --build-ledger`: 400 splices in 44 files at
H, 0 validation findings.

1. **`preserve_check.py --self-test` fails at H on two controls.** The other 113 pass.
   - "verify-run: the workflow base … is required in the object store". The verify-run controls run only when the
     ledger base starts with `53c6601a` (l.1245), and otherwise fail.
   - "the unedited base fails every one the plan adds". At H, #1607 has already removed two `SCOPE_ABSENT` forms in ch02
     and FULL ("…independently prepared finite"), so the count control no longer holds.

   The frozen self-test cannot pass at any new ledger base without a checker change. G1 item 3 lists no checker change,
   and the assessment assumed the checkers stay frozen. This needs an owner decision, for example a scoped checker
   correction with its own review, before §9 can pass at H.
2. **`preserve_check.py --reconcile 4c79be64` reports 180 drift entries at H.** It models one changed region per file.
   Every drift entry falls into a class of §32.2:
   - 162 span moves, all with byte-identical old and new;
   - 4 withdrawn;
   - 5 with changed bytes (the P re-cuts other than D369);
   - 4 §31 records whose span moved (D026, D363, D364, D369);
   - 5 added.

   §32.2 therefore reads its structured result per entry, not its pass verdict. The reviewer should confirm that this
   is the "reconciliation" G1 authorizes.
3. **`edits_check.py --commit H --simulate` fails on one residual line.** `AGENTS.md:1665` (§A.50 item 2, "the A1
   retirement plan of #1169") names the retirement and states no premise.
4. **`edits_check.py --pins --commit H` reports 2 unresolved pins.** They are in
   `tools/ledger_coverage/adapters/a1_controls.py:504`, a tracked control of the tool. It pins "The sixth of the
   framework's structural assumptions A1–A6" in `glossary.md` and FULL, which D220 and D221 change.
5. **`edits_check.py --repo-scan --simulate --final --commit H` reports 36 unexplained lines.** 33 lie in
   `tools/ledger_coverage/` (landed by #1557 after `53c6601a`), 2 in `.github/workflows/pdf-build.yml` and 1 in
   `AGENTS.md`.

   Points 3–5 come from files that landed after the old base. Under "no tool references" the amendment does not name
   the tool. Whether these lines are classified, excluded by a checker change or handled by an edit to the tool's files
   is an owner question. None of them is a manuscript site.
6. **`edits_check.py --static` sitemap cross-check: 192 of 194.** Against the frozen map, ch19:212 and FULL:5282 have
   no edit once D184 and D185 are withdrawn. The restated item 2 (i) checks against the map rebuilt at H, which needs
   `ledger_check.py build` at H. That was not run here.
7. **Context changed outside the splice.** D056 changed by #1607; D170–D173 by #1591; D403 and D410–D412 by #1589.
   Their bytes still apply once, but §9 step 3 asks whether each `new` still reads correctly in its changed line. A
   byte change is not authorized by G1.
8. **The O-13 records enter `edits.json`.** D402 (re-cut), D403 and D410–D412 enter with their adopted bytes, which
   are checked against O-13's sha256. G1 item 3 does not list them separately; the reviewer confirms that this falls
   under "the new H and its reconciliation" and G1 item 4.
9. **Gap 8, the docstring.** `preserve_check.py`'s docstring says "four coverage entries". Correcting it would change
   the checker, so §32.4 governs instead and the docstring is left as it is. Point 1 may reopen this.
10. **Pins.** The `edits.json` and `ledger.json` pins in §32.10 are filled with the digests of the final files here.
   The checker pins are those of the corrected checkers (Q1, Q1b) and of `item2i_check.py` (Q6);
   `t0_jobs_44939798305.json` keeps its §31.31 pin.

## Independent review

The draft at `c20f1fb412815d587663f3990874422beb7692ca` was reviewed independently: verdict ACCEPT-WITH-NITS, review
`evidence/reviews-20261128/g1-amendment-review.md` on branch `tools/a1-evidence-reviews-20261128`, sha256
`20ca8f266486197f37c27ae1a37bbec7f60b022a06723bb49c8aa539d09aa45a`. Its corrections C1–C6 are applied in
`S32-PROPOSED.md` and `PREREG-s32.diff`. It rules points 2 and 6–10 fine as drafted, and points 1 and 3–5 a
verification gap needing an owner decision: P's frozen checkers cannot return PASS at H without a scoped correction.

## The Q1 checker correction

Owner decision Q1 (`amaybaum`, #1477 comment 7243855204, 2026-11-28T18:31:29Z) authorizes a scoped correction of the
plan's two frozen checkers. `checkers/` holds the corrected copies and their diffs against `4c79be64`:

- `preserve_check.py` (`preserve_check.py.diff`): the trial-verdict controls run on their fixture base `53c6601a`
  whatever the ledger under test; one control that a child of `53c6601a` is rejected against the ledger base H; the
  base-count control subtracts, at H, exactly the two absent forms #1607 removed, which stay listed.
- `edits_check.py` (`edits_check.py.diff`): data only (no line removed): 36 `EXPLAINED` entries, each the exact path
  and its whole line at H as the substring (each occurs once in its file at H), each with its own reason; one `PIN_OK`
  entry for the literal at `tools/ledger_coverage/adapters/a1_controls.py:504`, which yields both unresolved pins.
- `runs-at-h.json`: the checks of §32.6 run at H in a disposable clone with a stand-in for F's record directory (P's
  record directory, the corrected checkers, `edits.json` re-cut per `stale-edit-records.json`, the ledger built at H,
  and PREREG.md with this §32 appended and its two PENDING pins filled with the probe's digests). Exit statuses decide.
- `negative-controls.json`: the controls that the corrections let no retirement violation pass, with each outcome.

Owner decision Q1b (`amaybaum`, #1477 comment 7244863409, 2026-11-28T19:52:06Z) authorizes three further corrections:

- `edits_check.py`: each of the 36 `EXPLAINED` entries carries its expected occurrence count, 1, and `--repo-scan`
  fails on any other count (a missing file counts 0); `--simulate` clears `AGENTS.md:1665` by one exact-path,
  exact-line entry, only when the line equals its full text at H and is the only such line in the file.
- `guards_check.py` (`guards_check.py.diff`): the 44 guard line numbers re-keyed +31 to the simulated R7 guard at H.
  This also restores P25 and P26, whose `*` literal had resolved to the empty string at the old line. No logic change.

With these, every check of §32.6 passes at H (`checkers/runs-at-h.json`) except `edits_check.py --static` against the
site map rebuilt at H (51 findings, unchanged by the corrections; the §32.3 (i) reading is owed at D2) and
`preserve_check.py --reconcile` (exit 1 by design, read entry by entry under §32.2). `checkers/negative-controls.json`
records the seven required cases, the `AGENTS.md:1665` controls and the `guards_check.py` controls.

## The Q2 records

Owner decision Q2 (`amaybaum`, #1477 comment 7245310466, 2026-11-28T20:28:21Z) answers the three findings of the
scientific delta review. It authorizes new records at the four "hold for every bijection" sites (D413–D419), the
H-count condition through [GR §8.5(b)] at the seven sites of finding 2 (D420–D426), and a re-cut of D251/D252's `new`
to a finite-substratum scoping. `q2-edit-records.json` holds them and `q2-trace.md` traces each record to its finding
and its wording. §32.2 states the additions: 416 records, 414 splices in 45 files. Juno:244, ch06:14 (FULL:1525) and
appendix-c:239 (FULL:6396), which `q2-trace.md` reports, are not covered by Q2; Q3 disposes of them.

## The Q3 records

Owner decision Q3 (`amaybaum`, #1477 comment 7250499138, 2026-11-29T04:11:05Z) authorizes one record at Juno:244,
worded as D418 (D427), and records worded as D420–D426 at the sites that a non-author classification of every H-slope
line at H finds to carry the same defect, each with its direct FULL mirror (D428–D437). The classification is on
`tools/a1-evidence-reviews-20261128` at `d2134cd2269da0131058862cd7f8ac3fe782bf50`
(`evidence/reviews-20261128/hslope-classification/`, `sites.tsv` sha256 `b1b28d5b…`): ch04:28, ch04:142, ch06:14,
ch07:90 and appendix-c:239. D251/D252 keep their committed wording. `q3-edit-records.json` holds the records and
`q3-trace.md` traces them. §32.2 states the additions: 427 records, 425 splices in 46 files.

## The Q4 records

Owner decision Q4 (`amaybaum`, #1477 comment 7251598127, 2026-11-29T06:01:19Z) authorizes five records for findings
A–C of the scientific delta re-review of `12ee265f`: appendix-a:117 and its FULL mirror (D438, D439), Structure:467
(D440) and ch14:144 and its FULL mirror (D441, D442). Each states the conditions under which GR §8.5(b) establishes the
horizon calibration, the area-law coefficient or, for C, the entropy bound through the horizon calibration.
`q4-edit-records.json` holds the records and `q4-trace.md` traces them. §32.2 states the additions: 432 records, 430
splices in 48 files.

## The joint review's corrections and the final pins

The joint review of `a65793a0` (`evidence/reviews-20261128/joint-review-a65793a0.md` on
`tools/a1-evidence-reviews-20261128`, at `c95a2807a7974b62876911d9bf7a029c5a548014`) lists findings P1–P8. P2 and
P4–P8 are applied in `S32-PROPOSED.md` and `RECONCILIATION-H.md`: rule 6 of §32.6 as the review words it, §32.9
restated, the Q3 and Q4 records in the class "added", 391 for 384, the consequences of #1554 and #1578 in §32.2
step 1, and the safeguard reviews in §32.8. P1, the deciding rule of §32.3 (i), is answered by owner decision Q6 (below).

P3: `edits.json` and `ledger.json` are committed here and pinned in §32.10. `ledger.json` was written by
`preserve_check.py --build-ledger` at its pin. In a disposable clone at H, with the record directory placed as a
stand-in for F (P's PREREG.md with this §32 appended, P's `t0_jobs_44939798305.json` and the checkers at their
pins), `preserve_check.py --verify-pins` and `--verify-ledger` both exit 0. The class counts of §32.2 are re-measured
by the pinned `preserve_check.py --reconcile` there. The checkers are unchanged, and the runs of §32.6 on the final
candidate are still owed.

## Owner decision Q6 and the item 2 (i) evaluator

Owner decision Q6 (`amaybaum`, #1477 comment 7252791074, 2026-11-29T07:57:06Z) adopts the N1 criterion,
`revised-spec.md` at `d280fa4a` (sha256 `d7a636ab…`), for the final-candidate run, with R-A to R-E and without O-1.
`S32-PROPOSED.md` carries its text in §32.3 item 2 (i), the `edits_check.py` entry of §32.6 and §32.10.
`checkers/item2i_check.py` implements clauses (a)–(e) from that text alone, imports the pinned `edits_check.py`'s
functions and changes no checker. It writes a structured result, one entry per site or finding with its clause,
disposition and evidence, and lists the admitted dispositions and listed sites that clause (f) gives the reviewer; its
exit status decides. Its pin in §32.10 counts once an independent review accepts these exact bytes.

## The Q7 records

Owner decision Q7 (`amaybaum`, #1477 comment 7254375471, 2026-11-29T10:21:04Z) approves the correction unit of the
adjudication of `4620565c` (`evidence/reviews-20261128/adjudication-4620565c/` on `tools/a1-evidence-reviews-20261128`
at `6db06c47ee7ffcb920ef358fab81a4a56b57d6ce`). `q7-edit-records.json` holds 22 new records (D443–D464) and the
re-cuts of D070 (site B), D243 (site C) and D202/D203 (site D), each changing only `new`; `q7-trace.md` traces them.
List entry 6 (Computation:17) has no record and is held for an owner decision: its correction lies in the sentence
that carries the P vs NP claim Q7 defers. §32.2 states the additions: 454 records, 452 splices in 48 files.
`edits.json`, `ledger.json` and the pins of §32.10 are not changed here; they are rebuilt and pinned after the
independent review. No `.tex` or PDF is regenerated.

## The Q8 records

Owner decision Q8 (`amaybaum`, #1477 comment 7254756550, 2026-11-29T10:55:10Z) authorizes the combined correction at
Computation:17 (D465) and its companions at Computation:180 (D466), ch14:184 and its FULL mirror (D467, D468), worded
as ruling (c) of the independent review of the Q7 correction unit (`evidence/reviews-20261128/q7-correction-review-486ce9eb.md`
on `tools/a1-evidence-reviews-20261128` at `99343edd04e2c2ad781555532caedc16741c310c`). N1 stays as adjudicated; N2
and the abstract's "cannot principled-ly supply" go to separate Issues. `q8-edit-records.json` holds the records and
`q8-trace.md` traces them. §32.2 states the additions: 458 records, 456 splices in 48 files. `edits.json`,
`ledger.json` and the pins of §32.10 are not changed here.

## The Q10 records

Owner decision Q10 (`amaybaum`, #1477 comment 7254999375, 2026-11-29T11:16:30Z) authorizes five records for findings
F1 and F2 of the independent review of the Q8 records (`evidence/reviews-20261128/q8-records-review-f68aac32.md` on
`tools/a1-evidence-reviews-20261128` at `e9ec6f94499ac018de967fe4ca4b1b52e3204ad7`): ch14:206 and its FULL mirror
(D469, D470), book/README.md:82 (D471) and ch14:184's sentence "They do not deliver content …" and its FULL mirror
(D472, D473). Each scopes the structural silence to a finite substratum and leaves the general silence unconditioned.
`q10-edit-records.json` holds the records and `q10-trace.md` traces them. §32.2 states the additions: 463 records, 461
splices in 48 files. The 458-record candidate below stays as committed: `edits.json`, `ledger.json` and the pins of
§32.10 are not changed here, and are rebuilt and re-pinned after the review.

## The Q11 records

Owner decision Q11 (`amaybaum`, #1477 comment 7255509511, 2026-11-29T12:01:20Z) adds the completeness sweep's four new
findings to the same correction unit (`evidence/reviews-20261128/structural-silence-sweep-1ab6fa73/review.md` on
`tools/a1-evidence-reviews-20261128` at `136a1992b530b375e8aef23e828fbc7953922429`). The records are:

- Computation:226 (D474);
- a re-cut of D457 at Computation:278, whose `old` and `new` extend over the next sentence;
- Computation:206 and :204 (D475, D476);
- the sentence of ch14:184 before D472 and its FULL mirror (D477, D478).

S1–S3 are deferred. `q11-edit-records.json` holds the records and the re-cut, and `q11-trace.md` traces them. §32.2
states the additions: 468 records, 466 splices in 48 files. `edits.json`, `ledger.json` and the pins are not changed
here.

## The Q12 records

Owner decision Q12 (`amaybaum`, #1477 comment 7256162275, 2026-11-29T12:55:36Z) authorizes three records for finding R1
of the combined independent review of the Q10 and Q11 corrections
(`evidence/reviews-20261128/q10-q11-combined-review-6a0e2015.md` on `tools/a1-evidence-reviews-20261128` at
`08442347491034266694653917f3f3412976666f`), in the review's exact wording: Computation:218 (D479) and ch14:188 and its
FULL mirror (D480, D481). Each scopes "because the latter cannot deliver it" to a finite substratum, as D476 does at
Computation:204. `q12-edit-records.json` holds the records and `q12-trace.md` traces them. §32.2 states the additions:
471 records, 469 splices in 48 files.

## The final pins (Q7, Q8)

Under G1 item 3, Q4 and Q7 ("Pin the corrected candidate"), `edits.json` holds the 458 records: the 432 records above,
the Q7 re-cuts of D070, D202, D203 and D243 (only `new` changes, and `revised` names §32 (Q7); D070 and D243 carry the
Q7 reasons and authority, nit N3 of the Q7 correction review), and D443–D468 in P's schema. Without the Q7 and Q8
records the same builder reproduces the 432-record `edits.json` byte for byte. `ledger.json` was written by the pinned
`preserve_check.py --build-ledger` at a simulated F carrying the record directory: 456 splices in 48 files, 2
retained-site records, 0 validation findings. The class counts of the Q7 and Q8 blocks of §32.2 are measured by the
pinned `preserve_check.py --reconcile` there, and §32.10 pins both files. The checkers and `stale-edit-records.json`
are unchanged.

## The final pins (Q10, Q11, Q12)

Under G1 item 3 and Q12, `edits.json` holds the 471 records: the 458 pinned records, with D457 re-cut in place as Q11
directs (`old` and `new` extended; its `reason` keeps the Q7 ground beside the Q11 re-cut and `revised` records both,
nit N4 of the combined review), then D469–D481 in P's schema. Without the Q10, Q11 and Q12 additions the same builder
reproduces the 458-record `edits.json` (`75d22aef…`) byte for byte. `ledger.json` was written by the pinned
`preserve_check.py --build-ledger` at a simulated F carrying the record directory: 469 splices in 48 files, 2
retained-site records, 0 validation findings. The pinned `preserve_check.py --reconcile` there reports 252 drift
entries, each matched to its class; the class counts of the Q10, Q11 and Q12 blocks of §32.2 are measured by it, and
§32.10 pins both files. The checkers and `stale-edit-records.json` are unchanged.

## The Q13 records

Owner decision Q13 (`amaybaum`, #1477 comment 7256896938, 2026-11-29T13:54:50Z) authorizes three records, in the
reviewers' exact wording: F1 of `evidence/reviews-20261128/scientific-delta-final-47ab8c0d.md` at Substratum:46 (D482),
and D-1 of `evidence/reviews-20261128/item2ii-classification-47ab8c0d/review.md` at ch06:62 and its FULL mirror (D483,
D484), both on `tools/a1-evidence-reviews-20261128` at `7dcb315a29b9900c03b51020997438f3839ab49a`. `q13-edit-records.json`
holds the records and `q13-trace.md` traces them. §32.2 states the additions: 474 records, 472 splices in 48 files.
They enter `edits.json` and `ledger.json` at the final pins (Q13) below, after the independent review.

## The item 2 (ii) clarification (Q13)

Q13 also clarifies §32.3 item 2 (ii), for the final-candidate run: every extended criterion-5 hit remains listed and
independently classified, and a hit that neither states nor uses finiteness of the substratum, the universe, $S$ or
the total configuration space may be classified as a lexical false positive, with an individually justified reason.
The category is not available for genuine finiteness-dependent statements, and no pattern is weakened.
`item2ii-lexical-false-positives.json` records the eleven cases of the classification of `47ab8c0d` individually.

## The final pins (Q13)

Under G1 item 3 and Q13, `edits.json` holds the 474 records: the 471 pinned records, then D482–D484 in P's schema and
key order. Without the Q13 records the same builder reproduces the 471-record `edits.json` (`6057bcd8…`) byte for
byte. `ledger.json` was written by the pinned `preserve_check.py --build-ledger` at a simulated F carrying the record
directory: 472 splices in 48 files, 2 retained-site records, 0 validation findings. The pinned
`preserve_check.py --reconcile` there reports 255 drift entries, each matched to its class; the class counts of the
Q13 block of §32.2 are measured by it, and §32.10 pins both files. The three nits of the independent review of the Q13
records are corrected in `q13-trace.md`, §32.3 item 2 (ii) and cases 4 and 9 of
`item2ii-lexical-false-positives.json`. The checkers and `stale-edit-records.json` are unchanged.

## The Q14 records

Owner decision Q14 (`amaybaum`, #1477 comment 7258108657, 2026-11-29T15:27:51Z) answers the two failed mechanical
checks of `47ab8c0d` and findings G1 and D-2 of the final reviews of `d2c8d803` (all on
`tools/a1-evidence-reviews-20261128` at `55076e41f2a6d500565c070a22ca7b64ef84b062`):

- the `part` of D472/D473 and D480/D481 becomes 2 and of D477/D478 becomes 3, in order of addition, in
  `q10-edit-records.json`, `q11-edit-records.json` and `q12-edit-records.json`; no text changes;
- D443 is re-cut, only `new` changing, to "**Continuous spectra and finite substrata.**";
- D487 at Substratum:46 is a separate record, not a re-cut of D482: one byte separates it from each neighbour;
- D485 and D486 at appendix-b:32 and its FULL mirror insert ", on a finite representative, Chapter 1 §1.2".

`q14-edit-records.json` holds the records and the re-cut, and `q14-trace.md` traces them and records the mechanical
checks of items 1 and 2. §32.2 states the additions: 477 records, 475 splices in 49 files. `edits.json`, `ledger.json`,
the pins and the checkers are not changed here; at the re-pin, after the independent review, the builder takes the six
parts from their record files, re-cuts D443 in place and appends D485–D487.

## The Q15 re-cut

Owner decision Q15 (`amaybaum`, #1477 comment 7258995293, 2026-11-29T16:33:20Z) re-cuts D487's `new` to the owner's
wording, for finding F1 of the independent review of the Q14 corrections (`evidence/reviews-20261128/q14-review-36902b97.md`
on `tools/a1-evidence-reviews-20261128` at `d6788be20a114103e3d609580a0cd31b46bf64df`). D487 was not yet pinned, so the
re-cut is made in place in `q14-edit-records.json`; `q15-trace.md` traces it. The confirmation review of the re-cut
(`evidence/reviews-20261128/q15-confirmation-9a8267e5.md`, at `8db3fa7e14507f8b7f45a0b0924af710a9c25b85`) confirmed it
with one nit, Q15-N1, corrected in D487's `reason`.

## The final pins (Q14, Q15)

Under G1 item 3, Q14 and Q15, `edits.json` holds the 477 records: the 474 pinned records, with the parts of D472/D473
and D480/D481 (2) and D477/D478 (3) taken from their record files and D443 re-cut in place (only `new`; its `reason`
keeps the Q7 ground beside the Q14 re-cut and `revised` records both, with the bytes `q14-trace.md` states, nit N3 of the
Q14 review), then D485–D487 in P's schema and key order, D487 as re-cut by Q15. The same builder reproduces the
474-record (`ebb56097…`) and 471-record (`6057bcd8…`) `edits.json` byte for byte from their inputs. `ledger.json` was
written by the pinned `preserve_check.py --build-ledger` with the record directory in place: 475 splices in 49 files, 2
retained-site records, 0 validation findings. The pinned `preserve_check.py --reconcile` reports 258 drift entries, each
matched to its class; the class counts of the Q14 block of §32.2 are measured by it, and §32.10 pins both files. The
checkers and `stale-edit-records.json` are unchanged.
