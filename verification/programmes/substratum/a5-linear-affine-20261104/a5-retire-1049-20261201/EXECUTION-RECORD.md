# A5 retirement: execution record

## 0. Standing

- **Plan executed:** `RETIREMENT-PLAN.md` in this directory, frozen at `046044cd` (sha256 `5e5afa75e17c0624bf3b663ab440373c7b686c058820644cff10737f6c978af2`).
- **Authority:** owner decisions on the plan's owner questions at #1049 comment 7303624016 and the execution authorization at #1049 comment 7303660972 (`amaybaum`), as relayed by the coordinating session; the recommended answers the plan applies are the text executed.
- **Base:** the execution tree is `046044cd` with only the changes listed below. Manuscripts, Lean modules, the census and `verification/README.md` at `046044cd` are byte-identical to D = `955ec9272da41aeaab27c4dafc3033148718fb6f` (empty `git diff` over those paths), so the plan's line numbers apply unchanged.
- **Method:** every edit was applied by one script that addresses each fragment by its line number at D and requires an exact match exactly once in that line (or line block); range forms were applied after the row edits of the same line, to the remaining range occurrences in order, with their number required to equal the tabled list. The script stops without writing on any mismatch; the final run wrote all edits with no mismatch.
- **Not done:** no proof, Lean statement, Lean identifier, frozen record, receipt, legacy or preserved record changed; no `lake build` (Lean files change only in comments and docstrings); no trial; no git or GitHub write.

## 1. Row map

Locations are file and line at D; a range `a-b` is a block of lines. All rows applied.

