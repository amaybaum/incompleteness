# §32.3 item 2 (ii), strengthened: non-author classification of the final candidate

Reviewer: independent, non-author, read-only classifier. Date: 2026-11-29. I pushed, committed and posted nothing, made no clone and deleted nothing. Every repository read used `git -C <repository clone> show <commit>:<path>`.

**Verdict: FAIL.** One retirement defect: one distinct text, at two lines (`book/ch06-matter-content.md:62` and its FULL twin, line 1575). Every other line in scope is classified as one of the four kinds. All 14 upheld adjudication entries are now inside splices and correctly scoped. All 12 rejected entries still hold in X.

## Binding

| Object | Value |
|---|---|
| Candidate | `47ab8c0d54b8b6cc23f74784da4ffade2d9b8b28` (`research/a1exit-amendment-prep-20261128`), `verification/audits/foundations/a1exit-amendment-prep-20261128/g1/` |
| `edits.json` | 471 records, sha256 `6057bcd8bd4c4bdfc0933c793466d802899e33eb97563364be2df1a167ca4701` (verified); `drafting_base` = H |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| X | H with all 471 records applied once, in order. Each record's `old` was unique at the moment it was applied. All 471 used `old`, none `old_step2`. Script: `build_x.py`. Splice line spans in X are in `work/splices_X.json`. |
| Requirement | `g1/S32-PROPOSED.md` at the candidate, §32.3 item 2 (ii) (lines 601–608) |
| Prior work, for comparison only | `tools/a1-evidence-reviews-20261128` at `211436ab342ca01520698e5c802bde6db25da07a`: `d4-blinded-test-4620565c/`, `adjudication-4620565c/review-s1-list.md` and `review.md`, `sitemap-classification-a65793a0/` |

**Scope.** All `papers/*.md` and `book/*.md` files at X, including `book/The-Incompleteness-of-Observation-FULL.md` and `book/README.md`. I also covered the root `README.md`. Only lines outside every splice of X count. A splice is the X line span of a record's `new` text; a pure deletion counts as the line holding its insertion point.

## Method

The owner's instruction was to assess meaning in context, so the keyword nets below only gather candidates. Every classification was made by reading the text.

1. **Net 1 (broad lexical).** Any line matching any of these:
   - finite / finitely / finiteness;
   - recurrence, Poincaré, periodic, torus, eventual image or return, exact return, "returns to its", orbit of period;
   - |S|, cardinality, counting measure or probability, uniform prior/measure/distribution/law, maximal-entropy, measure selection;
   - `\bA1\b`, posit (ii), item (ii), total or totally finite;
   - 10^1xx, 2^N, Bekenstein, holographic bound, information content, bits of, number of configurations/states/sites, finitely many, countable, pigeonhole, injective/surjective, bounded number/size/carrier, N < ∞, thermodynamic limit, classical-dimension, carrier.
2. **Net 2 (implicit wordings).** capacity, storage, 10^122, information content, lossless, bounded, limited extent, whole/entire universe, total configuration/state, closed universe, fixed size, cannot exceed, at most 2…, lookup table, every orbit, order of φ, φ^N =, lcm, Landau, full/total information or content.
3. **Result of nets 1–2.** 1,948 lines outside splices, which reduce to 1,355 distinct texts. Every FULL line in the net has a byte-identical chapter twin; there are no FULL-only texts.
4. **Triage by object.** 977 texts have a candidate object near the hit (S, substratum, universe, world, total, hidden or deep sector, bijection, representative, model, OI, framework, construction, lattice, class, recurrence, posit, storage, and so on). I read each of them in KWIC windows of 60–80 characters. The other 378 texts I read in 45-character windows. Each got a recorded decision, and the non-default ones are in `dec.txt` and `dec_skim.txt`.
5. **Full-context reading.** 40 texts could not be settled from the KWIC window. I read each in full, with its neighbouring lines and the theorem, section or heading it depends on (`dec_chk.txt`).
6. **Net 3 (premise and implicit-use wordings not caught above).** repeat, cycle(s), orbit(s), permutation of, order of φ, size of the universe/world, state count, limited extent, e^{10…}, whole/entire world, total system, all of S, eventually returns, closed system. This gave 95 more distinct texts, all read. Two were added to the list: ch02:38 ("a closed permutation that cycles through its states") and Intro:95.
7. **Net 4 (results whose support needs finiteness, worded without "finite").** I swept every statement of the reciprocity / detailed-balance result, which needs the counting prior on a finite C_H (SM Theorem 19). This added ch02:106, ch06:297, ch19:335, Substratum:116 and ch18:206, with their FULL twins. The same sweep found the defect at ch06:62.
8. **Criterion-5 map.** I took the extended pattern set exactly from the candidate tree: P0 core and paraphrase patterns (`a1-scope-phase0-20261120/sites.json`) plus `ledger_check.EXTENDED_PATTERNS` X1–X5 (LEDGER.md:371). Every hit line at X outside every splice was mapped to its classification. All 382 such lines are in my records.

