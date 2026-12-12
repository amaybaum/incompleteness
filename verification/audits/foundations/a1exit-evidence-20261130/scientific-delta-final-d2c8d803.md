# A1 retirement: final scientific delta review of the 474-record candidate (G1 item 5)

Independent non-author review, read-only throughout: no push, commit, PR, comment, CI run or GitHub write. Sources were
git object reads (`git -C <repository clone> show`) and `gh api` reads of #1477's comments and #1639. No clone was made,
nothing was deleted, Python ran as `python3 -I -B`. I did not read any writer's scratch folder.

Authority: G1 item 5 (#1477 comment 7243278198), and Q2 (7245310466), Q3 (7250499138), Q4 (7251598127), Q7
(7254375471), Q8 (7254756550), Q10 (7254999375), Q11 (7255509511), Q12 (7256162275) and Q13 (7256896938), each read in
full from #1477. No owner decision after Q13 exists on #1477 (listing read 2026-11-29). #1639 is open.

Goal link (§A.47): A1 retirement (#1169, #1477). This review decides whether the text X the candidate would produce
gives every A1-touched result the status the owner's rule requires, and whether D482–D484 are correct and minimal. It
authorizes nothing.

## Objects bound

| Object | Value |
|---|---|
| Candidate | `d2c8d8037dffb6b779b5a25bedda59181fbe7571` = head of `origin/research/a1exit-amendment-prep-20261128`, `verification/audits/foundations/a1exit-amendment-prep-20261128/g1/` |
| `edits.json` | sha256 `ebb56097da3f91263dd6ce6fc6f7a5b071846594f8b0d6549b50852630308daa`, **verified**, equal to the §32.10 pin (`S32-PROPOSED.md` line 832). 474 records, `drafting_base` = H, `retired_ids` empty |
| `ledger.json` | sha256 `8d2ec3e31311fa54d427852a36699fdf0caa01df5cdbe54661ca1cccdfeaa8d1`, equal to the §32.10 pin (line 833). `edits_sha256` = the digest above, `base` = H, 472 splices in 48 files, `retained_unchanged` = D032, D039 |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| Earlier reviews | `tools/a1-evidence-reviews-20261128` at `5f9965ca1db1b288d8ba35087f53bce030f95832`, `evidence/reviews-20261128/` |

## Reconstruction of X (my own)

`scripts/build.py` builds X two independent ways from H: (A) each record's `old` → `new`, applied once, requiring
exactly one occurrence at H and no overlap; (B) the ledger's byte splices, checking every `old_sha256` and
`new_sha256`. Results: 472 changing records apply, every `old` unique at H, no overlap; A and B are byte-identical in
all 48 files; every file's `expected_sha256` in the ledger matches. `Xfull` = H's tree with the 48 files overlaid.

**Provenance, the basis for every carried-forward conclusion below.**
- The 474-record list equals the 471-record list of `47ab8c0d` (sha256 `6057bcd8…`, verified) in every field of every
  one of the 471 records, in the same order, with the same header, plus D482, D483, D484 appended.
- I rebuilt X471 with the same script. **X474 differs from X471 in exactly three lines: Substratum:48, ch06:62 and
  FULL:1575.** No line count changes.
- `q13-edit-records.json` equals `edits.json` for D482–D484 in every field.
- `git diff 47ab8c0d d2c8d803` touches only g1 record files (README, S32-PROPOSED, PREREG-s32.diff, edits, ledger,
  q13 records and trace, the lexical-false-positive list). No checker or manuscript-facing file outside the edit set.

Hence any conclusion of `scientific-delta-final-47ab8c0d.md` or `item2ii-classification-47ab8c0d/` about a line other
than those three rests on bytes unchanged in X, and applies to this candidate as far as it was correct there. I did not
rely on that alone: criteria 1, 2, 4 and 6 were re-checked at X as stated below.

## Verdict: FAIL (one minor concrete defect, G1; PASS-WITH-NOTES if the owner rules it governed by the preceding sentence)

D482–D484 fix F1 and D-1 exactly, strengthen nothing and change nothing unrelated. The four required positions hold.
Every earlier finding is resolved in X, mirrors agree, and every deferred item is byte-unchanged and non-blocking.

The omission sweep finds one site where X states an A1-dependent result without its condition and no record reaches
it. It is the sentence **between** the two records on Substratum:48:

> [D463] Under H-count [GR §2] and conditional on the coupling step of [GR §6.2], the $10^{122}$ CC discrepancy is the
> compression ratio between total storage and readable storage. **The dark sector is the gravitational effect of the
> unreadable storage.** [D482] Under the conditions of the horizon calibration ([GR §8.5(b)]), the Bekenstein-Hawking
> entropy is …

Details at G1 below.

## Criterion 1: statuses under the owner's rule (re-read at X)

| Result | Rule outcome | Evidence at X | Holds |
|---|---|---|---|
| ħ = c³ε²/(4Gσ) | dependence established → conditional on H-count | GR:12 and GR:88 "requires H-count, including finiteness of the total system …"; GR:627 §8.5(b) "If, in addition, H-count holds for the hidden sector …"; SM:1394 (D403) "conditional on H-count, which includes finiteness of the total system and a conserved energy shell …"; appA:117 (D438); Structure:467 (D440); ch07:14 "adds H-count, H-slope …"; ch07:42; appB:196/202 "On the H-count branch, with a finite counting model"; Sub:185; ch02:24; **Sub:48 now under [GR §8.5(b)] (D482)** | yes |
| Bekenstein–Hawking 1/4 | conditional, same premises | GR:12, GR:88 heading, Structure:180/184/451/463/497, ch03:120 "(H-slope, H-count and the horizon conditions, Chapter 7)", ch02:120 "fixed by the horizon calibration under the conditions Chapter 7 names", glossary (2 × "[GR §8.5(b)]"), **Sub:48 (D482)** | yes |
| E3 bound | A1-independent | Sub:268 "(i) The bound. E3, read as a Hilbert-space dimension cutoff, bounds the observationally relevant space …" (unedited); Sub:216 "E3 does not establish finiteness of $S$"; appC:108 "does not establish finiteness of the whole of $S$"; ch14:144 (D441) conditions only the derived bound ("follows from the framework's commitments …, under the conditions of the horizon calibration"); ch18:168 the BH bound on *accessible* information | yes |
| D402 | option (a) | `old` sha256 `8d53771e…`, `new` `ac5a1b85…`, equal to §32.2's table row (S32 line 160); "hold for every bijection" 0 times in SM at X; SM:1394 "it is not established whether the entries require finiteness of the substratum" | yes |
| SM/Juno structural entries | no dependence found → independence not established | SM:1394/1400/1406 and Juno (2 hits) carry "not established whether … require finiteness"; "every bijection" 0 times in Juno | yes |
| P vs NP structural silence | dependence established → conditional; general silence unconditional | Computation:17 "the framework is silent, and for a finite substratum *structurally silent*"; :180, :204, :218, :226, ch14:184/188/206, book/README:82 scoped; general silence at Computation:160/166/172/182, ch14:170–182 unconditioned | yes |
| Reciprocity / detailed balance (SM Thm 19) | dependence established (counting prior on finite 𝒞_H) → conditional | SM:641 premise; ch06:10; **ch06:62 = FULL:1575 now "Under the counting hidden prior of a finite model … it is, under that prior, …" (D483/D484)**; ch18:206 "the counting prior on hidden states"; ch19:80 | yes |
| Dark-sector identification via hidden ("unreadable") storage | dependence established (GR:470: the dark-matter chain rests on $T_{\rm dS}$, which requires H-count; GR:12/448 the source needs the matter coupling) → conditional | ch02:24, ch07:14 and GR:448 condition it; **Sub:48 sentence 2 does not** | **no: G1** |

## Criterion 2: earlier findings resolved in X

All re-checked at X by string counts (inline):
- **Q2 findings 1–3:** "hold for every bijection" 0 in SM, "every bijection" 0 in Juno; the H-count/§8.5(b) clause at
  Sub:22, ch02:190, glossary:15/73 (+FULL); ch18:40 "the reversible dynamics of a finite substratum, which is recurrent
  (§18.7)" (1), D251/D252 `new` sha256 `08e0c18f…` as Q2 requires.
- **Q4 A–C:** appA:117, Structure:467, ch14:144 quoted above.
- **4620565c F1/F2:** Main:226 heading "Continuous spectra and finite configuration spaces." (1), "finite-substratum
  commitment" 0 in Main; ch02 "gives, under H-count, the Bekenstein-Hawking entropy as the boundary mode count" (2: :200,
  :216).
- **Sites B–F:** Structure "the same A2–A6 that OI" (1); GR "the conditions of the finite OI class (finiteness and
  A2–A6)" (1); appC "defined for a finite system only" (1).