| Plan row | Location at D | Result |
|---|---|---|
| L1 | `papers/Main.md:740` | applied |
| L2 | `papers/Main.md:740` | applied |
| L3 | `papers/Main.md:740` | applied |
| L4 | `papers/Main.md:740` | applied |
| L5 | `papers/Main.md:740` | applied |
| Main:370a | `papers/Main.md:370` | applied |
| Main:370b | `papers/Main.md:370` | applied |
| Main:428 | `papers/Main.md:428` | applied |
| SM:56 | `papers/SM.md:56` | applied |
| SM:60a | `papers/SM.md:60` | applied |
| SM:60b | `papers/SM.md:60` | applied |
| SM:104 | `papers/SM.md:104` | applied |
| SM:130 | `papers/SM.md:130` | applied |
| SM:240 | `papers/SM.md:240` | applied |
| SM:428a | `papers/SM.md:428` | applied |
| SM:428b | `papers/SM.md:428` | applied |
| SM:428c | `papers/SM.md:428` | applied |
| SM:493 | `papers/SM.md:493` | applied |
| SM:501 | `papers/SM.md:501` | applied |
| SM:503a | `papers/SM.md:503` | applied |
| SM:503b | `papers/SM.md:503` | applied |
| SM:505 | `papers/SM.md:505` | applied |
| SM:509 | `papers/SM.md:509` | applied |
| SM:511a | `papers/SM.md:511` | applied |
| SM:511b | `papers/SM.md:511` | applied |
| SM:511c | `papers/SM.md:511` | applied |
| SM:511d | `papers/SM.md:511` | applied |
| SM:515a | `papers/SM.md:515` | applied |
| SM:515b | `papers/SM.md:515` | applied |
| SM:565 | `papers/SM.md:565` | applied |
| SM:1416a | `papers/SM.md:1416` | applied |
| SM:1416b | `papers/SM.md:1416` | applied |
| SM:1432 | `papers/SM.md:1432` | applied |
| Sub:50 | `papers/Substratum.md:50` | applied |
| Sub:100 | `papers/Substratum.md:100` | deleted |
| Sub:104 | `papers/Substratum.md:104` | applied |
| Sub:104 F2-special | `papers/Substratum.md:104` | applied |
| Sub:114 | `papers/Substratum.md:114` | applied |
| Sub:145 | `papers/Substratum.md:145` | applied |
| Sub:159a | `papers/Substratum.md:159` | applied |
| Sub:159b | `papers/Substratum.md:159` | applied |
| Sub:210 | `papers/Substratum.md:210` | applied |
| Sub:220 | `papers/Substratum.md:220` | applied |
| Sub:274 | `papers/Substratum.md:274` | applied |
| GR:128a | `papers/GR.md:128` | applied |
| GR:128b | `papers/GR.md:128` | applied |
| GR:673 | `papers/GR.md:673` | applied |
| GR:679 | `papers/GR.md:679` | applied |
| Juno:372 | `papers/Juno.md:372` | applied |
| Meth:515 | `papers/Methodology.md:515` | applied |
| Str:13 | `papers/Structure.md:13` | applied |
| Str:27 | `papers/Structure.md:27` | applied |
| Str:33 A2andA5 | `papers/Structure.md:33` | applied |
| Str:331 A2andA5 | `papers/Structure.md:331` | applied |
| Str:333 A2andA5 | `papers/Structure.md:333` | applied |
| Str:447 A2andA5 | `papers/Structure.md:447` | applied |
| Str:514 A2andA5 | `papers/Structure.md:514` | applied |
| Str:774 A2andA5 | `papers/Structure.md:774` | applied |
| Str:80 | `papers/Structure.md:80` | applied |
| Str:136 | `papers/Structure.md:136` | applied |
| Str:218 | `papers/Structure.md:218` | applied |
| Str:220 | `papers/Structure.md:220` | applied |
| Str:230 | `papers/Structure.md:230` | applied |
| Str:236 | `papers/Structure.md:236` | applied |
| Str:260a | `papers/Structure.md:260` | applied |
| Str:260b | `papers/Structure.md:260` | applied |
| Str:296-308 | `papers/Structure.md:296-308` | deleted |
| Str:324 | `papers/Structure.md:324` | deleted |
| Str:327 | `papers/Structure.md:327` | applied |
| Str:329 | `papers/Structure.md:329` | deleted |
| Str:341a | `papers/Structure.md:341` | applied |
| Str:341b | `papers/Structure.md:341` | applied |
| Str:345a | `papers/Structure.md:345` | applied |
| Str:345b | `papers/Structure.md:345` | applied |
| Str:345c | `papers/Structure.md:345` | applied (deleted 244 chars) |
| Str:345d | `papers/Structure.md:345` | applied |
| Str:351 | `papers/Structure.md:351` | applied |
| Str:359 | `papers/Structure.md:359` | applied |
| Str:367a | `papers/Structure.md:367` | applied |
| Str:367b | `papers/Structure.md:367` | applied |
| Str:377 | `papers/Structure.md:377` | applied |
| Str:381 | `papers/Structure.md:381` | applied |
| Str:439a | `papers/Structure.md:439` | applied |
| Str:439b | `papers/Structure.md:439` | applied |
| Str:1008a | `papers/Structure.md:1008` | applied (deleted 290 chars) |
| Str:1008b | `papers/Structure.md:1008` | applied |
| Str:1010a | `papers/Structure.md:1010` | applied (deleted 183 chars) |
| Str:1010b | `papers/Structure.md:1010` | applied |
| Str:1012a | `papers/Structure.md:1012` | applied (deleted 177 chars) |
| Str:1012b | `papers/Structure.md:1012` | applied |
| Str:1014 | `papers/Structure.md:1014` | applied |
| ch01:125 | `book/ch01-observation.md:125` | applied |
| ch01:125 mirror | `book/The-Incompleteness-of-Observation-FULL.md:458` | applied |
| ch02:84 | `book/ch02-substratum.md:84` | deleted |
| ch02:84 mirror | `book/The-Incompleteness-of-Observation-FULL.md:716` | deleted |
| ch02:98 | `book/ch02-substratum.md:98` | applied |
| ch02:98 mirror | `book/The-Incompleteness-of-Observation-FULL.md:730` | applied |
| ch02:122 | `book/ch02-substratum.md:122` | applied |
| ch02:122 mirror | `book/The-Incompleteness-of-Observation-FULL.md:754` | applied |
| ch03:44 | `book/ch03-structural-realism.md:44` | applied |
| ch03:44 mirror | `book/The-Incompleteness-of-Observation-FULL.md:907` | applied |
| ch03:88 | `book/ch03-structural-realism.md:88` | applied |
| ch03:88 mirror | `book/The-Incompleteness-of-Observation-FULL.md:951` | applied |
| ch03:238 | `book/ch03-structural-realism.md:238` | applied |
| ch03:238 mirror | `book/The-Incompleteness-of-Observation-FULL.md:1101` | applied |
| ch04:26 F2-special | `book/ch04-methodology.md:26` | applied |
| ch04:26 F2-special mirror | `book/The-Incompleteness-of-Observation-FULL.md:1132` | applied |
| ch04:28 | `book/ch04-methodology.md:28` | applied |
| ch04:28 mirror | `book/The-Incompleteness-of-Observation-FULL.md:1134` | applied |
| ch07:46 | `book/ch07-gravity.md:46` | applied |
| ch07:46 mirror | `book/The-Incompleteness-of-Observation-FULL.md:1913` | applied |
| ch09:202 | `book/ch09-universality.md:202` | deleted |
| ch09:202 mirror | `book/The-Incompleteness-of-Observation-FULL.md:2619` | deleted |
| ch18:170 | `book/ch18-beyond.md:170` | applied |
| ch18:170 mirror | `book/The-Incompleteness-of-Observation-FULL.md:4905` | applied |
| ch18:182 | `book/ch18-beyond.md:182` | applied |
| ch18:182 mirror | `book/The-Incompleteness-of-Observation-FULL.md:4917` | applied |
| ch19:182 | `book/ch19-open-problems.md:182` | applied |
| ch19:182 mirror | `book/The-Incompleteness-of-Observation-FULL.md:5256` | applied |
| ch19:212 | `book/ch19-open-problems.md:212` | applied |
| ch19:212 mirror | `book/The-Incompleteness-of-Observation-FULL.md:5286` | applied |
| README:1672-1673 | `verification/README.md:1672-1673` | applied |
| README:1689 | `verification/README.md:1689` | applied |
| README:2313 | `verification/README.md:2313` | applied |
| README:923 | `verification/README.md:923` | applied |
| Lean SIA:101 | `verification/lean-mathlib/OIBridge/SubstratumInterfaceAudit.lean:101` | applied |
| Lean SI:87-88 | `verification/lean-mathlib/OIBridge/StochasticInterface.lean:87-88` | applied |
| Lean SI:116-117 (at 115-116) | `verification/lean-mathlib/OIBridge/StochasticInterface.lean:115-116` | applied |
| Lean HSA:89 | `verification/lean-mathlib/OIBridge/HydroSourceAudit.lean:89` | applied |
| Lean HLG:94-96 | `verification/lean-mathlib/OIBridge/HexLatticeGas.lean:94-96` | applied |
| Lean BI:50-51 | `verification/lean-mathlib/OIBridge/BackgroundIndependence.lean:50-51` | applied |
| Lean A6I:320-321 | `verification/lean-mathlib/OIBridge/A6Instantiation.lean:320-321` | applied |
| census:739 | `verification/lean-manuscript-census.json:739` | applied |
| census:993 | `verification/lean-manuscript-census.json:993` | applied |
| census:1041 | `verification/lean-manuscript-census.json:1041` | applied |

