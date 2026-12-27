# A1 retirement: final scientific delta review of the 471-record candidate (G1 item 5)

Independent non-author review, read-only throughout. There was no push, commit, PR, comment, CI run or GitHub write.
Sources:
- git object reads with `git -C <repository clone> show`;
- `gh api` reads of #1477's comments and of #1639's title and state.

No clone was made and nothing was deleted. Python ran as `python3 -I -B`. I did not read the writers' scratch folders.

Authority: G1 item 5 (#1477 comment 7243278198). Owner decisions, each read in full from #1477:
- Q2 (7245310466);
- Q4 (7251598127);
- Q7 (7254375471);
- Q8 (7254756550);
- Q10 (7254999375);
- Q11 (7255509511);
- Q12 (7256162275).

I also used Q3 through the earlier reviews. The definition of this review is step D7 and §0 question 5 of
`route-assessment.md`.

Goal link (§A.47): A1 retirement (#1169, #1477). This review decides whether the executed text X states every
A1-touched result at the status the owner's rule gives, and whether the records added since the last full delta review
are correct and minimal. It authorizes nothing.

## Objects bound

| Object | Id / digest |
|---|---|
| Final candidate | `47ab8c0d54b8b6cc23f74784da4ffade2d9b8b28` on `research/a1exit-amendment-prep-20261128`, `verification/audits/foundations/a1exit-amendment-prep-20261128/g1/` |
| `edits.json` | sha256 `6057bcd8bd4c4bdfc0933c793466d802899e33eb97563364be2df1a167ca4701`. **Equal to its pin** in `S32-PROPOSED.md` §32.10 (line 789). 471 records, 48 files, `drafting_base` = H |
| `ledger.json` | sha256 pin `718105a6…aea6` (line 790). Its `edits_sha256` field equals the `edits.json` digest above and its `base` is H. It holds 469 splices; D032 and D039 are `retained_unchanged` (`old` == `new`, verified) |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| Earlier reviews | `tools/a1-evidence-reviews-20261128` at `211436ab342ca01520698e5c802bde6db25da07a`, `evidence/reviews-20261128/`: the eight items of the brief and `route-assessment.md` |

## Reconstruction of X (my own)

`SP/rv-delta4/scripts/build_x.py` reads `H:<file>` for each of the 48 files and applies every record's `old` → `new`
once. Results:
- every `old` occurs exactly once at H;
- no two spans overlap;
- 471 spans, of which 469 change bytes.

I overlaid the 48 files on H's 46 `.md` files under `papers/` and `book/` to build the search tree `SP/rv-delta4/XF`;
`HF` is H.

**Provenance of every record (`srccmp`, inline):**
- The final list is the 458-record list of `1ab6fa73` (sha256 `75d22aef…`, the superseded pin) plus D469–D481. Only
  D457 differs from the 458-record list, in `old`, `new`, `reason` and `revised`: that is the Q11 re-cut.
- Against the 432-record list of `4620565c`, the last fully delta-reviewed candidate (sha256 `84195977…`), only D070,
  D202, D203 and D243 changed (the Q7 re-cuts). No id was removed.
- `q7`, `q8`, `q10`, `q11` and `q12-edit-records.json` at the candidate equal `edits.json` in `old`, `new` and `file`
  for every id. The one exception is the superseded Q7 form of D457, which Q11 re-cut.
- The q7, q8 and q10 files are byte-identical to the versions their independent reviews read.
- q11 differs from `6a0e2015` only in D457's `reason`, which is the nit N1 correction.
- D479–D481 `old`/`new` equal Q12's table verbatim.

**Delta since the last full review.** I rebuilt X432 (H plus the 432 records) with the same script. It is
byte-identical to `rv-delta3`'s X. X differs from X432 at exactly 37 lines in 15 files: 28 chapter or paper lines and 9
FULL lines. Every adjudicated correction text of `adjudication-4620565c/` occurs exactly once in X, and every replaced
phrase occurs 0 times (inline check, 26 assertions).

Line numbers below are at X.

## Verdict: FAIL (one minor concrete defect; PASS-WITH-NOTES if the owner rules it out of scope)

The 39 records and 5 re-cuts added since the last full delta review are faithful, correct and minimal. Each fixes its
stated defect, strengthens no claim, changes nothing unrelated and passes the §A.32/§A.33 register. The three known
positions hold: ħ and the 1/4 are conditional on H-count, the E3 bound is A1-independent, and D402 takes option (a).
Every earlier finding is resolved in X. The deferred items are byte-unchanged, and none has become a defect.

The verdict is FAIL because the omission sweep (criterion 4) finds one further site where X states an A1-dependent
result without the condition the rule requires. No record reaches it:

- **F1. `papers/Substratum.md:48`, sentences 3–4.** The sentences "The Bekenstein-Hawking entropy is the storage
  capacity of the partition boundary. The action scale ℏ is the conversion factor between storage geometry and
  read-write statistics." have no condition. The first sentence of the same line now carries "Under H-count [GR §2]
  and conditional on the coupling step …" (D463). The book's parallel passage (ch02:24) conditions both statements.

F1 is the class of adjudicated site F (ch02:200/216) and of Q2 finding 2. A correction would be a new record, so it
needs an owner decision. An earlier reviewer recorded this line as note N6 in `scientific-delta-final-4620565c.md`. No
owner decision has ruled on it, and the reasons for reclassifying it are given below.

## Criterion 1: statuses under the owner's rule

None of the 44 new or re-cut records touches a status anchor. All the quotes below are on lines byte-identical between
X432 and X, and I re-read them at X.

| Result | Rule outcome | At X | Holds |
|---|---|---|---|
| ħ = c³ε²/(4Gσ) | dependence established → conditional (H-count) | GR:88 "requires H-count, including finiteness of the total system and the conserved energy shell (§2.3), H-slope …"; GR:627 §8.5(b) "If, in addition, H-count holds for the hidden sector …"; SM:1394 (D403) "conditional on H-count, which includes finiteness of the total system and a conserved energy shell, and on H-slope …"; appA:117 (D438) and Structure:467 (D440) carry the six §8.5(b) antecedents | yes, except F1 (Sub:48 s4) |
| Bekenstein–Hawking 1/4 | conditional, same premises | GR:88 (heading "Status of ħ and the 1/4"); Structure:467 "and the area-law coefficient, conditional on H-count, …"; glossary:15 "(conditional on H-slope and the further conditions of [GR §8.5(b)])"; ch02:110/120 "fixed by the horizon calibration under the conditions Chapter 7 names"; ch09:48 "conditional on H-count and the horizon conditions" | yes, except F1 (Sub:48 s3) |
| E3 bound | A1-independent | Sub:268 "*(i) The bound.* E3, read as a Hilbert-space dimension cutoff, bounds the observationally relevant space …" (unedited); Sub:216 "E3 does not establish finiteness of $S$"; appC:108 "does not establish finiteness of the whole of $S$ … make no claim about the whole of $S$". ch14:144 (D441) conditions only the *derived* bound | yes |
| D402 | option (a) | `old` sha256 `8d53771e…`; `new` sha256 `ac5a1b85…` (O-13's bytes). "hold for every bijection satisfying the assumptions" occurs 0 times in SM at X. SM:1394 reads "it is not established whether the entries require finiteness of the substratum" | yes |
| SM/Juno structural entries | no dependence found → independence not established | SM:1394/1400/1402/1406 and Juno:243/244 carry the "not established" clause; no "every bijection" in SM or Juno at X | yes |
| P vs NP structural silence (Q8–Q12) | dependence established → conditional; general silence unconditional | Computation:17 "the framework is silent, and for a finite substratum *structurally silent*"; :178, :180, :204, :206, :218, :226 and :278, ch14:184/188/206 and README:82 all carry "for a finite substratum" on the structural claim; general silence (:160, :176, ch14:174/182/190) carries no condition | yes |

## Criterion 2: earlier findings in X

**Original findings 1–3.** All three are resolved.
- **1.** No "every bijection" remains in SM or Juno. The D413–D419 and D427 clauses are present (SM:1394 quoted above).
- **2.** Sub:22, ch02:190, glossary:15 and glossary:73, each with its FULL mirror, carry "[GR §8.5(b)]".
- **3.** ch18:40 reads "the reversible dynamics of a finite substratum, which is recurrent (§18.7)". The D251 `new`
  sha256 is `08e0c18f…`.

All of these lines are byte-identical to X432.

**Findings A–C.** All three are resolved and the lines are unchanged since X432.
- A: appA:117.
- B: Structure:467.
- C: ch14:144, quoted above.

**F1 and F2 of `scientific-delta-final-4620565c`.** Both are resolved.
- F1: Main:226 reads "**Continuous spectra and finite configuration spaces.**" (D443). "finite-substratum commitment"
  occurs 0 times in Main.
- F2: ch02:216 = FULL:848 reads "…equivariant condensate gives, under H-count, the Bekenstein-Hawking entropy as the
  boundary mode count." (D444/D445).

**Adjudicated sites B–F.**
- **B (D070):** Structure:331 reads "they must satisfy the same A2–A6 that OI's reconstruction requires". This
  agrees with Theorem 24(iii) (Sub:257, "a classical factor $A$ of any cardinality").
- **C (D243):** GR:673 reads "weaker than the conditions of the finite OI class (finiteness and A2–A6)".
- **D (D202/D203):** appC:106 = FULL:6265 reads "a choice of representative, defined for a finite system only".
- **E:** the same as F1 above.
- **F:** ch02:200 and ch02:216 and both FULL mirrors read "under H-count".

**The 14 upheld entries of `review-s1-list.md`.** Each correction text is present once at X, and each replaced phrase
occurs 0 times:

| Entry | Site | Record(s) |
|---|---|---|
| 1 | ch03:212 | D448/D449 |
| 2 | ch03:88 | D450/D451 |
| 3 | ch09:300 | D452/D453 |
| 4 | ch14:188 | D454/D455 |
| 5 | Complexity:314 | D456 |
| 7 | Computation:278 | D457 |
| 8 | Main:226 | D443 |
| 9 | Methodology:529 | D458 |
| 10 | SM:1550 | D459 |
| 11 | Structure:473 | D460 |
| 12 | Structure:742 | D461 |
| 13 | Sub:28 | D462 |
| 14 | Sub:48 | D463 |

Structure:377 is D464. Entry 6 was ruled and covered, as below.

**Computation:17, ruling (c).** D465 is byte-equal to the ruling's `new` and to Q8's quotation. The three companions
D466–D468 are at Computation:180, ch14:184 and FULL:3788. Silence stays without condition. The structural claim and
its reason are scoped. "cannot principled-ly supply" survives verbatim, which is #1639's point, deferred.

**The Q10 sites.** All are covered:
- ch14:206 = FULL:3810 (D469/D470);
- README:82 (D471);
- the ch14:184 opening sentence and its FULL mirror (D472/D473).

**The Q11 sites.** All are covered:
- N1, Computation:226 (D474);
- N2, the D457 re-cut at :278;
- N3, Computation:206 (D475) and :204 (D476);
- the preceding ch14:184 sentence (D477/D478).

**R1.** D479 (Computation:218), D480 (ch14:188) and D481 (FULL:3792) are byte-equal to Q12's table, and each `old`
occurs 0 times at X.

## Criterion 3: records added or re-cut since the last full delta review

I read each record's `old` and `new` in full and each X line in its paragraph. Word diffs are in
`SP/rv-delta4/newrecs.txt`.

| Record(s) | Defect fixed? | Stronger claim? | Unrelated change? |
|---|---|---|---|
| D070 re-cut (Structure:331) | yes. Finiteness is no longer a membership condition for $[(S,\varphi)]/\mathcal G_{\rm sub}$. Against H, the change is only "A1–A6" → "A2–A6" | no. The conclusion rests on A2/A5 failing | no |
| D243 re-cut (GR:673) | yes. Finiteness is attributed to the finite OI class (cf. Structure:351/:359) | no | no. Only "OI's full structural" → "the … of the finite OI class" against the 432-record `new` |
| D202/D203 re-cut (appC:106 + FULL) | yes. It adds Main:62's own qualifier | no | no. One clause is added. The two files are identical |
| D443 (Main:226) | yes | no | no. The heading only. Main stays upstream-independent; nothing downstream is cited |
| D444–D447 (ch02:216/200 + FULL) | yes, the finiteness route. "under H-count" names one of §8.5(b)'s six antecedents; the owner ruled Q8 N1 "leave as adjudicated" | no. Strictly weaker | no |
| D448/D449 (ch03:212), D459 (SM:1550), D463 (Sub:48 s1) | yes. Total capacity is finite only under H-count, and GR §6.3's coupling-step condition is added | no | no |
| D450–D453 (ch03:88, ch09:300), D456 (Complexity:314), D458 (Methodology:529), D464 (Structure:377) | yes. One word "finite" is removed where finiteness was attributed to OI or its substrate. No argument in those passages uses finiteness (ch03:88 rests on A2/A5; Complexity §6.2 needs a set; Methodology §23 concerns differentiable structure; the exclusions at Structure:377 rest on A2/A5) | no. Removing an attribution asserts nothing about infinite systems beyond Theorem 24(iii) | no |
| D454/D455 (ch14:188), D460 (Structure:473), D461 (Structure:742), D462 (Sub:28) | yes. Each scopes finiteness to a finite substratum or the finite OI class | no | no. D460's and D461's "finite … finite" redundancy is noted at N7 |
| D465–D468 (Computation:17, :180; ch14:184 + FULL) | yes, ruling (c) | no. General silence keeps its support from §5.2–5.3 | no |
| D469–D478, D457 re-cut | yes (Q10/Q11). The premise sentence and the conclusion sentence carry the same condition. General silence is never conditioned | no. "cannot deliver" and "negative result" keep their strength (S2 deferred) | no. Each inserts the condition only, plus letter case at sentence starts. D457's `new` keeps the Q7 bullet byte for byte |
| D479–D481 (Computation:218, ch14:188 + FULL) | yes (R1). The proposition is now scoped as at :204 | no | no. These are Q12's exact bytes |

**Register.** I scanned the added words of all 44 records for:
- mid-sentence capitals of four or more letters, outside the acronym whitelist;
- the history family ("now settled", "no longer", "formerly", "current form", …);
- the meta-commentary and reader-instruction family.

There were 0 hits. "should not be read as foreclosing" at Computation:226 and ch14:206 is text from H, outside the
inserted bytes.

**Metadata.**
- D457's `reason` keeps the Q7 ground beside the Q11 re-cut, and `revised` records both (Q12 nit N4 met).
- D070's and D243's reasons carry their Q7 grounds (Q7 review nit N3 met). D070 keeps row X-46, disposition F.

## Criterion 4: omissions, corpus-wide in X

Method: I read meaning in context. The regex families below were filters only, run over all 45 non-FULL `.md` files
under `papers/` and `book/`. FULL is covered by parity (criterion 5). Scripts are in `SP/rv-delta4/scripts/`.

- **(a) Finiteness as a premise or as the substratum's property** (`fin.py`: definite and attributive "finite" forms,
  "finiteness of S/the total", "finite construction/system/capacity", and others). There were 263 hits. 178 lack a scope
  token in the same sentence, and I read all of them.
  - Each attributes finiteness to a stated representative, model, theorem or class. Examples: Main:14's class D;
    Theorem 23 (ch02:118, Sub:216 "Theorem 23 retains its stated finite-substratum hypothesis"); "fixed finite
    reversible representative"; Main:772's theorem scope "uses … finiteness of $S$".
  - Other hits are the adjudicated not-defect lines (s1 entries 15–26).
  - None states finiteness as an OI premise or as a property of S without scope.
  - Residues are notes N1–N3 below.
- **(b) "every/any bijection/substratum"** (51 hits, all read).
  - The universality statements carry their conditions. Structure:180/184 "holds for every substratum satisfying S1–S4
    of [GR §8.5], conditional on H-slope, the further conditions of [GR §8.5(b)] …"; ch09:88; GR:635.
  - The "fails for every bijection" lines are negative results in a stated finite counting setting (GR:603–827).
  - "holds by reversibility in every bijective realization" (Main:18 and others) needs no finiteness.
  - There is no overclaim.
- **(c) ħ, the 1/4 and the entropy bound without their conditions** (`calib.py`). 229 sentences had a key term and no
  condition token; I read all of them. Most are derivation steps inside conditioned sections, display equations,
  titles or bibliography. A separate pass covered "boundary(-mode) count", "storage capacity" and "compression ratio".
  The results:
  - **F1, Sub:48 s3–s4 (defect).** See below.
  - **ch02:120 and ch07:193/195** ("the apparent $10^{122}$ discrepancy is the compression ratio Chapter 7 develops";
    "on the framework's reading"). Chapter 7's ratio is $\rho_{\rm QFT}/\rho_{\rm cl}\sim S_{\rm dS}$, which appA:117
    calls "a dimensional identity for any Planck-cutoff theory". It does not need total finiteness, unlike the
    total-capacity sentences that D448/D459/D463 condition. Not A1. ch02:120 also sits inside the
    finite-substratum theorem paragraph.
  - **Sub:393** "the classical horizon thermodynamics … the entropy, and the temperature determined by the partition
    geometry". This is $T_{\rm cl}$ from the supplied first law and mode count (GR:615). Its identification with the
    hidden-sector shell temperature is the step that needs H-count (GR:336), and this line does not make it. Not a
    defect.
  - **Structure:497** table cell: "$A/4$ conditional on H-slope and the further conditions of [GR §8.5(b)]" covers the
    $A/4$ of both items. This cell was in the H-slope classification. Not a defect.
- **(d) Structural silence beyond a finite substratum.** I searched P vs NP, "cannot deliver", "not derivable", "do not
  bridge", "appear achievable", "structural(ly) silen*", "silence is structural", "axiom type", "bridging", "stance"
  and "within reach" across all files, and read every complexity-bearing hit in context.
  - With D479–D481, every structural-silence assertion in Computation, ch14 and README is scoped in its own sentence
    or by an immediately governing scoped sentence. The headings Computation:174 and ch14:184's lead are scoped by
    reference, as Q10 ruled.
  - Computation:182 is governed by its paragraph's opening "A finite substratum —".
  - The counterfactuals at Computation:180 and ch14:184 ("would require axioms of a different type") are governed by
    the scoped conclusions they follow.
  - Residue: note N4.

### F1. `papers/Substratum.md:48`, sentences 3–4 (concrete scientific defect, minor; a new record needs an owner decision)

X, and H for these two sentences:

> Under H-count [GR §2] and conditional on the coupling step of [GR §6.2], the $10^{122}$ CC discrepancy is the
> compression ratio between total storage and readable storage. The dark sector is the gravitational effect of the
> unreadable storage. **The Bekenstein-Hawking entropy is the storage capacity of the partition boundary. The action
> scale ℏ is the conversion factor between storage geometry and read-write statistics.**

**Why it is A1-dependent.**
- The storage capacity of the partition boundary is $\sigma N_{\rm modes}=\sigma A/\epsilon^2$. It equals the
  Bekenstein–Hawking $A/(4l_p^2)$ only if $\epsilon=2\sqrt\sigma\,l_p$. That is (C2′) of GR §8.5(b), which holds only
  under H-count, whose content includes "the total system is finite" (GR:58, GR:88).
- "ħ is the conversion factor" is the gap equation $\hbar=\tau_K/\beta_E$. GR:82 states it as "the conversion between
  an inverse-energy temperature obtained classically under H-count and an inverse-time KMS period".
- So both sentences state results whose dependence on finiteness is established. At H that finiteness was posit A1. At
  X it enters only through H-count, which these sentences do not name. Under the owner's rule they must be
  conditional.

**Why this is a defect and not the interpretive note N6 of the earlier review.**
1. **The book states the same dictionary with conditions.** ch02:24 = FULL reads "Under the Chapter 7 boundary-mode
   count, the boundary entropy is the number of modes crossing $\partial V$ times the entropy $\sigma$ of one mode.
   With the stated calibration conditions, $\hbar$ relates the boundary geometry to the unitary group's parameter.
   These conditional relations motivate the interpretation." The paper version is therefore stronger than its §A.25
   counterpart.
2. **The adjudication's test rejects the "synthesis sentence" defence.** Under it, ch02:216 ("gives the
   Bekenstein-Hawking entropy as the boundary mode count") and ch02:200 were ruled DEFECT, although each has a
   conditioned sibling nearby. Sub:48 s3 states the same identification.
3. **The correction unit has already treated this paragraph as within scope.** D463 conditions sentence 1 of the same
   line, so the dictionary is not exempt. Leaving sentences 3–4 bare makes the line internally asymmetric: the same
   storage dictionary is conditioned for the CC entry and bare for the B-H and ħ entries.
4. **Sub:26's governing sentence does not cover it.** That sentence ("The comparison has the respective conditions
   of … the gravitational model") is in §1, two sections away. The adjudicator did not accept such a governing
   sentence for ch02:200.

**Most favourable reading, rejected.** "Is the storage capacity" could be read as an interpretive gloss ("is to be read
as"), not as the quantitative identity. But the sentence uses the technical name of $A/(4l_p^2)$ and asserts identity.
Its book mirror deliberately avoided that assertion.

**Origin.** The sentences were present and unconditioned at H, and no record reaches them. D463's splice ends at
character 18813. These sentences occupy 18885–19062 at H. The `old` below occurs exactly once at H and overlaps no
splice.

**One possible correction**, for owner authorization only. Its wording follows the D438/D440 condition set:

> old: `The Bekenstein-Hawking entropy is the storage capacity of the partition boundary. The action scale ℏ is the conversion factor between storage geometry and read-write statistics.`
>
> new: `Under the conditions of the horizon calibration ([GR §8.5(b)]), the Bekenstein-Hawking entropy is the storage capacity of the partition boundary and the action scale ℏ is the conversion factor between storage geometry and read-write statistics.`

There is no FULL mirror, because Substratum is a paper. ch02:24 already conforms.

### Notes from the sweep (no edit implied)

- **N1. Sub:233 display (D028, a P record).**
  - The display reads "Observed local lattice/gauge data (E1–E7) + Finite substratum, structural assumptions (A2–A6)
    ⟷ $[(S,\varphi)]_{\rm loc}/\mathcal G_{\rm sub}$", introduced as a "bidirectional correspondence".
  - Read as a membership statement, right to left, it would put finiteness on every member of a class that Theorem
    24(iii) and Sub:191 ("deep-sector enlargement lie in $\mathcal G_{\rm sub}$") enlarge by factors of any
    cardinality. That is site B's family.
  - Read as "under the premises (finite substratum, A2–A6), the data and the local residue class determine each
    other", it is Theorem 23's scope, as D028's reason states ("Range rewrite with the theorem's scope").
  - I take the premise reading: the left side lists the theorem's inputs, and the line is unchanged in substance from
    H, where A1 sat in the same slot. Borderline. The general §A.34 point, that each direction of the ⟷ needs its own
    witness, predates the retirement and is not A1.
- **N2. "OI's structural class", deferred N2: one site to add.** Structure:21 ("OI's specific structural class of
  finite deterministic bijection systems") and Structure:86 ("finite substrata satisfying A2-A6") are unchanged.
  Structure:377 (D464) is now cardinality-neutral, so the §A.25 gap the owner deferred is now visible between :21/:86
  and :377. Its book counterpart **ch03:34 = FULL** ("within OI's specific structural class — finite substrata
  satisfying A2–A6") is not among the three sites Q8 named. The deferred Issue should list it. This is not a new
  defect class.
- **N3. appB:40** "The finite substratum carries no nontrivial continuous permutation family". This is carried from N7
  of the earlier review. It is a hypothesis of the B.2 construction; Main:270's counterpart says "on a finite
  representative". This is §A.25 wording.
- **N4. ch14:188, closing.** "The framework's stance is that BQP characterization is the legitimate physics-principled
  result within reach of physical-substrate axioms …; the framework declines to attempt it, on grounds that the
  candidates available appear question-begging."
  - "Within reach" implies that P vs NP is out of reach. It is stated as a stance, and its stated ground is the
    candidate-axiom analysis, which uses no finiteness.
  - This is the S2 strength point (#1639 family), not A1. Computation:220 has the milder counterpart ("uses the
    explicit model's scalability and control hypotheses").
  - It should be quoted in the S2 Issue.
- **N5. Computation:204, :218 and ch14:188 (Q12 wording, owner-authorized verbatim).** "Aaronson posits … because,
  for a finite substratum, the latter cannot deliver it" now gives an OI-conditional reason for Aaronson's choice. The
  combined review noted this at :204 as inherited from H. It is grammatical and correct as OI's assessment. Note only.
- **N6. ch02:200/216 "under H-count".** This names one of the six §8.5(b) antecedents. The owner ruled under Q8 ("N1
  leave as adjudicated"). Recorded for completeness.
- **N7. D460/D461.**
  - D460: "finite-but-large set of substratum modes on a finite substratum".
  - D461: "In the finite OI class, OI's substratum is a finite deterministic bijection".
  - Each repeats "finite". This is correct, a stylistic redundancy only, and not a §A.33 label restatement.
- **N8. ch07:82** "the structural commitment $\hbar = c^3\epsilon^2/(4G\sigma)$". The phrase predates the retirement.
  The relation is conditioned in its section (ch07:42 "Under H-count the total system is finite"). Calling it a
  "commitment" is loose, but it does not state finiteness.

## Criterion 5: §A.25 consistency

- **Chapter ↔ FULL.** Every changed line of every chapter, X against H, occurs verbatim in FULL at X. All 88 changed
  FULL lines occur verbatim in some chapter at X. The only exceptions are the two `book/README.md` lines (82 and the
  appendix-c entry), and README has no FULL mirror, as at H.
- **Mirror records.** D445, D447, D449, D451, D453, D455, D468, D470, D473, D478 and D481 carry their chapter records'
  bytes.
- **Computation ↔ ch14 ↔ README.** Structural silence is scoped identically at the paired sites:
  - Computation:178/180 ↔ ch14:184;
  - Computation:218 ↔ ch14:188;
  - Computation:226 ↔ ch14:206;
  - Computation:17 ↔ README:82.

  General silence is unconditioned in both. The "cannot deliver" proposition is scoped at all three sites, :204, :218
  and ch14:188, so R1's asymmetry is gone.
- **Calibration statements.** Across GR, SM, Sub, Structure, appA, ch02, ch04, ch06, ch07, ch09, ch14, appC and the
  glossary, they resolve to H-count directly or through GR:627. The exception is F1: Sub:48 against ch02:24.
- **The G_sub class.** Structure:331 (D070), Structure:377 (D464) and ch03:88 (D450) agree with Theorem 24(iii).
  Structure:21/:86 and ch03:34 remain as deferred N2 (note N2).
- **Main.** D443 is internal to Main and depends on nothing downstream.

## Criterion 6: deferred items unchanged and non-blocking

I compared each line by hash at H, X432 and X.

| Item | Site | H = X432 = X? | Has it become a defect? |
|---|---|---|---|
| owner-ruled note | SM:1582 | yes | no. "a bijection" is not a universality claim, and SM:1394 records the open finiteness question |
| owner-ruled note | appA:102 | yes | no. §8.5 is cited, and H-count is named for the calibration at appA:117 |
| owner-ruled note | Methodology:339 | yes | no. Its premise sentence carries H-count |
| owner-ruled note | Methodology:507 | yes | no |
| owner-ruled note | ch19:212 | yes | no. It narrows a class rather than stating a result |
| S1 | Computation:182 ("Methodology §17 in its sharpened form") | yes | no. It is an A1-independent citation defect, and the paragraph is finite-governed |
| S2 | "cannot deliver it" at Computation:204, :218 and ch14:188 (+FULL); "negative result" at :226 | strength unchanged. The lines changed only by inserting the condition (D476, D479, D480/D481, D474) | no. It is A1-independent. Add N4 (ch14:188 "within reach") to its Issue |
| S3 | Computation:160, ch14:174, FULL:3778 ("commitments do not entail either …") | yes | no |
| N2 "OI's structural class" | Structure:21, :86 (= X432), :377 (D464, Q7-authorized) | :21 and :86 unchanged since X432 | no new defect class. ch03:34 should join the Issue (note N2) |
| #1639 | Computation:17 "cannot principled-ly supply" | the phrase occurs verbatim, once; D465's span ends before it | no. #1639 is open ("Computation: the abstract's P vs NP methodological claim is stronger than the body") |

None of these items is read by a mechanical check of §32.6, and none blocks G2.

## Findings, classified

| Id | Site (X) | Class |
|---|---|---|
| F1 | Sub:48 s3–s4: B-H entropy as boundary storage capacity, and ħ as conversion factor, both without condition | **concrete scientific defect (minor, class of site F / Q2 finding 2); a new record needs an owner decision.** If the owner rules it out of scope, the verdict becomes PASS-WITH-NOTES |
| N1 | Sub:233 bidirectional display with "Finite substratum" (D028) | note (borderline; premise reading accepted) |
| N2 | ch03:34 = FULL, book counterpart of Structure:86, missing from the deferred N2 list | note (for the deferred Issue) |
| N3 | appB:40 "The finite substratum" | note (§A.25 wording, carried) |
| N4 | ch14:188 "within reach of physical-substrate axioms" stance | note (S2 family, for its Issue) |
| N5 | OI-conditional reason in Aaronson clauses (Q12 verbatim) | note |
| N6 | "under H-count" at ch02:200/216 | note (owner-ruled Q8 N1) |
| N7 | D460/D461 repeat "finite" | note (style) |
| N8 | ch07:82 "structural commitment ħ = …" | note (pre-existing) |

## Limits

- This is a paper review. I ran no checker, build, Lean or CI run. X is my reconstruction from the pinned `edits.json`,
  not a designated commit.
- P's earlier splices, unchanged since X432, were re-read only where a criterion or a sweep hit led to them. They are
  byte-identical to the material the earlier full reviews read, which I verified by rebuilding X432.
- The regex families are filters. I read every residual hit in context, but a paraphrase outside every family could
  carry the same defect.

## Scripts (workspace; they read git objects only)

All are in `SP/rv-delta4/scripts/`:
- `build_x.py` rebuilds X (and X432) and checks uniqueness and overlap;
- `fin.py` is the finiteness-premise filter;
- `calib.py` is the calibration-without-condition filter.

The provenance, adjudication-text, mirror-parity and register checks ran inline. Their outputs are summarized above,
and their inputs are in `SP/rv-delta4/src/` and `SP/rv-delta4/prev/`.

`SP` = `<workspace>/`.
