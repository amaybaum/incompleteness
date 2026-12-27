# Independent review: Q10 and Q11 correction units (A1 retirement)

Reviewer: independent, non-author. Read-only: no push, commit, PR, comment, CI or GitHub write. I did not read `SP/wr-q10/`.

**Bound to:**
- candidate `6a0e20152676ce43b68ad4ad038d3c6bd260a23a` on `research/a1exit-amendment-prep-20261128` (parent `245c861b`, grandparent `1ab6fa73`);
- H = `feca0cd4368d8845ea9570f77844df19098b81d8`.

**Authority, read in full:**
- Q10: `amaybaum`, #1477 comment 7254999375, 2026-11-29T11:16:30Z.
- Q11: `amaybaum`, #1477 comment 7255509511, 2026-11-29T12:01:20Z.

**Sources**, all on `tools/a1-evidence-reviews-20261128` at `136a1992`:
- ruling (c) of `q7-correction-review-486ce9eb.md`;
- `q8-records-review-f68aac32.md`;
- `structural-silence-sweep-1ab6fa73/review.md` and `classification.json`.

## Construction of X (my own scripts, `SP/rv-q1011/scripts/`)

`build.py` takes `edits.json` from the candidate tree. Its sha256 is `75d22aef92cd7e220672ba601ff35f25b437da93963d47f461a0ab3dc731e7fe`, byte-identical to `1ab6fa73`'s, with 458 records. The script then:
1. Applies the D457 re-cut, asserting `old_prev` = `old` and `new_prev` = `new` from `edits.json`, both `*_prev_sha256` values, and that the new `old` and `new` extend the previous ones as prefixes.
2. Appends D469–D473 and D474–D478, giving **468 records**.
3. Checks every stated `old_sha256` and `new_sha256`, and every `old_H_line`, `old_H_byte_start` and `old_H_byte_end`.
4. Splices onto H.

Results:
- **466 splices in 48 files.** D032 and D039 are `retained`, so 468 records give 466 splices.
- **0 `old` values non-unique at H, and 0 overlaps.**
- Each new or re-cut `new` occurs once in X, and its `old` occurs 0 times.

`x0diff.py` also builds X0, which is H with the 458 records only, and diffs it against X. All the differences are listed below; there are 13 hunks:

| Site (X) | Change X0 → X |
|---|---|
| Computation:204 | insert ", for a finite substratum," after "because" |
| Computation:206 | insert ", for a finite substratum," after "on grounds that" |
| Computation:226 | insert ", for a finite substratum," after "that" |
| Computation:278 | "The bridge" → "For a finite substratum, the bridge" |
| ch14:184 = FULL:3788 | insert ", for a finite substratum," after "deliver"; "They do not" → "For a finite substratum, they do not" |
| ch14:206 = FULL:3810 | "The structural-silence" → "For a finite substratum, the structural-silence" |
| book/README.md:82 | "structural silence on the P vs NP question" → "silence on the P vs NP question, and for a finite substratum its structural silence"; insert ", for a finite substratum," after "why" |

No other byte changes. Every correction adds the finite-substratum condition, adjusting only letter case where the condition opens a sentence.

## Verdict: ACCEPT-WITH-NITS

The ten records and the D457 re-cut are correct, minimal and within Q10 and Q11. The nits concern the plan text only.

Completeness is **not fully clean**. One new same-family finding, R1, needs an owner ruling before final pinning:
- Computation:218;
- ch14:188 and its FULL mirror.

These are the same "cannot deliver" proposition that D476 scopes at Computation:204. R1 does not invalidate any record under review.

## 1. Correctness, record by record

**The distinction that governs every record:**
- **General silence** rests on the conditional BQP ceiling (Computation §5.2–5.3; ch14:174–182). It holds with no finiteness condition.
- **Structural silence** is argued only from Computation:178 and ch14:184, "for a finite substratum, the framework's axiomatic content concerns finite physical structures", and from §6 at :220, "finite physical structure at each moment". This covers the axiom-type claim, non-bridging and non-derivability.
- Main:46 and :62 leave |S| open in X.

Any sentence that states a structural-silence claim without condition, resting only on that argument, is the ruling (c) defect: a conditional argument presented as supporting an unconditional conclusion.