## 2. Range-form map (Appendix A)

Each line lists its remaining range occurrences, in order, with the form applied after the line's row edits. Occurrences consumed by a row (GR:673 "A2-A5" twice, GR:679, SM:60, Substratum:104 "removing any of A3–A6", Substratum:210, Structure "A2 and A5"/"A2/A5" lines, ch02:122 "A4–A6", ch03:44 "A3–A6", ch04:26 first "A2–A6", ch04:28) are in section 1.

| Location at D | Forms applied |
|---|---|
| `papers/GR.md:261` | applied A2–A6->F1 |
| `papers/GR.md:673` | applied A2–A6->F1 |
| `papers/Methodology.md:339` | applied A2–A6->F2 |
| `papers/Methodology.md:345` | applied A2–A6->F2,A2–A6->F2 |
| `papers/Methodology.md:367` | applied A2–A6->F2,A2–A6->F2 |
| `papers/Methodology.md:369` | applied A2–A6->F2 |
| `papers/Substratum.md:104` | applied A2–A6->F2,A2–A6->F2,A2–A6->F2 |
| `papers/Substratum.md:133` | applied A2–A6->F1 |
| `papers/Substratum.md:191` | applied A3–A6->F2 |
| `papers/Substratum.md:193` | applied A2–A6->F2 |
| `papers/Substratum.md:205` | applied A2–A6->F1 |
| `papers/Substratum.md:212` | applied A2–A6->F1 |
| `papers/Substratum.md:223` | applied A2–A6->F2 |
| `papers/Substratum.md:233` | applied A2–A6->F2 |
| `papers/Structure.md:80` | applied A2-A6->F1,A2-A6->F1 |
| `papers/Structure.md:86` | applied A2-A6->F2 |
| `papers/Structure.md:134` | applied A2–A6->F2 |
| `papers/Structure.md:140` | applied A2–A6->F1,A2–A6->F1,A3–A6->F1 |
| `papers/Structure.md:196` | applied A2–A6->F2 |
| `papers/Structure.md:206` | applied A2-A6->F1 |
| `papers/Structure.md:256` | applied A2–A6->F1 |
| `papers/Structure.md:258` | applied A2–A6->F1 |
| `papers/Structure.md:314` | applied A2–A6->F1 |
| `papers/Structure.md:316` | applied A2–A6->F1 |
| `papers/Structure.md:331` | applied A2–A6->F1 |
| `papers/Structure.md:339` | applied A2–A6->F1 |
| `papers/Structure.md:351` | applied A2–A6->F1 |
| `papers/Structure.md:359` | applied A2–A6->F1 |
| `papers/Structure.md:375` | applied A2–A6->F1 |
| `papers/Structure.md:560` | applied A2–A6->F2 |
| `papers/Structure.md:646` | applied A2-A6->F1 |
| `papers/Structure.md:701` | applied A2–A6->F1 |
| `papers/Structure.md:746` | applied A2–A6->F1 |
| `papers/Structure.md:768` | applied A2-A6->F2 |
| `papers/Structure.md:866` | applied A2-A6->F2 |
| `papers/Structure.md:1006` | applied A2–A6->F1 |
| `papers/Structure.md:1014` | applied A2–A6->F1 |
| `papers/Structure.md:1016` | applied A2–A6->F1 |
| `papers/Structure.md:1030` | applied A2–A6->F1 |
| `papers/Structure.md:1066` | applied A2–A6->F1 |
| `papers/Structure.md:1237` | applied A2–A6->F1 |
| `papers/Structure.md:1303` | applied A2–A6->F1 |
| `book/ch02-substratum.md:88` | applied A2–A6->F2 |
| `book/The-Incompleteness-of-Observation-FULL.md:720` | applied A2–A6->F2 |
| `book/ch02-substratum.md:94` | applied A3–A6->F2 |
| `book/The-Incompleteness-of-Observation-FULL.md:726` | applied A3–A6->F2 |
| `book/ch02-substratum.md:118` | applied A2–A6->F2 |
| `book/The-Incompleteness-of-Observation-FULL.md:750` | applied A2–A6->F2 |
| `book/ch02-substratum.md:122` | applied A2–A6->F2,A2–A6->F1 |
| `book/The-Incompleteness-of-Observation-FULL.md:754` | applied A2–A6->F2,A2–A6->F1 |
| `book/ch03-structural-realism.md:34` | applied A2–A6->F2 |
| `book/The-Incompleteness-of-Observation-FULL.md:897` | applied A2–A6->F2 |
| `book/ch03-structural-realism.md:44` | applied A2–A6->F1,A2–A6->F1 |
| `book/The-Incompleteness-of-Observation-FULL.md:907` | applied A2–A6->F1,A2–A6->F1 |
| `book/ch04-methodology.md:10` | applied A2–A6->F2 |
| `book/The-Incompleteness-of-Observation-FULL.md:1116` | applied A2–A6->F2 |
| `book/ch04-methodology.md:26` | applied A2–A6->F2,A2–A6->F1,A3–A6->F1 |
| `book/The-Incompleteness-of-Observation-FULL.md:1132` | applied A2–A6->F2,A2–A6->F1,A3–A6->F1 |
| `book/ch05-gauge-structure.md:19` | applied A2–A6->F2 |
| `book/The-Incompleteness-of-Observation-FULL.md:1336` | applied A2–A6->F2 |
| `book/glossary.md:11` | applied A2–A6->F2 |
| `book/The-Incompleteness-of-Observation-FULL.md:6506` | applied A2–A6->F2 |
| `verification/README.md:924,934,1003,1007,1029` | unchanged (kernel predicates) |

