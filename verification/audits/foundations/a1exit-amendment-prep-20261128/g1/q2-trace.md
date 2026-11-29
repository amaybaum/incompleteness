# Q2 corrections: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q2, #1477 comment 7245310466 (`amaybaum`, answers of 2026-11-28). Source of the findings:
the scientific delta review, `tools/a1-evidence-reviews-20261128` at `9faa65498dda6e4ff512012ce5fe93d72f234485`,
`evidence/reviews-20261128/scientific-delta-review.md` (sha256 `5889f92a…ba808`, verified). H =
`feca0cd4368d8845ea9570f77844df19098b81d8`.

Goal link (§A.47): A1 retirement (#1169, #1477). These records decide whether the edit set states the structural
predictions, the ħ calibration and the 1/4 at the status D402/D403 give them; they decide no other question.

Records: `q2-edit-records.json`. D413–D426 are in the record form of `edits.json` (`kind consistency`, `cls needs
scientific review`, `disposition -`, `revised "new at amendment §32"`, as D402–D412), with `finding`, `authority`,
`old_sha256`, `new_sha256` and their position at H beside them. The D251/D252 re-cut is in the form of
`stale-edit-records.json`. P's checkers carry no field whitelist (records already carry `revised`, `retained`,
`targets`, `pin_note`); the plan commit carries the edit fields in `edits.json` and may leave the trace fields here.

## Finding 1: "hold for every bijection" (SM:1400, :1402, :1406, Juno:243)

Anchor: D402 (SM:1394, O-13 bytes `ac5a1b85…`): "each entry under the further conditions of the theorems cited for it;
it is not established whether the entries require finiteness of the substratum". SM:1394's closing sentence, which
D402 keeps: "They do not depend on which specific φ describes our universe." Premise sets: D410, D411 and D412.

| Record | Site | Old → new (gist) | Wording source |
|---|---|---|---|
| D413 | SM:1400 p1 | "Hold for every bijection." → "Each entry holds under the further conditions of the theorems cited for it; it is not established whether the entries require finiteness of the substratum." | D402, clauses 2–3 verbatim (with "each entry holds" for "each entry under") |
| D414 | SM:1400 p2 | gauge group: adds "whose reduction from the stabilizer U(3) × U(2) × U(1) of Theorem 5 carries the amplitude-scale-gauge and background-independence premises of §4.6, a specified charged matter action and the further physical input of Proposition 14a (§4.9)," | D412 `new`, verbatim except LaTeX `$\mathrm{U}(n)$` to match SM:1400's typography |
| D415 | SM:1400 p3 | generations: adds "spin-1/2 sectors under H-spin', Theorems 9–10;" and "; light-spectrum selection, Theorem 10" around SM:1400's own chirality clause | D410 `new`, with SM:1400's longer H-χ' clause kept |
| D416 | SM:1400 p4 | "anomaly-cancelling hypercharges," → "…, given the observed family pattern in the five representations per family, family-universal charges and chirality under H-χ' (Theorem 15)," | D411 `new`; its "(apart from the exceptional branch $Y_Q=0$)" is not added, since SM:1400 does not assert uniqueness |
| D417 | SM:1402 | "Hold for every bijection." → "They do not depend on which specific $\varphi$ describes our universe; each holds under the further conditions of the derivation cited for it, and it is not established whether they require finiteness of the substratum." | SM:1394's closing sentence plus D402's clauses 2–3 |
| D418 | SM:1406 | "…coefficient relations that hold for every bijection." → "…that do not depend on which specific $\varphi$ describes our universe; it is not established whether they require finiteness of the substratum." | as D417 |
| D419 | Juno:243 | as D417, "bijection" for "$\varphi$" (Juno does not use the symbol in this list) | as D417 |

O-1588-2: after D414–D416, SM:1400 and SM:1394 (with D410–D412) state the same premise sets for the gauge group, the
generations and the hypercharges. The Higgs doublet ("taken as input") and 1/α₀ already agree. D402's named open
dependencies (Lemma 1c/Prop. 4b measure conditions, d = 3 continuum conditions, the §6.1 Brillouin integral) are not
repeated at SM:1400; D413 states the open question they bear on.

