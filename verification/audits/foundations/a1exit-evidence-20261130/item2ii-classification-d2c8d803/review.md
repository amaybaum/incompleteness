# §32.3 item 2 (ii): non-author classification of the final candidate

Reviewer: independent, non-author, read-only classifier. Date: 2026-11-29. I pushed, committed and posted nothing, made no clone and deleted nothing. Every repository read used `git -C <repository clone> show <commit>:<path>`.

**Verdict: FAIL.** I found one retirement defect, D-2. It is one text at two lines: `book/appendix-b-derivations.md:32` and its FULL twin, line 5713. Every other line in scope is classified as one of the four kinds. D-1 is resolved by D483 and D484. I uphold all eleven lexical false positives, two of them with wording notes.

## Binding

| Object | Value |
|---|---|
| Candidate | `d2c8d8037dffb6b779b5a25bedda59181fbe7571` on `research/a1exit-amendment-prep-20261128`, directory `verification/audits/foundations/a1exit-amendment-prep-20261128/g1/` |
| `edits.json` | 474 records; sha256 `ebb56097da3f91263dd6ce6fc6f7a5b071846594f8b0d6549b50852630308daa`, verified; `drafting_base` = H |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| X | H with all 474 records applied once, in order (`scripts/build_x.py`). Every `old` was unique at the moment it was applied, and none failed. 374 splices fall in the scanned `.md` files (`splices_X.json`). |
| Requirement | `g1/S32-PROPOSED.md` at the candidate, §32.3 item 2 (ii), read in full with the Q13 clarification (lines 634–650) and the wording-independent clause |
| Prior work, for comparison only | `tools/a1-evidence-reviews-20261128` at `5f9965ca`, `item2ii-classification-47ab8c0d/`. I made my own classification first and consulted the prior one only to compare. |

**Scope.**
- `papers/*.md` and `book/*.md`, including FULL and `book/README.md`.
- The root `README.md`.
- The four `.md` files under `papers/` subdirectories. They contain numerics only, so none of their lines is listed.
- Only lines outside every splice of X count.

## Method (the search, stated)

The owner asked for scientific meaning in context. The keyword nets below only gather candidates; every classification was made by reading the text.

1. **Criterion-5 scan.** This uses the extended pattern set exactly as the candidate defines it:
   - P0 core patterns P1–P8 and paraphrase patterns P1–P10, from `a1-scope-phase0-20261120/sites.json`;
   - `ledger_check.EXTENDED_PATTERNS` X1–X5.

   They run per line with Python `re` over `ledger_check.corpus_files()`. Result: **382 hit lines outside every splice** (130 more fall inside splices), which reduce to 274 distinct texts. No text occurs only in FULL. I read all 274 in 150-character KWIC windows.
2. **Nets 1–2 (broad lexical and implicit wordings).** These cover:
   - finite, finitely, recurren-, Poincaré, periodic/period, torus, exact return;
   - |S|, cardinality, counting or uniform prior/measure, maximal entropy;
   - A1, posit (ii), total finiteness, 10^1xx, 2^N, Bekenstein, holographic bound, information content, countable, injective/surjective;
   - capacity, storage, lossless, lookup table, lcm, Landau, φ^N;
   - whole/entire universe or world, total configuration/state/system, closed universe, repeat, cycles through, single cycle, orbit.

   Result: 1,531 further lines, 1,066 distinct texts. I triaged them by whether an object (S, substratum, universe, total system, hidden sector, bijection, model, representative) is near the hit, and read every text in 50–60-character windows.
3. **Net 3 (wordings that avoid "finite").** Terms such as bounded, limited, at most, returns, cycle, repeat, count, number of, whole, entire, all of S, size, extent, closed system, state space, enumerate and eventual, on lines that also name S, the substratum, the universe or world, the total system, or the deep or hidden sector. Result: 469 lines, 325 distinct texts, all read.
4. **Net 4 (results that need finiteness without saying so).** I read in full every reciprocity or detailed-balance statement outside the splices. That result needs the counting prior on a finite C_H (SM Theorem 19).
5. **Mirror check.** For each Main splice site, I looked for book lines that are token-similar to its text at H. This finds book twins of Main pointer rewrites that no edit covers. The only one is appendix-b:32, the twin of D006.
6. **Full-context reading.** About 50 lines were read in full, with their neighbours, headings and the theorems they cite.