## 3. Build

Run from the worktree root with the canonical toolchain (pandoc 3.1.3, xelatex); no package was
missing and no shim was used.

| Command | Result | Dropped glyphs |
|---|---|---|
| `sh ./build.sh Main SM Substratum GR Juno Structure Methodology` | build: OK | none |
| `sh ./build.sh --book` | build: OK | none |

| Artifact | Pages before (046044cd) | Pages after |
|---|---|---|
| `papers/Main.{tex,pdf}` | 110 | 110 |
| `papers/SM.{tex,pdf}` | 149 | 149 |
| `papers/Substratum.{tex,pdf}` | 55 | 55 |
| `papers/GR.{tex,pdf}` | 84 | 84 |
| `papers/Juno.{tex,pdf}` | 17 | 17 |
| `papers/Structure.{tex,pdf}` | 95 | 93 |
| `papers/Methodology.{tex,pdf}` | 53 | 53 |
| `book/The-Incompleteness-of-Observation-FULL.{tex,pdf}` | 491 | 491 |

The two-page drop in Structure follows from the deleted §6.5, table row and §6 paragraph. The
`staleness` step passes (13 matched, 0 unstamped).

## 4. Re-grep (§A.25 step 6)

Case-insensitive counts over `papers/*.md`, `book/*.md`, `README.md` and `verification/README.md`,
before (046044cd) and after:

| Term | Before | After |
|---|---|---|
| `\bA5\b` | 85 | 12 |
| `linearity` | 80 | 74 |
| `\blinear\b` | 243 | 233 |
| `additiv` | 55 | 57 |
| `superposition` | 58 | 58 |
| `amplitude-scale` | 25 | 25 |
| `bijection-level` | 19 | 12 |
| `(vii)` | 8 | 0 |
| `ledger item (vii)` | 3 | 0 |
| range regex of plan §3 | 113 | 5 |
| A5 as a linearity label (`(A5) Linearity`, `A5 (linearity)`, `linearity (A5)`) | 29 | 0 |
| `\bA5\b` in Lean sources | 46 | 41 |
| `\bA5\b` in the census registry | 14 | 13 |

Classification of the survivors (no stale survivor):

- **`\bA5\b`, 12.** Six are the anomaly equation (A5) of `book/appendix-b` (239, 252, 264) and its
  FULL mirror (5916, 5929, 5941), unrelated. Six are the kernel predicate in
  `verification/README.md` (1003, 1007, 1673, 1689, 2290, 2465): identifiers.
- **Range regex, 5.** `verification/README.md` 924, 934, 1003, 1007, 1029: kernel predicates
  audited by records (form K).
- **`linearity`, 74.** Explicit hypotheses introduced by this execution (form 2 ranges, Substratum
  Stage 2(b) and its dependants, SM:56, 60, 240, GR:673, 679, ch02:98, ch04:26, ch19:212 and
  mirrors); the conditional lemma at SM:228 and the heading at SM:240; statements about the
  rounded realization or the finite-alphabet threshold (SM:130, 294, 298); "component-local
  nonlinearity" of the substratum's rounded update (GR:653, SM:338, ch07:57), checked by the
  plan review and left unchanged; unrelated uses (Main:502 multilinearity, SM:956,
  Structure:1270 detector nonlinearity, `verification/README.md`:500); and README:934 (form K).