| Record | Genuine A1-dependent defect? | Correct and minimal in X? |
|---|---|---|
| D469 and D470, ch14:206 | Yes. It restates "the structural-silence result … physical-substrate axioms do not bridge …" without condition. | Yes. The prefix covers both the result and the clause after the colon. The following sentence ("should not be read as foreclosing …") and the conditional-boundary content are untouched. |
| D471, README:82 | Yes. It glosses "structural silence" as "neutrality between both answers", the conflation the sweep calls clearest. | Yes. Silence is kept without condition; the structural silence and its reason are scoped, as D465 does at Computation:17. "Neutrality between both answers" and the Aaronson item are untouched. |
| D472 and D473, ch14:184 | Yes. "They do not deliver content of the type required …" is the premise of the conclusion D467 scopes. | Yes. Premise and conclusion now carry the same condition. |
| D474, Computation:226 | Yes. This is the paper's twin of ch14:206. | Yes. The condition sits inside the dashes, so "negative result" keeps its strength, and S2 stays deferred. |
| D475, Computation:206 | Yes. Non-derivability from physical-substrate axioms has only the finite support. | Yes. Only the ground is scoped. "The framework declines to stipulate" is general silence and stays without condition. |
| D476, Computation:204 | Yes, per sweep N3. The clause asserts in the paper's voice that physical axioms cannot deliver P ≠ NP. §5.5 separates it from §5.4. | Yes. Only the clause takes the condition. "Cannot deliver" keeps its strength (S2). The noun phrase "structural silence … this same observation" is unchanged, and it now reads coherently against the scoped observation. The clause sits inside an explanation of Aaronson's choice, so it now gives an OI-conditional reason for that choice. This is a pre-existing feature of the sentence, inherited from H, and needs no record. |
| D477 and D478, ch14:184 | Yes. "Deliver content of one specific type" is the exclusive premise that D472's sentence turns into the negative premise. | Yes. The insertion at the verb is the narrowest site; a sentence-initial prefix would repeat the list's "for a finite substratum". The change only narrows: for an infinite substratum, X no longer asserts the boundary-structure characterization, but it asserts nothing false. |
| D457 re-cut, Computation:278 | Yes, per sweep N2. In X, "The bridge does not appear achievable from physical-substrate axioms alone" lost the finite premise that "finite-physical-structure axioms" carried at H. | Yes. The bullet, an item the framework "does not establish", stays general. Only the assessment takes the condition, which parallels D454 at ch14:188. |

**General silence is never conditioned.** No record conditions a general-silence statement. These all remain without condition in X:
- Computation:17, "is silent";
- Computation:29, :152, :160, :166, :172, :176, :196, :206 main clause, :277 and :286;
- ch14:170, :174, :180, :182, :186, :190, :202 and :254;
- README:82, "silence … neutrality".

**Paragraph density (observation, no change asked).** ch14:184 in X carries "for a finite substratum" five times. This is the cost of scoping each of its premise sentences. It is correct, and it is no reason to drop a condition.

## 2. The D457 re-cut

**(a) Does it preserve the original effect? Yes.** The new `new` begins with D457's previous `new`, "bridging physical-substrate axioms to asymptotic-algorithmic content", so the Q7 correction to the bullet stands byte for byte. D457's id is kept. Its Q7 reason still holds: "the bullet attributes finiteness to the axioms; the next sentence already reads 'physical-substrate axioms alone'".

At rebuild, the Q7 precedent rewrites the `reason` and `revised` fields of a folded re-cut, as for D070. The rebuilt D457 must keep that Q7 ground alongside the Q11 re-cut reason (nit N4).

**(b) Is extending `old` the correct and minimal implementation of "re-cut of D457"? Yes.** The unscoped sentence lies outside D457's former `old`, which ended at byte 54268, so changing `new` alone cannot reach it. Extending `old` by ". The bridge does not appear achievable" (54193 to 54307; unique at H) is the smallest re-cut that reaches the defect. The resulting X bytes add only "For a finite substratum, t" in place of "T".

**(c) Would a separate record be preferable? Not required.** A separate record would be equally minimal:
- `old` "The bridge does not appear achievable", unique at H, bytes 54270 to 54307;
- `new` "For a finite substratum, the bridge does not appear achievable".

It would produce identical X bytes and would leave D457 exactly as Q7 authorized it. That is a slight provenance advantage. But Q11 names the correction "re-cut of D457", so the re-cut follows the owner's text, and either form is acceptable.