**Boundary rule.** A line that cites a result without naming finiteness is taken to inherit the scope its cited theorem states. Examples are "the reconstruction derives …" and "Lemma 3 selects …". This follows Main:738: results that use a finite representative "carry that finite scope where they are stated". Lines that state finiteness, or use it in their own argument, were classified on their own text.

**Test applied.** I used the adjudication's test, re-derived from Main:46, Main:62, ch02:18 and Main:738 at X.
- **Acceptable:** finiteness attributed to a specified result, model, construction, class or representative whose stated hypothesis is finite. This includes Theorem 23, class D (Main:14), Main Lemma 3, the GR App. A system B∪R, and H-count. Hypotheticals, conditionals and questions are also acceptable.
- **Defect:** finiteness attributed to OI, its axioms or its substratum as such, or a result stated without condition when its support needs finiteness.

## Counts (lines outside every splice of X)

**List required by the strengthened clause:** lines on which a sentence states or uses finiteness of the substratum, the universe, S or the total configuration space. These are listed generously: lines whose finiteness concerns a finite law, realization or model are also listed, as finite-scoped.

| Kind | Lines | Distinct texts |
|---|---|---|
| finite-scoped | 497 | 367 |
| scoped by reference | 89 | 67 |
| open | 9 | 6 |
| interrogative | 4 | 2 |
| **DEFECT** | **2** | **1** |
| Excluded after reading | 1,339 | — |

The excluded lines carry no statement of finiteness of S, the substratum, the universe or the total configuration space. They concern:
- the observer's finite resolution, alphabets and horizons;
- boundary or horizon mode counts;
- operational finite carriers;
- capacity (C3) and engineered or biological capacity;
- the periodic table;
- finite-lattice numerics;
- literature.

**Extended criterion-5 hits at X that no edit covers:** 382 lines.

| Classification | Lines |
|---|---|
| finite-scoped | 319 |
| scoped by reference | 52 |
| lexical false positive (see note N1) | 11 |

The 11 false positives:
- the anomaly condition "(A1)" at appendix-b:235 and :246 and their FULL twins (4 lines);
- the periodic lattice Z^d in the d ≠ 3 corollary and in the A4 class at ch05:73, ch05:77, SM:210 and FULL twins (5 lines);
- Methodology:106, the definition of bijectivity;
- Substratum:459 (note N2).

No line outside the splices carries an A1 pointer (core P1, P2 or P5) other than the anomaly "(A1)".

The named cases of item 2 (ii):
- **A new pointer site that no edit covers:** none.
- **A frozen-map site whose edit is gone:** ch19:212 and its FULL twin. At X they carry no pointer and no finiteness statement.
- **A J row read as independent of finiteness:** Main:182 ("without finiteness of the hidden sector"). It is conditional on (NR), so it is finite-scoped.

## DEFECT

**D-1. `book/ch06-matter-content.md:62` = FULL:1575.** The text is unchanged from H. It is a frozen-map site: row X-47, code `unit`, reason "B2: finite-L lattice numerics or the A·B extrapolation family". No record covers it.

Quoted sentences:
> "The correspondence is a bijection between two finite sets of hidden states, so the transition counts agree: $T_{ij} = T_{\theta j, \theta i}$ … Detailed balance is therefore not an emergent thermodynamic property requiring equilibration; it is a direct consequence of the substratum's bijection structure combined with T-invariance and spatial partitioning."

Why it is a defect:
- The line asserts that the hidden-state sets are finite.
- It concludes reciprocity and detailed balance for "the substratum", with no hypothesis.
- The result it renders is SM Theorem 19 (SM:641), whose hypothesis is "the hidden prior be the counting measure on a finite $\mathcal{C}_H$". The same chapter's overview (ch06:10) and SM:1520 and :1546 state it "under the counting hidden prior of a finite model".
- For an infinite S, the counting prior does not exist and the cardinality argument does not apply. The line therefore states, without condition, a result whose support needs finiteness, and it contradicts ch02:18 and Main:46.
- The ledger's X-47 reason covers only the numerics clause ("ring sizes L = 4, 6"). The finiteness premise was not mapped.