- **`linear`, 233.** Linear algebra, observer-level linear maps, Brandner's linear evolution
  equations, "for a linear update" conditionals, and sentences stated for the exact linear rule
  of the selected model. No survivor describes the foundational bijection, the definition of a
  substratum or an OI condition as linear.
- **`additiv`, 57.** Entropy subadditivity, additive constants, additive dissipators, the affine
  rule's additive part (SM:240), the ring without additive 2-torsion (SM:302, 304, ch05:95), the
  amplitude-scale gauge (SM:811; OQ-C, a gauge, not a condition on the update), the A6 scope
  clause (Main:740), and the kernel predicate (README:1673, 1689, 2313).
- **`superposition`, `amplitude-scale`.** Unchanged in count; quantum states, observer-level
  fields, and the amplitude-scale gauge of SM §2.7.
- **`bijection-level`, 12.** SM:36, 511 (configurations), 517 (configurations), 847, 907 (three),
  ch06:335 and its FULL mirror (1846), and `verification/README.md` 1016, 1266, 1358: the
  structural-vs-bijection-level distinction and bijection configurations; none places the gauge
  group or its stabilizer at the bijection level.
- **Lean and census.** All survivors are the kernel predicate `A5`, its theorems
  (`waveSubstratum_A5`, `hexSubstratum_not_A5`, `pk3e_A5`, ...), statements of which carrier
  satisfies or fails it, record descriptions in the census, and the unrelated ROADMAP "§A5"
  sections of `OIBridge.lean` and `Averaging.lean`.

Mirror check: the sorted added and removed lines of `book/ch*.md` and `book/glossary.md` equal
those of the FULL mirror (42 lines each side); the gate's `mirror` step passes.

## 5. Checks

`python3 tools/release_gate.py` from the worktree root (Lean toolchain absent; Mathlib not built):

| Step | Result | Bearing on this diff |
|---|---|---|
| toolchain, staleness, baseline-label, voice, voice-scope, ci-gate-presence, artifact-placement, manifest-drift, claims, claims-controls, duplicate, mirror, citation, architecture, dependency-label, lean-manuscript, v3-self-test | PASS | |
| claims-r4-report (report-only) | PASS; 231 active findings (230 at 046044cd) | the added finding is `papers/Main.md:740` W-OI-REQ code C on the edited ledger sentence; report-only |
| coverage | FAIL | caused by this diff: deviation D5 |
| lean-axioms | FAIL | no `lake` in this environment (`--require-lake`); runs in CI |
| legacy-records, v3-receipts, citation-roles | FAIL, `undecidable:shallow-repository` | the worktree is a shallow clone; runs in CI |
| v3-corpus | FAIL, "140 vector(s), NOT as expected", with every vector reported AS-EXPECTED | the diff touches no tool, receipt, seal or V3 file; to be read in CI |

## 6. Deviations and points for the reviewer

- **D1.** StochasticInterface.lean: the plan's row "116–117" matches its fragment at lines
  115–116 at D ("The architecture" ends line 115). The fragment occurs exactly once in the file
  and was replaced as written; only the address differs.
- **D2.** BackgroundIndependence.lean:50 and A6Instantiation.lean:321: each fragment spans a line
  break at D (50–51 and 320–321). Matched exactly once across the break and replaced with the
  break kept.
- **D3.** HexLatticeGas.lean:94–96: the plan elides with "...". The span replaced is
  "**a rigorous reversible fluid witness in the A1–A4, ¬A5 class**." through "recorded as open.",
  replaced by the plan's corrected text, which drops the bold and the word "rigorous".
- **D4.** Literal application of the plan's text leaves wording the reviewer may want to see:
  Structure:331 "at minimum A2 fail" and Structure:514 "§6 establishes A2 fail" (plan rule
  "A2 and A5" → "A2"); form 1 gives "finiteness and A2–A4 and A6" (for example the §6.7 heading);
  form 2 gives "E4–E7, A3, A4, A6 and linearity of the update and the nearest-neighbor premise"
  (Substratum:191) and "E4–E7 and A3, A4, A6 and linearity of the update" (ch02:94 and mirror).
  None was altered beyond the plan.
- **D5. Coverage ledger (gate failure, not fixed).** `tools/coverage_check.py` reports two stale
  fingerprints in `verification/coverage/LEDGER.json`, because the plan changes the statements
  they fingerprint: `STRUCTURE:P-9.5` (Structure:646, form 1) and `SUBSTRATUM:T-23`
  (Substratum:193, form 2; the statement now sits at 191). The plan does not list the ledger, so
  it was not edited. Clearing the step needs the two entries re-read and their fingerprints (and
  the T-23 line) updated, which is outside the frozen plan and needs a decision.
- **D6.** `verification/lean/edge_rigidity_probe.py` pins the glossary's A6 entry, which now reads
  "reconstruction theorem (A2–A4, A6 and linearity of the update)". As the plan records, no
  workflow or gate runs the probe; it was not changed or run.