- **Q8–Q12:** Computation:17 combined text (1); "precisely because, for a finite substratum, the latter cannot deliver
  it" (1, Computation:218); ch14 "because, for a finite substratum, the latter cannot deliver it" (1); "For a finite
  substratum, the structural-silence result" (1, ch14:206); book/README:82 scoped.
- **14 upheld s1 entries:** their record bytes are unchanged since 47ab8c0d (provenance above) and their X lines are
  byte-identical to X471, where both 47ab8c0d reviews found each correction text once and each replaced phrase 0 times.
- **F1 (`scientific-delta-final-47ab8c0d.md`):** resolved. Sub:48 now reads "Under the conditions of the horizon
  calibration ([GR §8.5(b)]), the Bekenstein-Hawking entropy is the storage capacity of the partition boundary and the
  action scale ℏ is the conversion factor between storage geometry and read-write statistics." D482's `old`/`new` are
  byte-equal to F1's "> old:"/"> new:" lines (extracted programmatically).
- **D-1 (`item2ii-classification-47ab8c0d`):** resolved at ch06:62 and FULL:1575, both byte-identical. Applying the
  classification's two replacements to D483's `old` yields exactly its `new`; D484 = D483.
- **Q13 review nits:** fixed at `d5272e04`: NIT 1 (the trace now says "725 bytes; 723 characters"), NIT 2 (§32.3 now "applies
  only to the final-candidate run"), NIT 3 (cases 4 and 9 carry the proposed reason verbatim).

## Criterion 3: D482–D484

| Record | Defect fixed? | Stronger claim? | Unrelated change? |
|---|---|---|---|
| D482 (Sub:48 s3–s4) | yes. GR:627–631 put (C1′) ħ = c³ε²/(4Gσ) and (C2′) ε = 2√σ l_p, on which BH = σA/ε² rests, under exactly H-count, H-slope, H-frame, H-Hawking, local boost structure and the symmetric rate ratio. "[GR §8.5(b)]" names that set, including H-count | no; strictly weaker. Joining the two sentences makes the condition govern both | no. The only other change is "The action scale" → "and the action scale" |
| D483/D484 (ch06:62 + FULL) | yes. The premise matches SM Theorem 19 (SM:641) and ch06:10; the conclusion carries "under that prior" | no; strictly weaker. The T-invariance and partition premises were already in the line | no. The 585 bytes between the two phrases, including the numerics clause, are unchanged (verified by the replacement identity) |

Register (§A.32/§A.33) on the added words ("Under the conditions of the horizon calibration ([GR §8.5(b)]),", "and
the", "Under the counting hidden prior of a finite model, the", ", under that prior,"): no capitals run, no history,
meta or reader-instruction phrase. Mechanics: D482 at H bytes 18990–19169, after D463 (18820–18918); D483/D484 one
splice each; ids unique.

## Criterion 4: omissions, corpus-wide in X

Method: sentence-level filters over all 41 non-FULL `.md` files under `papers/` and `book/` plus the root README
(`scripts/sweep.py`); FULL is covered by parity (criterion 5). The filters only gather candidates; each listed hit was
read, and uncertain ones in their paragraph, section and cited theorem. Outputs: `sw_[a-e].json`, `a_read.txt`,
`c_read.txt`, `e_read.txt`.

- **(a) Finiteness as premise or substratum property** (424 sentences, 234 without a scope token, all read). Each
  attributes finiteness to a stated model, representative, theorem hypothesis or class: for example ch01:113 inside the
  P-indivisibility proof (theorem hypothesis ch01:97), ch18:186 "a finite model returns …", ch02:34 "the exact OI model
  here", Main:14/Structure:45 class D, Main:56 Lemma 3 "on a finite representative". The borderline lines Structure:108,
  GR:709, ch09:314, appC:206 are adjudicated rejected entries 19/21/24/25 and byte-unchanged. No defect.
- **(b) "every/any bijection/substratum"** (74 sentences, all read). The universality statements are conditioned
  (Structure:180/184, GR:635, ch09:88). "Fails for every bijection" (GR:603–827, ch07, ch19:72, appA:102) are negative
  results in a stated counting setting. "Any bijection" in Main:272/appB:36 (permutation unitarity) holds in any
  cardinality. ch18:186 and ch01:125 are finite-scoped by context. No overclaim.
- **(c) ħ, 1/4, entropy bound** (531 sentences; the 232 carrying an assertion word and no condition token were read; a
  second pass on "BH entropy", "horizon entropy", "entropy coefficient", "A/4" and the storage family). The book
  derivation (ch07:36–57, appB:196–218) carries H-count at its premise step; Structure:451/453/463 carry the
  conditions; Sub:117 is a dependency-list citation under the finite Theorem 23, scoped by Sub:185. No defect.
  Residues: G1, notes N1–N2.
- **(d) Structural silence** (276 sentences, the P vs NP / silence subset read). Every structural-silence assertion is
  scoped in its sentence or, for the headings Computation:174 and ch14:184, by reference as Q10 ruled. Sub:542,
  ch04:174 and ch19:246 use "silence" for regimes unrelated to finiteness. No defect.
- **(e) Results needing a finite prior (D-1 class)** (352 sentences; the 109 naming reciprocity, detailed balance,
  counting or uniform measure, or maximal entropy were read). ch02:106 sits inside Stage 2 of the finite-substratum
  theorem (ch02:88 "for a finite substratum") and points to SM §5. SM:1318, Sub:115 and ch06:297 are summary or status
  cells pointing to Theorem 19. ch18:206 and ch19:80 name the prior. Main:56/60/62 and ch01:79/87 cite Lemma 3, which is
  stated "on a finite representative". Note N3 only.

### G1. `papers/Substratum.md:48`, sentence 2 (concrete scientific defect, minor; a new record needs an owner decision)

Text at X, unchanged from H, bytes 18919–18989 at H, occurring exactly once and lying in the gap between D463
(18820–18918) and D482 (18990–19169):

> The dark sector is the gravitational effect of the unreadable storage.

**Why it is A1-dependent.**
- "Unreadable storage" is the difference between the two quantities of sentence 1, total storage and readable
  storage. D463 conditions that total-storage reading on H-count, because total storage presupposes a finite total
  system.
- The dark-sector results this sentence summarizes need:
  - the matter coupling, for the identification as a gravitational source (GR:12 "Its interpretation as a source for
    the nonbaryonic budget requires a matter coupling"; GR:448–454);
  - for the structured component, the entropy-displacement chain, which "rests on the de Sitter temperature …
    $T_{\rm dS}$ requires H-count" (GR:470; ch07:262 "inherits the conditions on the gap equation (H-slope with
    H-count …)").
- So its dependence on finiteness is established. At H, A1 supplied the finiteness. At X it enters only through
  H-count, which the sentence does not name. Under the rule it must be conditional.
- Q13's ruling bears on it directly. The sentence asserts the native coupling and the total-storage interpretation, not
  horizon entropy. Q13 states: "This ruling does not establish H-count independence for the physical calibration,
  native coupling or total-storage interpretation. Any passage actually asserting those stronger results remains
  subject to its required conditions."

**Why it is a defect and not covered.**
1. **Its counterparts condition it.** The book states the same identification with its conditions: ch02:24 "Both a
   physical account of that discrepancy and identification of the observed dark sector with hidden storage in $H$
   depend on the open native gravitational source"; ch07:14 "Interpreting the dark-sector budget requires a physical
   source …". GR conditions it at GR:12, 448 and 470.
2. **The line is now internally asymmetric.** The edit set conditions the sentence before it and the sentence after
   it, and leaves this one bare between them. That is the asymmetry argument that turned N6 into F1.
3. **The governing-sibling defence was rejected before.** The adjudication ruled ch02:200 a defect although a
   conditioned sibling stood nearby.
4. **No reviewer read it for this question.** It lies inside the D463/D482 line, so the item 2 (ii) classification,
   which counts only lines outside splices, excluded it. The 47ab8c0d delta review quoted it without comment. The Q13
   review recorded only that it was untouched.

**Most favourable reading, rejected.** "The unreadable storage" is anaphoric to sentence 1. On that reading, sentence
2 inherits "Under H-count … and conditional on the coupling step". This is the strongest defence, and if the owner
accepts it, G1 becomes a note and the verdict PASS-WITH-NOTES. I reject it under the adjudication's test, because the
scope of "Under …" ends at its sentence, and because a reader of the paper alone meets an unconditioned assertion of a
gravitational source.

**Origin.** Pre-existing at H; made A1-unscoped by the retirement; no record reaches it.

**One possible correction**, for owner authorization only. The `old` occurs once at H and overlaps no splice:

> old: `The dark sector is the gravitational effect of the unreadable storage.`
>
> new: `Under the same conditions, the dark sector is the gravitational effect of the unreadable storage.`

There is no FULL mirror, because Substratum is a paper. ch02:24 already conforms.

### Notes (no edit implied)

- **N1. ch18:268 = FULL** (consciousness section, essay register): "thermodynamic consequences (entropy displacement
  producing dark matter phenomenology), and empirical consequences (the JUNO prediction, the BH entropy, the dark
  sector)". This is an enumeration of consequences with no coefficient or calibration asserted. It concerns
  horizon-boundary quantities, so it falls within Q13's horizon-entropy ruling. It is the closest analogue of G1 and is
  recorded so that the owner can rule both together.
- **N2. Sub:115/117** (Theorem 23's dependency list) cite "[SM Theorems 17–21] … reciprocal transition counts" and
  "[GR §3] … ħ = c³ε²/(4Gσ)" bare. They are scoped by reference: Theorem 23 is finite-substratum, and Sub:185 states
  the ħ status under [GR §8.5(b)].
- **N3. ch06:54** lists "the reciprocity of the resulting transition counts" among the three structural inputs. It is
  now scoped by reference to ch06:62 (D483).
- **N4. D483 wording.** The correspondence h ↦ (time-reversed h) is a bijection in any cardinality. What the prior and
  finiteness add is equal *counts*. "Under the counting hidden prior of a finite model, the correspondence is a
  bijection between two finite sets" is correct, and the condition is placed slightly earlier than strictly needed.
  This is owner-authorized wording, and the note is on style only.
- **Carried notes**, byte-unchanged since X471 and re-read:
  - N1 Sub:233 display (D028; premise reading);
  - N3 appB:40 "The finite substratum carries no …";
  - N4 ch14:188 "within reach" (S2 family);
  - N5 Aaronson clauses (Q12 verbatim);
  - N6 ch02:200/216 "under H-count" (owner-ruled Q8 N1);
  - N7 D460/D461 repeated "finite";
  - N8 ch07:82 "structural commitment".

  Their bases in `scientific-delta-final-47ab8c0d.md` still apply, because the lines are unchanged.

## Criterion 5: §A.25 consistency

- **Chapter ↔ FULL.** All 88 changed chapter lines (X against H) occur verbatim in FULL at X. The exceptions are the
  two `book/README.md` lines (82 and the appendix-c entry), and README has no FULL mirror. All 86 changed non-blank
  FULL lines occur verbatim in a chapter. ch06:62 and FULL:1575 are byte-identical.
- **Companions:**
  - Sub:48's B-H/ħ dictionary now agrees with ch02:24, GR:12/88 and §8.5(b).
  - ch06:62 agrees with SM:641, ch06:10, ch18:206 and ch19:80.
  - Computation ↔ ch14 ↔ README are scoped identically at the paired sites (unchanged since X471).
  - **The one remaining inconsistency is G1:** Sub:48 s2 against ch02:24, ch07:14 and GR:12/448/470.
- **Main.** D482–D484 do not touch Main.

## Criterion 6: deferred items unchanged and non-blocking

Each line was compared at H, X471 and X. "Changed vs H" means changed by an earlier, reviewed record.

| Item | Site (X) | H / X471 / X | Defect now? |
|---|---|---|---|
| owner-ruled note | SM:1582 | = H = X471 | no |
| owner-ruled note | appA:102 | = H = X471 | no; H-count is named at appA:117 |
| owner-ruled notes | Methodology:339, :507 | = H = X471 | no |
| owner-ruled note | ch19:212 | = H = X471 | no |
| S1 | Computation:182 | = H = X471 | no (citation defect, A1-independent) |
| S2 | Computation:204, :218, :226, ch14:188 | changed vs H only by the reviewed condition insertions; = X471 | no |
| S3 | Computation:160, ch14:174 (+FULL) | = H = X471 | no |
| N2 "OI's structural class" | Structure:21 (= H), :86 and :377 (= X471), ch03:34 (= X471) | unchanged since the last review | no new defect class; ch03:34 should join the deferred Issue |
| #1639 | Computation:17 "cannot principled-ly supply" | the phrase occurs once; = X471 | no; #1639 is open |
| Horizon-entropy passages (Q13) | GR:362/364, ch07:12/191/195, ch09:256, ch00:21, preface:7, Sub:375 | all = H = X471 | no. None asserts H-count independence, native coupling or total storage. G1 is not among them, and it does assert the latter two |

None of these items is read by a mechanical check of §32.6, and none blocks G2.

## Findings, classified

| Id | Site (X) | Class |
|---|---|---|
| **G1** | Sub:48 sentence 2, "The dark sector is the gravitational effect of the unreadable storage." | **Concrete scientific defect (minor), needing an owner decision.** It is the class of F1, Q2 finding 2 and site F: an A1-dependent result through H-count and the native coupling, stated bare between D463 and D482. If the owner rules it governed by sentence 1, it becomes a note and the verdict PASS-WITH-NOTES |
| N1 | ch18:268 (+FULL) enumeration "the BH entropy, the dark sector" | note (borderline; within Q13's horizon-entropy ruling; rule with G1) |
| N2 | Sub:115/117 dependency-list citations | note (scoped by reference) |
| N3 | ch06:54 "reciprocity" input | note (scoped by reference to D483) |
| N4 | D483 placement of the condition | note (style; owner-authorized wording) |
| carried N1, N3–N8 of 47ab8c0d | as listed | notes; unchanged lines |

## Limits

- This is a paper review. I ran no checker, build, Lean or CI run. X is my reconstruction from the pinned files, not a
  designated commit.
- The filters gather candidates, and I read meaning in context. A paraphrase outside every filter could still carry a
  defect. Lines unchanged since X471 that no filter hit rest on the two 47ab8c0d reviews, through the byte-identity
  shown above.
- Scripts and outputs are in this folder: `scripts/build.py` and `scripts/sweep.py`; `X/`, `Xfull/`, `H/` and
  `w471/X/`; `sw_*.json` and `*_read.txt`; `src/` holds the owner decisions as read and `cls.json`.
