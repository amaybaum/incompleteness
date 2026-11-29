# A1 retirement: final scientific delta review of the final candidate (G1 item 5)

Independent non-author review. Read-only throughout: no push, commit, PR, comment, CI run or GitHub write. Sources were
git object reads (`git -C <repository clone> show`) and `gh api` reads. No clone was made and nothing was
deleted. Python ran as `python3 -I -B`.

Authority: G1 (#1477 comment 7243278198, `amaybaum`, 2026-11-28T17:46:36Z) item 5; Q2 (7245310466); Q3 (7250499138);
Q4 (7251598127, 2026-11-29T06:01:19Z); Q6 (7252791074, 2026-11-29T07:57:06Z). Definition: route assessment
(`tools/a1-evidence-reviews-20261128` at `96d8603506b43d9bdd01ca0b643b851c56d9ca0b`,
`evidence/reviews-20261128/route-assessment.md`), step D7 and §0 question 5.

Goal link (§A.47): A1 retirement (#1169, #1477). This review decides whether the executed text X states each
A1-touched result at the status the owner's rule gives. It decides no other question and authorizes nothing.

## Objects bound

| Object | Id / digest |
|---|---|
| Final candidate | `4620565c9e7a95c1ac9d89bb1e4702ada1ad12b9` (`research/a1exit-amendment-prep-20261128`), `verification/audits/foundations/a1exit-amendment-prep-20261128/g1/` |
| `edits.json` at the candidate | sha256 `84195977f6341d3d6e2d9ce0cebae08292728a097701f3785598a9eca5869fb6`, equal to its pin in `S32-PROPOSED.md` §32.10 (line 624). 432 records, 48 files |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| Previous reviews | `96d86035…:evidence/reviews-20261128/` `scientific-delta-review.md` (FAIL), `scientific-delta-rereview-12ee265f.md` (FAIL, A–C), `hslope-classification/` (`sites.tsv` sha256 `b1b28d5b…3428f2`, verified) |

## Reconstruction of X (my own)

Script: `SP/rv-delta3-scripts/build_x.py`. It reads `H:<file>` for each of the 48 files and applies each record's `old`
→ `new`. Every `old` occurs exactly once at H. No two spans overlap. Splices are applied in byte order. I built the full
corpus trees `SP/rv-delta3/XF` (X) and `SP/rv-delta3/HF` (H) for all 46 `.md` files under `papers/` and `book/`.

Each record was traced to its source (`srccmp.py`). The 432 ids are exactly P's 401 less the ten G1 withdrawals
(D184, D185, D255, D256, D404–D409), plus O-13's D402, D403 and D410–D412, Q2's D413–D426, Q3's D427–D437 and Q4's
D438–D442. No id is missing and none is extra. The checks found no mismatch:
- every P record equals P's `old`/`new`;
- the seven G1 re-cuts equal `stale-edit-records.json` `old_H`/`new_H`. D402 `old` sha256 is `8d53771e…`, its `new` is
  `ac5a1b85…`, and the `new` equals O-13's adopted bytes. All eleven O-13 old/new digests appear in the table of
  #1169 comment 7132479512;
- the Q2 and Q3 records equal the files at `12ee265f` (the re-review's bytes), byte for byte. Those files are unchanged
  at the final candidate;
- D251/D252 `old` equals P's `old`, and the `new` sha256 is `08e0c18f…`;
- D438–D442 equal `q4-edit-records.json`, which is unchanged since `bb31f852`.

The `site` field is an informational label, not a position. For mirror records it carries the chapter line (D422, for
example, gives ch02:190 and lands at FULL:820 at H). Uniqueness of the `old` bytes is what places each splice.

Chapter ↔ FULL parity at X (`mirror.py`): 78 changed chapter lines and 77 changed FULL lines. Every changed chapter
line occurs verbatim in FULL at X, and every changed FULL line occurs verbatim in a chapter at X. The one exception is
`book/README.md:100`, which has no FULL mirror at H either.

Line numbers below are at X unless marked H. In FULL, the X lines after about line 100 are H + 2.

## Verdict: FAIL

The 32 new records are sound. D438–D442 resolve findings A–C under every Q4 constraint. Findings 1–3 of the original
review stay resolved. The H-slope sweep is complete. The three known positions hold. The five owner-ruled notes are
unchanged.

The verdict is FAIL because the omission sweep (criterion 5) finds two further sites where X states an A1-dependent
matter at a status the rule does not give. Neither is reached by any record:

- **F1. `papers/Main.md:226`.** The heading "the finite-substratum commitment" survives on a line whose
  total-finiteness posit D005 rewrites.
- **F2. `book/ch02-substratum.md:216` = FULL:848.** The Bekenstein–Hawking entropy is stated with no condition. This
  is the class of findings A–C.

Each is a new edit and so needs an owner decision. If the owner rules both out of scope, the verdict becomes
PASS-WITH-NOTES. That ruling is the owner's, not this review's.

## Criterion 1: statuses under the owner's rule

| Result | Rule outcome | At X (exact quotes) | Holds |
|---|---|---|---|
| ħ = c³ε²/(4Gσ) | dependence established → conditional (H-count) | GR:58 "Under the hidden-sector condition **H-count** — that the total system is finite and that the energy-dependent entropy …"; GR:88 "The exact de Sitter calibration requires H-count, including finiteness of the total system and the conserved energy shell (§2.3), H-slope …"; GR:627 (§8.5(b)) "If, in addition, H-count holds for the hidden sector of $\mathcal{S}$, H-slope, H-frame and the H-Hawking conditions hold at its horizon, …" then "(C1$'$) *Emergent action scale.*"; SM:1394 (D403) "conditional on H-count, which includes finiteness of the total system and a conserved energy shell"; appA:117 (D438) "conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)])"; Structure:467 (D440) | yes, except F2's sentence pair (the 1/4 at ch02:216 only; ħ is not stated there) |
| Bekenstein–Hawking 1/4 | conditional, same premises | GR:318 "conditional on H-slope (§3.2), H-count (§2.3), H-frame (§2.3), the H-Hawking conditions of §8.5, local boost structure at the horizon and the symmetric detailed-balance rate ratio (§8.5)"; GR:633 (C3′) under (b); appA:117 "conditional on H-slope and the further conditions of [GR §8.5(b)]"; Structure:467 (D440) "and the area-law coefficient, conditional on H-count, …"; ch02:190 "conditional on H-count and the horizon conditions of Chapter 7" | yes, **except ch02:216 = FULL:848 (F2)** |
| E3 bound | A1-independent as stated | Sub:268 "*(i) The bound.* E3, read as a Hilbert-space dimension cutoff, bounds the observationally relevant space by $|\mathcal C_V\times\mathcal C_B|\le e^{S_\partial}$" (unedited); Sub:216 "E3 does not establish finiteness of $S$"; appC:108 "the bound constrains the observationally accessible sector and does not establish finiteness of the whole of $S$ … make no claim about the whole of $S$". D441 does not touch E3. It qualifies the *derived* bound "follows …" (criterion 2) | yes |
| SM structural predictions | no dependence found → independence not established | SM:1394 (D402) "it is not established whether the entries require finiteness of the substratum"; SM:1400 (D413), SM:1402 (D417), SM:1406 (D418), Juno:243 (D419) and Juno:244 (D427) carry the same clause | yes |
| D402 | option (a) | `old` is #1589's anchor at H, SM:1394 "they hold for every bijection satisfying the assumptions of the local spatial and gauge construction (§2.3)." (1 occurrence at H, 0 at X). `new` sha256 is `ac5a1b85…`, which is O-13's | yes |
| ch18:40 non-derivation claim | conditional (finite) | "Neither asymptotic convergence to zero nor a universal decay rate follows from the reversible dynamics of a finite substratum, which is recurrent (§18.7)" (D251; FULL:4775, D252) | yes |
| Posit ledger | item (ii) gone, identifiers kept | Main:738 "Thirteen items, of unequal weight". Labels (i), (iii)–(xiv), with no reuse. Cross-citations (vii)/(xiii) at GR:128, :885 and Main:370, :422 resolve. No residual `A1` token: only the SM:543 $A_{1g}$ irrep and the appB:235/:246 anomaly label "(A1)" | yes |

## Criterion 2: earlier findings at X

- **Finding 1: resolved.** At H, SM:1400 read "consumes none of them. Hold for every bijection.", and SM:1402, SM:1406
  and Juno:243 used the same idiom. At X, D413, D417, D418, D419 and D427 (Juno:244) replace it with φ-independence plus
  "it is not established whether … require finiteness of the substratum". SM:1400 carries D412/D410/D411's premise sets
  (D414–D416), quoted at X: "carries the amplitude-scale-gauge and background-independence premises of §4.6, a
  specified charged matter action and the further physical input of Proposition 14a (§4.9)", "spin-1/2 sectors under
  H-spin', Theorems 9–10; … light-spectrum selection, Theorem 10", "given the observed family pattern in the five
  representations per family, family-universal charges and chirality under H-χ' (Theorem 15)".
- **Finding 2: resolved at its seven sites.** Sub:22 "both conditional on H-slope [GR §3.2] and the further conditions
  of [GR §8.5(b)]"; ch02:190 = FULL:822; glossary:15 (H:17) = FULL; glossary:73 = FULL. Each resolves to
  H-count through GR:627.
- **Finding 3: resolved.** Quoted above (D251/D252).
- **Finding A (appA:117 = FULL:5568): resolved by D438/D439.**
  - H: "is a self-consistency condition that fixes only $\epsilon/\sqrt{\sigma} = 2\,l_p$".
  - X: "is a self-consistency condition, conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost
    structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]), that fixes only …".
- **Finding B (Structure:467): resolved by D440.**
  - H: "fixes the horizon calibration $\hbar = …$ and the area-law coefficient; the covariant field equations …".
  - X: "… and the area-law coefficient, conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost
    structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]); …".