- **Section numbering.** Structure §6.5 is deleted and §6.6–6.9 keep their numbers, as the plan
  specifies.

## 7. Amendment AM-1

Approved by the owner at #1049 comment 7304168455 (`amaybaum`), as relayed by the coordinating session. It corrects the grammar defects the execution introduced (D4), without changing scientific meaning, and refreshes the two coverage-ledger entries whose statements the plan edited (D5). Line numbers below are at the execution commit `31d24c1d`.

### 7.1 D4, grammar corrections

Found by reading the added lines of `git diff 046044cd 31d24c1d`. Each fragment was required to occur the stated number of times; chapter and FULL edits are identical.

| File | Lines | Old | New |
|---|---|---|---|
| `papers/GR.md` | 673 | "finiteness and A2–A4 and A6" | "finiteness, A2–A4 and A6" |
| `papers/Structure.md` | 80,140,206,256,300,302,322,334,342,684,729,989,997,999,1049,1220,1286 | "finiteness and A2–A4 and A6" | "finiteness, A2–A4 and A6" |
| `papers/Structure.md` | 140 | "Finiteness and A2–A4 and A6" | "Finiteness, A2–A4 and A6" |
| `book/ch03-structural-realism.md` | 44 | "finiteness and A2–A4 and A6" | "finiteness, A2–A4 and A6" |
| `book/The-Incompleteness-of-Observation-FULL.md` | 905 | "finiteness and A2–A4 and A6" | "finiteness, A2–A4 and A6" |
| `papers/Structure.md` | 314 | "at minimum A2 fail in" | "at minimum A2 fails in" |
| `papers/Structure.md` | 497 | "§6 establishes A2 fail in" | "§6 establishes A2 fails in" |
| `papers/Structure.md` | 328 | "a reformulation that accommodate" | "a reformulation that accommodates" |
| `papers/Structure.md` | 328 | "Both readings are speculative" | "This reading is speculative" |
| `papers/Structure.md` | 334 | "is deep — they reflect" | "is deep — it reflects" |
| `papers/Structure.md` | 751 | "plus finiteness, A2–A4, A6 and linearity of the update and the nearest-neighbour range" | "plus finiteness, A2–A4, A6, linearity of the update and the nearest-neighbour range" |
| `papers/Structure.md` | 849 | "(finiteness and A2–A4, A6 and linearity of the update)" | "(finiteness, A2–A4, A6 and linearity of the update)" |
| `papers/Substratum.md` | 189 | "E4–E7, A3, A4, A6 and linearity of the update and the nearest-neighbor premise" | "E4–E7, A3, A4, A6, linearity of the update and the nearest-neighbor premise" |
| `papers/Substratum.md` | 102 | "sufficiency of A2–A4, A6 and linearity of the update and E1–E7" | "sufficiency of A2–A4, A6, linearity of the update and E1–E7" |
| `papers/Methodology.md` | 345 | "The structural assumptions A2–A4, A6 and linearity of the update and the restriction to finite substrata are not claimed" | "The structural assumptions A2–A4, A6 and linearity of the update, and the restriction to finite substrata, are not claimed" |
| `papers/Methodology.md` | 367 | "the structural assumptions A2–A4, A6 and linearity of the update and the nearest-neighbor premise, which" | "the structural assumptions A2–A4, A6, linearity of the update and the nearest-neighbor premise, which" |
| `book/ch02-substratum.md` | 92 | "inputs E4–E7 and A3, A4, A6 and linearity of the update." | "inputs E4–E7, A3, A4, A6 and linearity of the update." |
| `book/The-Incompleteness-of-Observation-FULL.md` | 724 | "inputs E4–E7 and A3, A4, A6 and linearity of the update." | "inputs E4–E7, A3, A4, A6 and linearity of the update." |
| `book/ch02-substratum.md` | 86 | "under E1–E7 and A2–A4, A6 and linearity of the update with M1-T" | "under E1–E7, A2–A4, A6 and linearity of the update, with M1-T" |
| `book/The-Incompleteness-of-Observation-FULL.md` | 718 | "under E1–E7 and A2–A4, A6 and linearity of the update with M1-T" | "under E1–E7, A2–A4, A6 and linearity of the update, with M1-T" |
| `book/ch03-structural-realism.md` | 34 | "satisfying A2–A4, A6 and linearity of the update of the reconstruction theorem" | "satisfying the reconstruction theorem's A2–A4, A6 and linearity of the update" |
| `book/The-Incompleteness-of-Observation-FULL.md` | 895 | "satisfying A2–A4, A6 and linearity of the update of the reconstruction theorem" | "satisfying the reconstruction theorem's A2–A4, A6 and linearity of the update" |
| `book/ch04-methodology.md` | 26 | "defined by A2–A4, A6 and linearity of the update and the nearest-neighbor restriction" | "defined by A2–A4, A6, linearity of the update and the nearest-neighbor restriction" |
| `book/The-Incompleteness-of-Observation-FULL.md` | 1130 | "defined by A2–A4, A6 and linearity of the update and the nearest-neighbor restriction" | "defined by A2–A4, A6, linearity of the update and the nearest-neighbor restriction" |
| `book/ch04-methodology.md` | 10 | "A2–A4, A6 and linearity of the update with the finite-substratum scope" | "A2–A4, A6 and linearity of the update, with the finite-substratum scope" |
| `book/The-Incompleteness-of-Observation-FULL.md` | 1114 | "A2–A4, A6 and linearity of the update with the finite-substratum scope" | "A2–A4, A6 and linearity of the update, with the finite-substratum scope" |
| `book/ch05-gauge-structure.md` | 19 | "A2–A4, A6 and linearity of the update and the stated modeling" | "A2–A4, A6 and linearity of the update, and the stated modeling" |
| `book/The-Incompleteness-of-Observation-FULL.md` | 1334 | "A2–A4, A6 and linearity of the update and the stated modeling" | "A2–A4, A6 and linearity of the update, and the stated modeling" |

