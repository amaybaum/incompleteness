# Independent review of the Q13 records and the item 2 (ii) clarification

Reviewer: independent, non-author and read-only. I made no push, commit, PR, comment, CI run or GitHub write. No clone
was made and nothing was deleted. Python ran as `python3 -I -B`. I did not read SP/wr-q13/.

**Verdict: ACCEPT-WITH-NITS.** There are three nits (NIT 1–3) and three observations (O1–O3). I found no
scientifically new defect, so no owner decision is needed.

## Binding

| Object | Value |
|---|---|
| Candidate | `cc56f363e464ad6bf38fdd24a3f5b3d4b378c298` on `research/a1exit-amendment-prep-20261128`. Its parents are `bcc2a362`, then `47ab8c0d`. Directory: `verification/audits/foundations/a1exit-amendment-prep-20261128/g1/` |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| `edits.json` at `47ab8c0d` | sha256 `6057bcd8bd4c4bdfc0933c793466d802899e33eb97563364be2df1a167ca4701` (verified). 471 records, `retired_ids` empty, `drafting_base` = H |
| X | H with the 471 records, then D482–D484, applied once each in order (474 records, 48 files). Rebuilt by `scripts/build_x.py` |
| Authority | Owner decision Q13, #1477 comment 7256896938 (`amaybaum`, 2026-11-29T13:54:50Z), read in full |
| Sources | `tools/a1-evidence-reviews-20261128` at `7dcb315a29b9900c03b51020997438f3839ab49a`. The sha256 values were verified and match the trace: `scientific-delta-final-47ab8c0d.md` `5623f67e…`; `item2ii-classification-47ab8c0d/review.md` `c91387e4…`; `classification.json` `7c289d69…` |

## 1. Fidelity: holds (NIT 1)

- **D482.** `old` and `new` are byte-identical to F1's "one possible correction" in the delta review. Both were
  extracted from the review's `> old:` and `> new:` lines.
- **D483.** Applying the classification's two replacements to `old` gives exactly `new`.
  - The first replacement is "The correspondence is a bijection between two finite sets of hidden states", which
    becomes "Under the counting hidden prior of a finite model, the correspondence …".
  - The second is "it is a direct consequence of the substratum's bijection structure", which becomes "it is, under
    that prior, a direct consequence …".
- **D484.** Its `old` and `new` are byte-identical to D483's.
- **The bytes between the two phrases.** They are 585 bytes and are identical in `old` and `new`. A diff of `old`
  against `new` shows only two operations: the prefix and the insertion ", under that prior,".
- **Three records.** Q13 authorizes "one at F1, and one at each of the two D-1 sites (the chapter and its FULL
  mirror)". The candidate has one record per file, and the two D-1 replacements share one splice per file. This
  implements the three records faithfully.
- **NIT 1.** The D-1 span is 723 characters but 725 bytes, because the em dash takes 3 bytes in UTF-8.
  - The declared byte spans 17971–18696 and 421372–422097 are correct at 725 bytes.
  - `q13-trace.md` says "(723 bytes)". It should say 725 bytes or 723 characters.

## 2. Scientific correctness in context: holds

- **D482 and F1.** GR §8.5(b) at X (GR:627–631) places its conditions on (C1′) $\hbar=c^3\epsilon^2/(4G\sigma)$ and
  on (C2′) $\epsilon=2\sqrt\sigma\,l_p$. The conditions are:
  - H-count for the hidden sector;
  - H-slope;
  - H-frame and H-Hawking at the horizon;
  - local boost structure;
  - the symmetric detailed-balance rate ratio.

  The Bekenstein-Hawking = storage-capacity identification needs (C2′), and the ħ conversion factor is (C1′).
  "Under the conditions of the horizon calibration ([GR §8.5(b)])" therefore states exactly the condition both results
  need, including H-count (see also GR:88). It is neither stronger nor weaker.
- **The joined F1 sentence.** It reads correctly at Sub:48 in X, and the condition governs both conjuncts. Sentence 1
  of the line (D463) and the dark-sector sentence are untouched.
- **D483, D484 and D-1.** SM Theorem 19 (SM:641) takes "the hidden prior be the counting measure on a finite
  $\mathcal C_H$". Its other hypotheses are an involutive time reversal and preservation of the partition. The
  preceding sentence of ch06:62 already states those (T-invariance, spatial partition).
  - The inserted premise matches ch06:10 ("under the counting hidden prior of a finite model").
  - The conclusion carries "under that prior".
  - The numerics clause is unchanged.
