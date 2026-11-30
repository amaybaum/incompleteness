# H-slope sweep at H: independent non-author classification (owner decision Q3, item 2)

Authority: owner decision Q3, #1477 comment 7250499138 (`amaybaum`, 2026-11-29T04:11:05Z), item 2: "A non-author
classifies every H-slope line at H first; records worded as D420–D426 only where it finds the same defect, chapter plus
direct FULL mirror." Read-only: no push, commit, PR, comment, CI or GitHub write was made.

H = `feca0cd4368d8845ea9570f77844df19098b81d8`.

## Defect criterion applied

The defect is scientific delta review finding 2 (`1c6acc8c:evidence/reviews-20261128/scientific-delta-review.md`,
lines 124–158). It is a statement of the status of ħ or of the Bekenstein–Hawking 1/4 that makes the result conditional
on H-slope alone and leaves out H-count. H-count carries the finiteness of the total system and the conserved energy
shell (GR:58, GR:88). GR §8.5(b) (GR:627) opens "If, in addition, H-count holds for the hidden sector …", so a
reference to it resolves to H-count. The following are not the defect:
- a line that defines or describes H-slope;
- a line that describes the mechanism without stating a status;
- a line whose own sentence, or the statement that immediately governs it, carries H-count or a reference to GR §8.5(b);
- a line about anything other than ħ or the 1/4.

## Method

1. I enumerated every line containing `H-slope` in `papers/*.md` and `book/*.md` at H, using `git show H:<path>` on all
   42 files. That gives 100 lines: 44 in papers, 28 in book chapters, appendices and the glossary, and 28 in FULL. I
   also searched for non-ASCII hyphen variants and TeX forms and found none. No `.md` file below the top level of
   `papers/` or `book/` contains `H-slope`.
2. Each of the 28 FULL lines is byte-identical to exactly one of the 28 chapter lines, and each chapter line has
   exactly one such FULL line. Every chapter H-slope line therefore has a direct FULL mirror (`fullmap.json`).
3. I built X, the text the execution produces, by applying 416 records to H:
   - P's `edits.json` at `4c79be64`: 401 records;
   - less the 4 G1 withdrawals that act on P records (D184, D185, D255, D256);
   - with the 7 G1 re-cuts, using their `old_H`/`new_H`;
   - plus O-13's D402 re-cut and the r5 bytes of D403 and D410–D412, whose sha256 values match O-13's table;
   - plus Q2's D413–D426, with the D251/D252 re-cut.

   Every `old` occurs exactly once at H and no two splices overlap. Twelve of the 100 lines are touched by a record:
   GR:88 (D042), GR:673 (D243), SM:1394 (D402, D403, D410–D412), Structure:1030 (D094), Sub:22 (D420), Sub:193 (D022),
   ch02:190 and FULL:820 (D421, D422), glossary:17 and FULL:6510 (D423, D424), glossary:73 and FULL:6566 (D425, D426).
   X still has 100 H-slope lines, and the 28 chapter/FULL pairs stay byte-identical line by line at X.
4. I read each line's sentence in its paragraph and, where needed, its section. I checked every DEFECT call and every
   borderline NOT-DEFECT call against the opposite reading.

## Counts (100 lines)

| Classification | Lines |
|---|---|
| DEFECT | 10 (5 chapter sites, each with its FULL mirror) |
| ALREADY-CORRECTED-BY-D420…D426 | 7 (Sub:22, ch02:190 = FULL:820, glossary:17 = FULL:6510, glossary:73 = FULL:6566) |
| ALREADY-CORRECTED-BY-D403 | 1 (SM:1394) |
| NOT-DEFECT | 82 |

## The seven Q2 sites and SM:1394

All seven Q2 sites carry the defect at H, and D420–D426 correct each of them. At X each reads "conditional on H-slope …
and the further conditions of [GR §8.5(b)]", which is the form already used at the resolved sites (SM:166, appB:169,
Sub:375, Sub:529, Structure:184, ch09:88, ch09:92). D422, D424 and D426 have the same `old` and `new` bytes as D421,
D423 and D425, so the FULL mirrors stay identical. At ch02:190 the corrected ħ sentence now agrees with the 1/4 sentence
after it, which already carried H-count.