### 7.2 D5, coverage ledger

`verification/coverage/LEDGER.json`, two entries only; fingerprints and lines as `tools/proof_census.py --json` computes them for `tools/coverage_check.py`. Levels, checks, kernel status, delta and notes are unchanged.

| Entry | Fingerprint old → new | Line old → new |
|---|---|---|
| `STRUCTURE:P-9.5` | `a23907b7f57bbb9d` → `7cc55c295ea6bc33` | 645 → 629 |
| `SUBSTRATUM:T-23` | `c3a5a1e36d33cb51` → `27d5beafd5155d57` | 193 → 191 |

The changed statements: P-9.5 now reads "finite substrata satisfying A2–A4 and A6, with A4 in its finite periodic case" (form 1); T-23 now lists "A2–A4, A6 and linearity of the update" among its hypotheses (form 2). Whether either entry's level needs changing is left to the reviewer.

### 7.3 Rebuild and checks

- `sh ./build.sh GR Structure Substratum Methodology`: build OK, no dropped glyphs; 84, 93, 55, 53 pages. `sh ./build.sh --book`: build OK, no dropped glyphs; 491 pages. Main, SM and Juno are untouched by AM-1.
- `coverage_check`: OK (132 canonical statements). `duplicate_check`, `claims_check`, `staleness_check` (13 matched, 0 unstamped), `voice_check` and `mirror_check` (0 chapter lines absent from FULL.md): OK. `claims_check_r4_test report`: 231 active findings, unchanged from the execution.
- Hygiene: the sorted added and removed lines of the chapters and glossary equal those of FULL.md; no carriage return, invisible character or added `---` line in the changed files; zero residual "and A2–A4 and A6" or "A2 fail in".

## 8. Amendment AM-3

Owner-approved amendment, recorded at #1049 comment 7305525683 with the owner's words: A5 keeps
its definition, linearity of the update map, as a named conditional assumption rather than a
framework premise; OQ-D is superseded; the rest of the retirement stands. The frozen plan is not
edited. AM-2's pins are folded into this amendment.

### 8.1 Rules applied

- **R1, definitions.** A5 is restored where the conditions are defined, between A4 and A6, in
  Substratum §3 and in chapter 2 with its FULL mirror: "The update map is linear; for the
  alphabet $\mathbb{Z}/q$ this is equivalent to additivity of the update. A5 is a named
  conditional assumption, not a condition on the substratum ...". Main defines it at its first
  use (§3.3): "Under A5, linearity of the update map (a named conditional assumption, not an item
  of the ledger of §4.5), ...". Ledger item (vii) stays removed and the count stays fourteen.
- **R2, results that use linearity of the model's whole update cite A5.** Main 370, 740 (L2);
  GR 128 (two); SM 56 (two), 60 (two), 104, 130, 240; Substratum 50, 102 (four), 112, 143, 157
  (two), 189, 191, 218, 221, 231, 272; Structure 86, 134, 196, 751; Methodology 339, 345 (two),
  367 (two), 369; ch02 86, 92, 96, 116, 120; ch03 34; ch04 26 (two), 28; ch05 19; ch07 46; ch18
  182; ch19 212; glossary 11; each book row mirrored in FULL. Line numbers are at `a8f464bf`.
  A range including A5 (A2–A6, A3–A6, A5–A6) appears only where the sentence ties it to a
  result that uses A5: the reconstruction theorem, its uniqueness, Stage 2(b) or the wave
  equation.
- **General statements of OI's assumptions** read "A2–A4 and A6, with A5 for the results that
  use it": Structure 543 and 849, ch04 10 and its mirror.
- **R3, unchanged.** Observer-level and sector-level statements (SM 428–515, 1432; Structure
  377, 381) and descriptions of a particular model's rule (ch01 125, ch18 170, Main 428, SM 1416,
  Juno 372, Structure 220, 260); class-condition lists (plan Appendix A form 1, Structure §6,
  Structure 258); the Lean, census and `verification/README.md` rows.
