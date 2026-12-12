# Independent review: #1468 regression re-check at H on the final candidate's committed 471-record edit list

Reviewer: independent, non-author. Read-only: no push, commit, PR, comment, CI run or GitHub write. No clone and no
worktree. Every input was read with `git show` from the existing object store. The tools ran from scratch copies with
`GIT_DIR` set to that store, using the predecessor's method. Free disk fell from 1335 MB to 1015 MB during the run,
through writes outside this folder (this folder is about 6 MB). It stayed above the 800 MB stop.

- **Candidate:** `47ab8c0d54b8b6cc23f74784da4ffade2d9b8b28`, the head of `research/a1exit-amendment-prep-20261128`
  (`git ls-remote`). `4620565c` (the 432-record candidate) is its ancestor.
- **H:** `feca0cd4368d8845ea9570f77844df19098b81d8`, which is `origin/main` (`git ls-remote`). It equals the list's
  `drafting_base`.
- **Predecessor:** `211436ab342ca01520698e5c802bde6db25da07a:evidence/reviews-20261128/regression-recheck-1468-final-4620565c.md`
  (432 records, PASS-WITH-NOTES). Its scratch outputs (`rv-1468c/out`, `rv-1468c/treeX`) were used as the comparison
  baseline.
- **Audit tools:** `audit/a1exit-regression-20261127` at `a9d827a7bdb4f07ce160fcc0466bc5ba4b4ba9aa`, which is still
  the branch head (`git ls-remote`).

## Verdict: PASS-WITH-NOTES

- `recheck.sh` at H on the **committed** `g1/edits.json` (471 records, sha256 = the §32.10 pin) exits **0, CLEAN**.
  - 371 manuscript edits, 371 applied, 0 not applicable.
  - Token loss is exactly the baseline's three tokens; `token_loss_difference` is `{}`.
  - 0 prediction or status table rows are touched.
  - The drift `d7794dc9..H` is empty.
  - `site_edits` is empty, so `h_independent` is true.
- The records new or changed since the 432-record list are 43: the Q7 re-cuts D070, D243, D202, D203 (field `new`
  only) and the added D443–D481 (39 records, D457 in its Q11 re-cut form). Under RUNBOOK §3 I gave each a §3.1 reading
  against the REPORT §§4–6 site lists (and the §3.1 site lines), by file and line.
  - None lies at a §§3.1/4/5/6 site line, and no edited line has the same text as a site line (mirror test).
  - None is in a table (`tables_index` is None at the H line and at the X line; no line starts with `|`).
  - None loses or gains a number token, on its span or on its whole line. No count or value changes.
  - None is a finding under PLAN §3 (findings 1–4).
- The after-tree X differs from the predecessor's 432-record X in exactly 37 lines, which are exactly the X lines of the
  43 records (several records share a line). No line count changes against that X.
- The only reasons for "WITH-NOTES" are carried or editorial: N1 (the plan record directory still holds the frozen
  list, so the attestation is conditional on F's bytes), N3 (writer's delta note still owed), N5 (off-`main` support,
  closing at landing) and the new editorial note N6 (the `reason` field of D202/D203 does not record the Q7 re-cut).
  **None needs an owner decision.**

## 1. Inputs (exact objects)

