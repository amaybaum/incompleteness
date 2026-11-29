# Independent review of the Q7 correction unit (A1 retirement)

Reviewer: independent, non-author, read-only. Date 2026-11-29. No push, commit, PR, comment, CI run or GitHub write. Sources: `git show` of objects in the existing checkout and one `gh api` read (#1477 comment 7254375471). No clone was made. Nothing was deleted. Python ran as `python3 -I -B`. I did not read `SP/wr-q7/`.

Goal link (§A.47): A1 retirement (#1169, #1477). This review decides whether candidate `486ce9eb` implements the Q7 correction unit within its authorized scope, and whether the resulting text X is scientifically correct at the adjudicated sites. It authorizes nothing.

## Binding

| Object | Id / digest |
|---|---|
| Candidate | `486ce9eb503937021967c1fd8980f87c247cff80`, single parent `0fc053599e8b748ca623990cdfb5178a3ba66ff1` |
| Records | `g1/q7-edit-records.json`, sha256 `aefd355a651a3f1b4003459d7c510b0cac266017359e6604979cbde34cfca462`. It holds 26 entries: D443–D464 and re-cuts of D070, D202, D203 and D243 |
| `edits.json` | sha256 `84195977f6341d3d6e2d9ce0cebae08292728a097701f3785598a9eca5869fb6`. Byte-identical at `0fc05359` and at `486ce9eb`. 432 records |
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` |
| Authority | Q7, `amaybaum`, 2026-11-29T10:21:04Z, read in full. The coordinator's later acceptance conditions for (a)–(c) are applied below |
| Adjudication | `6db06c47…`: `review.md` sha256 `c6432c3e…a4733` and `review-s1-list.md` sha256 `af234b55…b073`. Both verified, both equal to Q7's digests. `scientific-delta-final-4620565c.md` was also read |

**My construction of X.** Script `SP/rv-q7/scripts/build.py`:
1. Load the 432 records.
2. Replace the `new` of D070, D202, D203 and D243 with q7's `new`. For each I asserted that `old` and `file` are unchanged and that `new_prev` equals `edits.json`'s `new`.
3. Append D443–D464, giving 454 records.
4. Apply them to H.

I also built X0, which is H with the 432 records only.

## Verdict: ACCEPT-WITH-NITS

The unit implements exactly the adjudicated corrections and nothing else. The strongest evidence is a byte comparison across all 48 files:

> **X (454 records) = X0 (432 records) + the adjudicated corrections, applied as worded at X level.** For Structure:377 the correction is D464's wording.

The script is `scripts/adjapply.py`. Every adjudicated `old` occurs exactly once in X0, and the comparison found 0 mismatches. Nineteen of the 20 sites are covered. Computation:17 (entry 6) is held, correctly, for the owner's gate; see ruling (c). The nits are listed at the end. None of them blocks.

## Criterion 1: completeness (the 20 sites, enumerated from the adjudication files)

| # | Site (X line) | Source | Status | Record |
|---|---|---|---|---|
| 1 | Structure:331 | review.md B | covered by a re-cut | D070 (no mirror) |
| 2 | GR:673 | review.md C | covered by a re-cut | D243 (no mirror) |
| 3 | appendix-c:106 = FULL:6265 | review.md D | covered by a re-cut | D202 and D203 (FULL) |
| 4 | Main:226, heading | review.md E = list entry 8 | covered by a record | D443 (counted once; Main.tex is the build step) |
| 5 | ch02:216 = FULL:848 | review.md F | covered by a record | D444 and D445 (FULL) |
| 6 | ch02:200 = FULL:832 | review.md F | covered by a record | D446 and D447 (FULL) |
| 7 | ch03:212 = FULL:1075 | list entry 1 | covered by a record | D448 and D449 |
| 8 | ch03:88 = FULL:951 | list entry 2 | covered by a record | D450 and D451 |
| 9 | ch09:300 = FULL:2717 | list entry 3 | covered by a record | D452 and D453 |
| 10 | ch14:188 = FULL:3792 | list entry 4 | covered by a record | D454 and D455 |
| 11 | Complexity:314 | list entry 5 | covered by a record | D456 |
| 12 | Computation:17 | list entry 6 | **deferred**: held for the owner's decision gate, because the finiteness correction and the P vs NP claim cannot be separated (ruling c) | none |
| 13 | Computation:278 | list entry 7 | covered by a record | D457 |
| 14 | Methodology:529 | list entry 9 | covered by a record | D458 |
| 15 | SM:1550 | list entry 10 | covered by a record | D459 |
| 16 | Structure:473 | list entry 11 | covered by a record | D460 |
| 17 | Structure:742 | list entry 12 | covered by a record | D461 |
| 18 | Substratum:28 | list entry 13 | covered by a record | D462 |
| 19 | Substratum:48 (H:46) | list entry 14 | covered by a record | D463 |
| 20 | Structure:377 | related line of B and of the list | covered by a record | D464 (no mirror) |

**Direct FULL mirrors.** All seven book sites have a FULL record. In X, each chapter line that carries the new text is byte-identical to exactly one FULL line: D444, D446, D448, D450, D452, D454 and D202 each give 1:1 identical. The paper sites have no FULL counterpart.

## Criterion 2: re-cut integrity

**D243**
- P's purpose (reason in `edits.json`): "Hidden dependency H-1 … Range and label rewrite": remove the A1 label and range.
- New text: "the conditions of the finite OI class (finiteness and A2–A6) except at S3: finiteness makes …".
- A1 is gone and A2–A6 keep their identifiers, so the retirement effect holds.
- Word diff against `new_prev`: only "OI's full structural" → "the … of the finite OI class". That is exactly correction C, with no other change.
- P's "no claim changes" no longer describes the record (nit N3).

**D202 and D203**
- P's purpose: ledger X-02, remove the A1 posit pointer, "the deep-sector clause that follows is kept".
- New text: the same, plus ", defined for a finite system only," and nothing else.
- The A1 pointer stays removed and the deep-sector clause stays unchanged.
- The two files are identical (`new` sha256 `3113f510…2050`).

**All four re-cuts.** `old`, its sha256 and its position at H (line, byte start and end) were re-verified against H.

## Criterion 3: traceability

Every record from D443 to D464 names its adjudication item, and its `old` → `new` is the adjudication's quote → correction verbatim. The byte comparison above confirms this. The single exception is D464, whose wording is the writer's: the adjudication gives none (ruling b).

## Criterion 4: scope preservation

`git diff --name-status 0fc05359 486ce9eb` touches only five files: `PREREG-s32.diff`, `README.md` and `S32-PROPOSED.md` (all modified), and `q7-edit-records.json` and `q7-trace.md` (both added).

The following are untouched:
- no checker, `edits.json`, `ledger.json` or §32.10 pin is in the diff;
- the §32.10 subsection itself is unchanged;
- the 12 rejected lines (entries 15–26), site A (Structure:134) and Computation:17 each give identical lines in X and X0, in both the chapter and FULL where a book site has a mirror (`scripts/untouched.py`). ch10 is unedited.

## Criterion 5: scientific correctness of the resulting text X

I read each site in its paragraph in X and checked it against the statements it must agree with:
- **Main:46:** "No restriction is imposed on its cardinality".
- **Main:62:** cardinality left open; the representative is "defined here for a finite system only … no construction is given for an infinite $S$".
- **Theorem 23:** finite hypothesis.
- **Theorem 24(iii) (D363):** a classical factor of any cardinality, with $(S\times A,\varphi\times\psi)$ bijective.
- **GR §8.5(b):** six antecedents.
- **GR:58:** H-count, which includes "the total system is finite".
- **Substratum §3:** A2–A6 as the "Structural assumptions".

The sites, one by one:
- **B (D070).** The membership condition for $[(S,\varphi)]/\mathcal G_{\rm sub}$ no longer requires finiteness, in agreement with Theorem 24(iii). The paragraph's conclusion rests on A2 and A5 failing and is unaffected.
- **C (D243).** It attributes finiteness to the finite OI class, as Structure:351 and :359 do. This agrees with Main:46, Main:62 and Substratum §3.
- **D (D202 and D203).** "defined for a finite system only" is Main:62's own qualifier.
- **E (D443).** It matches the body's phrase "runs on finite configuration spaces". No commitment remains that Main:46 or :62 deny.
- **F (D444–D447).** Finiteness now enters only through the named H-count (GR:58). The sentences are strictly weaker than at H. See nit N1 on the completeness of the condition.
- **Entries 1, 10 and 14 (D448, D459 and D463).** "under H-count … and conditional on the coupling step" gives the finiteness route (GR:58) and GR §6.3's own condition (GR:364, "conditional on the coupling step (§6.2)"). `[GR §2]` contains §2.3, where H-count is defined.
- **Entries 2, 3, 5, 7 and 9 (D450–D453, D456, D457 and D458).** Deleting "finite" removes an attribution of finiteness to OI or its substrate. No argument in those passages uses finiteness:
  - ch03:88 rests on A2/A5;
  - Complexity §6.2 needs only a well-defined set;
  - Methodology §23 concerns differentiable structure.
- **Entries 4, 11, 12 and 13 (D454, D455, D460, D461 and D462).** Each scopes finiteness to a finite substratum or the finite OI class. ch14:188 agrees with ch14:184. Substratum:28 agrees with Substratum:46.
- **Structure:377 (D464):** ruling (b).

**Register.** The added text contains no caps emphasis, no history phrases and no meta-commentary (§A.32/§A.33).

## Writer's mechanical checks

All four were confirmed independently.

- **Uniqueness at H.** All 454 `old` strings occur exactly once at H. The declared lines, byte starts and ends and the sha256 values match for D443–D464 and for the re-cuts.
- **No overlaps.** The 454 distinct spans in 48 files are pairwise disjoint.
  - The writer's "452 splices" uses the ledger's convention. `ledger.json` has 430 splices for 432 records, because D032 and D039 are retained-unchanged records with `old` equal to `new`. So 452 = 430 + 22 is consistent.
  - Every `new` is present in X.
- **Mirror identity.** Confirmed; see criterion 1.
- **Unused ids.** I ran `git grep` for `D4(4[3-9]|5[0-9]|6[0-4])` over all 774 ref tips under `verification/` and `evidence/`. The only hits are the candidate's own five files, one of which is `q4-trace.md`'s range text "D438–D449", which names no record.

## Ruling (a): site B as a re-cut of D070

**Condition 1: semantically equivalent to applying correction B separately. Holds.** Applying B's `old` → `new` to X0's Structure.md gives exactly X's Structure.md. In fact all 48 files are byte-identical; see the verdict.

**Condition 2: preserves D070's original retirement effect. Holds.**
- P's D070 is row X-46, disposition F: "'A1' is replaced by 'finiteness' as the class scope, A2–A6 keep their identifiers".
- The retirement effect proper survives: the A1–A6 range is gone and A2–A6 keep their identifiers. No A1 token is reintroduced.
- The one component dropped is the inserted "finiteness" class scope. Adjudication B rules that component misapplied at this line: the subject is membership in the $\mathcal G_{\rm sub}$ class, not the finite OI class.
- Dropping it is the authorized correction, not a loss of retirement effect. X-46's finite OI class remains intact where it is the subject, at Structure:140, :351 and :359.

**Condition 3: nothing beyond the authorized scope. Holds.** The only byte change is the deletion of "finiteness and " in D070's `new`. `old`, its position and the file are unchanged.

**Why a re-cut is the right form.** B's `old` is X text lying wholly inside D070's H splice. A separate record would overlap D070 and so break the no-overlap invariant. The only other route is to withdraw D070 and add a new id with the same `old`, which has the same effect with more machinery. The re-cut is therefore the minimal non-overlapping form, and it is an implementation form, not a scope change. Under the coordinator's conditions, no owner approval is needed.

## Ruling (b): D464 at Structure:377

The change is "the class of finite deterministic bijection systems with bounded coupling" → "the class of deterministic bijection systems with bounded coupling".

**Correct in its own context. Holds.**
- **What the paragraph claims.** $\mathcal G_{\rm sub}$ classifies equivalence only within OI's structural class. Matrix models, continuum string theory, LQG and causal sets fall outside it.
- **Why "finite" is false there.** Theorem 24(iii) (Substratum:257, D363) puts the enlargement $(S\times A,\varphi\times\psi)$, with $A$ of any cardinality, into $\mathcal G_{\rm sub}$. The $\mathcal G_{\rm sub}$-orbit of a finite OI substratum therefore contains infinite systems. A "class of finite … systems" cannot be the domain within which $\mathcal G_{\rm sub}$ acts.
- **Why removing it costs nothing.** The paragraph's exclusions never rest on finiteness:
  - matrix models fail A2 and A5 (§6, Structure:331 and :351) and are finite at finite $N$;
  - the other programmes fail A2 (Structure:1014).

  So the limitation the paragraph states survives unchanged.
- **Minimality.** One word is removed. The line asserts nothing new about infinite systems beyond what Theorem 24(iii) already gives.

Consistency with B and with entry 2 (ch03:88) is supporting evidence only.

Two residuals predate the retirement and do not concern A1:
- whether $S\times A$ with an arbitrary $\psi$ keeps bounded coupling, linearity and isotropy is not stated. This is adjudication B's residual for A3–A6;
- "classifies" is stronger than "generators; completeness open" (Structure:693).

See also nit N2 on the term "OI's structural class".

## Ruling (c): Computation:17

**Finding: the claim relies on finiteness.** The finiteness dependency and the "structural" form of the P vs NP silence claim cannot be separated within the sentence. The two parts of the silence claim have different support:

- **The "silent" part does not rely on finiteness.** "The framework establishes neither answer; the conditional BQP ceiling is consistent with either" is supported in §5.2–§5.3 (Computation:156–172; ch14:176–182). That argument uses the conditional BQP model, whose "finite implementations" are a model hypothesis, not substratum finiteness.
- **The "structurally silent" part does rely on finiteness.** "Not a chosen agnosticism but a structural feature of the framework's axiom type" is argued only in §5.4 ¶2–3 (Computation:178–180), ch14:184 and §6 (Computation:220; ch14:188). Its only stated premise is explicitly finite: Computation:178 reads "**For a finite substratum**, the framework's axiomatic content concerns finite physical structures …; physical-substrate axioms about finite structures do not entail asymptotic statements …", and ch14:184 has the same scope.

With A1 retired, Main:46 and :62 leave $S$'s cardinality open. The adjudication's test applies: the line "states without condition a result whose support needs finiteness". That is the class of site F. So this part is not outside A1 retirement scope.

**Exact statement (Computation:17, X = H).** "On the P vs NP question the framework is *structurally silent*. We develop this position in detail: the model's conditional BQP ceiling is consistent with either answer; the silence is not a chosen agnosticism but a structural feature of the framework's axiom type; physical-substrate axioms about finite structures do not entail asymptotic statements about algorithmic complexity classes without a bridging premise that the candidate axioms cannot principled-ly supply."

**Underlying argument.** The axioms' content concerns finite physical structures, and an asymptotic statement needs a bridging premise those axioms lack. That premise holds only for a finite substratum, as the body itself states.

**The defect.** The conclusion ("*structurally silent*", "structural feature of the framework's axiom type") is stated unconditionally on a premise that holds only for a finite substratum. Entry 6's correction alone would insert "for a finite substratum," into the reason while leaving the conclusion unconditional. The result would be a conditional argument presented as supporting an unconditional conclusion, which the review rules forbid ("never disguise a conditional assertion as unconditional"). The writer was right to hold it.

**Proposed coherent correction** (for owner authorization; it subsumes entry 6). The `old` is unique at H, lies on line 17 and overlaps no splice; Computation's only records are D248 at line 120 and D457 at line 278.

> old: `On the P vs NP question the framework is *structurally silent*. We develop this position in detail: the model's conditional BQP ceiling is consistent with either answer; the silence is not a chosen agnosticism but a structural feature of the framework's axiom type; physical-substrate axioms about finite structures do not entail`
>
> new: `On the P vs NP question the framework is silent, and for a finite substratum *structurally silent*. We develop this position in detail: the model's conditional BQP ceiling is consistent with either answer; for a finite substratum, the silence is not a chosen agnosticism but a structural feature of the framework's axiom type; physical-substrate axioms about finite structures do not entail`

This keeps the strongest supported result, silence from §5.2–§5.3, without condition. It scopes the structural claim and its reason exactly as Computation:178 does, and it places entry 6's qualifier one clause earlier so that it covers both the conclusion and its reason.

**Companions required for §A.25 coherence.** They are not in Q7's scope, so each needs the owner's authorization. Each `old` occurs exactly once per file at H.
- **Computation:180.** `The framework's silence on P vs NP is therefore not a chosen agnosticism` → `For a finite substratum, the framework's silence on P vs NP is therefore not a chosen agnosticism`.
- **ch14:184 and its FULL mirror.** The same replacement.
- **Computation:204** ("the OI framework's structural silence on P vs NP") reads as scoped by reference to §5.4 once that section is scoped, and can stay.

**Separable and independent of A1, for a separate Issue.** The abstract's "a bridging premise that the candidate axioms cannot principled-ly supply" is stronger than the body:
- §6 (Computation:220): "Whether a principled bridging axiom exists … is itself an open methodological question";
- §8 (Computation:278): "does not appear achievable".

The non-entailment argument is informal even for a finite substratum. Neither point involves finiteness. Both can go to the Issue Q7 envisages without touching the correction above.

## Out-of-scope note: Structure:86 (writer's observation)

X reads: "OI's $\mathcal G_{\rm sub}$ relates some observationally equivalent substrata *within OI's structural class* — finite substrata satisfying A2-A6".

- It belongs to the same family as Structure:377: the class in which $\mathcal G_{\rm sub}$ acts is defined as finite, against Theorem 24(iii).
- Because of "relates some", it is literally true.
- Its second sentence, on reconstruction uniqueness "within this class", correctly needs the finite scope of Theorem 23.
- It was finite at H ("A1-A6") and is not an adjudicated site.
- After D464, Structure uses "OI's structural class" with a finite extension at :21 and :86 and a cardinality-neutral one at :377 (and at :693).

This is a §A.25 terminology gap that predates the retirement, and it should go to the owner as a separate item. A possible split: :86's first sentence drops "finite", and its second sentence names "the finite OI class" for the reconstruction. That is not within Q7.

## Nits (non-blocking)

- **N1. Site F's wording** (D444–D447, adjudicated). "under H-count" names one of GR §8.5(b)'s six antecedents, while ch02:190 reads "conditional on H-count and the horizon conditions of Chapter 7". The text is strictly weaker than at H and resolves the finiteness defect. For ch02:200, ch02:198 governs. Owner option: "gives, under H-count and the horizon conditions of Chapter 7, the Bekenstein-Hawking entropy …". This changes the adjudicated wording, so it is not to be made without the owner.
- **N2. Term consistency for "OI's structural class".** See the note on Structure:86.
- **N3. Metadata when `edits.json` is rebuilt.** The rebuilt D070 and D243 must carry q7's reasons. D070 keeps row X-46 and disposition F, although its `new` no longer applies X-46's class-scope substitution. D243's "no claim changes" no longer holds.
- **N4. Unverified class counts.** The §32.2 class counts (185/193/5/4/12/57) are derived and not re-measured. The writer states this, and the pinned `preserve_check.py --reconcile` run remains owed.
