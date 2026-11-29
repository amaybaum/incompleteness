# DRAFT: proposed §32 of the frozen plan's PREREG.md (not adopted, not frozen)

The text below the rule is appended to `verification/audits/foundations/a1exit-deletion-20261121/PREREG.md` of the
frozen plan `4c79be642ca631573f06b444903be75ec4f5e2b6`, unchanged, as `PREREG-s32.diff` shows. No earlier section of
PREREG.md changes. Notes in brackets marked DRAFT are removed, and values marked PENDING are filled, at the plan commit.

***

## 32. Amendment, preregistered: the direct retirement route at the base `feca0cd4`

**Owner decisions.** Owner `amaybaum`, 2026-11-28T17:46:36Z,
[#1477 comment 7243278198](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7243278198), "Owner
decision G1: direct A1 retirement route, H, plan amendment and stale-edit dispositions", answer quoted: "Approve G1 as
drafted". Its items 2–5, quoted:

> 2. H = `feca0cd4368d8845ea9570f77844df19098b81d8`, subject to a check before the amendment that it includes all landed scientific corrections and that no unresolved invalidating finding stands against it.
> 3. Amending the frozen plan P is authorized, with only the changes the assessment lists:
>    - the new H and its reconciliation;
>    - item 2 restated;
>    - item 4 naming the seven STALE ids;
>    - item 12's ledger base corrected;
>    - item 7 as the preregistered decision rule;
>    - the landing two-diff equality and findings check;
>    - the checker operating rules;
>    - record pins and status;
>    - no tool references.
> 4. Stale edits, superseding the 399-splice protection (#1169 comment 7093128173) for exactly these edits:
>    - withdraw D184, D185, D255, D256 and D404–D409;
>    - re-cut D366 and D369 with new text unchanged;
>    - re-cut D375, D376, D385 and D386, dropping "finite" to keep #1607's correction;
>    - re-cut D402 under option (a), keeping the O-13-adopted wording.
>
>    Each re-cut and withdrawal is independently reviewed for preserving the edit's scientific meaning at H, not its former wording.
> 5. The identified scientific, completeness and preservation safeguards remain mandatory:
>    - the scientific delta review;
>    - the #1468 re-check at H;
>    - item 2's rebuilt site map with a non-author classification;
>    - the reviewed E..H provenance;
>    - the findings and history audit at landing;
>    - the checker operating rules and file-mode check;
>    - Lean and CI.

Item 1 makes the direct route of the route assessment (#1477 comment 7243245360, steps D0–D11) the retirement
procedure; item 6 keeps the designation of F and the trials (G2), and the execution and landing (G3), under their own
approvals. Also relied on:

- owner `amaybaum`, 2026-11-24T13:11:35Z, #1169 comment 7132479512 (O-13): the adoption of D402–D412, bound to their
  old and new sha256 at `53c6601a`, "Any change to the old or new bytes of D402–D412, and any further edit, needs a new
  owner decision"; G1 item 4 is that decision for D402 and D404–D409;
- owner `amaybaum`, 2026-11-28T12:40:21Z, #1477 comment 7239387841, "Approved as drafted, items 1–10; O-14: yes", of
  which item 2 (O-4: "suspend all unrelated merges from designation of H until A1 retirement lands"), item 8 (O-10:
  "adopt the proposed item-7 decision rule, retaining separate launch authorization") and item 9 (O-11: "use the
  disposable-clone route") apply here;
- owner `amaybaum`, 2026-11-28T12:42:34Z, #1477 comment 7239412802: #1633 "changed the ledgered path `AGENTS.md` after
  DP-1 took effect, with no exception recorded beforehand. The owner resolved it on 2026-11-28 as an explicitly granted
  exception."

**Goal link (§A.47).** A1 retirement (#1169, #1477): this section decides whether the plan, moved to the base
`feca0cd4`, applies exactly as reconciled there, and which checks, read how, decide its execution and landing. It decides
no scientific question beyond the dispositions of G1 item 4.

**Order.** As in §31: this section is committed first; the edit-list and ledger changes follow in later additive
commits; the record pins are §32.10, the last `Record pins` subsection of this record. No earlier section is edited.
Where an earlier base, count, command, check or pin table differs from this section, this section governs, and the
earlier text stays as the record of `4c79be64`.

### 32.1 New base

- **H** = `feca0cd4368d8845ea9570f77844df19098b81d8`, the merge of #1635 (parents
  `9be526b6458c53bb7801d094227ec27503121269` and `f4294a15bac434742844d5677d267f4c4da1958c`), `main` at the amendment.
  The ledger base of §31, `53c6601a10419b6b333cc992474272501ab542af`, is an ancestor of H on its first-parent chain.
  The amended plan is bound to this exact H. G1 item 2 authorizes this H only: a different base needs a new owner
  decision and a renewed reconciliation (the check of H, the stale-edit applicability check and the §9 re-pin) before
  execution. The check of H that G1 item 2 makes a condition is #1477 comment 7243440035 (H confirmed,
  2026-11-28T17:59:13Z).
- **Ledger base.** G1 item 2 replaces the ledger base protected by #1169 comment 7093128173 and by O-13 item 2. The
  old and new bytes of the 399 splices stay protected, except for G1 item 4's dispositions; only their spans are
  recomputed at H.
- **Merge freeze.** From H to the landing nothing is merged into `main` other than this retirement and the merges its
  approvals name (O-4). A merge that changes a ledgered file makes `--base M` fail (§32.7), and the ledger is re-cut
  under a new F, by a new owner decision.
- **Unchanged baseline.** The frozen plan `4c79be64`, P\* `55544cc3`, their ledgers, the T0/T1 and T0′/T1′ evidence and
  the §31 reconciliation record are kept as they stand. They do not apply at H.
- **Trials.** T0″ and T1″ are §31.8 and §31.12.7 with H this base and `plan_sha` the designated F; the workflow base W
  and its blob `bca44ac06691363d10c70e8db2a3d352830488f2` are unchanged (that blob is also H's).

### 32.2 Reconciliation record (§9 at H)

**Step 1.** H is recorded above. The first-parent commits on `53c6601a..H` number 49. Nineteen of them change
`papers/`, `book/` or a ledgered path:

| PR | Merge | Changes |
|---|---|---|
| #1552 | `4fb2c1eed350edf95da2b316abcca93717246589` | `AGENTS.md` |
| #1553 | `8e9b83341cf5bc7fd9fb260892d0385fc9bfab4d` | `AGENTS.md` |
| #1554 | `9deb69568d8231210c7f39cb65be943dea566371` | `AGENTS.md` |
| #1560 | `4c3ad0796b578c6258d5aae58c9502d5155d74dc` | Main, SM, Substratum, ch01, ch07, ch09, ch18, appendix C, FULL (and TeX); the SC-42 result |
| #1566 | `03fed3f5a0e9f8e87b9fca3723cdf5a9ecfe41c9` | `AGENTS.md` |
| #1580 | `38f018c0c240df8a8bfa21d8a276dc6b65d98b6a` | reverts #1560 |
| #1578 | `b6c6b80bbd4a878452e54759cc85f16c9ffb72da` | `verification/lean/edge_rigidity_probe.py` |
| #1582 | `eb3a69f402e9dcbe50f47e916b45c2b72772553b` | reapplies #1560 |
| #1589 | `c31d739c02911faaa9612824c48977b39717de05` | SM (and TeX, PDF): SM:1394 |
| #1590 | `13f5c66aa3a9f995676d99ede847490c829e14f2` | PDFs only (Main, Substratum, FULL) |
| #1591 | `9af64292b7895b6e2d3b416cd7e61f358d0e92ea` | ch09, ch19, FULL (and TeX, PDF); the SC-42 result |
| #1599 | `0da68ecc4713c7b856c8314af090d50b6010b2b0` | `AGENTS.md` |
| #1600 | `942bd5ea1fd09f4223012b0755bce2d6da07c44a` | `AGENTS.md` |
| #1606 | `5f92e88ff6f7bdad39c9edf7ee2a0e90c0b991ad` | Main, SM, Structure (and TeX) |
| #1607 | `ebf190ae1b11d9939501dffda2bba6a254b16cd8` | Computation, Methodology, Structure, Substratum, ch02, ch04, FULL (and TeX); ch14, not ledgered |
| #1613 | `84e927b9b7c2bcc8cb9624cb036167dae233e408` | PDFs only, rebuilt after #1606 and #1607 |
| #1610 | `14e24f26f67707831d9a47b7c935b99287057373` | `AGENTS.md` |
| #1615 | `7fe011f5af64023331f235691b5549528348f539` | `AGENTS.md` |
| #1633 | `9be526b6458c53bb7801d094227ec27503121269` | `AGENTS.md` |

#1635 (H) and every merge after #1633 change no file under `papers/` or `book/` and no ledgered file. #1633 changed
the ledgered file `AGENTS.md` after DP-1's suspension of merges affecting ledgered paths (#1169 comment 7214186738,
2026-11-27T09:01:16Z), with no exception recorded beforehand; the owner resolved it on 2026-11-28 as an explicitly
granted exception (#1477 comment 7239412802). `AGENTS.md` is re-pinned at H.

Two merges of the table also bear on the plan's checkers (E..H provenance review, findings F1 and F2):

- #1554 adds `AGENTS.md:1665` (§A.50 item 2, "… such as the A1 retirement plan of"), which names the retirement,
  states no premise and is held by no edit. Q1 clears it for `--repo-scan` by an explained entry, and Q1b item 1 for
  `--simulate` by one exact-path, exact-line entry (§32.6).
- #1578 adds 28 lines after line 2258 of `verification/lean/edge_rigidity_probe.py`, the R7 guard, and replaces its
  line 2270 by four, so every line below moves by 31 and the line-keyed pins of `guards_check.py` no longer hold their
  text at H. Q1b item 3 re-keys its 44 keyed lines by +31 (§32.6). #1578 also adds the release-gate steps
  `claims-controls` and `claims-r4-report`, which P's trials did not exercise; they run at T1″ and X, and their outcome
  is part of the trial evidence.

H also carries two defects outside A1 and outside the ledger, SM:264/268 (#1574) and ch05:13 = FULL:1328 (#1571),
whose corrections the owner deferred until the retirement lands (#1169 comment 7182986451). No planned edit touches
their sites, and the retirement neither discharges nor certifies them.

**Step 2, uniqueness.** Of the 401 edit records of `4c79be64` and the eleven O-13 records D402–D412, the `old` text of
exactly seventeen does not occur at H: D184, D185, D255, D256, D366, D369, D375, D376, D385, D386, D402 and D404–D409.
Every other `old` occurs exactly once at H, and the O-13 records D403 and D410–D412 keep the old and new sha256 that
O-13 adopted.

**Step 3, the seventeen stale edits** (G1 item 4). Each is changed only as G1 item 4 directs, and each withdrawal and
re-cut is independently reviewed for preserving the edit's scientific meaning at H.

| Edit | File (line at H) | Changed by | Disposition | `old` at H, sha256 | `new`, sha256 |
|---|---|---|---|---|---|
| D184 | ch19 (:212) | #1591 | withdrawn: H reads as the edit's `new` | – | – |
| D185 | FULL (:5284), mirror of D184 | #1591 | withdrawn with D184 | – | – |
| D255 | ch09 (:104) | #1591 | withdrawn: H states finiteness as "a sufficient condition used only by the results that name it", with no count | – | – |
| D256 | FULL (:2519), mirror of D255 | #1591 | withdrawn with D255 | – | – |
| D404 | ch09 (Tier 2) | #1591 | withdrawn: the count is gone | – | – |
| D405 | FULL, mirror of D404 | #1591 | withdrawn with D404 | – | – |
| D406 | ch19 (:198) | #1591 | withdrawn: the parenthesis is replaced | – | – |
| D407 | FULL, mirror of D406 | #1591 | withdrawn with D406 | – | – |
| D408 | ch19 (:212) | #1591 | withdrawn: the count is gone | – | – |
| D409 | FULL, mirror of D408 | #1591 | withdrawn with D408 | – | – |
| D366 | Substratum (:201) | #1607 | re-cut, `new` unchanged | `ec1627a92851ca8b6a9db4b3f6be7d53830f43dabcaa1d4d4eba73b899ca6165` | `9193dca5a7dd2fce07803c3e06b61292be863dca5f6141c51ab5ac2e436afdc1` |
| D369 | Structure (:154) | #1607 | re-cut, `new` unchanged | `3a8beb1e1119ab65ebdd83bd7498621fa5f64a64123830a2f2583276cdec6821` | `060d1aec8d540c56fe67122621a5baf17360ec8872f7d3dc8f7832581173cfc2` |
| D375 | ch02 (:134) | #1607 | re-cut, "finite" before "decoupled enlargement" dropped from `new` | `4f5253dbbbd26f595071d44e71684e33103abb09a0792ec320b0cd92e957c799` | `92f2ae560c1c16eeb4095d71d4ade5de9626dd68f39786f6e71cc0731f9d8d49` |
| D376 | FULL (:764), mirror of D375 | #1607 | as D375 | `4f5253dbbbd26f595071d44e71684e33103abb09a0792ec320b0cd92e957c799` | `92f2ae560c1c16eeb4095d71d4ade5de9626dd68f39786f6e71cc0731f9d8d49` |
| D385 | ch04 (:172) | #1607 | re-cut, as D375 | `85395ff69b4593ab782b349e3b19cf44c8a367f5e1f91c29e7374fbb65fce019` | `70137bee130c9413a559c1d1798aae8be5d18266eace6b70f1e9708a2528b41d` |
| D386 | FULL (:1276), mirror of D385 | #1607 | as D385 | `85395ff69b4593ab782b349e3b19cf44c8a367f5e1f91c29e7374fbb65fce019` | `70137bee130c9413a559c1d1798aae8be5d18266eace6b70f1e9708a2528b41d` |
| D402 | SM (:1394) | #1589 | re-cut under option (a): only `old` changes; `new` is the O-13-adopted text | `8d53771eee1c55a3b43483e2ea251c222e3b30329e41c7e707231a10d624636a` | `ac5a1b8504586ec1432cba5ec278947a6ecc025f2df101e1d794bd7c78592c32` |

[DRAFT: the exact bytes, the superseded `old`/`new` and their sha256 are in the companion record
`stale-edit-records.json`; the plan commit carries them in `edits.json`.]

**The Q2 additions.** Owner `amaybaum`, recorded at
[#1477 comment 7245310466](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7245310466)
(2026-11-28T20:28:21Z), "Owner decision Q2: the scientific delta review's three findings", answers quoted:

> Finding 1: "Authorize edits". Option text: "Minimal new records at those four sites (plus the FULL mirror if any), worded from D402/D410–D412, added to the edit set and covered by the joint review and a re-run delta review. No other change."
>
> Finding 2: "Authorize edits". Option text: "Add H-count as the condition, worded as at the sites already resolved (via GR §8.5(b)); same review path."
>
> Finding 3: "Re-cut D251/D252". Option text: "Change only their new bytes to the X-26 scoping ("…recurrent for a finite substratum (§18.7)" or equivalent), reviewed with the rest."

The findings are those of the scientific delta review (G1 item 5). Each record below names its finding and site:

| Record | Site at H | Finding |
|---|---|---|
| D413–D416 | SM:1400, parts 1–4 | 1: "Hold for every bijection" (D413); the premise sets of D412, D410 and D411 (D414–D416, O-1588-2) |
| D417 | SM:1402 | 1: "Hold for every bijection" |
| D418 | SM:1406 | 1: "hold for every bijection" |
| D419 | Juno:243 | 1: "Hold for every bijection" |
| D420 | Sub:22 | 2: H-count through [GR §8.5(b)] |
| D421, D422 | ch02:190; FULL:820, its mirror | 2 |
| D423, D424 | glossary:17; FULL:6510, its mirror | 2 |
| D425, D426 | glossary:73; FULL:6566, its mirror | 2 |
| D251, D252 | ch18:40; FULL:4773, its mirror | 3: re-cut, only `new` changes |

D413–D426 are added under new ids, and D251 and D252 join the re-cuts of step 3. D251 and D252 keep their `old`
(sha256 `6e5856d3f90efa278ecd92775594063e54f22d3214d509106e9468286604581c`); their `new` becomes "the reversible
dynamics of a finite substratum, which is recurrent (§18.7);" (sha256 `08e0c18fd53b34d828b8966b677c7e43f86da1c3f38b5dcd570a84cb66119424`). The edit list grows from
402 to 416 records, and the ledger from 400 to 414 splices in 45 files (`papers/Juno.md` added). Every new `old` occurs
exactly once at H, on its declared line, and overlaps no other splice. Each FULL record has the `old` and `new` of its
chapter record.

[DRAFT: the exact bytes, their sha256 and position at H, and the trace of each record to its finding and wording are
in `q2-edit-records.json` and `q2-trace.md`; the plan commit carries the records in `edits.json`.]

**The Q3 additions.** Owner `amaybaum`, recorded at
[#1477 comment 7250499138](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7250499138)
(2026-11-29T04:11:05Z), "Owner decision Q3: three items raised while drafting Q2", answers quoted:

> 1. Juno:244: "Authorize". Option text: "One record worded as D418, traced to delta finding 1, in its own commit, covered by the delta re-review."
>
> 2. Further H-slope-only sites: "Bounded sweep". Option text: "A non-author classifies every H-slope line at H first; records worded as D420–D426 only where it finds the same defect, chapter plus direct FULL mirror."
>
> 3. The D251/D252 wording: "Keep committed". Option text: "No further change."

The sites of item 2 are the ten lines of the non-author classification of every H-slope line at H
(`d2134cd2269da0131058862cd7f8ac3fe782bf50`, `sites.tsv` sha256
`b1b28d5b9a3fa51f913c857b47872f55c920c8834585a4ccc4f3cd22cd3428f2`; §32.8):

| Record | Site at H | Finding |
|---|---|---|
| D427 | Juno:244 | delta finding 1, Q3 item 1: "hold for every bijection", worded as D418 |
| D428, D429 | ch04:28; FULL:1132, its mirror | delta finding 2, Q3 item 2: H-count through [GR §8.5(b)], worded as D420–D426 |
| D430, D431 | ch04:142; FULL:1246, its mirror | delta finding 2, Q3 item 2 |
| D432, D433 | ch06:14; FULL:1525, its mirror | delta finding 2, Q3 item 2 |
| D434, D435 | ch07:90; FULL:1955, its mirror | delta finding 2, Q3 item 2 |
| D436, D437 | appendix-c:239; FULL:6396, its mirror | delta finding 2, Q3 item 2 |

D427–D437 are added under new ids and join the class **added** below; D251 and D252 keep the `new` stated above. The
edit list grows from 416 to 427 records, and the ledger from 414 to 425 splices in 46 files
(`book/ch06-matter-content.md` added). Every new `old` occurs exactly once at H, on its declared line, and overlaps no
other splice. Each FULL record has the `old` and `new` of its chapter record.

[DRAFT: the exact bytes, their sha256 and position at H, and the trace of each record to its finding and wording are
in `q3-edit-records.json` and `q3-trace.md`; the plan commit carries the records in `edits.json`. With the Q3
additions the drafting measurement below reads 187 unchanged, 195 moved, 5 same bytes with a changed line, 4
withdrawn, 8 re-cut, 30 added; the ledger has 425 splices in 46 files and 427 edit records.]

**The Q4 additions.** Owner `amaybaum`, recorded at
[#1477 comment 7251598127](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7251598127)
(2026-11-29T06:01:19Z), "Owner decision Q4: the delta re-review's findings A–C, its notes, and final pinning",
disposition quoted: "A–C | Five records authorized, under the constraints above". The constraints, quoted there:

> - State the precise conditions established by GR §8.5(b).
> - Preserve the distinction between horizon calibration, the area-law coefficient and the entropy bound.
> - Introduce no stronger scientific claims or unrelated editorial changes.
> - Keep all five records in a separate, independently reviewable commit.
>
> For C specifically, verify that the qualification applies to the precise entropy-bound claim being made, rather than mechanically importing the qualification of the area-law coefficient.

The findings are those of the scientific delta re-review of `12ee265f`:

| Record | Site at H | Finding |
|---|---|---|
| D438, D439 | appendix-a:117; FULL:5566, its mirror | A: the horizon calibration (ε and ħ) with no condition; the conditions of [GR §8.5(b)] stated |
| D440 | Structure:467 | B: the horizon calibration and the area-law coefficient "fixed" with no condition; the conditions of [GR §8.5(b)] stated |
| D441, D442 | ch14:144; FULL:3746, its mirror | C: the entropy bound "follows" with no condition; the conditions of the horizon calibration ([GR §8.5(b)]) stated |

D438–D442 are added under new ids and join the class **added** below. The edit list grows from 427 to 432 records, and
the ledger from 425 to 430 splices in 48 files (`book/appendix-a-prediction-status.md` and
`book/ch14-quantum-computing.md` added). Every new `old` occurs exactly once at H, on its declared line, and overlaps no
other splice. Each FULL record has the `old` and `new` of its chapter record.

[DRAFT: the exact bytes, their sha256 and position at H, and the trace of each record to its finding and to the
conditions of GR §8.5(b), with the analysis of the entropy-bound claim of C, are in `q4-edit-records.json` and
`q4-trace.md`; the plan commit carries the records in `edits.json`. With the Q4 additions, measured by
`preserve_check.py --reconcile 4c79be642ca631573f06b444903be75ec4f5e2b6` at its §32.10 pin, on the 432-record
`edits.json` (sha256 `84195977f6341d3d6e2d9ce0cebae08292728a097701f3785598a9eca5869fb6`) and its `ledger.json` (sha256
`1a8ed926f01f7855cc04836d5fd243c43a1038da4887e39a7f8207768e4557b8`), and read entry by entry (211 drift entries, none
unexplained): 187 unchanged (the checker's
188 unchanged rows less D170, whose line #1591 changed), 195 moved (35 shifted rows, 157 moved entries and the 3 §31
records whose span moved), 5 same bytes with a changed line, 4 withdrawn, 8 re-cut, 35 added; the ledger has 430
splices in 48 files and 432 edit records.]

**The Q7 additions.** Owner `amaybaum`, recorded at
[#1477 comment 7254375471](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7254375471)
(2026-11-29T10:21:04Z), "Owner decision Q7: the adjudicated correction unit, Computation:17, and disk cleanup",
disposition quoted: "20-site correction unit, including direct mirrors | Approved in full, strictly within the
adjudicated scope". The scope, quoted there: "the sites B to F of `review.md`; the 14 upheld entries of
`review-s1-list.md`; Structure:377; their direct FULL mirrors. That includes re-cuts of D243 and D202/D203."

The findings and wordings are those of the adjudication of the candidate `4620565c` (§32.8):

| Record | Site at H | Finding |
|---|---|---|
| D070 | Structure:331 | `review.md` B: re-cut, only `new` changes ("finiteness and" dropped) |
| D243 | GR:673 | `review.md` C: re-cut, only `new` changes (the list attributed to the finite OI class) |
| D202, D203 | appendix-c:106; FULL:6263, its mirror | `review.md` D: re-cut, only `new` changes ("defined for a finite system only") |
| D443 | Main:224 | `review.md` E (list entry 8): the heading |
| D444–D447 | ch02:216, ch02:200; FULL:846, FULL:830, their mirrors | `review.md` F: H-count stated |
| D448, D449 | ch03:212; FULL:1073, its mirror | list entry 1 |
| D450, D451 | ch03:88; FULL:949, its mirror | list entry 2 |
| D452, D453 | ch09:300; FULL:2715, its mirror | list entry 3 |
| D454, D455 | ch14:188; FULL:3790, its mirror | list entry 4 |
| D456 | Complexity:314 | list entry 5 |
| D457 | Computation:278 | list entry 7 |
| D458 | Methodology:529 | list entry 9 |
| D459 | SM:1550 | list entry 10 |
| D460 | Structure:473 | list entry 11 |
| D461 | Structure:742 | list entry 12 |
| D462 | Substratum:28 | list entry 13 |
| D463 | Substratum:46 | list entry 14 |
| D464 | Structure:377 | the related line of `review.md` B and list entry 2 |

D443–D464 are added under new ids and join the class **added** below; D070, D202, D203 and D243 join the re-cuts and
keep their `old`. Their `new` becomes, by sha256: D070 `2d41e281e0096c6a2814506bc44f3f8364e36a878dfe925ec2238760d73efdb6`,
D243 `2cc1d1c2a6fb9d0cf480c2421f9cadaf50bc8b332a8c7a338b405ca18a96575b`, D202 and D203
`3113f51021819aebba5ac346e6420fb31ed1802db6dc01f3b337a11c1d1f2050`. The edit list grows from 432 to 454 records, and
the ledger from 430 to 452 splices in 48 files (no file added). Every new `old` occurs exactly once at H, on its
declared line, and overlaps no other splice. Each FULL record has the `old` and `new` of its chapter record.

[DRAFT: the exact bytes, their sha256 and position at H, and the trace of each record and re-cut to its finding and
wording are in `q7-edit-records.json` and `q7-trace.md`; the plan commit carries them in `edits.json`. List entry 6,
Computation:17, has no record: its correction lies in the sentence that carries the P vs NP claim Q7 defers, and is
held for an owner decision. With the Q7 records, measured with the Q8 records below and read entry by entry, less
the four Q8 entries D465–D468: 185 unchanged, 193 moved, 5 same bytes with a changed line, 4 withdrawn, 12 re-cut, 57
added; the ledger has 452 splices in 48 files and 454 edit records.]

**The Q8 additions.** Owner `amaybaum`, recorded at
[#1477 comment 7254756550](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7254756550)
(2026-11-29T10:55:10Z), "Owner decision Q8: Computation:17, and the review's notes N1 and N2", decision quoted:
"Approved: Computation:17 combined correction plus the three companion records; N1 leave as adjudicated; N2 defer to a
separate Issue."

The finding and wordings are those of ruling (c) of the independent review of the Q7 correction unit at `486ce9eb`:

| Record | Site at H | Finding |
|---|---|---|
| D465 | Computation:17 | ruling (c): the combined correction (silence kept; the structural claim and its reason scoped to a finite substratum) |
| D466 | Computation:180 | ruling (c): companion, the conclusion scoped to a finite substratum |
| D467, D468 | ch14:184; FULL:3786, its mirror | ruling (c): companion, the same replacement |

D465–D468 are added under new ids and join the class **added** below. The edit list grows from 454 to 458 records, and
the ledger from 452 to 456 splices in 48 files (no file added). Every new `old` occurs exactly once at H, on its
declared line, and overlaps no other splice. The FULL record has the `old` and `new` of its chapter record. The
abstract's "cannot principled-ly supply" is not changed.

[DRAFT: the exact bytes, their sha256 and position at H, and the trace of each record to the ruling are in
`q8-edit-records.json` and `q8-trace.md`; the plan commit carries the Q7 and Q8 records in `edits.json`. With the Q8
records, measured by `preserve_check.py --reconcile 4c79be642ca631573f06b444903be75ec4f5e2b6` at its §32.10 pin, on
the 458-record `edits.json` (sha256 `75d22aef92cd7e220672ba601ff35f25b437da93963d47f461a0ab3dc731e7fe`) and its
`ledger.json` (sha256 `31a63d9ccc2afb1dacaa4f7abf1311a4a397c0b14a337a65c9431d5c5f368c9a`), and read entry by entry (239
drift entries, none unexplained): 185
unchanged (the checker's 186 unchanged rows less D170, whose line #1591 changed), 193 moved (35 shifted rows, 155 moved
entries and the 3 §31 records whose span moved), 5 same bytes with a changed line, 4 withdrawn, 12 re-cut, 61 added;
the ledger has 456 splices in 48 files and 458 edit records.]

**The Q10 additions.** Owner `amaybaum`, recorded at
[#1477 comment 7254999375](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7254999375)
(2026-11-29T11:16:30Z), "Owner decision Q10: the remaining unscoped structural-silence claims", decision quoted:
"Approved: add the five records addressing the remaining unscoped structural-silence claims, including their direct
FULL mirrors." The decision requires that the distinction between general silence on P vs NP and structural silence
established only for a finite substratum be preserved.

The sites are those of findings F1 and F2 of the independent review of the Q8 records (§32.8):

| Record | Site at H | Finding |
|---|---|---|
| D469, D470 | ch14:206; FULL:3808, its mirror | F1: the restated result of §14.8 scoped to a finite substratum |
| D471 | book/README.md:82 | F1: silence kept; the structural silence and its reason scoped to a finite substratum, as D465 |
| D472, D473 | ch14:184; FULL:3786, its mirror | F2: the premise "They do not deliver content …" scoped to a finite substratum, as D467 |

D469–D473 are added under new ids and join the class **added** below. The edit list grows from 458 to 463 records, and
the ledger from 456 to 461 splices in 48 files (no file added). Every new `old` occurs exactly once at H, on its
declared line, and overlaps no other splice; D472 and D473 lie before D467 and D468 on the same lines. Each FULL record
has the `old` and `new` of its chapter record. The headings "The silence is structural, not stipulative" and the noun
phrase "structural silence" at Computation:204 are scoped by reference and are not changed; D476 scopes the clause
"because the latter cannot deliver it" in the same sentence.

[DRAFT: the exact bytes, their sha256 and position at H, and the trace of each record to its finding and to D465–D468
are in `q10-edit-records.json` and `q10-trace.md`. With the Q10 records, measured with the Q11 and Q12 records below
and read entry by entry, less the eight Q11 and Q12 entries D474–D481: 185 unchanged, 193 moved, 5 same bytes with a
changed line, 4 withdrawn, 12 re-cut, 66 added; the ledger has 461 splices in 48 files and 463 edit records.]

**The Q11 additions.** Owner `amaybaum`, recorded at
[#1477 comment 7255509511](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7255509511)
(2026-11-29T12:01:20Z), "Owner decision Q11: the completeness sweep's findings", decision quoted: "Approved: include
the sweep's four new findings in the retirement correction unit; defer S1–S3 as tracked obligations." The corrections
join the Q10 records in one correction unit.

The sites are those of findings N1–N3 of the completeness sweep and its note on ch14:184 (§32.8):

| Record | Site at H | Finding |
|---|---|---|
| D474 | Computation:226 | N1: the restated negative result of Section 6 scoped to a finite substratum |
| D457 | Computation:278 | N2: re-cut, `old` and `new` extended over the start of the next sentence, which is scoped to a finite substratum; D457's wording of the bullet is kept |
| D475 | Computation:206 | N3: the ground of the declining to stipulate scoped to a finite substratum |
| D476 | Computation:204 | N3: the clause "because the latter cannot deliver it" scoped to a finite substratum; "structural silence" unchanged |
| D477, D478 | ch14:184; FULL:3786, its mirror | the sweep's note: the premise "deliver content of one specific type" scoped to a finite substratum |

D474–D478 are added under new ids and join the class **added** below; D457, itself added at §32 (Q7), stays in that
class with its re-cut bytes, `old` sha256 `6e9bf4915993767fbacc666b78609bca5b36018e11e698b7e50c4644e2950a6a` and `new` sha256 `a42dfc456e6eb3e7efd538de67c517eeda9381cd75b4dc8b2f6d7d25625242ef`. The edit list grows from 463 to
468 records, and the ledger from 461 to 466 splices in 48 files (no file added). Every new or re-cut `old` occurs
exactly once at H, on its declared line, and overlaps no other splice; D477 and D478 lie before D472 and D473 on the
same lines. The FULL record has the `old` and `new` of its chapter record. S1–S3 of the sweep are deferred and not
recorded.

[DRAFT: the exact bytes, their sha256 and position at H, and the trace of each record and of the re-cut to its finding
are in `q11-edit-records.json` and `q11-trace.md`. With the Q11 records, measured with the Q12 records below and read
entry by entry, less the three Q12 entries D479–D481: 185 unchanged, 193 moved, 5 same bytes with a changed line, 4
withdrawn, 12 re-cut, 71 added; the ledger has 466 splices in 48 files and 468 edit records.]

**The Q12 additions.** Owner `amaybaum`, recorded at
[#1477 comment 7256162275](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7256162275)
(2026-11-29T12:55:36Z), "Owner decision Q12: R1, and the deferred governance amendment", decision quoted: "R1 —
Authorized. Authorize the three correction records at Computation:218, ch14:188 and its FULL mirror, using the
independent reviewer's exact wording. The authorization is limited to explicitly scoping the identified claims to
finite substrata. No additional scientific or editorial changes are authorized."

The finding and wordings are those of R1 of the combined independent review of the Q10 and Q11 corrections (§32.8):

| Record | Site at H | Finding |
|---|---|---|
| D479 | Computation:218 | R1: the clause "because the latter cannot deliver it" scoped to a finite substratum, as D476 |
| D480, D481 | ch14:188; FULL:3790, its mirror | R1: the same clause scoped to a finite substratum, as D476 |

D479–D481 are added under new ids and join the class **added** below. The edit list grows from 468 to 471 records, and
the ledger from 466 to 469 splices in 48 files (no file added). Every new `old` occurs exactly once at H, on its
declared line, and overlaps no other splice; D480 and D481 lie after D454 and D455 on the same lines. The FULL record
has the `old` and `new` of its chapter record. "Cannot deliver" keeps its strength (S2, deferred).

[DRAFT: the exact bytes, their sha256 and position at H, and the trace of each record to R1 are in
`q12-edit-records.json` and `q12-trace.md`; the plan commit carries the Q10, Q11 and Q12 records in `edits.json`. With
the Q12 records, measured by `preserve_check.py --reconcile 4c79be642ca631573f06b444903be75ec4f5e2b6` at its §32.10 pin, on
the 471-record `edits.json` (sha256 `6057bcd8bd4c4bdfc0933c793466d802899e33eb97563364be2df1a167ca4701`) and its
`ledger.json` (sha256 `718105a66b950f2d6ab964f646dbd293b27692965b105c46a292480c40d6aea6`), and read entry by entry (252
drift entries, none unexplained): 185
unchanged (the checker's 186 unchanged rows less D170, whose line #1591 changed), 193 moved (35 shifted rows, 155 moved
entries and the 3 §31 records whose span moved), 5 same bytes with a changed line, 4 withdrawn, 12 re-cut, 74 added;
the ledger has 469 splices in 48 files and 471 edit records.]

**The Q13 additions.** Owner `amaybaum`, recorded at
[#1477 comment 7256896938](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7256896938)
(2026-11-29T13:54:50Z), "Owner decision Q13: F1, D-1, the item 2 (ii) clarification and the horizon-entropy passages",
decision quoted: "Approved: Q13 as proposed — F1 and D-1 (three records, reviewers' exact wording); explicit item 2(ii)
lexical-false-positive clarification, with all eleven cases individually justified; horizon-entropy passages
unchanged; both FAIL verdicts at `47ab8c0d` preserved. Proceed in the specified order, with independent review before
re-pinning at 474 records. All existing suspensions and restrictions remain in force."

The findings and wordings are F1 of the final scientific delta review of `47ab8c0d` and D-1 of the item 2 (ii)
classification of `47ab8c0d` (§32.8):

| Record | Site at H | Finding |
|---|---|---|
| D482 | Substratum:46 (48 in X) | F1: the Bekenstein-Hawking entropy as storage capacity and ℏ as conversion factor, stated under the conditions of the horizon calibration [GR §8.5(b)] |
| D483, D484 | ch06:62; FULL:1573, its mirror | D-1: the reciprocity result stated under the counting hidden prior of a finite model, at the opening of the derivation and on the conclusion |

D482–D484 are added under new ids and join the class **added** below. The edit list grows from 471 to 474 records, and
the ledger from 469 to 472 splices in 48 files (no file added). Every new `old` occurs exactly once at H, on its
declared line, and overlaps no other splice; D482 lies after D463 on the same line. D483 and D484 are each one splice
spanning both phrases of the correction, with the bytes between them unchanged. The FULL record has the `old` and `new`
of its chapter record. The horizon-entropy passages are unchanged, within the limits Q13 states, and both FAIL verdicts
at `47ab8c0d54b8b6cc23f74784da4ffade2d9b8b28` stay as historical evidence.

[DRAFT: the exact bytes, their sha256 and position at H, and the trace of each record to its finding are in
`q13-edit-records.json` and `q13-trace.md`; the plan commit carries the Q13 records in `edits.json`. With the Q13
records, measured by `preserve_check.py --reconcile 4c79be642ca631573f06b444903be75ec4f5e2b6` at its §32.10 pin, on the
474-record `edits.json` (sha256 `ebb56097da3f91263dd6ce6fc6f7a5b071846594f8b0d6549b50852630308daa`) and its
`ledger.json` (sha256 `8d2ec3e31311fa54d427852a36699fdf0caa01df5cdbe54661ca1cccdfeaa8d1`), and read entry by entry (255
drift entries, none unexplained): 185
unchanged (the checker's 186 unchanged rows less D170, whose line #1591 changed), 193 moved (35 shifted rows, 155 moved
entries and the 3 §31 records whose span moved), 5 same bytes with a changed line, 4 withdrawn, 12 re-cut, 77 added;
the ledger has 472 splices in 48 files and 474 edit records.]

**The Q14 additions.** Owner `amaybaum`, recorded at
[#1477 comment 7258108657](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7258108657)
(2026-11-29T15:27:51Z), "Owner decision Q14: two failed mechanical checks, G1 and D-2", decision quoted: "Approved:
Q14, items 1–4. Accept item 5 unchanged. Item 1: Correct the part numbering according to the existing convention,
without changing scientific text. Item 2: Authorize the proposed D443 heading, subject to independent confirmation of
scientific accuracy, not merely mechanical acceptance. Item 3: Authorize the G1 correction, including a re-cut of D482
if necessary. Item 4: Authorize both D-2 records using the reviewer's exact wording. Item 5: Retain the ch18:268
consequences list under Q13's ruling."

The findings are the two failed checks of the mechanical verification of `47ab8c0d`, G1 of the final scientific delta
review of `d2c8d803` and D-2 of the item 2 (ii) classification of `d2c8d803` (§32.8):

| Record | Site at H | Finding |
|---|---|---|
| D472, D473; D477, D478; D480, D481 | ch14:184, ch14:188; FULL:3786, FULL:3790, their mirrors | `item2i_check.py` clause (a), mirror parity: the records sharing each line all carried `part` 1. Only `part` changes: D472 and D473 become 2, D477 and D478 become 3, D480 and D481 become 2; D467, D468, D454 and D455 keep 1 |
| D443 (re-cut, only `new` changes) | Main:224 (226 in X) | `edits_check.py --commit H --simulate`: the heading becomes "**Continuous spectra and finite substrata.**" |
| D487 | Substratum:46 (48 in X) | G1: the dark-sector sentence stated under the conditions of the preceding sentence |
| D485, D486 | appendix-b:32; FULL:5711, its mirror | D-2: the Setup's configuration spaces scoped to a finite representative, with the pointer to Chapter 1 §1.2 |

The parts follow the numbering of the plan's edit list, where a record added later to a line takes the next number and
no earlier record is renumbered; D467, D472 and D477 were added in that order (Q8, Q10, Q11), as were D454 and D480
(Q7, Q12). D485–D487 are added under new ids and join the class **added** below; D443, itself added at §32 (Q7), stays
in that class with its re-cut `new`, sha256 `ab224feb626c7974e421abaaaf61366499ea8e812848895b5b870222fa43b5bd`. The
edit list grows from 474 to 477 records, and the ledger from 472 to 475 splices in 49 files (`book/appendix-b-derivations.md`
is added). Every new `old` occurs exactly once at H, on its declared line, and overlaps no other splice. D487 is a
separate record, not a re-cut of D482: one byte separates it from D463 before it and one from D482 after it. The FULL
record has the `old` and `new` of its chapter record. The ch18:268 consequences list is unchanged, and the FAIL verdicts
and mechanical results for `d2c8d8037dffb6b779b5a25bedda59181fbe7571` stay as historical evidence.

[DRAFT: the exact bytes, their sha256 and position at H, the part corrections and the trace of each record to its
finding are in `q14-edit-records.json`, `q14-trace.md` and the `part` fields of `q10-edit-records.json`,
`q11-edit-records.json` and `q12-edit-records.json`; the plan commit carries the Q14 records, the part corrections and
the D443 re-cut in `edits.json`, with D443's `reason` and `revised` as `q14-trace.md` states them. With the Q14 records
and the Q15 re-cut, measured by `preserve_check.py --reconcile 4c79be642ca631573f06b444903be75ec4f5e2b6` at its §32.10
pin, on the `edits.json` and `ledger.json` pinned there, and read entry by entry (258 drift entries, none unexplained):
185 unchanged (the checker's 186 unchanged rows less D170, whose line #1591 changed), 193 moved (35 shifted rows, 155
moved entries and the 3 §31 records whose span moved), 5 same bytes with a changed line, 4 withdrawn, 12 re-cut, 80
added; the ledger has 475 splices in 49 files and 477 edit records.]

**The Q15 re-cut.** Owner `amaybaum`, recorded at
[#1477 comment 7258995293](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7258995293)
(2026-11-29T16:33:20Z), "Owner decision Q15: F1 re-cut of D487 and the Q14 review nits", decision quoted: "Approved:
F1 re-cut with the following wording: "Under the same conditions, the dark-sector budget is proposed to be the
gravitational effect of the unreadable storage; the proposed account of its structured component further requires the
de Sitter temperature, heat input and imported factor of [GR §7.3]." N3 applied; N1/N2/N4 recorded, unchanged."

The finding is F1 of the independent review of the Q14 corrections (§32.8):

| Record | Site at H | Finding |
|---|---|---|
| D487 (re-cut, only `new` changes) | Substratum:46 (48 in X) | F1: the budget-level identification stated as proposed under the conditions of the preceding sentence, and the further inputs of the structured component named through [GR §7.3] |

D487, added at §32 (Q14), stays in the class **added** below with its re-cut `new`, sha256
`e5813872a2b0cfa7870d975749a82c7072575d3679c3ddbee7d91b747a15ca42`. Its `old` and span are unchanged; it overlaps
neither D463 nor D482. The edit list stays at 477 records and the ledger at 475 splices in 49 files. The results of
the 474-record candidate `d2c8d8037dffb6b779b5a25bedda59181fbe7571` stay as historical evidence.

[DRAFT: the bytes and the trace are in `q14-edit-records.json` (D487, re-cut in place, as it was not yet pinned) and
`q15-trace.md`; the plan commit carries D487 with its re-cut `new` in `edits.json`, measured with the Q14 records
above.]

**Step 4** is §32.3 (i); **steps 5 and 6** run as listed in §32.6, "Checks that must pass at H", under its rules.
Against the frozen site map, ch19:212 and FULL:5282 carry no edit once D184 and D185 are withdrawn; the site map
rebuilt at H is what §32.3 (i) checks against.

**Re-pins and the changed splices.** `edits.json`'s `drafting_base` becomes H (`previous_base` `53c6601a`), the
withdrawn records leave it, the re-cut records carry a `revised` field naming this section, and D402, D403 and
D410–D412 enter it with their adopted bytes. `preserve_check.py --build-ledger` writes the spans and the base hashes at
H. Every splice of the ledger of §31.21 is accounted for in one of these classes, each by its own explanation; the
class of a splice is read from its old sha256, its new bytes and the byte position of its old text at the two bases:

- **unchanged**: old and new bytes and span unchanged;
- **moved**: old and new bytes unchanged; the span moves by exactly the net length of the base changes before it in
  its file, none of which overlaps the splice;
- **same bytes, line changed**: old and new bytes unchanged, and a merge of step 1 changed the line that carries the
  splice outside its bytes. Each is reviewed under §9 step 3 for whether its `new` text still reads correctly in the
  changed line; a change to its bytes is not authorized by G1 and needs a new owner decision;
- **withdrawn** and **re-cut**: the G1 item 4 dispositions above, the Q2 re-cut of D251 and D252, and the Q7 re-cuts
  of D070, D202, D203 and D243;
- **added**: D402, D403 and D410–D412, the Q2 records D413–D426, the Q3 records D427–D437, the Q4 records D438–D442,
  the Q7 records D443–D464 (D457 as re-cut by Q11, D443 as re-cut by Q14), the Q8 records D465–D468, the Q10 records
  D469–D473, the Q11 records D474–D478, the Q12 records D479–D481, the Q13 records D482–D484 and the Q14 records
  D485–D487 (D487 as re-cut by Q15).

No splice is in any other class. `preserve_check.py --reconcile 4c79be642ca631573f06b444903be75ec4f5e2b6` models one
changed region per file and the §31 revisions, so at H it reports drift for splices of every class but the first.
Its structured result is kept, and every drift entry it lists is matched to its class above; an entry that no class
explains stops the amendment.

[DRAFT: drafting measurement at H, from the plan's edits re-cut as above: 188 unchanged, 196 moved, 5 same
bytes with a changed line (D056 by #1607; D170, D171, D172 and D173 by #1591), 4 withdrawn, 6 re-cut, 5 added; the
ledger has 400 splices in 44 files and 402 edit records. With the Q2 additions: 187 unchanged, 195 moved (D251 and
D252 leave those classes), 5 same bytes with a changed line, 4 withdrawn, 8 re-cut, 19 added; the ledger has 414
splices in 45 files and 416 edit records. The O-13 records D403 and D410–D412 also lie on SM:1394,
which #1589 changed; they are reviewed with the same question. The plan commit lists each splice here, as §31.2 did.]

### 32.3 §11 item 2, restated

**Owner decision Q6.** Owner `amaybaum`, recorded at
[#1477 comment 7252791074](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7252791074)
(2026-11-29T07:57:06Z), "Owner decision Q6: adoption of the N1 criterion for item 2 (i)", quoted in part:

> Approved: adopt `revised-spec.md` at `d280fa4a` (SHA-256 `d7a636ab…`) as the N1 criterion for the final-candidate run, including corrections R-A through R-E. O-1 is not adopted.

Item 2 (i) below, the `edits_check.py` entry of §32.6 and the §32.10 additions are the text of that file,
`evidence/reviews-20261128/n1-targeted-review-4574b621/revised-spec.md` on `tools/a1-evidence-reviews-20261128` at
`d280fa4a563e4eb8cec6441bc5a3a8bb6be61bb8` (sha256 `d7a636aba3b76a74aaa6977a9855df8d9ec4be4879e0994b0c93891a3d0b6a99`).
The criterion applies only to the final-candidate run. The FAIL recorded at `a65793a063d33f2575870bdb3d341d1199a99475`
under the earlier wording of item 2 (i) remains recorded.

Item 2 reads:

2. Coverage at H and X:
   1. `ledger_check.py build` is run in a disposable clone at H. It writes the rebuilt site map M. M's line numbers are
      those of H. Its `pin` field, the line keys of `rows.json`'s `site_overrides` and the keys of its `new_site_rules`
      `read` lists remain those of the ledger pin, which is M's `pin` field, `e837e3dbaa605efc867a213f3345cee14c36d8f5`.
      Item 2 (i) is decided by `item2i_check.py`, pinned in §32.10, run in that clone under §32.6 rules 1–5. It reads:
      - M;
      - the frozen site map `verification/audits/foundations/a1exit-ledger-20261120/sitemap.json` at F;
      - `rows.json` at H;
      - F's `edits.json`;
      - F's `stale-edit-records.json`, pinned in §32.10;
      - P's `edits.json`, `verification/audits/foundations/a1exit-deletion-20261121/edits.json` at
        `4c79be642ca631573f06b444903be75ec4f5e2b6`;
      - the texts at the pin and at H, each read as `git show <commit>:<path>`.

      It writes a structured result, one entry per site or finding with its clause and the evidence for its
      disposition, and its exit status decides (§32.6 rule 3). It exits 0 exactly when clauses (a)–(e) hold; item 2 (i)
      then also requires (f). Each clause is evaluated per site or per finding; no clause refers to a number of sites,
      findings or dispositions.

      **Terms.**
      - A *site* is an entry of a map's `sites` list. Its *key* is its `file` and `line`, and it is a *ptr site* when its
        `code` is `ptr`. The *frozen code at (f, p)* is the `code` of the frozen map's site with key (f, p).
      - For a file f, L_f is `edits_check.line_map(text of f at the pin, text of f at H)`. It maps H line numbers to pin
        line numbers. If f is absent at the pin or at H, L_f is empty.
        - An H line h *maps back to* pin line p when L_f[h] = p.
        - h is *unmapped* when L_f has no entry for h, or the entry is None.
        - The *H counterparts* of pin line p are the H lines that map back to p.
        - h *corresponds to* p when h maps back to p and h is the only H counterpart of p.
      - A line *carries* a string when the string is a substring of the line.
      - A line *matches a pointer pattern* when it matches `edits_check.PTR` or `\bA1\b`.
      - An edit's `old` is *located once at H* when it occurs exactly once in its file's text at H. Its *span* is the
        H lines from the line holding its first character through the line holding its last character. The same holds
        for `old_step2` where a record has one. An `old` not located once at H has no span.
      - A site *listed for (f)* is recorded in the result with its clause and its evidence; listing does not change the
        exit status.

      - **(a) Other scans.** `item2i_check.py` calls the pinned `edits_check.py`'s functions `static_new(data)`,
        `preservation(data)`, `mirror_parity(data)` and `lean_check(data, read)`, with `data` F's `edits.json` and
        `read` the reader of `git show <data['drafting_base']>:<path>`. Every element of every list they return is a
        finding, and each finding fails item 2. If F's `edits.json` has a `drafting_base` other than H, item 2 fails.
        Printed output is not read. The exit status of `edits_check.py --static` in that clone is recorded and does not
        decide item 2 (i).
      - **(b) Re-key.** Every ptr site of M at H line h of file f is re-keyed:
        - to (f, L_f[h]) when h is mapped;
        - to (f, H, h) when h is unmapped. This key is distinct for each h, equals no pin line, and equals no value
          `sitemap_check` gives an edit line (−1 or None).

        A ptr site of M with no line fails item 2. If two or more ptr sites of M re-key to the same pin line, each of
        them fails item 2. A pin line is ptr if a re-keyed ptr site of M, or a frozen ptr code restored under (c), falls
        on it.
      - **(c) Override keys and numbering.** A `site_overrides` key that is not of the form `<file>:<line>` fails item 2.
        For each site of M whose `reason` begins "override anchor mismatch at K":
        - K is the override's own key, read as pin line p of file f;
        - A is that override's `anchor`;
        - the *receiving site* is that site of M, at H line h.

        Then:
        1. If the frozen map has no site at (f, p), the site fails item 2. Otherwise:
           - if A occurs on exactly one line of f at H, and that line corresponds to p, the frozen site at (f, p) keeps
             its frozen code;
           - if not, the site fails item 2 if the frozen code at (f, p) is ptr, and is listed for (f) if it is not.
        2. The receiving site depends on its `p0_id`:
           - **another value than `new`, `extra` and `p2-census`.** Let s0 be the frozen map's site with that `p0_id`.
             If there is no s0, the site fails item 2. If s0 has a line and h corresponds to it, s0 keeps its frozen
             code at its line. Otherwise the site fails item 2 if s0's code is ptr, and is listed for (f) if it is not.
           - **`new` or `p2-census`.** The site fails item 2 if its line at H matches a pointer pattern, and is listed
             for (f) otherwise.
           - **`extra`.** The site is the override's own key, and c1 disposes of it.
        3. Every other site of M at H line h of file f takes its row and code from an entry keyed by the pin line h in
           either of two cases:
           - **a `site_overrides` entry.** Its key (f, h) is a `site_overrides` key, and its `reason` does not begin
             "override anchor mismatch".
           - **a `new_site_rules` entry, through that entry's `read` list.** Its `p0_id` is `new`, and its `reason` is
             not "unclassified new site".

           Its H line h must correspond to pin line h. If it does not, the site fails item 2 in three cases:
           - the code it received is ptr;
           - the frozen code at (f, h) is ptr;
           - its line at H matches a pointer pattern.

           Otherwise it is listed for (f).
      - **(d) Cross-check.** `edits_check.sitemap_check` runs with these inputs:
        - as its site map, the map of (b) and (c), with M's `pin` as its pin and the ptr pin lines and keys of (b) as
          its ptr sites;
        - `read_pin`, the reader of texts at the pin;
        - `read_base`, the reader of texts at H.

        So each ptr edit's `old` is located at H, and its line is mapped back to the pin by L_f. Each finding it returns
        fails item 2, with one exception. A finding "ptr site f:p has no edit", with p a pin line, is admitted when all
        three hold:
        - pin line p has exactly one H counterpart h;
        - exactly one record r of F's `stale-edit-records.json` meets all of these conditions:
          - its `id` is one of D184, D185, D255, D256 and D404–D409 (G1 item 4);
          - its `action` is `withdraw`;
          - its `file` is f;
          - the record with its `id` in P's `edits.json` has `kind` `ptr`;
          - its `old_P` occurs exactly once in f at the pin, on line p;
          - line h carries its `new_P` and does not carry its `old_P`;
        - line h matches neither `edits_check.PTR` nor `edits_check.REPO_PAT`.

        The result names r.
      - **(e) Unclassified new sites.** A site of M whose `reason` is "unclassified new site" fails item 2 if both of
        these hold:
        - its line at H matches a pointer pattern;
        - no record of F's `edits.json`, of any kind, has an `old` (or `old_step2`) located once at H whose span includes
          that line.

        Otherwise it is listed for (f).
      - **(f) Independent verification.** A non-author reviewer does two things:
        - **Admitted dispositions.** For each disposition the result admits under (c) and (d), the reviewer re-derives
          each condition of the clause that admitted it from the git objects, and records the object ids and lines used.
          For (d), the reviewer also confirms that the reason recorded for the named record's withdrawal under G1
          item 4 holds at h.
        - **Listed sites.** The reviewer classifies each site listed under (c) and (e) by the method of #1169 comment
          7092885251 (a), as one of five kinds:
          - finite-scoped;
          - interrogative;
          - open;
          - scoped by reference;
          - carrying no finiteness statement: no sentence of the line at H states or uses finiteness of the substratum,
            the universe, $S$ or the total configuration space.

        Item 2 (i) passes only when all three hold:
        - the exit status is 0;
        - the reviewer has re-derived every condition of every admitted disposition, and confirmed each (d) reason;
        - the reviewer has classified every listed site as one of the five kinds.

        A condition that does not re-derive, a reason not confirmed, or a site not so classified fails item 2.
   2. every extended criterion-5 hit at X that no edit covers is listed, and each is classified by a non-author
      reviewer as finite-scoped, interrogative, open or scoped by reference, the method of #1169 comment 7092885251 (a);
      among the reviewed cases are a new pointer site that no edit covers, a site of the frozen map whose edit is gone,
      and a J row read as independent of finiteness. The reviewer also lists and so classifies every line of `papers/`
      and `book/` at X, outside every splice, on which a sentence states or uses finiteness of the substratum, the
      universe, $S$ or the total configuration space, whatever its wording, and states the search used, so that the
      list does not depend on a pattern family. Each such line that is not classified as one of these four kinds is a
      retirement defect under §9 step 3 (owner decision Q5 item 2, #1477 comment 7252481714). Every extended
      criterion-5 hit remains listed and independently classified. A hit that neither states nor uses finiteness of
      the substratum, the universe, $S$ or the total configuration space may be classified as a lexical false
      positive, with an individually justified reason. This category is not available for genuine
      finiteness-dependent statements: the four classifications and the retirement-defect rule apply to those
      statements without modification. No search pattern is weakened, and no hit is exempted as a class (owner
      decision Q13, #1477 comment 7256896938). This clarification applies only to the final-candidate run. The eleven
      lexical false positives of the classification of `47ab8c0d` are recorded individually, each with its location
      in X, its text, its matching pattern and its reason, in `item2ii-lexical-false-positives.json`;
   3. `preserve_check.py --commit X --plan F` reports 0 findings, so every pattern-matching line not at H lies in a
      splice.

### 32.4 §11 items 4 and 12

In item 4, "the edits make four entries of `verification/coverage/LEDGER.json` stale" reads: the edits make seven
entries stale, `MAIN:L-3`, `STRUCTURE:P-9.5`, `SUBSTRATUM:C-effective-finiteness-gauge-class-transfer`,
`SUBSTRATUM:T-23`, `SM:L-1c-canonical-projection-resummed-kernel`,
`SM:P-4b-symmetric-point-custodial-scalarity-component` and `SM:T-19`, each re-affirmed in the execution commit. These
are the seven of §31.6 and of `preserve_check.py`'s `STALE` list. Each occurs once as an entry id of
`verification/coverage/LEDGER.json` at H.

In item 12, "`edits_check.py --pins --commit <execution head's parent>`" reads "`edits_check.py --pins --commit H`",
the ledger base H.

### 32.5 §11 item 7: the decision rule

Item 7 keeps its frozen statement. Its scope is `papers/*.md` and `book/*.md`. The rule below is fixed before any run
at H; it fixes no expected count.

Before F is requested, item 7's two greps run on the tree that `guards_check.py --predict` builds at the candidate
plan head, as `git grep -n -P` over `papers/*.md` and `book/*.md` with the patterns `\bA1\b`, `total-finiteness`,
`posit \(ii\)`, `item \(ii\)`, `finiteness posit`, and then `Fourteen`, `six structural`, `sixth of`. Each pattern is
first run on one line it must match and one it must not, and the run counts only if all of them behave so. This local
run needs no launch approval; a dispatch for it is a launch under the plan's trial and pre-freeze gates.

1. **Pass.** Only the ledger's false positives remain and the count grep has no hit. Item 7 is checked as frozen.
2. **No pass, and every hit is a ledger false positive or a line that a non-author reviewer classifies as a count of
   the bijection's properties, not of posits.** Item 7 cannot pass as written. A restatement goes to the owner with its
   own preregistered text and an independent review of its patterns and classifications. Until the owner adopts it, no
   trial claims item 7 and F is not requested.
3. **No pass, with any other hit.** The hit is a retirement defect. It is corrected in the edit list by §9 step 3 under
   a new owner decision where it changes a protected splice, and the rule is applied again. A restatement of item 7 is
   not a remedy for it.

The negative controls NC1–NC5 of the O-13 preparation (the SM:1394 phrase, ch09:137's count, "Fourteen items, …", a
bare "(finite under A1)" pointer, "sixth of") are re-cut at H where their source lines changed, and each must make the
grep report a hit. The run, its inputs and its result are recorded outside this directory (§31.12.17, "The regress").

### 32.6 Checker operating rules

Every check of §9, §11, §25.2 and §31.12.17–§31.12.18 that runs outside the trial workflow runs under these rules:

1. **Full ids.** Every commit argument is a full 40-hex commit id, and the id is recorded with the result.
2. **The plan's bytes.** Each checker is the copy at F, extracted with `git show F:<this directory>/<checker>`, run from
   outside the candidate, and its sha256 is recorded and equals its pin in §32.10. The checker is extracted together
   with F's record directory, at its relative path, into the disposable clone of rule 5, so that it reads F's
   `edits.json`.
3. **Exit status.** A check's verdict is its exit status and its structured result file (§A.44). A missing result file,
   a crash or a non-zero status is a failure; printed output is diagnostic.
4. **Stale ids.** Before `preserve_check.py` runs in a candidate mode, each of the seven ids of §32.4 is shown to occur
   exactly once as an entry id of `verification/coverage/LEDGER.json` at H and at the candidate; otherwise the run
   stops.
5. **Disposable clone.** `--commit` mode runs in a disposable clone, never in a shared checkout (O-11).
6. **File modes.** `git diff --raw --no-abbrev H X`, and at the landing `git diff --raw --no-abbrev M L`, show on every
   present side only the modes `100644` and `100755`. An absent side (`000000`) occurs only for an added or deleted
   regular file; on H..X, only for the files of the plan's record directory. No symbolic link, submodule or other entry
   type.
7. **Record.** The command, its exit status and the sha256 of its output are recorded for each such check, outside
   this directory.

**Checks that must pass at H.** Each is decided by rule 3, and its required verdict is PASS:

- `edits_check.py`: `--self-test`; `--static`, decided by `item2i_check.py` as §32.3 (i) states, with every finding of
  the other scans failing it; `--commit H --simulate`, with every record's `old` unique and no unqualified residual
  line; `--pins --commit H`, with no unresolved pin; `--repo-scan --simulate --final --commit H`, with no unexplained
  line;
- `preserve_check.py`: `--verify-ledger`, identical; `--verify-pins` against §32.10; `--self-test`; `--reconcile`, read
  entry by entry as §32.2 states;
- `guards_check.py`: `--mutants`, then `--predict` and `--tree --mutants`.

**Checker correction (Q1).** Owner `amaybaum`, recorded at
[#1477 comment 7243855204](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7243855204)
(2026-11-28T18:31:29Z), "Owner decision Q1: scoped correction of the plan's two frozen checkers at H", quoted in part:

> Q1 approved, subject to the following conditions:
>
> - **`preserve_check.py`:** Approve both proposed corrections. Preserve the historical trial-verdict controls, verify rejection of a base other than H, and retain detection of the two phrases removed by #1607.
> - **`edits_check.py`:** Approve only the enumerated data corrections. Each explained entry must be bound to its specific occurrence and justified individually. No broader exemptions, pattern changes or logic changes are authorized.
> - Independently review the corrected checkers and the final amended plan together, including their exact pins and negative controls. Confirm that no genuine retirement violation can pass because of these corrections.
> - H remains `feca0cd4`. No changes to the retirement edit set or scientific scope are authorized.

**Checker correction (Q1b).** Owner `amaybaum`, recorded at
[#1477 comment 7244863409](https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7244863409)
(2026-11-28T19:52:06Z), "Owner decision Q1b: three items outside Q1, and the order of the G1 safeguards", quoted in
part (each question as put to the owner, then the answer):

> **1.** "Authorize a minimal logic change: one exact-path, exact-line allow entry that clears only that whole line?"
> Answer: "Authorize". The option stated: "One allow entry bound to the exact path and full line text at H, with a
> negative control that any other or altered A1 line still fails. Joint review covers it."
>
> **2.** "Negative control 5, a duplicated explained line. [...] How should it be handled?" Answer: "Bind by count".
> The option stated: "Minimal logic change: each explained entry carries its expected occurrence count (1), and
> repo-scan fails on any other count. Then control 5 rejects for its own reason."
>
> **3.** "Authorize a scoped correction under Q1's conditions, limited to re-keying those pins to H and restoring
> detection of P25/P26, with no other logic change?" Answer: "Authorize". The option stated: "Same conditions as Q1:
> no weakening, negative controls, pinned in §32.10, covered by the joint review."

At H, P's checkers fail on controls whose expectations are stale at H and on lines of files landed after `53c6601a`
that are not manuscript sites and state no premise, not on the edits; without a correction no check of this subsection
can pass. The corrected checkers are pinned in §32.10, and they differ from `4c79be64`'s only as follows:

- `preserve_check.py`: the trial-verdict controls of `--self-test` run on their own fixture base `53c6601a`, whatever
  the ledger under test, conditioned only on their fixture objects existing; one control is added, that a trial commit
  whose single parent is not H (the fixture child `556cfb08`) is rejected against the ledger base H as "not exactly
  the ledger base". The base-count control subtracts, at the base H, exactly the two absent forms that #1607 removed
  ("uniform hidden-coordinate relabelling and independently prepared finite", in ch02 and FULL); both stay in the list
  of forms that must be absent, so a reintroduction fails the scope check.
- `edits_check.py`, data (Q1): 36 explained entries, each its exact file path and, as the substring, its whole line
  at H, which occurs exactly once in that file there, each with its own reason, for the lines of the files landed by
  #1557 and #1576 and of `AGENTS.md` §A.50 item 2 that name the retirement, its records or a tool's own test data; and
  one pin reason for the literal of a control landed by #1557 that quotes the glossary line D220 and D221 change.
- `edits_check.py`, logic (Q1b): each of the 36 entries carries its expected occurrence count, 1, and `--repo-scan`
  fails when an entry with a count occurs in its file, read as the scan reads it, any other number of times (a
  missing file counts 0); `--simulate` allows a residual line by an exact-line entry only when the line equals the
  entry's full text and is the only line of that text in the entry's file, and the one such entry is `AGENTS.md:1665`
  at H. The entries of `4c79be64` carry no count and match as before; no pattern changes.
- `guards_check.py` (Q1b): the 44 guard line numbers of its pin, declaration-name and kernel-identifier lists are
  re-keyed to the simulated R7 guard at H, each +31 (the guard gained 31 lines above them after `53c6601a`; every keyed
  line is byte-identical). This restores P25 and P26: their literal is the string constant that starts on the keyed
  line, and keyed to a line where none starts it resolved to the empty string, whose mutation changes nothing. No
  logic change.

### 32.7 Landing

§25.2 "Landing" holds with the following, at G3:

1. M is re-resolved to `main`'s full id. `preserve_check.py --commit X --plan F --base M` passes; it fails closed if a
   ledgered file differs between H and M, and then the ledger is re-cut under a new F, by a new owner decision.
2. L has two parents, M and the certified head. `git diff --binary --full-index M L` and
   `git diff --binary --full-index H X` are byte-identical, compared by sha256.
3. **Findings check.** The landing reviewer lists every finding posted since F on #1477 and #1169, each with its
   disposition, and runs `git log --diff-filter=DR --name-status F..M -- verification/ papers/ book/`. Nothing deleted
   or renamed there carried a finding; any such path stops the landing.
4. The plan's pull request is merged into `main` before L or with it, so that F is reachable from `main`.

### 32.8 Off-`main` references (§A.42 item 8)

| Reference | Claim it is attached to | Classification |
|---|---|---|
| #1477 comment 7243278198 (G1); #1477 comment 7243440035 (H check); #1477 comment 7243855204 (Q1); #1477 comment 7244863409 (Q1b); #1477 comment 7245310466 (Q2); #1477 comment 7250499138 (Q3); #1477 comment 7251598127 (Q4); #1477 comment 7252481714 (Q5); #1477 comment 7252791074 (Q6); #1477 comment 7254375471 (Q7); #1477 comment 7254756550 (Q8); #1477 comment 7254999375 (Q10); #1477 comment 7255509511 (Q11); #1477 comment 7256162275 (Q12); #1477 comment 7256896938 (Q13); #1477 comment 7258108657 (Q14); #1477 comment 7258995293 (Q15); #1477 comments 7239387841, 7239412802; #1169 comments 7132479512, 7093128173, 7182986451 | Authority for this amendment and its dispositions | provenance (owner records) |
| N1 specification, `tools/a1-evidence-reviews-20261128` at `d280fa4a563e4eb8cec6441bc5a3a8bb6be61bb8`, `evidence/reviews-20261128/n1-targeted-review-4574b621/revised-spec.md` (sha256 `d7a636aba3b76a74aaa6977a9855df8d9ec4be4879e0994b0c93891a3d0b6a99`) | The wording of §32.3 (i), of the `edits_check.py` entry of §32.6 and of the §32.10 additions | provenance: Q6 adopts the file's text, which this section reproduces; nothing here is established from the file |
| Route assessment, #1477 comment 7243245360 | The route and the list of changes | provenance: G1 adopts the list; nothing here is established from the assessment |
| O-13 records on `records/a1-retirement-preservation-20261124` | The bytes of D402, D403 and D410–D412 | support off `main` until F: their bytes land in `edits.json` with this amendment, checked against O-13's sha256 |
| Non-author H-slope classification, `tools/a1-evidence-reviews-20261128` at `d2134cd2269da0131058862cd7f8ac3fe782bf50`, `evidence/reviews-20261128/hslope-classification/` (`sites.tsv` sha256 `b1b28d5b9a3fa51f913c857b47872f55c920c8834585a4ccc4f3cd22cd3428f2`) | The site list of Q3 item 2 (D428–D437) | support off `main` for the site list: a gap until the classification lands on `main`, no later than the records (§A.42 item 2) |
| Adjudication of the candidate `4620565c`, `tools/a1-evidence-reviews-20261128` at `6db06c47ee7ffcb920ef358fab81a4a56b57d6ce`, `evidence/reviews-20261128/adjudication-4620565c/` (`review.md` sha256 `c6432c3e11701f2e1fc6aea654023a967a3fe8b44c8e71fcf1f2749edcc4a733`; `review-s1-list.md` sha256 `af234b553d747a5c5fc77c9d726714b156dfb3d9ce8b2933108c3435a3aeb073`) | The site list and wordings of Q7 (D443–D464 and the re-cuts of D070, D202, D203 and D243) | support off `main` for the site list: a gap until the adjudication lands on `main`, no later than the records (§A.42 item 2) |
| Independent review of the Q7 correction unit, `tools/a1-evidence-reviews-20261128` at `4d12bd54fbb597894d71d540601930fb1decd8ad`, `evidence/reviews-20261128/q7-correction-review-486ce9eb.md` (sha256 `60a36491ccd9aec5c8724803aaf87aa7350c7d51b36ad6bd32abb2a651b878d8`) | The wording of Q8 (D465–D468) | support off `main` for the wording: a gap until the review lands on `main`, no later than the records (§A.42 item 8) |
| Independent review of the Q8 records, `tools/a1-evidence-reviews-20261128` at `e9ec6f94499ac018de967fe4ca4b1b52e3204ad7`, `evidence/reviews-20261128/q8-records-review-f68aac32.md` (sha256 `5de7acb1d43e1a13f229d3f2bf1d0a955b57c533c23b7ba0d0dface9972458c9`) | The site list of Q10 (D469–D473), findings F1 and F2 | support off `main` for the site list: a gap until the review lands on `main`, no later than the records (§A.42 item 2) |
| Completeness sweep of the structural-silence claims, `tools/a1-evidence-reviews-20261128` at `136a1992b530b375e8aef23e828fbc7953922429`, `evidence/reviews-20261128/structural-silence-sweep-1ab6fa73/review.md` (sha256 `4b04a563ca2e5cfbd0422c458f0f082d946f0fb984a090919cf26c4489635b52`) | The site list of Q11 (D474–D478 and the re-cut of D457), findings N1–N3 and the note on ch14:184 | support off `main` for the site list: a gap until the sweep lands on `main`, no later than the records (§A.42 item 2) |
| Combined independent review of the Q10 and Q11 corrections, `tools/a1-evidence-reviews-20261128` at `08442347491034266694653917f3f3412976666f`, `evidence/reviews-20261128/q10-q11-combined-review-6a0e2015.md` (sha256 `4e910e486ef72160f025c6da58bd2ff9f051451440b0adb7a2b49bdc11e10189`) | The site list and wording of Q12 (D479–D481), finding R1 | support off `main` for the site list and wording: a gap until the review lands on `main`, no later than the records (§A.42 item 2) |
| Final scientific delta review of the candidate `47ab8c0d`, `tools/a1-evidence-reviews-20261128` at `7dcb315a29b9900c03b51020997438f3839ab49a`, `evidence/reviews-20261128/scientific-delta-final-47ab8c0d.md` (sha256 `5623f67ee684163cc7159d0ebd257745b4d96a29df2d1b9d8da240ee100db1c0`) | The site and wording of D482 (Q13), finding F1 | support off `main` for the site and wording: a gap until the review lands on `main`, no later than the records (§A.42 item 2) |
| Item 2 (ii) classification of the candidate `47ab8c0d`, `tools/a1-evidence-reviews-20261128` at `7dcb315a29b9900c03b51020997438f3839ab49a`, `evidence/reviews-20261128/item2ii-classification-47ab8c0d/` (`review.md` sha256 `c91387e4c36d0defbc39ede085917a51bcdac37b91443f23c6ce818c210e1929`; `classification.json` sha256 `7c289d69dac0cac5616f6ad7c7ed8a10105201367dff38cac9b9cf936984181f`) | The site and wording of D483 and D484 (Q13), finding D-1; the eleven lexical false positives of `item2ii-lexical-false-positives.json` and their reasons (§32.3 item 2 (ii)) | support off `main` for the site, the wording and the eleven cases: a gap until the classification lands on `main`, no later than the records (§A.42 item 2) |
| Mechanical verification of the candidate `47ab8c0d`, `tools/a1-evidence-reviews-20261128` at `55076e41f2a6d500565c070a22ca7b64ef84b062`, `evidence/reviews-20261128/mechanical-verification-47ab8c0d/` (tree identical at `a4628e6b213e5aec8a452d4f790e0ed794bd16fe`; `runs.json` sha256 `010e565a21fae3e2d6c058e8d3d8f96816d4e023896bef23d18673c53c3269c4`; `item2i-result.json` sha256 `bd951be4bbc5908378871c0969e2e5fc5270443879bf137b224af06fe12dc467`) | The part corrections of D472, D473, D477, D478, D480 and D481 and the re-cut of D443 (Q14), from the failures of `item2i_check.py` clause (a) and `edits_check.py --commit H --simulate` | support off `main` for the sites: a gap until the verification lands on `main`, no later than the records (§A.42 item 2) |
| Final scientific delta review of the candidate `d2c8d803`, `tools/a1-evidence-reviews-20261128` at `55076e41f2a6d500565c070a22ca7b64ef84b062`, `evidence/reviews-20261128/scientific-delta-final-d2c8d803.md` (blob identical at `5a4cdcdd012c55a8789677839e6f92a8770f5154`; sha256 `bfa462ee97eaf253ff1d4f493c6adacf56604d2854a3e3a2cbfaf43084409772`) | The site and wording of D487 (Q14), finding G1 | support off `main` for the site and wording: a gap until the review lands on `main`, no later than the records (§A.42 item 2) |
| Item 2 (ii) classification of the candidate `d2c8d803`, `tools/a1-evidence-reviews-20261128` at `55076e41f2a6d500565c070a22ca7b64ef84b062`, `evidence/reviews-20261128/item2ii-classification-d2c8d803/` (`review.md` sha256 `44d9c5b7f36b83312caa1dd3cdda5a7b4c09e3ba14af2108861c43e368023af9`; `classification.json` sha256 `e0e1b34144025eb7b055d221f33c613af26fcaa94e91f0b3b3d681a539a5ffdb`) | The site and wording of D485 and D486 (Q14), defect D-2 | support off `main` for the site and wording: a gap until the classification lands on `main`, no later than the records (§A.42 item 2) |
| Independent review of the Q14 corrections, `tools/a1-evidence-reviews-20261128` at `d6788be20a114103e3d609580a0cd31b46bf64df`, `evidence/reviews-20261128/q14-review-36902b97.md` (sha256 `af01e9ab5f1f18bcc9ebd72dc43e4d2f0404172f334f98dd8b3c0c15b07be0b8`) | The re-cut of D487 (Q15), finding F1 | support off `main` for the finding: a gap until the review lands on `main`, no later than the records (§A.42 item 2) |
| #1574, #1571 | The two deferred defects named in §32.2 | provenance |
| Safeguard reviews (G1 item 5) on `tools/a1-evidence-reviews-20261128`, under `evidence/reviews-20261128/`: `h-check-feca0cd4.md` (`edc4860ebe90af84a8973bf8247847f456b55583`); `scientific-delta-review.md` (`9faa65498dda6e4ff512012ce5fe93d72f234485`); `regression-recheck-1468-at-feca0cd4.md` and `eh-provenance-feca0cd4.md` (`1c6acc8c2bb045cbe25c68a6cc3344d244c61c8c`); `regression-recheck-1468-final-12ee265f.md` (`d58f978c90c1c8c6b891921cbf56498624237392`); `scientific-delta-rereview-12ee265f.md` (`1c33b4864eab5b8e96e55b4b9098ad8df33b3d9d`); `sitemap-classification-a65793a0/` (`97bd77ee55143136a826a57bd5e11beea0bd269c`); `joint-review-a65793a0.md` (`c95a2807a7974b62876911d9bf7a029c5a548014`) | That the safeguards of G1 item 5 were performed on the candidates each names, with the findings that Q1–Q4 and the corrections of this section answer (§32.9) | provenance, each: no claim of this section is established from its content. The check of H is the condition of G1 item 2, recorded by the owner (#1477 comment 7243440035). The delta review and its re-review, the two #1468 re-checks, the E..H review, the site-map classification and the joint review raised the findings that the owner decisions answer; the bytes and rules that follow are in this section and in `edits.json`, and the facts of §32.2 step 1 attributed to the E..H review are re-checked from H and its merges. Each bears only on the candidate it names; the safeguards owed on the final candidate are listed in §32.9 |

### 32.9 Verification status (§A.46 item 4)

- **Evidence level.** Exact string and byte checks of the edit list at H: uniqueness of every `old`, the class of every
  splice, the absence of any overlap.
- **Reviews recorded.** On `tools/a1-evidence-reviews-20261128` at `c95a2807a7974b62876911d9bf7a029c5a548014`, under
  `evidence/reviews-20261128/` (§32.8): the check of H (`h-check-feca0cd4.md`); the scientific delta review
  (`scientific-delta-review.md`) and its re-review of `12ee265f` (`scientific-delta-rereview-12ee265f.md`); the #1468
  re-check at H (`regression-recheck-1468-at-feca0cd4.md`) and of the 427-record edit set
  (`regression-recheck-1468-final-12ee265f.md`); the E..H provenance review (`eh-provenance-feca0cd4.md`); the H-slope
  classification (`hslope-classification/`); the site-map classification of `a65793a0`
  (`sitemap-classification-a65793a0/`); and the joint review of the corrected checkers and this section at `a65793a0`
  (`joint-review-a65793a0.md`).
- **Missing.** On the final candidate: the checks of §32.6, each by its exit status, with the restated item 2; and the
  reviews the joint review lists as owed there, among them the site-map classification and a re-check of the joint
  review. Also missing is the independent review of `item2i_check.py`, which decides §32.3 (i) (Q6), and of the bytes its
  §32.10 pin names.
- **Accountable Issue.** #1169.
- **What resolves it.** Those reviews and checks recorded on the guiding PR, and G2 and G3.

### 32.10 Record pins

The digests below pin the record files from §32 on. `preserve_check.py` reads the last `Record pins` subsection, so
§31.31 stays as the pins of `4c79be64`.

| File | SHA-256 |
|---|---|
| `edits.json` | `fe3218f5f5493aa18bcfa1221b690947fb0f6a4587ca31544c22a65c5614eafc` |
| `ledger.json` | `d3baa034851045696de5e5111ac8f3cd5fdf90c62abd4726caeb94238ec2f4e0` |
| `edits_check.py` | `1a8cd8753c0b70abfea014d749528fbf6a97b3178918a1430c4e9d3d0afbce3f` |
| `guards_check.py` | `19385cf7f03871e62f36800a734b2316ffe9a75b557259f201a4607accd7f478` |
| `preserve_check.py` | `0764a0bcaa51bf9499eab235b951495afd8a3f4183d65ad8de117b5ac919f5fe` |
| `t0_jobs_44939798305.json` | `8c5edab3c18cf9de86c33e406a30fe1a6957e8cc881e26d2bae9f7e2a7fe5bce` |
| `item2i_check.py` | `e5f99ef6e18e79f6a37032f03945d66d4f0ab7b90342195dea0fead318ee3df7` |
| `stale-edit-records.json` | `1afb334a9f516081caefdc9658ca7d70d32cb87b60746d96cfac28bfcc69f535` |

**The FAIL stays.** The FAIL recorded at `a65793a063d33f2575870bdb3d341d1199a99475` under the earlier wording is a
result, and it is kept. The amended criterion applies only to the final-candidate run, on a plan commit F that carries
it, with `item2i_check.py` and `stale-edit-records.json` pinned in §32.10 before that run.