| Input | Object | Check |
|---|---|---|
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` | `= origin/main` |
| Final list | `47ab8c0d:verification/audits/foundations/a1exit-amendment-prep-20261128/g1/edits.json` | sha256 `6057bcd8bd4c4bdfc0933c793466d802899e33eb97563364be2df1a167ca4701` = §32.10 pin (`S32-PROPOSED.md` line 789, "\| `edits.json` \| `6057bcd8…4701` \|"). 471 records, 471 distinct ids. `drafting_base` = H. Used as is |
| `edits_check.py` | `47ab8c0d:…/g1/checkers/edits_check.py` | sha256 `1a8cd8753c0b70abfea014d749528fbf6a97b3178918a1430c4e9d3d0afbce3f` = §32.10 pin (line 791); identical to the predecessor's |
| `PREV_EDITS` | `4c79be64:verification/audits/foundations/a1exit-deletion-20261121/edits.json` | sha256 `528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1` (= RUNBOOK §1) |
| 432-record list | `4620565c:…/g1/edits.json` | sha256 `84195977…6fb6` (the predecessor's input) |
| Audit tools | `a9d827a7`: `delta.py` (sha256 `801d48d1…2dda`, = predecessor), `final-h/{drift.py,evaluate.py,recheck.sh}`, `a1exit-regression-20261121/{baseline.py,snapshot.json,PREREG.md}` | `baseline.py check` PASS: "snapshot.json regenerates byte for byte from 1c7eedc402eafd2bac654484fa790874a33f444d (sha256 2db7832d7cb95b0ba77b42afad965696390d4ad67a6835b2c45f045bd04f88c8)" |
| Record files | `47ab8c0d:…/g1/q7-edit-records.json` (`aefd355a…a462`), `q8-` (`9da9f591…9f58`), `q10-` (`cc98baee…791c`), `q11-` (`b2bed470…68a3ff`), `q12-` (`56cd120d…5714`) | For every record: `old_sha256`/`new_sha256` match the record bytes, `old_H_line` equals the line I measured, `old_count_H` = 1. Every shared field equals `edits.json` except: `revised`/`reason` wording on the re-cut records (the record files hold the re-cut text, `edits.json` the merged text; not edit fields), and the Q7 form of D457 (superseded, see below) |

**List-level delta (432 → 471).** Computed directly from the two lists, every field:
- added: D443–D481 (39); removed: none;
- changed: D070 [`new`, `reason`, `revised`], D202 [`new`, `revised`], D203 [`new`, `revised`], D243 [`new`, `reason`,
  `revised`]. `old` is unchanged on all four;
- every other one of the 428 shared records is identical in every field.

**D457.** It appears twice in the record files: `q7-edit-records.json` (old "bridging finite-physical-structure axioms to
asymptotic-algorithmic content") and `q11-edit-records.json` (old and new extended over "The bridge does not appear
achievable"). `edits.json` carries the Q11 form, byte-for-byte, with `revised` "new at amendment §32 (Q7); re-cut at
amendment §32 (Q11)". The 432-record list has no D457, so `delta.py` lists it as `added`; the re-check reads the Q11 form.

**Content digest** (predecessor's method: sha256 of the compact JSON of the sorted `(id, file, old, new)`; the method
reproduces the predecessor's `31238a33…8524` on the 432-record list):
- all 471 records: `d3e46a3bfaae7f822994ef8ccd70de05a9d25de522800bd961c748ed6f58da73`;
- the 428 records other than D070, D202, D203, D243 and D443–D481: `a24a63a7dd616b9427442721318667fa4e9c3541f7cc685c24a7de69332eaed5`,
  identical whether taken from the 432- or the 471-record list.

## 2. Results at H (structured outputs; the exit status decides, §A.44)

`sh recheck.sh H PLAN_DIR PREV_EDITS AUDIT_DIR OUT` → **exit 0**, "CLEAN: only the listed edits are read and classified
(PLAN §3)". Digests:
- `recheck.json` sha256 `4d33e7810a45c23caed365c38f6f7c766d50708c85054e4d53988128b5733a4c`;
- `delta.json` `de3d432c4c5ca127ae20a4ebf2e68293346e05403b9edd89482a6b273bfa6be8`;
- `delta.out` `cc38a3e998f1012cfceebbddf3bf05205f3ddfc49e1b12901e45c6849e239729`;
- `drift.json` `7c8890df3c67e58789ea1da1862f60ac980c32375d710d773a0efcda60a28f0f`, byte-identical to the predecessor's;
- `drift.out`: "files changed: 0; tokens lost in total: 0; changed table lines by class: {}";
- `drift-stat.txt` is empty (0 bytes).

```
outcome CLEAN; not_applicable []; token_loss_as_baseline True; token_loss_difference {}
prediction_or_status_rows []; drift_nonempty False; site_edits []; h_independent True
read.added   D402 D403 D410 … D442 D443 D444 … D481   (74)
read.removed D184 D185 D255 D256
read.changed D070 D202 D203 D243 [new,revised]; D251 D252 [new,revised]; D366 D369 [old,revised];
             D375 D376 D385 D386 [new,old,revised]