SM:1394 also carries the defect at H ("consistency relations conditional on H-slope ([GR §3.2, §4–§5])"). O-13's D403
resolves it with "conditional on H-count, which includes finiteness of the total system and a conserved energy shell,
and on H-slope …". Lines that other records touch keep their H-count or §8.5(b) at X: GR:88 (D042 replaces "including
A1" with "including finiteness of the total system"), GR:673, Structure:1030 and Sub:193.

## DEFECT list (for drafting, chapter plus direct FULL mirror)

| # | Chapter site (H) | FULL mirror (H) | Sentence (H-slope clause) |
|---|---|---|---|
| 1 | `book/ch04-methodology.md:28` | `FULL:1132` (exists, byte-identical) | "The Bekenstein-Hawking 1/4 coefficient traces through boundary mode counting (Chapter 7), to the thermal-self-consistency gap equation — where the infrared detailed-balance condition H-slope enters as a named condition — to the substratum's bijection structure …" (borderline) |
| 2 | `book/ch04-methodology.md:142` | `FULL:1246` (exists) | "The Bekenstein-Hawking coefficient A/(4ℓ_P²), conditional on the infrared detailed-balance condition H-slope on the horizon reservoir ([GR §3.2]), is a consistency relation with no direct test …" |
| 3 | `book/ch06-matter-content.md:14` | `FULL:1525` (exists) | "The Bekenstein-Hawking 1/4 factor — developed in Chapter 7 — is a consistency relation, conditional on H-slope at the horizon (Chapter 7 §7.3)." |
| 4 | `book/ch07-gravity.md:90` | `FULL:1955` (exists) | "… with the discreteness scale ε = 2√σ l_p fixed in Section 7.4 under the condition H-slope, the boundary-mode count gives the area law with the coefficient 1/4." (borderline) |
| 5 | `book/appendix-c-objections.md:239` | `FULL:6396` (exists) | "Classical-temperature matching → ħ fixed in terms of ε (conditional on H-slope, Chapter 7 §7.3)." |

No record touches any of these lines. Each of the anchors below occurs exactly once in its chapter file and exactly once
in FULL at H.

## Borderline reasoning

**ch04:28 = FULL:1132. DEFECT.**
- *Against counting it:* the sentence never says "conditional on". It traces a derivation chain, and "H-slope enters as
  a named condition" is literally true.
- *For counting it:* the paragraph's job is to state what each prediction rests on. It says "Every prediction … can be
  traced back through the chain of theorems to either the foundational premise or to one of the explicitly-acknowledged
  structural assumptions", and closes "The chain of derivation is explicit at each step". The sentence is the 1/4's
  audit trail, so it is a status statement about what the 1/4 rests on, not a description of the mechanism. At the gap
  equation, H-count enters as well as H-slope: GR:74 uses "β_E at its H-count value", and ch07:52 matches the slope
  "under H-count". Yet H-slope is the only condition the chain names.
- *Context checked:* no H-count and no §8.5(b) appears in the sentence or the paragraph. At X, the preceding paragraph
  (ch04:26, D148–D152) gives finiteness only as the scope of the reconstruction theorem, not of the calibration. So at
  X, the 1/4 traces to the foundational premise plus H-slope, with no finiteness dependence. That is the harm finding 2
  describes.
- *Fix:* the corpus already has a form that fits the grammar: "H-slope, with the further conditions of [GR §8.5(b)]"
  (Structure:451, Substratum:181).
- This is the weakest of the five DEFECT calls.

**ch07:90 = FULL:1955. DEFECT.**
- *The sentence:* it opens §7.5 and states the result together with its condition: the framework reproduces the 1/4,
  with ε "fixed in Section 7.4 under the condition H-slope".
- *Context checked:*
  - The pointer goes to §7.4 (lines 69–86), which states no conditions.
  - H-count appears in §7.5 only at :104 and :106. Those are separate, later paragraphs and do not govern :90.
  - ch07:96 ("fixed, given ε"), which the delta review left out, names no condition. ch07:90 explicitly names H-slope.
- *The delta review's reason does not apply:* it set aside ch07 lines as lying in the chapter that states H-count.
  Q2's own correction of ch02:190, whose paragraph also carries H-count in a sibling sentence, shows that a statement
  elsewhere in the same unit does not exempt a line. Only the line's own sentence, or the statement that governs it,
  does.

**ch07:50 = FULL:1915. NOT-DEFECT.** The sentence is Step 4 of the derivation: "The calibration itself uses the infrared
slope H-slope." It describes the mechanism and states no status. The very next line (:52) completes the step "under
H-count".