- **No unrelated change.** X471 and X474 differ in exactly three lines: Substratum:48, ch06:62 and FULL:1575. No line
  count changes.
- **No other site.** At H, the D-1 and F1 phrases occur in the Markdown sources only at these sites. Their `.tex`
  copies are not in scope: no record in the plan touches a `.tex` file.

## 3. The item 2 (ii) clarification: holds (NIT 2, NIT 3, O1)

- **It matches Q13's terms.** The only rewordings are these, and none changes the meaning:
  - "the four classifications" for "the existing four classifications";
  - "apply … without modification" for "continue to apply … without modification";
  - "No search pattern is weakened, and no hit is exempted as a class" for "Do not weaken the search patterns or
    introduce a blanket exemption".
- **It weakens no pattern and exempts no class.** It states that every extended criterion-5 hit remains listed and
  independently classified.
- **It cannot reach a genuine finiteness statement.** The category requires that a hit "neither states nor uses
  finiteness of the substratum, the universe, $S$ or the total configuration space". The rule also states: "This
  category is not available for genuine finiteness-dependent statements: the four classifications and the
  retirement-defect rule apply to those statements without modification."
- **NIT 2.** The text says "This clarification applies to the final-candidate run". §32.3's precedent for the N1
  criterion, at S32-PROPOSED lines 495 and 836, says "applies only to the final-candidate run". If the scope is meant
  to be restrictive, add "only".
- **PREREG-s32.diff.** It carries the same text, as item 5 shows.

### The eleven cases against X

Mechanical checks, run by `scripts/cases.py` against X474. For each case:

- `text` equals the X line, and `text_sha256` matches;
- the line is unchanged from H, at `line_H`;
- the line lies outside every splice of the 474 records;
- the listed regex equals the one in `sites.json`;
- the listed match is the only hit on the line of all core patterns, all paraphrase patterns and
  `ledger_check.EXTENDED_PATTERNS` X1–X5;
- each FULL twin is byte-identical to its chapter line;
- `crit5_map` holds exactly these 11 entries with kind "lexical false positive".

No Q13 record adds or removes a line, so line numbers are the same at 471 and 474 records.

| # | Location in X | Match | Reading | Result |
|---|---|---|---|---|
| 1, 10 | appendix-b:235, FULL:5916 | core:P1 "A1" | The anomaly condition (A1) $\mathrm{SU}(3)^3$ in the list (A1)–(A6) of Theorem B.5.1, not the posit | correct |
| 2, 11 | appendix-b:246, FULL:5927 | core:P1 "A1" | The same anomaly condition | correct |
| 3, 8 | ch05:73, FULL:1390 | para:P1 "periodic lattice" | The d ≠ 3 corollary. Under A4 (SM:202) the lattice is $\mathbb Z^d$, with a finite quotient only as a qualified case. The line asserts no finiteness, and the filter argument does not use it | correct |
| 6 | SM:210 | para:P1 "periodic lattice" | The same corollary in SM | correct |
| 4, 9 | ch05:77, FULL:1394 | core:P8 "finite bijection" | "rather than every finite bijection" bounds the scope of the d = 3 selection. It attributes no finiteness to S, and the selection does not use it | correct as a non-defect; reason deficient (NIT 3) |
| 5 | Methodology:106 | para:P2 "injective … surjective" | Defines bijectivity as both properties. It is not "injectivity implies surjectivity". Rung 7 on the next line concerns the visible space and is a separate line | correct |
| 7 | Substratum:459 | core:P6 "counting measure" | A bijection preserves the counting measure on any S. The single-cycle example is an illustrative counterexample whose conclusion does not depend on finiteness | correct (O1) |

- **No case is a genuine finiteness statement.**
- **NIT 3.** Cases 4 and 9 match core:P8 "finite bijection". The hyphenated "periodic-lattice" does not match para:P1.
  - Their `classification_kind`, "periodic lattice Z^d (periodicity, not cardinality)", does not address the matched
    phrase.
  - Their `classification_reason`, "periodic-lattice class; 'rather than every finite bijection'", quotes the phrase
    but does not justify the classification.
  - Q13 requires each case to be individually justified. Proposed reason: "'rather than every finite bijection'
    bounds the scope of the d = 3 selection; it attributes no finiteness to S, and the selection does not use it."
- **O1 (no edit implied).** For case 7 the reason says "countable S admits an infinite cycle". That is correct but
  incomplete.
  - For an uncountable S, such as the full configuration space of an infinite lattice, no bijection has a single
    orbit through all of S.
  - The line's conclusion ("conservation laws do not all follow from bijectivity") holds for any cardinality.
  - The line is therefore not finiteness-dependent, and the classification stands.