## Finding 2: ħ and the 1/4 on H-slope only (Sub:22, ch02:190, glossary:17, glossary:73 and FULL mirrors)

Anchor: GR §8.5(b) (GR:627, "If, in addition, H-count holds …"), the reference used at the resolved sites SM:166,
appB:169, Sub:375, Sub:529, Structure:184, ch09:88 and ch09:92, all reading "conditional on H-slope and the further
conditions of [GR §8.5(b)]". The records add exactly that phrase. Row `X-70` follows D403, the record they propagate.

| Record | Site | Edit |
|---|---|---|
| D420 | Sub:22 | "both conditional on H-slope [GR §3.2]" + " and the further conditions of [GR §8.5(b)]" |
| D421 / D422 | ch02:190 / FULL:820 | "under the infrared detailed-balance condition H-slope" + the phrase |
| D423 / D424 | glossary:17 / FULL:6510 | "(conditional on H-slope" + the phrase + ")" |
| D425 / D426 | glossary:73 / FULL:6566 | "conditional on H-slope" + the phrase + ", and fixes only" |

With D421, ch02:190 no longer conflicts with itself: the 1/4 there is already "conditional on H-count and the horizon
conditions of Chapter 7".

## Finding 3: D251/D252 re-cut (ch18:40, FULL:4773)

`old` unchanged (P bytes, sha256 `6e5856d3…`, once at H in each file). `new`:
"the finite reversible substratum dynamics, which is recurrent (§18.7);" (`0703473c…`) → "the reversible dynamics of a
finite substratum, which is recurrent (§18.7);" (`08e0c18f…`). No other field changes; `row` stays X-82, as in P. The
review's own suggested wording, chosen as the "or equivalent" form of X-26's "for a finite substratum". The owner's
literal alternative, "the reversible substratum dynamics, which is recurrent for a finite substratum (§18.7)", would
scope only the recurrence clause. The sentence's non-derivation claim ("Neither … follows from …") would then cover an
infinite substratum, for which the review notes that recurrence is unavailable. The chosen form scopes the whole
clause to a finite substratum, and §18.7 states that scope ("A finite substratum has …").

## Checks

Run on the 402 records of §32.2 (P re-cut by `stale-edit-records.json`, with D403 and D410–D412) and these records,
from git objects only.

- IDs: D413–D426 are contiguous after D412. None occurs in P, in O-13 D402–D412, in G1's list or as a withdrawn id, and
  `git grep` over the repository's refs under `verification/` finds no D413 or later.
- Each `old` occurs once at H, on its declared line. None overlaps any of the 402 splices or another Q2 record. Each
  `old` still occurs once at H with the 402 applied. The paper `old`s do not occur in FULL.
- Mirrors: D422/D424/D426 have `old`/`new` equal to D421/D423/D425. Their FULL lines are byte-identical to the chapter
  lines at H, and again with the 402 and Q2 applied (416 records), as are ch18:40 and FULL:4773.
- Counts: 402 → 416 records, 400 → 414 splices, 44 → 45 files (`papers/Juno.md` added); the two retained records
  D032 and D039 are unchanged.
- With P's checker regexes (G1 `edits_check.py`), the new texts introduce no register phrase (§A.32/§A.33, including
  "no longer"), no new capitals, no infinity or finiteness assertion and no "A1".

## Reported, not drafted (needs separate authorization)

- **Juno:244** (Layer 2(a)): "Relations among Wilson coefficients … that hold for every bijection." This is the same
  defect as SM:1406 (D418), Juno's counterpart of it. Q2 names only Juno:243.
- **H-slope-only sites the review did not list:** `book/ch06-matter-content.md:14` (FULL:1525): "The Bekenstein-Hawking
  $1/4$ factor … conditional on H-slope at the horizon (Chapter 7 §7.3)". Also `book/appendix-c-objections.md:239`
  (FULL:6396): "$\hbar$ fixed in terms of $\epsilon$ (conditional on H-slope, Chapter 7 §7.3)". Both have the same
  defect as finding 2.
- `.tex`/PDF regeneration for SM, Juno, Substratum and the book follows the execution's build step. It is not part of
  these records.

The first two items await a separate owner disposition; no record here covers them.