Pressure test:
- **Could ch06:10 scope it by reference?** ch06:10 is the chapter overview, about fifty lines earlier. §6.3 (ch06:50–66) names its "three structural inputs" at ch06:54 (T-invariance, the spatial partition, reciprocity), and no finite hypothesis appears among them. The closing sentence of ch06:62 generalizes explicitly to "the substratum's bijection structure". No reference reaches it.
- **Could "two finite sets" be read as finite-scoped?** The finiteness is asserted as fact, not taken as a hypothesis, and the conclusion is drawn for the substratum as such.
- **Is it only numerics?** The numerics clause is finite-L, but the defect is in the derivation and the conclusion, not the numerics.
- The defect holds.

Origin: pre-existing at H. Under A1 it read as the posited case. After the retirement it is unscoped. Its FULL mirror is byte-identical.

A minimal correction, in both files:
- replace "The correspondence is a bijection between two finite sets of hidden states" with "Under the counting hidden prior of a finite model, the correspondence is a bijection between two finite sets of hidden states";
- replace "it is a direct consequence of the substratum's bijection structure" with "it is, under that prior, a direct consequence of the substratum's bijection structure".

## Adjudication entries in X (`adjudication-4620565c/review-s1-list.md`)

**The 14 upheld entries are all now inside splices and correctly scoped.** I re-read each new text at X:

| # | Location | Record(s) | Wording at X |
|---|---|---|---|
| 1 | ch03:212 / FULL:1075 | D448 / D449 | "is, under H-count and conditional on the coupling step of Chapter 7, the cosmological constant discrepancy" |
| 2 | ch03:88 / FULL:951 | D450 / D451 | "OI's bounded-coupling, deterministic structure" |
| 3 | ch09:300 / FULL:2717 | D452 / D453 | "operates with a deterministic substratum" |
| 4 | ch14:188 / FULL:3792 | D454, D480 / D455, D481 | "finite at each moment for a finite substratum" |
| 5 | Complexity:314 | D456 | "(S, φ) is a set and a bijection" |
| 6 | Computation:17 | D465 | "for a finite substratum, the silence … physical-substrate axioms about finite structures …" |
| 7 | Computation:278 | D457 | "bridging physical-substrate axioms …" |
| 8 | Main:226 | D005, D443 | "Continuous spectra and finite configuration spaces." |
| 9 | Methodology:529 | D458 | "the bijection alone does not supply it" |
| 10 | SM:1550 | D459 | "under H-count [GR §2] and conditional on the coupling step" |
| 11 | Structure:473 | D460 | "finite-but-large set of substratum modes on a finite substratum" |
| 12 | Structure:742 | D461 | "In the finite OI class, OI's substratum is a finite deterministic bijection" |
| 13 | Substratum:28 | D462 | "a lossless memory, of finite capacity when $S$ is finite" |
| 14 | Substratum:48 | D463 | "Under H-count [GR §2] and conditional on the coupling step of [GR §6.2]" |

Entry 6's body line, Computation:178, is outside any splice and already carries "For a finite substratum".

The adjudication's other sites are also in splices:
- **Sites A–E:** Structure:134 (D050), Structure:331 (D070, "the same A2–A6"), GR:673 (D243, "the conditions of the finite OI class"), appendix-c:106 and FULL:6265 (D202 and D203), and Main:226.
- **Site F:** ch02:200 (D446), ch02:216 (D444) and FULL:832 and :848, each now "under H-count".
- **Structure:377** (D464): "the class of deterministic bijection systems with bounded coupling …".

**The 12 rejected entries still hold.** All are outside every splice and unchanged from H. I re-derived each against X and classified it finite-scoped:

| # | Location | Reason it holds |
|---|---|---|
| 15 | appendix-c:206 / FULL:6365 | class D of Main:14 |
| 16 | ch00:69 / FULL:294 | D⇒Q_fb from class D |
| 17 | ch03:230 / FULL:1093 | D⇒Q_fb from class D |
| 18 | ch04:198 / FULL:1304 | Theorem 23 and H-count construction |
| 19 | ch09:314 / FULL:2731 | the D⇒Q_fb mechanism (borderline) |
| 20 | ch10:26 / FULL:2784 | Theorem 23's pair; the negative claim is true either way (borderline) |
| 21 | GR:709 | Theorem 23 and H-count |
| 22 | SM:1472 | SM:22's printed finite scope |
| 23 | SM:20 | Theorem 23's hypothesis, "Let $(S,\varphi)$ be a finite substratum" |
| 24 | Structure:108 | SM:22 scope (borderline) |
| 25 | Structure:45 | identical in content to Main:14 |
| 26 | Substratum:14 | Theorem 23 |