- **Finding C (ch14:144 = FULL:3748): resolved by D441/D442.**
  - H: "the entropy bound follows from the framework's commitments at the substratum level, the computational bound
    …".
  - X: "… at the substratum level, under the conditions of the horizon calibration (H-count, H-slope, H-frame, the
    H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio;
    [GR §8.5(b)]), the computational bound …".

Q4's constraints, checked one by one for D438–D442:

- **Precise conditions of GR §8.5(b).** GR:627 at X has six antecedents: H-count for the hidden sector; H-slope, H-frame
  and the H-Hawking conditions at the horizon; local boost structure of the emergent description there; and the
  symmetric detailed-balance rate ratio. All three new lists carry exactly these six, in this order. They compress "for
  the hidden sector" and "at its horizon". The universality frame "any finite deterministic substratum … satisfying
  C1–C4" (GR:617) is not imported. That is correct: GR:641 states that "C4 is not a hypothesis of the calibration" and
  that §2.2's C1–C4 belong to the separate memory-bearing application. Finiteness reaches each site through the token
  H-count (GR:58, ch07:42 "Under H-count the total system is finite"). Held.
- **Three results kept distinct.**
  - At appA:117 the ħ/ε clause and the 1/4 sentence keep separate conditions. The 1/4 sentence is unchanged.
  - At Structure:467 "the horizon calibration" and "the area-law coefficient" keep their names. One shared condition is
    correct, because (C1′) and (C3′) share one antecedent set.
  - At ch14:144 the bound's condition is named as the *calibration's*, not the coefficient's.

  Held.
