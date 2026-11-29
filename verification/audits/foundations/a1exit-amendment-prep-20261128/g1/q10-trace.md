# Q10 corrections: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q10, #1477 comment 7254999375 (`amaybaum`, 2026-11-29T11:16:30Z). It approves "the five
records addressing the remaining unscoped structural-silence claims, including their direct FULL mirrors", and
requires that the distinction between general silence on P vs NP and structural silence established only for a finite
substratum be preserved. The wording is the writer's and stands only if independent review accepts it. No other change
to the edit set or to the scientific scope is authorized. H = `feca0cd4368d8845ea9570f77844df19098b81d8`.

Source of the sites: findings F1 and F2 of the independent review of the Q8 records, on
`tools/a1-evidence-reviews-20261128` at `e9ec6f94499ac018de967fe4ca4b1b52e3204ad7`,
`evidence/reviews-20261128/q8-records-review-f68aac32.md`, sha256
`5de7acb1d43e1a13f229d3f2bf1d0a955b57c533c23b7ba0d0dface9972458c9` (the digest of the Q10 record). The review numbers
the FULL lines with D465–D468 applied (FULL:3788, :3810); at H they are FULL:3786 and :3808.

Goal link (§A.47): A1 retirement (#1169, #1477). These records decide whether the book's restatements of the P vs NP
silence state their structural form only for a finite substratum, where its supporting argument (ch14:184) is stated;
they decide no other question.

Records: `q10-edit-records.json`, in the form of `q8-edit-records.json`: `kind consistency`, `cls needs scientific
review`, `disposition -`, `row -`, `revised "new at amendment §32 (Q10)"`, `finding` "Q8 records review F1/F2, Q10",
`authority` "owner decision Q10, #1477 comment 7254999375", `old_sha256`, `new_sha256` and the position at H.

## Records

| Record | Site at H | Old → new |
|---|---|---|
| D469, D470 | ch14:206; FULL:3808, its mirror | "The structural-silence result of §14.8 identifies a negative content" → "For a finite substratum, the structural-silence result of §14.8 identifies a negative content" |
| D471 | book/README.md:82 | "§14.8 develops the framework's structural silence on the P vs NP question — neutrality between both answers, axiom-type analysis of why the silence is structural rather than stipulative" → "§14.8 develops the framework's silence on the P vs NP question, and for a finite substratum its structural silence — neutrality between both answers, axiom-type analysis of why, for a finite substratum, the silence is structural rather than stipulative" |
| D472, D473 | ch14:184; FULL:3786, its mirror | "They do not deliver content of the type required to bear on internal complexity-class structure." → "For a finite substratum, they do not deliver content of the type required to bear on internal complexity-class structure." |

## The wordings

**The two kinds of silence.** The silence on P vs NP rests on the conditional BQP ceiling alone, which is consistent
with either answer (Computation §5.2–5.3; ch14's neutrality paragraph), and holds without a finiteness condition. The
structural claim, that the axioms deliver no content of the type that bears on asymptotic complexity classes, rests on
the argument of ch14:184 (Computation:178), whose premise is stated "for a finite substratum"; Main:46 and :62 leave
the cardinality of S open. Each record scopes only the structural claim and leaves the general silence unconditioned.

**D469, D470 (F1).** The sentence restates the structural-silence result and its negative content, "physical-substrate
axioms do not bridge to asymptotic complexity-class content", which is the structural claim. The prefix "For a finite
substratum," governs both the result and the clause after the colon, as the prefix of D466 and D467 governs their
sentence. The sentence opens its line; only its first letter changes case. The rest of the paragraph, which places
framework-relative content at conditional boundaries within the BQP ceiling, is not a structural-silence claim and is
unchanged. A narrower insertion after the colon would leave "the structural-silence result" itself unconditioned.

**D471 (F1).** The summary names two claims: §14.8 develops "the framework's structural silence", and gives an
"analysis of why the silence is structural rather than stipulative". Adding the condition to the whole summary would
put the neutrality item, which holds without it, under the condition, and erase the distinction Q10 requires. The record
therefore follows D465 ("the framework is silent, and for a finite substratum *structurally silent*"): the silence is
named without condition, the structural silence with it, and the reason why the silence is structural carries
"for a finite substratum," as D465's second insertion does ("for a finite substratum, the silence is not a chosen
agnosticism"). Only those two phrases change; "neutrality between both answers" and the rest of the line are
unchanged.

**D472, D473 (F2).** The sentence is the premise of the conclusion D467 scopes ("For a finite substratum, the
framework's silence on P vs NP is therefore not a chosen agnosticism"), and its support in the same paragraph is
stated for a finite substratum. The record adds the same prefix, so the premise and the conclusion carry the same
condition. The sentence begins mid-line after the full stop of "… while the computational ceiling also uses §14.4.";
the capital "For" opens the sentence and "they" takes lower case. The preceding sentence already reads "finite
structures for a finite substratum" at H and is unchanged.

## Not recorded

- The paragraph lead "**The silence is structural, not stipulative.**" (ch14:184, FULL:3786), the heading of the same
  text at Computation:174, and the noun phrase "structural silence" at Computation:204 ("the OI framework's structural
  silence on P vs NP"). Q10 leaves them scoped by reference to the finite-substratum argument that follows them, as
  ruling (c) of the Q7 correction review left that noun phrase. Only the noun phrase is unchanged: D476 (Q11) scopes
  the clause "because the latter cannot deliver it" in the same sentence.
- The bounded completeness sweep that Q10 requires before final pinning is a separate step and is not part of these
  records.

## Checks (from git objects; H, and `edits.json` with the 458 records as committed at `1ab6fa73`)

- **IDs.** D469–D473 are contiguous after D468. None occurs among the 458 records, in `retired_ids` (empty), or, by
  `git grep` over every local and remote-tracking ref tip, anywhere (control: the same search finds D468).
- **Uniqueness.** Each `old` occurs exactly once in its file at H, on its declared line and at its declared byte span.
- **Overlaps.** No span of a new record overlaps any of the 458 records' spans at H or another new record. D472 ends
  587 bytes before D467 on ch14:184, and D473 587 bytes before D468 on FULL:3786; D469 lies 4,003 bytes after D454
  (ch14:188) and D470 4,003 bytes after D455 (FULL:3790); D471 lies 4,359 bytes before D099 (book/README.md:100). No
  site lies inside an existing splice, so no record is re-cut.
- **Application.** All 463 records apply once each on H; each Q10 `new` occurs once in the result and its `old` not at
  all.
- **Mirrors (§A.14).** D470 and D473 carry the `old` and `new` bytes of D469 and D472; with all records applied, the
  ch14 lines carrying the new text and the FULL lines carrying it are byte-identical. book/README.md has no FULL
  counterpart.

## Totals

463 edit records (458 + 5), 461 splices (456 + 5; D032 and D039 stay retained unchanged) in 48 files; no file is added.
Class counts of §32.2, derived as for Q8: 185 unchanged, 193 moved, 5 same bytes with a changed line, 4 withdrawn,
12 re-cut, 66 added (61 + 5). `edits.json` and `ledger.json` are not rebuilt and no pin changes; the pinned
`preserve_check.py --reconcile` run is owed on the rebuilt files at re-pinning, after the review. No `.tex` or PDF is
regenerated.