read.reason_only []; number_or_table_edits_among_them D402 D410 D412 D414 D415
```

**Against the predecessor's outputs:**
- `delta.out` differs in exactly these lines:
  - "332 manuscript edits, 332 applied" → "371 manuscript edits, 371 applied";
  - the `edits added:` list gains D443–D481;
  - the `edits changed:` list gains D070 D202 D203 D243, with four new lines "changed D070 fields new,revised", and the
    same for D202, D203, D243.
- The per-file token lines, "tokens lost in total: 3" and every `edit … numbers` line are unchanged. `delta.json`'s
  `tokens` object is identical to the predecessor's (`Substratum.md` lost `{'4':1}`, `glossary.md` and `FULL.md` lost
  `{'10^122':1}`, gains as before). `number_or_table_edits_among_them` is unchanged (D402 D410 D412 D414 D415): no
  new or changed record is a number or table edit.
- `recheck.json` differs only in `edits_sha256` and in `read.added`/`read.changed`, as above.

**Line-level controls** (`lines.py`: `baseline.py`'s tokenizer and `tables_index`, and the pinned
`edits_check.variant`, all edits applied in list order per file, as `delta.py` does):
- each `old` of the 43 records occurs once at H and once at its point of application;
- `variant` returns the record's own `old`/`new` for all 43;
- `tables_index` is None at the H line and at the X line for all 43; no edited line starts with `|`;
- tokens lost and gained are `{}` for all 43, both on `old`→`new` and on the whole H line → whole X line.

**Tree control.** `delta.py --tree-out` wrote X; its printed report is byte-identical to `out/delta.out`. `diff -r`
against the predecessor's 432-record X gives exactly 37 changed lines (`NcN`, no added or deleted lines):
README:82; FULL:832, 848, 951, 1075, 2717, 3788, 3792, 3810, 6265; appC:106; ch02:200, 216; ch03:88, 212; ch09:300;
ch14:184, 188, 206; Complexity:314; Computation:17, 180, 204, 206, 218, 226, 278; GR:673; Main:226; Methodology:529;
SM:1550; Str:331, 377, 473, 742; Sub:28, 48. These are exactly the X lines of the 43 records.

## 3. Per-item table (§3.1 reading of the 43 records new or changed since the 432-record list)

The REPORT §§4–6 sites (lines at `d7794dc9` = lines at H, the drift being empty):
- **§4:** M:362, 568, 570, 572, 592, 610, 654, 784; Sub:533; ch04:146 = FULL:1250; Intro:135–137.
- **§5:** appA:30, 85, 217; SM:645, 713, 742–759, 765, 783, 801, 813, 817, 1138, 1140, 1144, 1261, 1267, 1300, 1302,
  1656; ch04:48; ch06:62, 94, 208; ch19:152, 198; appC:112, 273; ch18:170, 244; ch09:192; M:732; FULL:4901, 4975, 5268.
- **§6:** M:736/738, SM:809, SM:811, GR:58, GR:540, GR:551.
- **§3.1 lines also checked:** GR:58, GR:88, ch07:42, FULL:1907, Sub:157 (calibration chain X-70–X-72); Str:320,
  Str:1224; M:742.

`sites.py` checked each record's H line against these by file and line (exact and ±3 lines), and its H line text
against the text of every site line (mirror test), and whether any `old` occurs inside a site line. All four tests are
empty for all 43 records. In every row below: **table** none, **tokens lost/gained** 0, **§§4–6 site** no.

Column "Class" is PLAN §3; "Owner?" is whether the item needs an owner decision (the authority each record cites is in
brackets). Quotes are the records' exact `old` → `new`.

| # | Edit | Site at H (X line), row | Exact change (`old` → `new`) | Class | Owner? |
|---|---|---|---|---|---|
| 1 | D070 (Q7 re-cut, `new` only) | Str:331 (331), X-46 | "they must satisfy the same A1–A6 that OI's reconstruction requires" → "they must satisfy the same A2–A6 that OI's reconstruction requires" (432-list `new`: "…the same finiteness and A2–A6 that…") | changed, justified: membership condition of the class modulo $\mathcal G_{\rm sub}$, which by Theorem 24(iii) as revised by D363 admits factors of any cardinality. Narrows no prediction | no (Q7, #1477 c.7254375471) |
| 2 | D243 (Q7 re-cut, `new` only) | GR:673 (673), – | "OI's full structural conditions A1–A6 except at S3: A1 (finiteness) makes…" → "the conditions of the finite OI class (finiteness and A2–A6) except at S3: finiteness makes…" (432-list `new`: "OI's full structural conditions (finiteness and A2–A6) except at S3…") | changed, justified: attributes the list to the finite OI class, as Str:351/:359. The calibration sentence on the same line ($\hbar=c^3\epsilon^2/(4G\sigma)$, $\epsilon=2\sqrt\sigma\,l_p$, $1/4$) is byte-unchanged. GR:673 is not a §6 site (GR:58, 540, 551) | no (Q7) |
| 3 | D202 (Q7 re-cut, `new` only) | appC:106 (106), X-01 | "It does not establish finiteness of the total configuration space $S$. That extension is posit A1 of Chapter 2 §2.4, an open hypothesis, not adopted, read as the choice of the minimal finite representative:" → "It does not establish finiteness of the total configuration space $S$, and the framework does not assume it: the minimal finite representative is a choice of representative, defined for a finite system only, and" (adds "defined for a finite system only,") | changed, justified: states the scope of the finite representative (Main:62, ch02:78). appC's §5 sites are 112 and 273, untouched | no (Q7); see N6 |
| 4 | D203 (Q7 re-cut) | FULL:6263 (6265), X-01 | mirror of D202, same bytes | as row 3 | no (Q7); see N6 |
| 5 | D443 | M:224 (226), X-01 | "**Continuous spectra and the finite-substratum commitment.**" → "**Continuous spectra and finite configuration spaces.**" | changed, justified: paragraph heading. Main's §§4–6 sites (362…784, 732, 736/738, 742) untouched | no (Q7) |
| 6 | D444 | ch02:216 (216), X-70 | "equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count. The framework's derivations" → "equivariant condensate gives, under H-count, the Bekenstein-Hawking entropy…" | changed, justified: states the carried condition (H-count, GR §2). No value | no (Q7) |
| 7 | D445 | FULL:846 (848), X-70 | mirror of D444 | as row 6 | no (Q7) |
| 8 | D446 | ch02:200 (200), X-70 | "equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count. H-Bell" → "…gives, under H-count, the Bekenstein-Hawking entropy…" | as row 6 | no (Q7) |
| 9 | D447 | FULL:830 (832), X-70 | mirror of D446 | as row 6 | no (Q7) |
| 10 | D448 | ch03:212 (212), X-70 | "The $10^{122}$ ratio between substratum capacity and visible-sector capacity is the cosmological constant discrepancy" → "…is, under H-count and conditional on the coupling step of Chapter 7, the cosmological constant discrepancy" | changed, justified: the $10^{122}$ token is kept; a condition is added (GR:24 "Dynamical vacuum-offset decoupling requires the coupling open at G3 (§6.2)"). "twenty-two quantitative predictions" on the line is unchanged. Removes a finding-3 risk | no (Q7) |
| 11 | D449 | FULL:1073 (1075), X-70 | mirror of D448 | as row 10 | no (Q7) |
| 12 | D450 | ch03:88 (88), – | "OI's bounded-coupling, finite-deterministic structure" → "OI's bounded-coupling, deterministic structure" | changed, justified: a class contrast with string compactifications, which "violate A2 (determinism) and A5 (linearity)"; finiteness is not the contrast | no (Q7) |
| 13 | D451 | FULL:949 (951), – | mirror of D450 | as row 12 | no (Q7) |
| 14 | D452 | ch09:300 (300), – | "The framework operates with a finite deterministic substratum" → "The framework operates with a deterministic substratum" | changed, justified: comparison with CLPW's starting point; no result is made unconditional. ch09's §5 site is 192 | no (Q7) |
| 15 | D453 | FULL:2715 (2717), – | mirror of D452 | as row 14 | no (Q7) |
| 16 | D454 | ch14:188 (188), – | "the framework's axiom content (physical substrate, finite at each moment)" → "…(physical substrate, finite at each moment for a finite substratum)" | changed, justified: finite scope kept explicit | no (Q7) |
| 17 | D455 | FULL:3790 (3792), – | mirror of D454 | as row 16 | no (Q7) |
| 18 | D456 | Complexity:314 (314), – | "(S, φ) is a finite set and a bijection." → "(S, φ) is a set and a bijection." | changed, justified: ontological description; no prediction, number or comparison | no (Q7) |
| 19 | D457 (Q11 re-cut form) | Computation:278 (278), – | "bridging finite-physical-structure axioms to asymptotic-algorithmic content. The bridge does not appear achievable" → "bridging physical-substrate axioms to asymptotic-algorithmic content. For a finite substratum, the bridge does not appear achievable" | changed, justified: the bullet is general; the assessment keeps its finite premise (Q11 reason: "whose assessment rests on the finite-substratum argument of Sections 5.4 and 6"). Removes a finding-3 risk that the Q7 form carried | no (Q7; Q11, #1477 c.7255509511) |
| 20 | D458 | Methodology:529 (529), – | "the finite bijection alone does not supply it" → "the bijection alone does not supply it" | changed, justified: the differentiable-structure argument does not use finiteness | no (Q7) |
| 21 | D459 | SM:1550 (1550), X-70 | "is, conditional on the coupling step that [GR §6.2] leaves open, dissolved as the trace-out" → "is, under H-count [GR §2] and conditional on the coupling step that [GR §6.2] leaves open, dissolved as the trace-out" | changed, justified: adds the carried condition. SM's §5/§6 sites end at 1656 and do not include 1550; not in SM §7.6's table | no (Q7) |
| 22 | D460 | Str:473 (473), – | "vs OI's finite-but-large substratum modes" → "vs OI's finite-but-large set of substratum modes on a finite substratum" | changed, justified: scope stated | no (Q7) |
| 23 | D461 | Str:742 (742), X-46 | "**Example 1: OI's class.** OI's substratum is a finite deterministic bijection" → "**Example 1: OI's class.** In the finite OI class, OI's substratum is a finite deterministic bijection" | changed, justified: scope stated | no (Q7) |
| 24 | D462 | Sub:28 (28), – | "as a finite lossless memory with partial read-write access" → "as a lossless memory, of finite capacity when $S$ is finite, with partial read-write access" | changed, justified: scope stated | no (Q7) |
| 25 | D463 | Sub:46 (48), X-70 | "The $10^{122}$ CC discrepancy is the compression ratio between total storage and readable storage." → "Under H-count [GR §2] and conditional on the coupling step of [GR §6.2], the $10^{122}$ CC discrepancy is the compression ratio…" | changed, justified: $10^{122}$ kept, condition added. Sub's sites 56, 157, 401, 407, 533, 542 untouched | no (Q7) |
| 26 | D464 | Str:377 (377), – | "the class of finite deterministic bijection systems with bounded coupling" → "the class of deterministic bijection systems with bounded coupling" | changed, justified: describes OI's $\mathcal G_{\rm sub}$ class, consistent with D070's membership reading | no (Q7) |
| 27 | D465 | Computation:17 (17), – | "On the P vs NP question the framework is *structurally silent*. … the silence is not a chosen agnosticism but…" → "On the P vs NP question the framework is silent, and for a finite substratum *structurally silent*. … for a finite substratum, the silence is not a chosen agnosticism but…" | changed, justified: finite scope added to the structural-silence claim | no (Q8, #1477 c.7254756550) |
| 28 | D466 | Computation:180 (180), – | "The framework's silence on P vs NP is therefore not a chosen agnosticism" → "For a finite substratum, the framework's silence…" | as row 27 | no (Q8) |
| 29 | D467 | ch14:184 (184), – | same bytes as D466 | as row 27 | no (Q8) |
| 30 | D468 | FULL:3786 (3788), – | mirror of D467 | as row 27 | no (Q8) |
| 31 | D469 | ch14:206 (206), – | "The structural-silence result of §14.8 identifies a negative content" → "For a finite substratum, the structural-silence result of §14.8 identifies a negative content" | as row 27 | no (Q10, #1477 c.7254999375) |
| 32 | D470 | FULL:3808 (3810), – | mirror of D469 | as row 27 | no (Q10) |
| 33 | D471 | book/README:82 (82), – | "§14.8 develops the framework's structural silence on the P vs NP question — … axiom-type analysis of why the silence is structural rather than stipulative" → "§14.8 develops the framework's silence on the P vs NP question, and for a finite substratum its structural silence — … axiom-type analysis of why, for a finite substratum, the silence is structural rather than stipulative" | as row 27 | no (Q10) |
| 34 | D472 | ch14:184 (184), – | "They do not deliver content of the type required to bear on internal complexity-class structure." → "For a finite substratum, they do not deliver content…" | as row 27 | no (Q10) |
| 35 | D473 | FULL:3786 (3788), – | mirror of D472 | as row 27 | no (Q10) |
| 36 | D474 | Computation:226 (226), – | "that physical-substrate axioms do not bridge to asymptotic complexity content" → "that, for a finite substratum, physical-substrate axioms do not bridge…" | as row 27 | no (Q11) |
| 37 | D475 | Computation:206 (206), – | "on grounds that the stipulation is not derivable from physical-substrate axioms" → "on grounds that, for a finite substratum, the stipulation is not derivable…" | as row 27 | no (Q11) |
| 38 | D476 | Computation:204 (204), – | "from physical axioms, because the latter cannot deliver it" → "from physical axioms, because, for a finite substratum, the latter cannot deliver it" | as row 27 | no (Q11) |
| 39 | D477 | ch14:184 (184), – | "partition conditions — deliver content of one specific type" → "partition conditions — deliver, for a finite substratum, content of one specific type" | as row 27 | no (Q11) |
| 40 | D478 | FULL:3786 (3788), – | mirror of D477 | as row 27 | no (Q11) |
| 41 | D479 | Computation:218 (218), – | "derived from physics axioms precisely because the latter cannot deliver it" → "…precisely because, for a finite substratum, the latter cannot deliver it" | as row 27 | no (Q12, #1477 c.7256162275) |
| 42 | D480 | ch14:188 (188), – | "rather than derived from physics axioms because the latter cannot deliver it" → "…because, for a finite substratum, the latter cannot deliver it" | as row 27 | no (Q12) |
| 43 | D481 | FULL:3790 (3792), – | mirror of D480 | as row 27 | no (Q12) |

Owner records, as the trace files quote them: Q7 "#1477 comment 7254375471 (`amaybaum`, 2026-11-29T10:21:04Z)";
Q8 "#1477 comment 7254756550 (`amaybaum`, 2026-11-29T10:55:10Z)"; Q10 "#1477 comment 7254999375 (`amaybaum`,
2026-11-29T11:16:30Z)"; Q11 "#1477 comment 7255509511 (`amaybaum`, 2026-11-29T12:01:20Z)"; Q12 "#1477 comment
7256162275 (`amaybaum`, 2026-11-29T12:55:36Z)". I read these from the record files; I did not fetch the comments.

**Carried rows.** The predecessor's rows, and its carried rows, still apply: the 428 records other than the 43 have the
same `(id, file, old, new)` (digest `a24a63a7…`) and identical fields; outside the 37 lines X is byte-identical to the
predecessor's X; the drift is identical (empty).

**Site test.** The 43 records carry `row` X-01, X-46, X-70 or "-". None names X-47, X-48, X-11 or X-71, so
`site_edits` could not catch them; the by-file-and-line reading above is the check RUNBOOK §3 requires, and it finds no
hit.

**PLAN §3 findings 1–4.** (1) no number, unit, uncertainty or comparison changes; (2) no status label of a prediction
row changes (no table line touched); (3) no result is made unconditional: the records that drop "finite" (D070, D243,
D450–D453, D456, D458, D464) do so in class descriptions or comparisons whose argument does not use finiteness, and
every other record adds a condition (H-count, the GR §6.2 coupling step, or "for a finite substratum"); (4) no lattice
or L → ∞ statement is touched (no §5 site).

**C1 and the calibration chain (REPORT §6, §3.1).** GR:58, GR:88, GR:540, GR:551, ch07:42, FULL:1907 and Sub:157 are not
touched. The only GR record, D243 (GR:673), leaves the line's calibration sentence byte-unchanged. D444–D449, D459 and
D463 add H-count (whose definition at GR:58 carries the finite-total-system condition) to Bekenstein-Hawking and
$10^{122}$ statements, and D448/D449/D459/D463 also the open coupling step. No record prints a claim for coupled
bijections. **C1 holds. R1 (M:736/738, SM:809, SM:811) is untouched.**

## 4. Prediction numbers and table rows (task item 3)

- `prediction_or_status_rows` is `[]`; `delta.out`'s "edits touching a prediction or status table row" count and every
  `edit … numbers` line are unchanged from the 432-record run.
- `delta.json`'s per-file `tokens` object is identical to the 432-record run's; `tokens_lost_total` = 3 = baseline.
- Each of the 43 records: tokens lost `{}` and gained `{}` on its line; `tables_index` None at H and X.
- X differs from the 432-record X in 37 prose lines only; no table line, and no line is added or removed.
- **No prediction number or table row is touched or lost.**

## 5. Notes

**N1 (restated for the final candidate): closed for #1468 by the committed list; conditional on F's bytes.** No owner
decision is needed.
- The run used the committed `g1/edits.json` (sha256 `6057bcd8…4701` = §32.10 pin) and the pinned `edits_check.py`
  (`1a8cd8753c0b70abfea014d749528fbf6a97b3178918a1430c4e9d3d0afbce3f`).
- At `47ab8c0d` the plan's record directory `a1exit-deletion-20261121/edits.json` is still the frozen blob
  `ec384fdfbc12937b860e2f226355e8c5d94820a5` (sha256 `528f146d…`), and its `edits_check.py` is the frozen
  `2856e58c65817865a57fc34851ab3319d1cdda86f72f76a77fc6c063b2f1d98c`. `g1/README.md` line 30–31: "`edits.json` and
  `ledger.json`: the final edit list (471 records) and its ledger at H (469 splices in 48 files), pinned in §32.10. The
  plan commit carries them in the plan's record directory."
- The attestation therefore holds for F exactly when F's record-directory `edits.json` has sha256 `6057bcd8…4701` (or
  at least content digest `d3e46a3b…da73`) and its `edits_check.py` has sha256 `1a8cd875…`. A difference in
  `(id, file, old, new)` or in `variant()` reopens the re-check; a difference in non-edit fields does not change the
  outcome but needs a row.
- The predecessor's two editorial items are closed at `47ab8c0d`: `g1/README.md` point 10 now reads "**Pins.** The
  `edits.json` and `ledger.json` pins in §32.10 are filled with the digests of the final files here.", and
  `S32-PROPOSED.md` carries no "[DRAFT, PENDING-D2: …]" bracket (the only "PENDING" left is line 5's rule, "values
  marked PENDING are filled, at the plan commit").

**N3 (carried): the writer's delta note is still owed.** No owner decision is needed. RUNBOOK §3 asks for one §3.1 row
per listed edit "in a short delta note". There are now 90 listed edits: 74 added, 4 removed, 12 changed. This review
and its predecessors are an independent classification. REPORT's verdict and §7 should read "371 edits at H".

**N4 (carried).** The line and PR references in REPORT and PLAN are editorial. No owner decision is needed.

**N5 (restated for the final candidate): off-`main` support, for the landing under §A.42 item 8.** No owner decision is
needed.
- None of the inputs this review rests on is reachable from `main`. `git merge-base --is-ancestor <c> H` is false for
  each of:
  - `47ab8c0d` (the candidate: `g1/edits.json`, `g1/checkers/edits_check.py`, `q7`/`q8`/`q10`/`q11`/`q12-edit-records.json`
    and traces). It replaces `4620565c` as the source;
  - `4620565c` (the 432-record list, used for the delta);
  - `4c79be64` (P, `PREV_EDITS`);
  - `a9d827a7` (the audit tools, RUNBOOK and REPORT);
  - `211436ab` (the predecessor review) and `96d86035` (its predecessor);
  - `27370bb3` (O-13 at r5, through the predecessors' chain).
- H is not an ancestor of `47ab8c0d`; the candidate names H by id (`drafting_base`), consistent with a drafting branch
  cut before H.
- Each gap closes when the plan record, the audit branch and the evidence-review branch land, as REPORT §9 and RUNBOOK
  §7 state.
- The Q7, Q8, Q10, Q11 and Q12 owner records (quoted above) are the authority the records cite; they are to be quoted
  with author and time where they land (§A.42 item 7).

**N6 (new, editorial): `reason` of D202/D203 does not record the Q7 re-cut.** No owner decision is needed.
- In `edits.json`, D070 and D243 have `reason` rewritten to cite "Owner decision Q7, #1477 comment 7254375471, …
  re-cut, only new changes: …". D202 and D203 keep the 432-list `reason` "Ledger X-02; the deep-sector clause that
  follows is kept.", although their `new` changed and `revised` reads "PREREG §32 (Q7)". The re-cut reason is in
  `q7-edit-records.json` ("re-cut, only new changes: the finite representative is defined for a finite system only
  (Main:62, ch02:78); …").
- `reason` is not an edit field and is excluded from `delta.py`'s change key; no applied byte depends on it. Whether to
  align the field is the writer's choice.

**Observation (not a finding).** In X, ch14:184 (= FULL:3788) carries "for a finite substratum" four times in one
paragraph (D467, D472, D477 and an earlier record). That is wording, which PLAN §3 leaves to the scientific delta
review. Main.tex:1661 at H still carries the old D443 heading; it is a generated artifact, regenerated at execution.

## 6. What was not done

- I did not redo the scientific delta review or judge the Q7–Q12 wording beyond the §3.1 checks above. I did not fetch
  the owner comments.
- I did not re-run the integrated `baseline.py --compare-tree`. RUNBOOK §3 requires it only where a row or lost token is
  listed; X differs from the predecessor's controlled after-tree in 37 prose lines, none a table line and none changing
  a token, so its table-row and lost-token findings carry over.
- I edited no audit or plan record.

Working files, all scratch, in
`<workspace>/rv-1468d/`:
`plan/` (`edits.json` 471, `edits_check.py`); `in/` (inputs, 432-record list, record files, traces); `out/` (the
`recheck.sh` outputs); `treeX/` (the after-tree); `tree.out`; `lines.py`/`lines.json` (line controls);
`sites.py`/`sites.json` (site test); `progress.md`.