- **For C, the condition fits the entropy-bound claim itself.** I re-derived this independently. The claim conditioned
  is the derived bound in Bekenstein–Hawking form ("follows from"). Its Planck-unit normalization needs ε = 2√σ l_p, ħ
  or both, that is (C1′)/(C2′). The corpus states the bound with exactly this condition:
  - Structure:453, "any horizon entropy in OI's framework is bounded by $A/4$ under the conditions of the horizon
    calibration stated below";
  - ch07:61, where the emergent theory satisfies the Bekenstein and Bousso bounds "once $\hbar = c^3\epsilon^2/(4G\sigma)$
    is fixed".

  The record takes Structure:453's phrase, not the 1/4's "H-slope and the further conditions of [GR §8.5(b)]". The list
  necessarily equals the coefficient's because (C1′)–(C3′) share one antecedent, so it is not copied from it. The
  reading most favourable to removing the condition is "the bound is E3", which is A1-independent. I reject it, as the
  writer did: E3 (Sub:82 "This is a theoretical input") is assumed and does not "follow", and the sentence cites §7.5,
  the derived result. The qualification is a *sufficient* route ("under …"). It does not make E3 depend on H-count, so
  it does not contradict criterion 1's E3 row or appC:108. Held.
- **No stronger claim and no unrelated change.** Each record inserts one clause. `old` and `new` agree outside the
  insertion. The only other bytes touched are a punctuation placement (appA: "condition that" → "condition, …, that").
  Each conditioned sentence is strictly weaker than at H. Held.