**Methodology:339. NOT-DEFECT (borderline, not counted).**
- *Against the call:* the reconstruction-outputs list ends with "the relation ħ = …, conditional on H-slope ([GR
  §3.2])", which on its own leaves out H-count.
- *For the call:* the list is governed by the paragraph's opening premise statement, which is on the same line. It
  begins "For a finite substratum …" and says "the action-scale relation uses H-slope, H-count and the horizon
  conditions of [GR §8.5(b)]". The governing statement carries both H-count and §8.5(b), and the finiteness scope is
  explicit, so finding 2's harm does not arise.
- *Remainder:* the parenthetical is less complete than the statement that governs it. That is a consistency nit, not
  this defect.

**Methodology:507. NOT-DEFECT (borderline, not counted).**
- *The clause:* "the entropy coefficient 1/4 under H-slope and the horizon calibration ([GR §8.5])". It does not rest
  on H-slope alone.
- *Why it resolves:* the further condition, "the horizon calibration", is referenced to GR §8.5, whose part (b) states
  the calibration under H-count.
- *Caveat:* the reference is to §8.5, not explicitly to §8.5(b). If the owner reads the exclusion strictly as "§8.5(b)",
  this line becomes the one candidate to reconsider.

**appA:102 = FULL:5551. NOT-DEFECT.** "The horizon and radiation entries inherit H-slope and the horizon/frame/state
conditions (Chapter 7; [GR §§3, 8.5])." It governs the table entries of §A.4.2: G2 (the Bekenstein bound), G5 (Hawking
radiation), and so on. ħ and the 1/4 are not table entries. They are stated at appA:117 under "Consistency relations",
where the 1/4 carries §8.5(b).

**ch04:142, ch06:14 and appC:239. DEFECT.** These are the owner's "clear" sites. They are confirmed: each attaches a
status parenthesis or clause to ħ or the 1/4 that names H-slope alone, and neither the sentence nor its governing
statement carries H-count or §8.5(b).

**Out-of-scope observation, not counted.** In appA:117, the ħ clause ("The horizon calibration — … ħ = c³ε²/(4Gσ) … — is
a self-consistency condition that fixes only ε/√σ = 2 l_p") states no condition at all. It does not contain H-slope, so
it is outside this sweep.

## Final fixed site list for drafting

File `sites.tsv`: one tab-separated `site<TAB>unique anchor at H` per line, ten lines, UTF-8, each line ending in LF.

```
book/ch04-methodology.md:28	where the infrared detailed-balance condition H-slope enters as a named condition
book/The-Incompleteness-of-Observation-FULL.md:1132	where the infrared detailed-balance condition H-slope enters as a named condition
book/ch04-methodology.md:142	conditional on the infrared detailed-balance condition H-slope on the horizon reservoir ([GR §3.2])
book/The-Incompleteness-of-Observation-FULL.md:1246	conditional on the infrared detailed-balance condition H-slope on the horizon reservoir ([GR §3.2])
book/ch06-matter-content.md:14	conditional on H-slope at the horizon (Chapter 7 §7.3)
book/The-Incompleteness-of-Observation-FULL.md:1525	conditional on H-slope at the horizon (Chapter 7 §7.3)
book/ch07-gravity.md:90	fixed in Section 7.4 under the condition H-slope,
book/The-Incompleteness-of-Observation-FULL.md:1955	fixed in Section 7.4 under the condition H-slope,
book/appendix-c-objections.md:239	(conditional on H-slope, Chapter 7 §7.3)
book/The-Incompleteness-of-Observation-FULL.md:6396	(conditional on H-slope, Chapter 7 §7.3)
```

sha256(`sites.tsv`) = `b1b28d5b9a3fa51f913c857b47872f55c920c8834585a4ccc4f3cd22cd3428f2`

sha256(`classification.json`) = `475590e8f7e906223e4646ad3c1cb6a5ac637031a85ed5e49b6b7f60a523f71f`

## Limits

- Classification is by reading. It does not re-derive GR's premise sets.
- X was rebuilt from the records with my own script, not with P's frozen checkers.
- The O-13 texts of D403 and D410–D412 come from `diffs-r5/new-edit-records-D402-D412.json` on
  `records/a1-retirement-preservation-20261124`, matched to O-13's sha256 table. The D402 re-cut comes from
  `stale-edit-records.json` (new_H sha256 `ac5a1b85…`).