**Test.**
- **Acceptable:** finiteness attributed to a stated finite model, representative, realization, carrier, class or hypothesis; hypotheticals, conditionals and questions.
- **Boundary rule:** a line that cites a result without naming finiteness inherits the scope the cited result states.
- **Own text:** lines that state finiteness themselves are classified on their own text.
- **Defect:** finiteness attributed to OI, its axioms or its substratum as such, or a result stated without condition whose support needs finiteness.

## Counts (lines outside every splice of X)

**Item 1: the S-finiteness list.** These are lines on which a sentence states or uses finiteness of the substratum, the universe, S or the total configuration space, whatever the wording. I listed generously: every criterion-5 hit except the lexical false positives, plus 128 lines found by nets 1–4.

| Kind | Lines | 
|---|---|
| finite-scoped | 449 |
| scoped by reference | 78 |
| open | 3 |
| interrogative | 4 |
| **DEFECT** | **2** |
| total | 536 (389 distinct texts) |

**Item 2: extended criterion-5 hits that no edit covers.** 382 lines, all listed and classified in `crit5_map`:

| Kind | Lines |
|---|---|
| finite-scoped | 330 |
| scoped by reference | 39 |
| lexical false positive | 11 |
| **DEFECT** | **2** (appendix-b:32 and FULL:5713) |

The named cases:
- **A new pointer site that no edit covers:** none. The only lines outside splices that match core P1, P2 or P5 are the anomaly label "(A1)".
- **A frozen-map site whose edit is gone:** ch19:212 and its FULL twin, FULL:5286 in X (FULL:5282 at H). D184 and D185 are withdrawn. Neither line carries a pointer or a finiteness statement.
- **A J row read as independent of finiteness:** Main:182. It derives P-indivisibility from "a non-permutation one-step witness and finiteness alone", or from (NR), which is assumed and not adopted. It is finite-scoped.

## D-1 (ch06:62 and its FULL mirror): resolved

- ch06:62 and FULL:1575 (1573 at H) lie inside the D483 and D484 splices.
- Each now reads "Under the counting hidden prior of a finite model, the correspondence is a bijection between two finite sets of hidden states …" and "it is, under that prior, a direct consequence of the substratum's bijection structure".
- The two lines are byte-identical at X.
- The wording matches the hypothesis of SM Theorem 19 (SM:641, D391), "the hidden prior be the counting measure on a finite C_H", and ch06:10.
- Net 4 found no other unconditioned statement of the result outside the splices. The remaining summaries cite SM §5 or Theorems 17–21 and are scoped by reference (note N5).

## DEFECT

**D-2. `book/appendix-b-derivations.md:32` = `FULL:5713`.** The text is unchanged from H and identical at the ledger pin. No record covers it. The frozen site map codes it `none` (P0 class FREE), while its Main twin is coded `ptr` X-01.

> "**Setup.** The finite configuration spaces $\mathcal{C}_V = \{x_1, \ldots, x_n\}$ (visible sector) and $\mathcal{C}_H = \{h_1, \ldots, h_m\}$ (hidden sector) embed into Hilbert spaces …"

Why it is a defect:
- The Setup states that C_V and C_H are finite, with no scope.
- The lines around it attribute that finite space to the substratum as such:
  - :30: "The framework's emergent quantum description is constructed from the substratum's deterministic bijection";
  - :34: "The substratum's deterministic bijection φ: C_V × C_H → C_V × C_H";
  - :48: "The observer's ignorance of the hidden sector corresponds to the maximally mixed state ρ_H = I_m/m";
  - :52, Theorem B.2.3: the Born-form identity for transition probabilities "derived from the substratum's bijection".
