# Independent review: Q8 edit records D465–D468 (A1 retirement)

Reviewer: independent, non-author. Read-only; no writes to the repository or GitHub.
Candidate: `f68aac321513aab688a9bf42fd1893a4965f5748` (parent `486ce9eb`), `g1/q8-edit-records.json` and the
S32-PROPOSED.md Q8 block. H = `feca0cd4368d8845ea9570f77844df19098b81d8`.
Authority: owner decision Q8, #1477 comment 7254756550 (`amaybaum`, 2026-11-29T10:55:10Z), read in full.
Source text: ruling (c) of `evidence/reviews-20261128/q7-correction-review-486ce9eb.md`, read at `4d12bd54` and at
`99343edd`; both give sha256 `60a36491…b878d8`, the digest Q8 quotes (99343edd is an ancestor of 4d12bd54).

## Construction of X
`scripts/build.py`: load the 432 records of `edits.json` at f68aac32; replace the `new` of D070, D202, D203 and D243
with the q7 re-cut `new` (asserting old, file and `new_prev` match); append D443–D464 and D465–D468. 458 distinct
ids. Applied to H: 48 files, every `old` occurs exactly once in its file at H, and no two spans overlap.
Search tree XF = H's `papers/` and `book/` with X's 48 files overlaid.

## Verdict: ACCEPT-WITH-NITS
The four records are faithful, correct where they apply, mechanically sound, and the candidate changes nothing else.
Criterion 2's third clause does not hold in full: unscoped restatements of the structural-silence claim remain at
sites neither ruling (c) nor Q8 enumerated (F1, F2). They are outside Q8's authorization, so they cannot be fixed in
this unit; they need an owner ruling. They do not affect the correctness of D465–D468.

## 1. Fidelity: confirmed
I compared the bytes programmatically against ruling (c). The `old`/`new` of D465 equal the review's `> old:`/`> new:`
lines. The `old`/`new` of D466, D467 and D468 equal the Computation:180 companion text, which ruling (c) applies
unchanged to ch14:184 and its FULL mirror. They agree with Q8's elided quotation. The recorded `old_sha256` and
`new_sha256` match the bytes.

## 2. Scientific correctness in context
- **The "silent" claim stands on the conditional BQP ceiling alone: confirmed.** In X, Computation:17 reads "the
  framework is silent, and for a finite substratum *structurally silent* … the model's conditional BQP ceiling is
  consistent with either answer". §5.2 (Computation:160–166) and §5.3 support the silence with no finiteness premise.
  So does ch14:176–182.
- **"Structurally silent" is scoped at the restated sites: confirmed.** Computation:17, :178, :180, ch14:184 and
  FULL:3788 (X numbering) all carry "for a finite substratum", in both premise and conclusion. Computation:220's
  common-feature sentence is self-scoped ("finite physical structure at each moment").
- **No unscoped restatement remains: not fully confirmed.** I searched XF `papers/*.md` and `book/*.md` for
  "structural(ly) silen", "silence is structural", "axiom type", "chosen agnosticism", "silence on P vs NP", "silent
  on P vs NP" and every "P vs NP / P ≠ NP". The hits not scoped in their own sentence are:
  - **F1 (material; outside Q8 scope; needs an owner ruling).** These restatements are scoped only by reference:
    - Computation:174, the heading "The silence is structural, not stipulative".
    - ch14:184 and FULL:3788, the paragraph lead "**The silence is structural, not stipulative.**".
    - Computation:204, "the OI framework's structural silence on P vs NP". Ruling (c) and q8-trace deliberately keep
      it as scoped by reference.
    - ch14:206 and FULL:3810: "The structural-silence result of §14.8 identifies a negative content:
      physical-substrate axioms do not bridge to asymptotic complexity-class content." This one is not mentioned in
      ruling (c) or in q8-trace.
    - book/README.md:82: "§14.8 develops the framework's structural silence on the P vs NP question — … axiom-type
      analysis of why the silence is structural rather than stipulative". Also not mentioned.

    The by-reference reading the ruling applies to :204 extends naturally to all of them. Only :204 was adjudicated,
    though, and README:82 and ch14:206/FULL:3810 state the claim as a summary with no scope. Whether they stand
    needs an owner ruling, or a further record under new authority.
  - **F2 (material; outside Q8 scope).** ch14:184 (= FULL:3788) still asserts the thesis unscoped, before the
    finite-scoped premise: "They do not deliver content of the type required to bear on internal complexity-class
    structure." This is an "axiom type" paraphrase of the structural claim, with its premise ("for a finite
    substratum, the framework's axiomatic content concerns finite physical structures") in the next sentence.
    Computation §5.4 has no counterpart sentence. Ruling (c) did not enumerate it.
  - Not findings: Computation:29 and :182 say only "silent". Ch14:190 and :194 and Complexity:298 make no structural
    claim. FULL:5320 and ch19:246 use "structurally silent" for space and rotation, an unrelated use.
  - Note: `papers/Computation.tex` (:238–241) still carries the H wording. This is expected; no `.tex` is
    regenerated in this unit, and regeneration is the later build step.

## 3. Scope: confirmed
`git diff 486ce9eb f68aac32` touches only five g1 files: PREREG-s32.diff, README.md, S32-PROPOSED.md (+24/−2:
the Q8 block, the "added" class line, the authority row), q8-edit-records.json (new) and q8-trace.md (new). It
touches no manuscript, `edits.json`, `ledger.json` or pin. The abstract's "cannot principled-ly supply" is outside
D465's span (the `old` ends at "do not entail") and survives verbatim in X:17. In X, Computation.md differs from H
at exactly D248, D457, D465 and D466.

## 4. Mechanics: confirmed
- Each `old` occurs once at H, at its declared line and byte span: D465 at 17 [3245, 3574), D466 at 180
  [35269, 35341), D467 at 184 [43113, 43185) and D468 at FULL:3786 [830537, 830609).
- 0 overlaps among the 458 spans.
- D467 and D468 differ only in id, file, mirror_of, the position fields and the trailing "FULL mirror of D467." of
  `reason`; `old` and `new` are byte-identical. At H, ch14:184 equals FULL:3786 byte for byte. In X, ch14:184
  equals exactly one FULL line, 3788.
- Grammar: at ch14:184 and FULL:3788 the new text follows "… that the axioms themselves do not provide." The capital
  "For a finite substratum, the framework's …" correctly opens a new sentence. Computation:180 starts its line.
  Computation:17 reads grammatically.
- S32 counts (458 records, 456 splices in 48 files, 61 added = 57 + 4) agree with the increments. The class counts
  are not re-measured, and the block says so.

## Nits
- **N-a (cosmetic).** S32/README/q8-trace cite the source branch at `99343edd`; the brief names `4d12bd54`. Same blob
  digest; no effect.

## Classification summary
| ID | Classification | Blocks these records? |
|---|---|---|
| F1 | material, propagation (§A.25), outside Q8 authorization: owner ruling needed | no |
| F2 | material, unscoped thesis sentence at ch14:184/FULL:3788, outside Q8 authorization | no |
| N-a | cosmetic | no |