The quoted texts at X are unchanged from the adjudicated ones, and the anchors they rely on still hold at X: Main:14, Theorem 23 at Substratum:193, and SM:22.

## Borderline calls, pressure-tested (classified, not defects)

- **ch01:79 and ch01:87 (FULL:412, :420), scoped by reference.** "Lemma 3 … counting measure … for constructed realizations". The text omits "on a finite representative", but Main Lemma 3 (Main:56) and the book's own Lemma 3 at ch01:40 (spliced, D312 and D349; FULL:373, D313 and D350) carry it, and constructed realizations are finite.
- **ch02:34 and ch02:38 (FULL:666, :670), finite-scoped and scoped by reference.** "the exact OI model here has finite S"; "a closed permutation that cycles through its states". Both sit in §2.2 "The finite representative as a lossless memory", and ch02:34 itself says the holographic bound "does not establish total-carrier finiteness". The points made do not depend on finiteness.
- **Structure:1104 and Structure:1110, scoped by reference.** "The finite permutation …"; "The OI finite model …". Both refer to the finite reversible realization of [Main §3.4], which is finite by construction. The Methodology:529 ruling turned on an argument that did not use finiteness; these lines describe the permutation unitary, which does.
- **ch09:108, scoped by reference.** "Bijectivity … produces the recurrence structure (Chapter 18 §18.7)". §18.7 is scoped to a finite substratum, and ch09:106 states that finiteness is required for exact recurrence.
- **Methodology:166 and :253, scoped by reference.** "finite-carrier inputs in §4.4". §4.4 (Methodology:148) gives the finite-total-space case and the (REV) alternative. The summary omits (REV), but it is a pointer, not an assertion that S is finite.
- **ch04:94, ch09:100, Substratum:401, finite-scoped or open.** An indefinite "A finite bijection"; a hypothetical meta-framework ("perhaps"); "(S,φ) as a finite bijective model" for Main §4.6, whose scope (Main:772) uses finiteness of S.
- **The 10^122 family, excluded.** Lines that read the ratio as S_dS, the horizon Bekenstein-Hawking entropy, conditional on the coupling step:
  - GR:362 and :364;
  - ch07:12, :191 and :195;
  - ch09:256;
  - ch00:21;
  - preface:7;
  - Substratum:375.

  These carry no term for total or substratum content. The lines that do carry such a term (ch03:212, SM:1550, Substratum:48) are now in splices with "under H-count". If the owner reads "information-compression ratio of the trace-out from substratum to emergent description" (ch07:191) as requiring total content, these lines need the same H-count qualifier. I note that reading and do not adopt it, consistent with the adjudication.
- **ch01:49 ("the universe has finite age"), excluded.** It is about the observed age of the cosmos, not cardinality. The adjudication agrees.

## Notes

- **N1.** The first clause of item 2 (ii) asks that every criterion-5 hit be classified as one of four kinds. The 11 lexical false positives carry no finiteness content, so none of the four kinds fits them. I record them as false positives, as the a65793a0 map review and `RESIDUAL_ALLOW` (for "(A1)") did. None is a retirement defect, but a strict reading of the clause may want an owner ruling on this category.
- **N2.** Substratum:459, "a single cycle through all of S", is an illustrative counterexample. For countable S an infinite cycle exists, and the conclusion (conservation laws do not all follow from bijectivity) does not depend on finiteness, so it is not a defect. A clearer wording would be "a single orbit through all of S".
- **N3.** ch06:62 is a frozen-map site whose ledger reason (X-47, B2 numerics) does not capture its finiteness premise. This is a coverage gap of the map's classification, separate from the defect itself.
- **N4.** The prior blinded-test detector's list was for an earlier candidate and included planted sentences. None of its planted sentences is in X. Its real entries are the 26 adjudicated ones above.

## Files

All in `<workspace>/rv-2ii/`:
- `classification.json`: binding, counts, defects, the S-finiteness list (with each line's location, kind, reason, method and sentences), the criterion-5 map, and the excluded lines with reasons.
- `review.md`: this file; its sha256 is in `review.md.sha256`.
- Scripts: `build_x.py`, `net.py`, `kwic.py`, `triage.py`, `show.py`, `full.py`, `adj.py`, `build_cls.py`, `write_cls.py`.
- Decision files: `dec.txt`, `dec_skim.txt`, `dec_chk.txt`, `chk.txt`.
- Work files: `work/X/` (X), `work/splices_X.json`, `work/items.json`, `work/recs.json`.
- `progress.md`.