## 4. Horizon-entropy passages: hold (O2)

The classification's horizon-entropy passages are these nine lines:

- GR:362 and :364;
- ch07:12, :191 and :195;
- ch09:256;
- ch00:21;
- preface:7;
- Substratum:375.

Each lies outside every splice of the 474 records and occurs once, unchanged, at H.

None of them asserts the stronger results Q13 keeps under their conditions:

- H-count independence for the physical calibration;
- native coupling;
- the total-storage interpretation.

The supporting facts:

- Where the calibration appears, it carries its conditions: ch07:12, ch00:21, preface:7 and Sub:375 (the last citing
  "[GR, §8.5(b)]").
- Every dissolution statement is "conditional on the coupling step".
- No line uses a total-storage term.
- Sub:48's "total storage" sentence is inside D463, which conditions it under H-count.

**O2.** GR:364, "The framework reads this ratio as the Bekenstein-Hawking entropy in its role as the information
compression ratio of the trace-out", is the passage closest to F1's identification.

- It is framed as a reading.
- It is conditional on the coupling step.
- GR states the calibration conditions at :12, :88 and §8.5(b).

It asserts none of the stronger results, so it is within Q13's ruling. ch07:191 refers to Section 7.5, which carries
the conditions (ch07:12).

## 5. Scope: holds (O3)

`git diff 47ab8c0d cc56f363` touches six files:

- `q13-edit-records.json` and `q13-trace.md`;
- `item2ii-lexical-false-positives.json`;
- `S32-PROPOSED.md`;
- `PREREG-s32.diff`, whose changed content lines are identical to the S32 changes (43 lines each, `cmp` equal);
- `README.md`.

No checker, pin (§32.10), `edits.json`, `ledger.json` or `sites.json` changed.

**O3.** `README.md` is an index rather than plan text. Its change only adds descriptive entries for the new files and
the clarification, so this is acceptable.

## 6. Mechanics: holds

- **Uniqueness.** Every `old` of the 474 records occurs exactly once at H. D482, D483 and D484 sit on their declared
  lines (46, 62, 1573) and byte spans (18990–19169, 17971–18696, 421372–422097), and their `old_sha256` and
  `new_sha256` are correct. No `new` occurs at H.
- **Overlaps.** No two of the 474 spans at H overlap.
  - D482 starts 72 bytes after D463 and ends 2,336 bytes before D015.
  - D483's nearest neighbour is D432, and no later record exists in ch06.
  - D484 follows D433 and ends 70,831 bytes before D165.
- **Application.** All 474 records apply once each, in order. Each Q13 `new` occurs once in X, and its `old` does not
  occur.
- **Mirrors.** ch06:62 and FULL:1575 are byte-identical in X, and their H lines are byte-identical too.
- **IDs.** All 474 ids are unique. D482–D484 do not occur anywhere in the `47ab8c0d` tree or in
  `stale-edit-records.json`.
- **Record metadata.** D482's `row` X-70 matches D438 and D463. D483 and D484 carry `-`, as the trace explains.

## Findings

| Id | Kind | Text | Proposed correction |
|---|---|---|---|
| NIT 1 | wording | `q13-trace.md`: "(723 bytes)" | "(725 bytes)" or "(723 characters)" |
| NIT 2 | wording | §32.3 item 2 (ii): "This clarification applies to the final-candidate run." | "applies only to the final-candidate run", if a restrictive scope is intended (as at §32.3 lines 495 and 836) |
| NIT 3 | reason | cases 4 and 9 of `item2ii-lexical-false-positives.json` | Give a reason that addresses the core:P8 match, as proposed in item 3 |
| O1 | observation | case 7: the countability reason is incomplete | None required |
| O2 | observation | GR:364, the closest horizon-entropy passage | None; within Q13 |
| O3 | observation | `README.md` is changed | None |

## Limits

- Scripts are in SP/rv-q13/scripts/ (`build_x.py`, `fid.py`, `cases.py`). X is held in SP/rv-q13/x.pkl.
- I read the meaning of the eleven cases and the nine horizon passages from their lines and their immediate context,
  together with GR §8.5(b), SM Theorem 19 and ch06:10. I did not re-run the full corpus net.
- During the review I issued a shell command containing `rm -f /dev/null`. It was refused by the permission guard and
  not executed. Nothing was deleted.