- The uniform prior I_m/m and the Born-form identity under it need a finite C_H.
- This passage is the book twin of Main §3.2's Setup (Main:270). At H that Setup read "C_H under the total-finiteness posit, §1.2, §4.5". The plan rewrites it (D006) to "C_H on a finite representative, §1.2". Main:284 states the prior as "the default hidden prior of a constructed realization (Lemma 3)".
- The book twin got neither scope. With A1 retired, its finite C_H rests on nothing, and it contradicts ch02:18 ("No restriction is imposed on its cardinality").

Pressure test:
- **Is "Setup." a hypothesis that scopes itself?**
  - *For:* a Setup paragraph normally fixes hypotheses, and every result in §B.2 is then for finite spaces.
  - *Against:* the Setup does not read "Let …" or "on a finite representative". It is the twin of a Main Setup whose finiteness of C_H was carried at H by the posit pointer, which the plan itself judged in need of a rewrite (D006). And the lines that follow name the object "the substratum's" bijection and "the observer's" hidden sector, not a finite representative.
  - On its own text the line attributes a finite configuration space to the substratum. This reading prevails.
- **Does the Main-text reference (appendix-b:28, "Chapter 1 §1.6") scope it?**
  - ch01:161 does say "A finite reversible realization lifts to a permutation unitary …".
  - But the appendix restates the construction for "the substratum's deterministic bijection", generalizing beyond the finite realization. This is the same generalization that made D-1 a defect, where ch06:10 likewise stated the scope elsewhere.
- **Does the finiteness matter for the content?**
  - Permutation unitarity holds for any bijection.
  - The maximally mixed hidden state, I_m/m, and Theorem B.2.3 under it do not exist for an infinite C_H. Main handles that case separately through its measurable-carrier corollary (Main:338).
- The defect holds. I record that the Setup-as-hypothesis reading is the one counterargument, and that the prior review took it, classifying the line finite-scoped.

Dependent lines: appendix-b:30, :34, :40, :48, :52 and their FULL twins 5711, 5715, 5721, 5729, 5733. I classify them as scoped by reference to the Setup. They become sound once the Setup is corrected.

Minimal correction, in both files: after `$\mathcal{C}_H = \{h_1, \ldots, h_m\}$ (hidden sector` insert `, on a finite representative, Chapter 1 §1.2`. This mirrors D006. Optionally, align appendix-b:48 with Main:284: "The default hidden prior of a constructed realization (Lemma 3) corresponds to …".

Origin: pre-existing at H. Under A1 it read as the posited case. The frozen map's lexical classification (FREE) did not catch it, which is the same kind of coverage gap as D-1's N3.

## Rulings on the eleven lexical false positives (`item2ii-lexical-false-positives.json`)

For all eleven I verified, against X:
- the text and its sha256;
- that the recorded pattern matches as recorded;
- that the line lies outside every splice;
- that the line is a criterion-5 hit.

| # | Location in X | Ruling |
|---|---|---|
| 1 | appendix-b:235 | **Upheld.** "(A1)" labels the SU(3)³ anomaly condition of §B.5. It has no finiteness content. |
| 2 | appendix-b:246 | **Upheld.** The same anomaly label. |
| 3 | ch05:73 | **Upheld.** "Periodic lattice" is A4's translation lattice: Z^d, or the qualified finite quotient (ch05:65). The d ≠ 3 corollary uses the growth exponent and the E5–E7 filters, not finiteness of S. |
| 4 | ch05:77 | **Upheld, with a wording note.** "rather than every finite bijection …" limits the scope of the d = 3 selection. It attributes no finiteness to S, and the selection uses none. "every bijection" would be the plainer comparison class. |
| 5 | Methodology:106 | **Upheld.** This is the definition of bijectivity, injective and surjective as separate clauses. Methodology:148 says separately that surjectivity follows only on a finite total space and is otherwise posited (REV). |
| 6 | SM:210 | **Upheld.** The same corollary as #3. SM:202 defines A4's lattice as Z^d or the qualified quotient. |
| 7 | Substratum:459 | **Upheld, with a wording note.** Every bijection on any set preserves the counting measure. "A single cycle through all of S" is an illustrative counterexample, since a single orbit exists for finite or countably infinite S. The conclusion, that bijectivity alone does not give conservation laws, needs one example and no finiteness of S. "A single orbit" would be clearer. |
| 8 | FULL:1390 | **Upheld.** Byte-identical twin of #3. |
| 9 | FULL:1394 | **Upheld.** Byte-identical twin of #4, with the same note. |
| 10 | FULL:5916 | **Upheld.** Byte-identical twin of #1. |
| 11 | FULL:5927 | **Upheld.** Byte-identical twin of #2. |