The records' justification is inaccurate, though (nit N1). The record and the trace say a separate record "would abut D457's splice" and "would begin at the byte where D457's splice ends". It would in fact begin at 54270, two bytes (". ") after D457's end at 54268. It would not abut. The choice stands on Q11's wording alone.

**(d) Is it within Q11's authorization? Yes.** Q11's table reads "N2 — Computation:278, re-cut of D457 — Correct". The extension changes only Computation:278, and only the sentence the sweep identified.

## 3. Completeness (my own sweep of X)

**Scope.** I built X for all 46 `.md` files under `papers/` and `book/`. The 48 edited files include two non-`.md` files; every other file is taken from H. This covers `book/README.md`, the FULL file and the READMEs under `papers/`.

**Families searched:**
- P vs NP, P = NP, P ≠ NP, NP-complete, complexity class, asymptotic complexity, `\mathrm{NP}`;
- cannot deliver, not derivable, do/does not (entail|bridge|deliver|provide), structural(ly) silen*, silence is structural, axiom type, axioms of a different type, bridging premise/axiom, asymptotic statement, physics/physical/physical-substrate axioms;
- silen*, stipulat*, agnostic, BQP ceiling, physical principle.

Only Computation.md, ch14, FULL, README:82, Complexity:298/629, Methodology:543 and the bibliography carry complexity content. Every complexity-bearing FULL line is byte-identical to a ch14 line; the non-mirror FULL hits use "asymptotic" in unrelated senses. Every remaining hit was read in context.

**Results:**
- Complexity:298, the title lines, Computation:29/31/258/286 and ch14:22/238/254: general, or forward pointers.
- Computation:212 ("close the gap"): a question about §5.4's gap, not an assertion. Scoped by reference.
- Computation:180 and ch14:184, last sentence ("would require axioms of a different type"): a counterfactual governed by the scoped conclusion in the same paragraph. Scoped by reference, as Q8 left it.
- Computation:220 and ch14:188 ("the bridge from 'finite physical structure at each moment' … requires content …"): finite by its own content. Scoped.
- Computation:182: governed by "A finite substratum —" at the opening of its paragraph. Not a defect; its S1 citation point is deferred.

### R1 (new finding: same family, needs owner authorization)

There is one remaining instance of the proposition D476 scopes. Exact text at X, which equals H:
- **Computation:218:** "… This is the structure of Aaronson's physical-principle move, and it is posited as a principle rather than derived from physics axioms precisely because the latter cannot deliver it."
- **ch14:188 and its FULL mirror** (H FULL:3790, X FULL:3792): "… this is the structure of Aaronson's physical-principle move, and it is *posited as a principle* rather than derived from physics axioms because the latter cannot deliver it. Aaronson is explicit about this status."

**Ruling: A1-dependent defect, same family as D476. The case is borderline, but in the combined unit it is decisive.**
- The clause asserts without condition, in the corpus's voice, that physics axioms cannot deliver P ≠ NP.
- Its only support is the next sentence (Computation:220; the same paragraph at ch14:188): the bridge from "finite physical structure at each moment" requires content absent from physical axioms. That is a finite reason for an unconditional conclusion, the pattern ruling (c) found defective at Computation:17.
- The earlier sweep classed these as scoped by reference because of that adjacency. For the reason, that reading holds. For the conclusion it does not: :220 does not condition anything, it describes the bridge's starting point.
- The decisive point is consistency (§A.25). Once D476 lands, Computation:204 reads "because, for a finite substratum, the latter cannot deliver it". Computation:218 and ch14:188 would state the identical proposition with no condition. The corrected unit would carry one claim scoped in one place and unscoped in another.
- At ch14:188 the by-reference reading is stronger, because D454 scopes the paragraph's opening gap. Even there, the clause concerns "physics axioms" in general, not the framework's axiom content that D454 scopes.

Q11 did not name these sites; the sweep listed them only under S2. They therefore need a separate owner decision. All three proposed `old` values are unique at H and overlap no splice of the 468 records:

