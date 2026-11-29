# A1 retirement: scientific delta re-review of the complete corrected edit set (G1 item 5)

Independent non-author review, read-only. No push, commit, PR, comment, CI run or GitHub write. Git object reads
(`git -C <repository clone> show`) and `gh api` reads only. No clone was made.

Authority: G1 (#1477 comment 7243278198, `amaybaum`, 2026-11-28T17:46:36Z) item 5; Q2 (#1477 comment 7245310466,
2026-11-28T20:28:21Z: "covered by the joint review and a re-run delta review"); Q3 (#1477 comment 7250499138,
2026-11-29T04:11:05Z: "covered by the re-run scientific delta review"). Definition: route assessment,
`tools/a1-evidence-reviews-20261128` at `d2134cd2269da0131058862cd7f8ac3fe782bf50`,
`evidence/reviews-20261128/route-assessment.md`, step D7 and §0 question 5 (the four-outcome rule and its result table).
The original review (`…/scientific-delta-review.md` on that branch, verdict FAIL) is not revised here.

Goal link (§A.47): A1 retirement (#1169, #1477). This review decides whether the executed text X states each A1-touched
result at the status the owner's rule gives. It decides no other question and authorizes nothing.

## Objects bound

| Object | Id |
|---|---|
| Candidate commit (edit-set drafts) | `12ee265f8c8518d2932146e8ebdd61d19951bfad`, `research/a1exit-amendment-prep-20261128` (branch tip at review time), `verification/audits/foundations/a1exit-amendment-prep-20261128/g1/` |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` (an ancestor of the candidate) |
| P | `4c79be642ca631573f06b444903be75ec4f5e2b6:verification/audits/foundations/a1exit-deletion-20261121/edits.json` (401 records) |
| G1 item 4 dispositions | `g1/stale-edit-records.json` (17: 10 withdraw, 7 re-cut) |
| O-13 records D402–D412 | `records/a1-retirement-preservation-20261124` (tip `27370bb3`), `…/copies/coord2-a1-amend/diffs-r5/new-edit-records-D402-D412.json` |
| Q2 records | `g1/q2-edit-records.json` (D413–D426, D251/D252 re-cut) |
| Q3 records | `g1/q3-edit-records.json` (D427–D437) |
| H-slope classification | `d2134cd2…:evidence/reviews-20261128/hslope-classification/` (`sites.tsv` sha256 `b1b28d5b9a3fa51f913c857b47872f55c920c8834585a4ccc4f3cd22cd3428f2`, verified) |

A later commit that adds only check results under `g1/checkers/final/` does not change what is reviewed here. This review
covers the bytes of the five record sources above at the commits named; any change to them voids it.

## Reconstruction of X (my own)

Script `SP/rv-delta2/build_x.py` (reads git objects only). X = H with:
P's 401 records, less D184, D185, D255, D256 (withdrawn), with D366, D369, D375, D376, D385, D386 at their `old_H`/`new_H`,
D251/D252 replaced by Q2's re-cut (`old_H` = P's `old`, verified byte-equal; only `new` changes); O-13's eleven records,
less D404–D409 (withdrawn), with D402 at its re-cut `old_H` and `new_H`; Q2's D413–D426; Q3's D427–D437.

Results:
- 427 records, 425 splices in 46 files, plus the two retained no-op records D032 (SM) and D039 (GR), each `old` once at H.
- Every `old` occurs exactly once at H; no two spans overlap; no duplicate id.
- O-13: the old and new sha256 of all eleven r5 records equal the table of #1169 comment 7132479512; D402's re-cut
  `new_H` has sha256 `ac5a1b85…` (adopted bytes, option (a)).
- Q2/Q3 records: every `old_sha256`/`new_sha256` matches its bytes; every declared `old_H_byte_start..end` and
  `old_H_line` matches H.
- Chapter/FULL parity at X: every changed line of every book chapter occurs verbatim in FULL at X, and every changed FULL
  line occurs verbatim in some chapter at X (README.md has no FULL mirror, as at H).
- X has 100 H-slope lines, as at H. FULL at X is 7034 lines (H 7032) because of P edits elsewhere; FULL line numbers
  after ~line 100 are +2 at X. Line numbers below are at H unless marked "X".

## Verdict: FAIL

The corrected edit set itself is sound. Q2 and Q3 resolve findings 1–3 of the original review at every site they name,
the 27 new records are minimal, weaken rather than strengthen, and keep register, and the H-slope sweep is complete.
The three known positions hold.

The verdict is FAIL for the same reason the original review failed: X still states A1-dependent results without the
dependence the rule requires, at sites the corrected set does not reach. Outside the H-slope bound that Q3 set for the
sweep, three pre-existing sites (with two FULL mirrors) state ħ or the Bekenstein–Hawking coefficient with no condition
at all, while the corpus elsewhere makes the same result conditional on H-count. With A1 deleted they show no finiteness
dependence (Findings A–C). The first is the exact pattern of original finding 2 at ch02:190: the ħ clause carries no
condition, and the 1/4 sentence after it, derived from the same calibration, carries one. None was created by an edit's
bytes. Each was present at `53c6601a` and at H. Any correction is a new edit and needs an owner decision. If the owner
rules these sites outside the retirement's scope, the verdict becomes PASS-WITH-NOTES. That ruling belongs to the
owner, not to this review.

## Criterion 1: A1-dependent statuses

| Result | Rule outcome | At X | Holds |
|---|---|---|---|
| ħ = c³ε²/(4Gσ) | dependence established → conditional (H-count) | GR:58 X "Under the hidden-sector condition **H-count** — that the total system is finite and …"; GR:88 X "requires H-count, including finiteness of the total system and the conserved energy shell (§2.3), H-slope …"; GR:627 "(b) … If, in addition, H-count holds for the hidden sector …"; SM:1394 X (D403) "conditional on H-count, which includes finiteness of the total system and a conserved energy shell, and on H-slope …"; the Q2/Q3 sites via "[GR §8.5(b)]" | yes at every edited and every H-slope site; **no** at appA:117 (Finding A), Structure:467 (Finding B) |
| Bekenstein–Hawking 1/4 | conditional, same premises | as above; ch02:190 X now agrees with its 1/4 sentence ("conditional on H-count and the horizon conditions of Chapter 7") | yes at edited and H-slope sites; **no** at Structure:467 (B) and ch14:144 = FULL:3748 (C) |
| E3 bound | A1-independent as stated (input on the accessible sector) | Sub:268 (i) X "E3, read as a Hilbert-space dimension cutoff, bounds the observationally relevant space by $|\mathcal C_V\times\mathcal C_B|\le e^{S_\partial}$"; Sub:216 X "E3 does not establish finiteness of $S$"; appC:108 X "make no claim about the whole of $S$" | yes |
| SM structural predictions (Layer 0/1/2(a)) | no dependence found → independence not established | SM:1394 X (D402, option (a), O-13 bytes); SM:1400 X (D413) "it is not established whether the entries require finiteness of the substratum"; SM:1402 X (D417); SM:1406 X (D418); Juno:243 X (D419); Juno:244 X (D427) | yes |
| D402 | option (a) | `new_H` sha256 = O-13 `ac5a1b85…`, at the #1589 anchor "they hold for every bijection satisfying the assumptions of the local spatial and gauge construction (§2.3)." (unique at H) | yes |
| ch18:40 non-derivation claim | conditional (finite) | X "Neither asymptotic convergence to zero nor a universal decay rate follows from the reversible dynamics of a finite substratum, which is recurrent (§18.7)" (D251; FULL D252) | yes |
| Theorem 23, X-10, X-20, X-30, X-53, posit ledger | as the original review's table | unchanged by Q2/Q3; re-cuts D366/D369/D375/D376/D385/D386 keep #1607's any-cardinality scope (verified bytes) | yes |

Corpus grep at X for universality phrasing ("every bijection", "any bijection", "every member", "do not depend on
which", "any substratum", "any cardinality", "independent of the specific …"): the remaining "every bijection" hits are
no-go statements (GR:603/609/715/809/817/819/827, ch07:12/110/288, ch19:72, glossary:113, appA:102) or a finite
exhaustive check (Main:624). The "any cardinality" hits are proved finite-window/Bell or Theorem 24(iii) statements
already classified J (original review). None states finiteness-independence of a structural prediction.

## Criterion 2: the original findings at X

- **Finding 1: resolved.** At H: SM:1400 "consumes none of them. Hold for every bijection."; SM:1402 "uniqueness
  constraints. Hold for every bijection."; SM:1406 "coefficient relations that hold for every bijection."; Juno:243
  "Hold for every bijection." At X: D413, D417, D418, D419 (and D427 at Juno:244, the Q3 counterpart) replace each with
  φ-independence plus "it is not established whether … require finiteness of the substratum". The O-1588-2 half:
  SM:1400 X now carries D412's gauge-group premises (D414, "carries the amplitude-scale-gauge and
  background-independence premises of §4.6, a specified charged matter action and the further physical input of
  Proposition 14a (§4.9)"), D410's generation premises (D415, "spin-1/2 sectors under H-spin', Theorems 9–10; … ;
  light-spectrum selection, Theorem 10") and D411's hypercharge premises (D416, "given the observed family pattern in
  the five representations per family, family-universal charges and chirality under H-χ' (Theorem 15)"). The SM:1394 and
  SM:1400 premise sets now agree. SM:1394 alone carries "apart from the exceptional branch $Y_Q=0$". It qualifies
  *uniqueness*, and SM:1400 claims none ("anomaly-cancelling hypercharges"), so there is no inconsistency.
- **Finding 2: resolved at its seven sites.** Sub:22 (D420), ch02:190 = FULL:820 (D421/D422), glossary:17 = FULL:6510
  (D423/D424), glossary:73 = FULL:6566 (D425/D426) each read "…H-slope … and the further conditions of [GR §8.5(b)]"
  at X. GR:627 ("If, in addition, H-count holds") makes each reference resolve to H-count. Q2's option text
  prescribes this form: "Add H-count as the condition, worded as at the sites already resolved (via GR §8.5(b))".
  Not resolved: the same class at sites without the token H-slope (Findings A–C).
- **Finding 3: resolved.** D251/D252 `new` = "the reversible dynamics of a finite substratum, which is recurrent
  (§18.7);". The whole non-derivation claim is now scoped to a finite substratum, and Q3 item 3 keeps this form.
  The record's `row` field is X-82 (as in P), while its `reason` cites X-26's plan. Both ledger rows list ch18:40
  (LEDGER:140, :180), so this is a note only.
- **Note 4 (ch19:212): not resolved.** It is unchanged at X: "The reconstruction's model-class assumptions (bounded
  coupling, center independence, linearity and background independence, with the nearest-neighbor restriction and the
  cubic lattice; Chapter 2) and the construction inputs of Chapters 5–7 narrow it further". The list still omits the
  finite scope of the theorem. No decision authorized an edit there. It remains a note, as originally classified.
- **Note 5 (O-1588-3): no defect then or now.** SM:1394 X: "hold for the same class as consistency relations conditional
  on H-count …". O-1588-3's question stays open as recorded. Nothing in Q2/Q3 bears on it.

## Criterion 3: the 27 new records

All are minimal substring splices: an insertion or a replacement of one clause, with no other bytes changed (old/new
pairs read in full, and every line read in context at X). None removes a condition, and each either adds premises or
replaces a universality claim with a weaker statement. In the added text I found no ALL-CAPS emphasis, no
revision-history phrase and no meta-commentary (§A.32/§A.33). "It is not established whether …" is a status
statement in the papers' register, as at D402.

| Record | Site (H) | Defect addressed | Stronger claim? | Unrelated change? |
|---|---|---|---|---|
| D413 | SM:1400 | F1 "Hold for every bijection." | no (replaces universality by conditions + open finiteness) | no |
| D414 | SM:1400 | F1 / O-1588-2 gauge premises (= D412) | no (adds premises) | no |
| D415 | SM:1400 | F1 / O-1588-2 generations (= D410) | no | no |
| D416 | SM:1400 | F1 / O-1588-2 hypercharges (= D411) | no | no |
| D417 | SM:1402 | F1 | no. Note: it adds "They do not depend on which specific $\varphi$ describes our universe". This is SM:1394's own sentence at H, and it is weaker than "every bijection" | no |
| D418 | SM:1406 | F1 | no | no |
| D419 | Juno:243 | F1 | no | no |
| D420–D426 | Sub:22; ch02:190/FULL:820; glossary:17/FULL:6510; glossary:73/FULL:6566 | F2 | no (adds §8.5(b)) | no |
| D251/D252 | ch18:40/FULL:4773 | F3 | no (narrows to finite) | no (only `new`; `old` = P's) |
| D427 | Juno:244 | F1 class (Q3 item 1); D418's wording with "bijection" for φ | no | no |
| D428/D429 | ch04:28/FULL:1132 | F2 class (Q3 item 2) | no | no |
| D430/D431 | ch04:142/FULL:1246 | F2 class | no | no |
| D432/D433 | ch06:14/FULL:1525 | F2 class | no | no |
| D434/D435 | ch07:90/FULL:1955 | F2 class | no | no |
| D436/D437 | appC:239/FULL:6396 | F2 class | no | no |

Wording nit (note): D413 says "Each entry holds under the further conditions of the theorems cited for it". Some
SM:1400 entries cite no theorem: "the TBM zeroth-order pattern", and "Majorana neutrinos … on the branch of §8.4". For
those the clause is vacuous, not false. D402 uses the same idiom.

## Criterion 4: the three excluded lines

The brief names them "ch04-methodology.md:339" and "ch04-methodology.md:507". `book/ch04-methodology.md` has 210 lines
at H. The classification's lines are **`papers/Methodology.md:339` and `:507`**, and I review those.

- **papers/Methodology.md:339: leaving it unchanged is justified.** The ħ item reads "the relation
  $\hbar = c^3\epsilon^2/(4G\sigma)$, conditional on H-slope ([GR §3.2])". The same paragraph's premise statement
  governs the output list, and it opens "For a finite substratum — …" and states "the action-scale relation uses
  H-slope, H-count and the horizon conditions of [GR §8.5(b)]". The list abbreviates every item's conditions the same
  way: "conditional on H-link" stands for the premise sentence's "single-copy H-link, H-cust and the specified charged
  matter action". So the finiteness dependence is explicit twice over. Residual: a consistency nit (note).
- **papers/Methodology.md:507: justified, but weakly.** "the entropy coefficient $1/4$ under H-slope and the horizon
  calibration ([GR §8.5])". It does not rest on H-slope alone. Its second condition, the horizon calibration, is the
  result whose status GR:88 X states with "H-count, including finiteness of the total system", and §8.5 contains (b).
  It is less explicit than the "[GR §8.5(b)]" form (note).
- **book/appendix-a-prediction-status.md:117 (= FULL:5568 X): justified for its H-slope clause only.** The 1/4 sentence
  carries "conditional on H-slope and the further conditions of [GR §8.5(b)]". The ħ sentence on the same line carries
  no condition: "The horizon calibration — the discreteness scale $\epsilon = 2\sqrt{\sigma}\,l_p$ and the action scale
  $\hbar = c^3\epsilon^2/(4G\sigma)$, algebraically one relation — is a self-consistency condition that fixes only
  $\epsilon/\sqrt{\sigma} = 2\,l_p$, not an independent determination (Ch 7 §7.3–§7.4)." Leaving the *line* unchanged
  is not justified on the merits; see Finding A. It is justified only under Q3's authority, which is bounded to H-slope
  lines.

## Criterion 5: H-slope completeness

My own enumeration (`SP/rv-delta2/hslope_enum.py`) uses `git show H:<path>` on all 42 `.md` files at the top level of
`papers/` and `book/`. It finds **100 lines** containing `H-slope`: 44 papers, 28 book chapter/appendix/glossary lines
and 28 FULL lines. Against `classification.json` (100 entries), the two site sets are identical: none missing, none
extra, no duplicate. Variant spellings (Unicode hyphens, TeX forms, "slope condition", "infrared detailed balance"
without the token) give three lines (ch07:305, FULL:2170, GR:551). Each carries "counting … conditions" or "the
conditional horizon calibration", so none is a defect. Each of the 28 FULL lines is byte-identical to exactly one
chapter line, and the classification gives each FULL line the same class as its twin.

I classified the 72 distinct lines myself. In 47 of them, every sentence containing H-slope also carries H-count or
§8.5(b), split by my own sentence splitter (e.g. GR:12/24/28/52/225/318/320/470/615/627/641/677/705, SM:166,
Structure:180/184/341/439/453/463/497/504/882/1030, Sub:185/191/193/195/375/529, appA:117 (1/4 sentence), appB:169,
ch01:87, ch02:110, ch03:120, ch07:12/14/32/57/104/106/260/262/288, ch09:61/88/92). I read each of the other 25 in its
paragraph:
- mechanism or definition lines (GR:66/74/76/86/144/154/673, ch07:50, appB:210);
- multi-sentence lines whose status sentence carries §8.5(b) (Structure:451, Sub:181);
- GR:88 and SM:1394 (both carry H-count at X);
- appA:102;
- the two Methodology lines;
- the 13 defect lines: 8 already corrected, plus 5 sites in the sweep.

I agree with all 100 calls, including both borderline DEFECT calls (ch04:28, ch07:90). All 10 DEFECT lines carry
"[GR §8.5(b)]" at X (FULL at X+2).

One caveat on scope, not on completeness: appA:102 = FULL:5551 (H; 5553 at X) gives the G-table horizon and radiation entries (G2, G5)
"H-slope and the horizon/frame/state conditions". GR:470 states that $T_{\rm dS}$ requires H-count, and the line does
not name it. The classification puts appA:102 outside the sweep because it does not concern ħ or the 1/4. That is
within Q3's criterion, but the line is a candidate of the same class for other horizon results (note).

## Criterion 6: omissions beyond the identified sites

Searches at X over all 46 `.md` files at the top level of `papers/` and `book/`, chapters and papers (FULL checked by
parity):
(a) the original review's patterns ("every bijection", "any substratum", "without finiteness", "independent of A1",
"finiteness-independent", residual `A1`, "fourteen"/"(ii)");
(b) universality paraphrases ("any bijection", "every member", "do not depend on which", "independent of the specific
…", "any cardinality", "finite or infinite", "needs no finite", "does not require finite");
(c) every sentence that states ħ, ε = 2√σ l_p, the 1/4 or the Bekenstein–Hawking entropy while carrying none of H-count,
§8.5(b), H-slope or a "condition" word (148 sentences, each read; most are derivation steps inside sections that carry
the conditions, pointers, or "no direct empirical test" statements).

Residual `A1`: only the SM:543 $A_{1g}$ irrep and a CA1 bibliography entry. Universality and independence: no
overclaim (criterion 1). The "no use of A1 found → independence" class has no instance at X. The (NR) and Theorem 24(iii)
"any cardinality" statements are proved J rows. Three concrete defects of finding 2's class remain (A–C), and a few
notes.

### Finding A: appA:117 = FULL:5568 (X line numbers): ħ stated with no condition (concrete scientific defect; new edit needs an owner decision)

Quoted under criterion 4. appendix-a is the prediction-*status* appendix. Its "Consistency relations" paragraph gives
the horizon calibration (ε and ħ) no condition. The next sentence gives the 1/4, derived from that same calibration,
the condition "conditional on H-slope and the further conditions of [GR §8.5(b)]". That is the internal inconsistency
that original finding 2 found at ch02:190, and that D421 corrected there. A favourable reading attaches the 1/4
sentence's "conditional on …" to "the horizon calibration matches". The ħ sentence's own text still carries no
condition, and "only the line's own sentence or the statement that governs it" is the criterion the classification
applied at ch07:90. At X, with A1 gone, this status line shows no finiteness dependence for ħ. The text is present at
`53c6601a` and at H, and no record touches it. The H-slope classification flagged it as an "out-of-scope
observation", and q3-trace.md does not draft it. A correction would be a new record (+ FULL mirror), so it needs an
owner decision.

### Finding B: Structure:467 (X): ħ and the area-law coefficient "fixed" with no condition (concrete defect, minor; owner decision)

"OI's [GR §3–§5] fixes the horizon calibration $\hbar = c^3\epsilon^2/(4G\sigma)$ and the area-law coefficient; the
covariant field equations and an emergent spin-two sector are the open Level-G3 target". This is the opening sentence
of §7.7.2 (heading at :465). The sentence states the result as fixed, and its citation (§3–§5) does not reach §2.3 or
§8.5, where H-count is stated. The preceding subsection §7.7.1 states the condition at :451, :453 and :463 ("conditional
on H-slope and the further conditions of [GR §8.5(b)]"). By the classification's own rule, a sibling statement does not
exempt a line. The line is pre-existing (at `53c6601a` and H) and untouched by any record, although Structure.md is
edited elsewhere (55 records). It needs an owner decision.

### Finding C: ch14:144 = FULL:3748 (X line numbers): the Bekenstein–Hawking entropy bound "follows from the framework's commitments" (concrete defect, minor; owner decision)

"The Bekenstein-Hawking entropy bound (Chapter 7 §7.5) limits the information content of any region; … the entropy
bound follows from the framework's commitments at the substratum level". The pointer is to §7.5, the 1/4 result, which
ch07:104/106 X make conditional on H-slope together with H-count. The sentence presents a conditional result as
following from substratum commitments (conditional → unconditional). A favourable reading takes "the entropy bound" to
be input E3, which is A1-independent. But E3 is an input, not something that "follows", and the cited section is §7.5,
so I do not accept that reading. The line is pre-existing and needs an owner decision.

### Notes (no edit implied)

1. Note 4 of the original review (ch19:212 = FULL:5284 at H, 5286 at X) is unresolved at X (criterion 2).
2. SM:1582 (X, unedited): "the Standard Model's gauge group, matter content, and discrete symmetries are determined by
   a bijection on a $d = 3$ cubic lattice … The chain is proved step-by-step at the structural level, with the flagged
   inputs (H-link and its single-copy clause; H-cust; H-χ'; H-spin'; light-spectrum selection) entering where marked."
   It makes no universality claim ("a bijection"). But its flagged-input list is shorter than the SM:1394/1400 premise
   sets at X (no charged matter action, Proposition 14a, family pattern), and it does not carry D402's open finiteness
   question. This is O-1588-2's SM:1582 half, which Q2 did not authorize. It is a §A.25 consistency note.
3. appA:102 = FULL:5551 (H): H-count is not named for the G-table horizon and radiation entries (criterion 5 caveat).
4. papers/Methodology.md:339 and :507: consistency nits (criterion 4).
5. D413's "theorems cited for it" is vacuous for entries that cite no theorem (criterion 3).
6. D251/D252: the `row` field X-82 and the `reason` X-26 differ. Both rows cover ch18:40.
7. Juno:242 (Layer 0) is silent on finiteness, while Juno:243/244 X carry "it is not established …". This is not an
   overclaim and not a contradiction.
8. The brief's labels "ch04-methodology.md:339/507" refer to `papers/Methodology.md`.

## Criterion 7: §A.25 consistency

- Chapter ↔ FULL: every Q2/Q3 chapter record has a FULL record with identical `old` and `new` bytes. Across all 46
  files, every changed chapter line has a verbatim FULL twin at X and the reverse (one-file exception: book/README.md,
  unmirrored at H too).
- SM internal: SM:1394 X ↔ SM:1400/:1402/:1406 X agree on status (open finiteness dependence) and on premise sets.
- SM ↔ Juno: SM:1402/:1406 X ↔ Juno:243/:244 X agree word for word modulo "$\varphi$"/"bijection" and Juno's own list
  framing.
- Calibration: every corrected ħ/1/4 statement (Sub:22, ch02:190, glossary:17/:73, ch04:28/:142, ch06:14, ch07:90,
  appC:239 and mirrors) resolves through [GR §8.5(b)] to H-count, consistent with GR:58/:88/:627 X and SM:1394 X.
  Inconsistent residues: Findings A–C, and note 2 (SM:1582).
- Main is not touched by Q2/Q3, so Main's upstream independence is unaffected by them.

## Limits

- Paper review: no checker, build, Lean or CI run. X is my reconstruction from the cited record bytes, not a designated
  commit, and it must be re-confirmed against the exact X once designated.
- P's 400 earlier splices were not re-read here beyond the sites listed. The original review read them all, and nothing
  in Q2/Q3 changes them except D251/D252.
- The searches are filters. A paraphrase they do not match could carry the same defect.

## Scripts (workspace, read-only on git objects)

`SP/rv-delta2/build_x.py` (X rebuild and checks), `hslope_enum.py` (enumeration), `ctx.py` (per-line context),
`mirchk.py` (mirror and class parity), `offchk.py` (declared offsets).