None of the eleven is a genuine finiteness-dependent statement, so the category is properly used for each. Every reason recorded in the file is correct.

## Notes (classified, not defects)

- **N1. Main:724 and GR:366.** "Representation dimensions are finite (configuration) counts fixed by the partition" cites §3.2. §3.2's Setup takes C_H on a finite representative (Main:270), so I classify both lines as scoped by reference. The prior review excluded these lines; I list them.
- **N2. Computation:130.** "The finite classical substratum" is the trilemma premise of Computation:122, inside §4.5, "The finite-substratum refinement". Computation:120 (spliced) states that finiteness is not assumed. Scoped by reference; the wording is borderline.
- **N3. ch05:25 and SM:66.** The factorization problem and the coupling-graph definition are stated for finite S as explicit "Let" hypotheses, so they are finite-scoped. A4's standard construction is Z^d, and Main:370 extends the causal-cone induction to site sets of any cardinality.
- **N4. ch10:26.** "The finite pair (S, φ) alone does not fix …" is finite-scoped but borderline: it refers to the SM chain's finite bijection, and the negative claim holds either way.
- **N5. Reciprocity summaries.** ch02:106, Substratum:116 and :167, SM:1318, ch00:97, ch06:297, ch19:184 and ch19:335 cite SM §5 or Theorems 17–21 without naming the prior. Under the boundary rule they are scoped by reference. The explicit form is the one at ch06:10 and SM:1520 and :1546.
- **Open and interrogative lines.**
  - Open: ch02:24 (the storage picture, "a proposed interpretation" depending on the open gravitational source, inside §2.2 on the finite representative) and Intro:137.
  - Interrogative: ch03:218 (an if-clause followed by a question) and appendix-c:100 (an objection in the interlocutor's voice).
  - Each also appears at its FULL twin where it has one.

## Comparison with the prior classification (for information)

- The prior review found D-1, which is now resolved.
- It classified appendix-b:32 as finite-scoped ("setup hypothesis") and did not list :34, :48 or :52. I depart from it here (D-2). My grounds are the twin rewrite D006 and Main:284, and consistency with the D-1 ruling.
- It excluded Main:724 and GR:366; I list them as scoped by reference (N1).
- Its eleven lexical false positives are the eleven of the file, and I uphold them.

## Files (all in `<workspace>/rv-2ii-b/`)

- `classification.json`: binding, scope, method, counts, defects, D-1 confirmation, rulings on the false positives, named cases, notes, `crit5_map` (382 entries) and `s_finiteness_list` (536 entries).
- `review.md`: this file. Its sha256 is reported with the hand-off.
- Scripts in `scripts/`: `build_x.py`, `crit5.py`, `net.py`, `net3.py`, `dedupe.py`, `triage.py`, `kwic.py`, `kw2.py`, `show.py`, `mirror_check.py`, `build_cls.py`, `write_cls.py`.
- Work files:
  - `X/` (the rebuilt tree) and `splices_X.json`;
  - `crit5_hits.json`, `net_hits.json`, `net3_hits.json` and their `*_items.json`;
  - `cls_work.json`;
  - copies of `edits.json`, `lfp.json`, `sites.json`, `ledger_check.py`, `sitemap.json`, `S32.md` and `prior_cls.json`.
- `progress.md`.