- **Separate commit.** The five records entered in `bb31f852` with only §32 prose and `q4-trace.md`. No other record
  changed there. Held (process fact, recorded for completeness).

**C's untouched phrases.**
- *"any region"* ("limits the information content of any region"). The derived bound is stated in the corpus for
  *horizons* (Structure:453, ch07 §7.5 "assigns each horizon"). Its extension to an arbitrary region rests on ch07:61's
  "downstream convergence". That rests on the external Bekenstein/Bousso bounds for the emergent theory, and the Bousso
  route also needs the covariant dynamics that is open at G3. Two further conditions apply:
  - the lattice-count scope ("For the single-link lattice count, this application requires a sphere in the lattice
    frame or an equal area-averaged link density", GR:318);
  - for a non-horizon region, the E3 input itself.

  So for "any region" the conditions D441 adds are necessary but not shown sufficient. This scope reach predates the
  records and does not concern finiteness. D441 weakens the sentence, Q4 bars an unrelated change, and leaving the
  phrase is therefore correct for this retirement. **Note N1** (a candidate for its own Issue).
- *"at the substratum level"*. The calibration is mixed in the audit method's architectural sense: a substratum count
  matched to an emergent KMS temperature. Four of D441's six conditions are statements about the emergent description:
  H-slope, H-Hawking, local boost structure and the rate ratio. ch07:61 itself says the bounds "are formulated with
  $\hbar$ already in hand". The phrase reads now as "substratum commitments plus these conditions", which is not
  contradictory, but it places the bound at a level the derivation does not wholly occupy. This is pre-existing and
  not A1. **Note N2.**

## Criterion 3: the 32 new records

The table below gives the stated defect, whether the record introduces a stronger claim and whether it changes
unrelated content. Each record's `old`/`new` was read in full, and each line at X in its paragraph.

| Record | Site (H) | Defect addressed | Stronger? | Unrelated? |
|---|---|---|---|---|
| D413 | SM:1400 | "Hold for every bijection." → conditions + open finiteness | no | no |
| D414–D416 | SM:1400 | O-1588-2 premise sets (= D412, D410, D411) | no (premises added) | no |
| D417 | SM:1402 | as D413; adds SM:1394's φ-independence sentence | no | no |
| D418 | SM:1406 | as D413 | no | no |
| D419, D427 | Juno:243, :244 | as D417/D418 with "bijection" for φ | no | no |
| D420–D426 | Sub:22; ch02:190/FULL; glossary:17/FULL; glossary:73/FULL | H-slope-only → "+ further conditions of [GR §8.5(b)]" | no | no |
| D428–D437 | ch04:28, ch04:142, ch06:14, ch07:90, appC:239 and their FULL mirrors | as D420–D426 (Q3 sweep) | no | no |
| D438/D439 | appA:117/FULL | A | no | no |
| D440 | Structure:467 | B | no | no |
| D441/D442 | ch14:144/FULL | C | no | no |
| D251/D252 re-cut | ch18:40/FULL | finding 3; only `new` changes | no (narrows to finite) | no |

Register (§A.32/§A.33): I scanned the added text of all 32 records for mid-sentence capitals (four or more letters),
the history phrases and the meta-commentary family. There were zero hits. The status idiom "it is not established
whether …" is a status statement, as at D402.

Residual nits (notes):
- D417/D418/D419/D427 pair "do not depend on which specific φ/bijection describes our universe" with "it is not
  established whether they require finiteness". Read strictly, a finiteness requirement would itself be a dependence
  on φ through |S|. The second clause qualifies the first, and the pair repeats SM:1394's adopted sentence. **Note N3.**
- D413's "theorems cited for it" is vacuous for SM:1400 entries that cite no theorem, such as the TBM pattern. This is
  carried from the re-review. **Note N4.**

## Criterion 4: H-slope completeness

My enumeration (`hslope.py`, regex `H[-‐‑‒–]slope`, all 46 top-level `.md` files under `papers/` and `book/`) gives:
- **100 lines at H**, the same set as `classification.json`'s 100 sites, with none missing, none extra and no
  duplicate. The class counts are 82 NOT-DEFECT, 10 DEFECT and 8 ALREADY-CORRECTED.
- **103 lines at X.** The three new ones are Structure:467, ch14:144 and FULL:3748, each added by D440/D441/D442 and
  each carrying H-count.

Sentence-level check at X: of all sentences containing H-slope, 17 lack H-count, §8.5 or "further conditions". I read
each in its paragraph:
- the mechanism and definition sentences GR:66, :74, :76 (three), :86, :144, :154 and :673; ch07:50 = FULL:1917;
  appB:210 = FULL:5891;
- the sentence "The calibration uses H-slope itself." at GR:88, whose line opens with H-count;
- the selection-condition sentences Structure:451 and Sub:181, whose status sentences carry §8.5(b);
- Methodology:339 (owner-ruled note).

None is a defect. All ten DEFECT sites carry "[GR §8.5(b)]" at X.

## Criterion 5: omissions corpus-wide at X

Method: I read meaning in context rather than relying on keywords alone. The search families below were filters only,
over every `papers/*.md` and `book/*.md` except FULL, which is covered by parity:
- (a) residual `A1`, "total finiteness", "finiteness posit", "finite universe", counts "fourteen" and "item (ii)";
- (b) universality: "every/any bijection", "every/any substratum", "any cardinality", "finite or infinite", "every
  member of the class", "without finiteness";
- (c) definite finite descriptions of S: "the finite substratum", "S is finite", "the finite total", "the finite
  bijection", and others;
- (d) finiteness as a premise or pointer, in the R5/R6 wording class that Q6 asks this review to detect: "beyond
  finiteness", "uses/needs/requires/relies on finiteness", "finiteness of S/the representative/the total",
  "commitment/posit/premise/assumption" near "finit";
- (e) every sentence on ħ, ε = 2√σ l_p, 1/4, A/4, Bekenstein, area law, entropy bound, action scale or horizon
  calibration that lacks a condition word. That gave 182 sentences, each read; most are derivation steps inside
  conditioned sections, display equations, titles or bibliography;
- (f) recurrence and Poincaré sentences without "finite" in the same sentence. I read them in context; all are scoped
  by their paragraph or theorem, for example Main:18 "On one fixed finite reversible representative …", Main §4.6
  "where in a finite bijective $(S, \varphi)$ observers can exist", ch01:97–113 (theorem "Let $\mathcal{C}_V$ and
  $\mathcal{C}_H$ be finite sets") and ch18:186.

Family (d) is the Q6 safeguard question. The planted R5/R6 meaning ("uses no property of the substratum beyond
finiteness") has no instance at X. The legitimate premise statements all name finiteness as the scope of a stated
result: Main:182 "from a non-permutation one-step witness and finiteness alone", Sub:54, ch02:34, ch09:106, ch18:190,
Methodology:158 and appC:104.

### F1. `papers/Main.md:226` (H:224): "the finite-substratum commitment" (concrete scientific defect, minor; a new edit needs an owner decision)

- X: "**Continuous spectra and the finite-substratum commitment.** Lemma 1 fixes the visible configuration space as
  finite, … every result in §2–§3 other than the infinite-region completion … runs on finite configuration spaces:
  Lemma 1 for the visible sector, with a finite representative (§1.2 Remark) where a result also needs the hidden
  sector finite; …"
- H, same line: "… with the total-finiteness posit (§1.2 Remark, §4.5) where a result also needs the hidden sector
  finite".

D005 (row X-01, pointer rule) rewrites the body's pointer to the posit, but the heading on the same line still names a
finite-substratum *commitment*. At X, Main states the opposite:
- Main:46 "No restriction is imposed on its cardinality; $S$ may be finite or infinite";
- Main:62 "The two axioms and the Definition leave the cardinality of the total configuration space open. The
  bijective substratum is a representation choice";
- appC:106 "the framework does not assume it".

The heading therefore presents finiteness of the substratum as a framework commitment, which is the posit the
retirement removes. That is the paraphrased-premise class (d), in Main itself.

The favourable reading takes "commitment" as methodological: the load-bearing results run on finite configuration
spaces. I do not accept it. "Finite-substratum" names S, not the visible alphabet or a representative. At H the heading
named the posit that the body cited, and X has no other "finite-substratum commitment" anywhere. The fix is to scope
or rename the heading. It is outside D005's `old` span, so it is a new edit.

### F2. `book/ch02-substratum.md:216` = FULL:848 (H FULL:846): the Bekenstein–Hawking entropy with no condition (concrete scientific defect, minor; a new edit needs an owner decision)

X (unedited; identical at H): "The same construction that produces the Standard Model produces the gravitational
sector. The same trace-out that gives the Standard Model gauge group from the stabilizer of the equivariant
condensate gives the Bekenstein-Hawking entropy as the boundary mode count."

The Bekenstein–Hawking form S = A/(4ℓ_P²) requires ε = 2√σ ℓ_P, so it inherits H-count. The same chapter states this
at ch02:190: "The boundary-mode count reproduces the Bekenstein-Hawking entropy $S = A/(4 \ell_P^2)$, … conditional on
H-count and the horizon conditions of Chapter 7". §2.7 (lines 202–216) conditions the gauge group ("conditionally on
the carrier bridges H-link and H-cust") and the G3 dissolution, but never the entropy.

This is Finding B's pattern. A summary sentence states as given what a sibling subsection conditions, and the
re-review held, and the owner accepted under Q4, that a sibling does not exempt a line. With A1 deleted, the sentence
shows no finiteness dependence. It was not in the H-slope bound and was not found by the re-review's sweep (c). The
correction would be a new record plus its FULL mirror.

ch02:200 = FULL:832 is the same sentence form. It is governed by ch02:198 in the same subsection ("The
boundary-thermodynamic calculation uses the horizon and counting hypotheses"), so I classify it as a note, not a
defect (**N5**).

### Notes from the sweep (no edit implied)

- **N6. Sub:48** "The Bekenstein-Hawking entropy is the storage capacity of the partition boundary". This is §2's
  interpretive dictionary. Every sentence of that paragraph is an unconditioned interpretation, including non-A1 items
  ("The dark sector is the gravitational effect of the unreadable storage"). Sub:26's governing sentence "The
  comparison has the respective conditions of the visible-law theorem and the gravitational model" covers the
  neighbouring synthesis line.
- **N7. appB:30/:40** (unedited, identical at H). "The finite configuration spaces $\mathcal{C}_V$ … and
  $\mathcal{C}_H$ …"; "The finite substratum carries no nontrivial continuous permutation family". Main:270's
  counterpart carries "$\mathcal{C}_H$ on a finite representative, §1.2" (edited). appB's setup is a hypothesis of the
  B.2 construction, so this is not an overclaim. It is a §A.25 wording gap with Main, and was unscoped at H too.
- **N8. Structure:134 vs :140** (D050 vs D053, row X-46 F, owner ruling #1169 c.7057674976 "Keep Structure's finite
  OI class … as a finite subclass … Nothing implies that an OI-compatible substratum must be finite").
  - :134 X: "OI's framework selects a specific universality class (and a specific substratum representative within
    that class) by restricting to finite substrata and adding structural conditions A2–A6".
  - :140 X: "conditions for membership in the finite OI class, the finite subclass of *OI's specific* universality
    class (Level D)".

  The two describe Level D differently: as restricted to finite substrata, and as a class with a finite subclass.
  Read as a choice of finite *representative* (Main:62), :134 does not imply that an OI-compatible substratum must be
  finite. The wording is owner-ruled, so this stays a note. ch03:44 carries the same pair.
- **N9. Methodology:152** "The framework's Lemma 1 motivates finiteness from holographic entropy bounds". Main:48's
  Lemma 1 derives *visible* finiteness from the Definition, and "Holographic entropy bounds motivate such hypotheses"
  concerns the physical cutoff. The line is a pre-existing imprecision about visible finiteness, not A1.
- N1–N4 are above.

## Criterion 6: §A.25 consistency

- Chapter ↔ FULL: parity holds for every changed line (README excepted, as at H). D439 and D442 carry D438's and D441's
  bytes. F2's site and its FULL mirror are identical, so any correction needs both.
- Calibration statements across GR, SM, Sub, Structure, appA, ch02, ch04, ch06, ch07, ch14, appC and the glossary all
  resolve to H-count, directly or through GR:627. The residues are F2, N5 (governed) and N6 (interpretive).
- SM internal (SM:1394 ↔ :1400/:1402/:1406) and SM ↔ Juno (:243/:244) agree on status and premise sets, as in the
  re-review.
- Main's upstream independence: no Q2–Q4 record touches Main. F1 is internal to Main and depends on nothing
  downstream.

## Criterion 7: owner-ruled non-blocking notes

Each line is byte-identical at H and X, and no record touches it:

| Site | Quote at X | Has it become a defect? |
|---|---|---|
| SM:1582 | "…determined by a bijection on a $d = 3$ cubic lattice … The chain is proved step-by-step at the structural level, with the flagged inputs (H-link and its single-copy clause; H-cust; H-χ'; H-spin'; light-spectrum selection) entering where marked." | No. It is unchanged and deferred (Q4). "a bijection" is not a universality claim, and "proved" refers to the theorems under their own conditions, while SM:1394 records the open finiteness question. The short input list remains the deferred O-1588-2 half |
| appA:102 (FULL:5553) | "The horizon and radiation entries inherit H-slope and the horizon/frame/state conditions (Chapter 7; [GR §§3, 8.5])." | No. Unchanged. D438 now names H-count for the calibration fifteen lines below, so the omission of H-count for G2/G5 is more visible inside appendix A. §8.5 is still cited. It remains a note |
| Methodology:339 | "For a finite substratum — … the action-scale relation uses H-slope, H-count and the horizon conditions of [GR §8.5(b)]. … and the relation $\hbar = …$, conditional on H-slope ([GR §3.2])" | No. The paragraph-level premise sentence carries H-count |
| Methodology:507 | "the entropy coefficient $1/4$ under H-slope and the horizon calibration ([GR §8.5])" | No. Unchanged, and the calibration carries H-count |
| ch19:212 (FULL:5286) | "The reconstruction's model-class assumptions (bounded coupling, center independence, linearity and background independence, with the nearest-neighbor restriction and the cubic lattice; Chapter 2) and the construction inputs of Chapters 5–7 narrow it further" | No. Unchanged. It still omits the finite scope of Theorem 23. It narrows a class rather than stating a result |

## Findings, classified

| Id | Site (X) | Class |
|---|---|---|
| F1 | Main:226 heading "the finite-substratum commitment" | concrete scientific defect (minor); a new edit needs an owner decision |
| F2 | ch02:216 = FULL:848, Bekenstein–Hawking entropy with no condition | concrete scientific defect (minor, class A–C); a new edit needs an owner decision |
| N1 | ch14:144 "any region": the calibration's conditions are necessary but not shown sufficient (horizon-only derivation, lattice-count scope, G3 for Bousso) | note (pre-existing, not A1) |
| N2 | ch14:144 "at the substratum level" alongside emergent-level conditions | note |
| N3 | φ-independence paired with open finiteness (D417/D418/D419/D427, SM:1394) | note |
| N4 | D413 "theorems cited for it" vacuous for entries without a theorem | note |
| N5 | ch02:200 = FULL:832, governed by ch02:198 | note |
| N6 | Sub:48 interpretive dictionary | note |
| N7 | appB:30/:40 finite setup without "finite representative" | note (§A.25 wording) |
| N8 | Structure:134 vs :140 (owner-ruled X-46 wording) | note |
| N9 | Methodology:152 Lemma 1 / holographic motivation | note |
| — | SM:1582, appA:102, Methodology:339, Methodology:507, ch19:212 | owner-ruled notes, unchanged, none now a defect |

## Limits

- This is a paper review. I ran no checker, build, Lean or CI run. X is my reconstruction from `edits.json` at the
  pinned digest, not a designated commit.
- I did not re-read P's 400 earlier splices beyond the sites cited. The two earlier reviews read them, and they are
  byte-identical to P, the G1 re-cuts and O-13 (verified).
- The search families are filters. I read every residual hit in context, but a paraphrase outside every family could
  carry the same defect.

## Scripts (workspace; read git objects only)

All are in `SP/rv-delta3-scripts/`:
- `build_x.py` rebuilds X and checks uniqueness and overlap;
- `srccmp.py` traces each record to its source;
- `mirror.py` checks chapter/FULL parity;
- `hslope.py` enumerates H-slope lines and checks them at sentence level;
- `calib.py` scans calibration sentences that lack a condition.