- **Safeguard.** Each R2 site was read: every one takes linearity of its model's whole update
  (the update as a linear map of the configuration space, or Stage 2(b) of the reconstruction).
  None needed only observer-level or sector linearity, so no site was reassigned to R3.
- **Lean.** The predicate `A5` (`SubstratumInterfaceAudit.lean`, additivity of the rule) is
  unchanged. For an update $x(t+1) = F(x(t)) - x(t-1)$ over the alphabet $\mathbb{Z}/q$ the
  update is linear exactly when $F$ is additive, and an additive map of $\mathbb{Z}/q$-modules is
  $\mathbb{Z}/q$-linear, so the manuscript definition and the kernel predicate agree in that
  setting; the definition names the alphabet $\mathbb{Z}/q$.

### 8.2 Pins and coverage

- `verification/lean/edge_rigidity_probe.py`: R7-HYB's pin on the HexLatticeGas docstring
  follows the executed docstring, and `_A6P_NOTE_PREFIX_SHA` follows the census note changed by
  the plan's section 5. The glossary returns to "(A2–A6)", the text R7-A6P already pins, so that
  pin is unchanged. Each pin still matches the full sentence it guards.
- `verification/coverage/LEDGER.json`: `SUBSTRATUM:T-23` returns to fingerprint
  `c3a5a1e36d33cb51`, its value at the plan's base, at line 193; level, checks and notes
  unchanged.

### 8.3 Rebuild and checks

- `sh ./build.sh Main SM Substratum GR Structure Methodology`: build OK, no dropped glyphs; 110,
  149, 55, 84, 93, 53 pages. `sh ./build.sh --book`: build OK, no dropped glyphs; 491 pages.
- `edge_rigidity_probe.py` in full: all checks pass, R7-HYB and R7-A6P included.
- `python3 tools/release_gate.py`: every content step passes (coverage, claims, claims-controls,
  duplicate, mirror, voice, staleness, citation, architecture, dependency-label,
  lean-manuscript); claims-r4-report unchanged at 231 findings. lean-axioms, legacy-records,
  v3-receipts, citation-roles and v3-corpus fail here for the environment reasons of section 5
  and run in CI.
- Re-grep: no range "A2–A4, A6 and linearity of the update" remains; the surviving "a linear
  update" and "linearity of the update" occurrences are the R3 descriptions, the name list of
  ch04 26, and the sites of section 8.4. Chapter and FULL added and removed lines are equal; no carriage return, invisible
  character or added `---` line.

### 8.4 Review corrections

The targeted review of `36bd8890` rejected it on two points and listed nits. Corrected in the
following commit, within AM-3's rules:

- Structure 134–136: the list of conditions the Level D reconstruction adds now includes
  "(A5) Linearity of the update", matching its range A2–A6.
- Appendix B 185 and its FULL mirror, the book form of GR 128: "For a linear update (A5)".
- Structure 260: the conditions of [Substratum §3.1] now include "A5 (linearity of the update)
  for the results that use it"; Structure 314: matrix models "must satisfy the same A2–A6 that
  OI's reconstruction requires".
- ch09 192 and its FULL mirror: "five structural axioms" becomes "four", the count of the list
  that follows (A2, A3, A4, A6), whose A5 item the plan deleted.
- Substratum and ch02 definitions: "not a universal condition on the substratum"; Main 370: the
  parenthetical reads "(a named conditional assumption, stated as a hypothesis by the results
  that use it)".
- Not changed: Structure 258, the §6 statement of OI's class conditions.
- The comment beside `_A6P_NOTE_PREFIX_SHA` in `edge_rigidity_probe.py`, which said the round-1
  census note is not edited, now records that the note was corrected by this retirement. The pin
  itself is unchanged.

Rebuilt Main, Substratum, Structure (110, 55, 93 pages) and the book (491 pages), no dropped
glyphs; coverage, duplicate, claims, voice and mirror checks pass.

### 8.5 SC-42 integration record

CI on `36bd8890` failed in the job "Numerical probes / core B" at the step "SC-42 integration
source scope and must-fail controls". The checker
`verification/audits/manuscript/bell-operational-reconciliation-20261029/check_sc42_integration.py`
lists, among its checks, every book-chapter line added since its fixed base and confirms that each
is present in the FULL mirror; the workflow compares its output byte for byte with the committed
`sc42-integration-result.json`. Every check passed (2001, none failed); the output differed only
by the chapter lines this retirement adds. The same difference exists at `a8f464bf`, where the
failing pins earlier in the job stopped it first, so the retirement's execution, not AM-3 alone,
introduced it. The plan's verification (section 8) did not name this step.

Owner decision (`amaybaum`, coordinating session, 2026-12-01), approving "Regeneration of
`sc42-integration-result.json` directly from the existing checker's output, without modifying the
checker, its controls or its acceptance criteria", together with the review findings within
AM-3's scope and the pin comment. The result file is regenerated from the checker's `--verbose`
output on the corrected tree; normal and optimized runs agree, the `--self-test` output still
equals the committed `sc42-integration-controls.json`, and the checker and its controls are
unchanged.