| Site | old | new |
|---|---|---|
| papers/Computation.md:218 (bytes 40759–40833) | `derived from physics axioms precisely because the latter cannot deliver it` | `derived from physics axioms precisely because, for a finite substratum, the latter cannot deliver it` |
| book/ch14-quantum-computing.md:188 (bytes 46046–46122; D454 at 44785–44858 on the same line) | `rather than derived from physics axioms because the latter cannot deliver it` | `rather than derived from physics axioms because, for a finite substratum, the latter cannot deliver it` |
| book/The-Incompleteness-of-Observation-FULL.md, H line 3790 (bytes 833470–833546; D455 at 832209–832282 on the same line) | same as ch14 | same as ch14 |

This follows D476's placement exactly. "Cannot deliver" keeps its strength, which stays under S2.

**The owner's alternative.** The owner may rule instead that adjacency to :220 suffices at :218 and ch14:188. That ruling should then record why it does not equally save :204, so that the unit's asymmetry is a stated decision, not an omission.

Apart from R1, I found no structural-silence claim generalized beyond a finite substratum anywhere in `papers/` or `book/` in X.

## 4. Scope integrity

**`git diff --name-status 1ab6fa73 6a0e2015`** lists 7 files, all under `…/g1/`:
- modified: `PREREG-s32.diff`, `README.md` and `S32-PROPOSED.md` (the plan text);
- added: `q10-edit-records.json`, `q10-trace.md`, `q11-edit-records.json` and `q11-trace.md`.

No checker, pin, `edits.json` or `ledger.json` changes. Every line added to `S32-PROPOSED.md` (60 lines) appears as an added line of `PREREG-s32.diff`.

**S1–S3 are untouched:**
- **S1.** Computation:182 is unchanged at X.
- **S2.** The "cannot deliver" strength is unchanged at :204, :218, ch14:188 and FULL. D476 inserts only the condition at :204, and :226's "negative result" is kept by D474. The deferred S2 Issue should quote :204 and :226 in their X wording.
- **S3.** Computation:160 and ch14:174 (FULL mirror) are unchanged.

**None of S1–S3 blocks G2.** All three are A1-independent and present at H. None is introduced or changed in meaning by the edit set, and none is read by the §32.6 checks (uniqueness, class, overlap, reconcile). G2, the designation of F and the trials, does not depend on them. R1 is not one of S1–S3. It is the A1-dependent scope point, and the owner should decide it before final pinning.

## 5. Mechanics

- **Uniqueness at H.** All 466 splice `old` values are unique. Declared lines and byte spans are verified for every Q10 and Q11 record and for the re-cut.
- **Overlaps.** None among the 468 spans.
- **Mirrors.** ch14:184 equals FULL:3788 and ch14:206 equals FULL:3810 in X, byte-identical. D470, D473 and D478 carry the bytes of D469, D472 and D477.
- **Ids.** D469–D478 are new, contiguous after D468 and not in `retired_ids` (empty). Searching every local and remote-tracking ref tip finds them only in the candidate's `g1/` files. D457 is reused only as the same record, re-cut. No id is reused.
- **Totals.** 468 records, 466 splices and 48 files, matching the trace and S32.

## Nits (plan text; fix at rebuild or pinning, none blocks)

- **N1.** The `q11-edit-records.json` D457 reason, `q11-trace.md` and `S32-PROPOSED.md` say a separate record "would abut" D457, or "begin at the byte where D457's splice ends". The true gap is 2 bytes (54268 to 54270). Rest the re-cut on Q11's wording alone.
- **N2.** The `S32-PROPOSED.md` and `PREREG-s32.diff` Q10 paragraph says "The headings … and Computation:204 are scoped by reference and are not changed", and so does the "Not recorded" section of `q10-trace.md`. In the combined unit, D476 changes Computation:204. The text should say "the noun phrase 'structural silence' at Computation:204".
- **N3.** The gaps the traces state as "bytes" are character counts. Examples: D477 to D472 is 134 bytes, stated as 133; D474 to D457 is 12,421 bytes, stated as 12,361; D454 to D469 is 4,003 bytes, stated as 3,987. All are positive, so the overlap conclusion holds.
- **N4.** At rebuild, D457's folded `reason` should keep its Q7 ground beside the Q11 re-cut reason, and `revised` should record both Q7 and Q11.

## New finding for the owner

- **R1.** Exact text and proposed correction are in §3 above. These are Computation:218, ch14:188 and FULL H:3790, the unscoped "physics axioms … cannot deliver it", which D476 scopes at Computation:204. The finding needs authorization. Final pinning should follow the owner's ruling on R1.
