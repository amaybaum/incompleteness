# Preservation of the SQ4 scope correction

**Accountable issue.** #1169. **Guiding pull request.** #1277.

**Basis.** AGENTS.md §A.46 item 8. OA-2 Theorem E(b) and Corollary E1 are stated on `main` with
hypotheses that a counterexample meets literally, in the readings named below, while the conclusion
fails. OA-3 N4.3 step 4 and N4.4 use joint indicators of a record that includes label cells, without
stating that these must be excluded; the counterexample does not refute them. `SYNTHESIS-r3.md` T5
(:607–611) already records that step 4 presumes something unstated. No record on `main` gives the
counterexample or the corrected scope. The records that carry the statements are pinned by digest and
stay unedited, so the correction needs a record that cites them. The owner approved that form:
"Confirmed, proceed as suggested" (`amaybaum`, 15 November 2026; #1169 comment 6894115930 for the scope
correction, #1277 comment 6894228476 for one citing note on `main`). Preparing this record for landing
was approved on 27 December 2026: "Yes, close those four and prepare #1277 for landing" (`amaybaum`,
recorded at #1277 comment 8124396084, 15:57:49Z). The merge is a separate owner decision (§A.45 rule
7).

**Goal link (§A.47).** Correction of unsupported statements in records on `main`. It advances no
priority item.

## What is preserved

| File | Content |
|---|---|
| `AUDIT.md` | the proof-dependency audit; Finding CX-1 (§2.1); E(b) and E1 at the supported scope (§2.2); N4.3 and N4.4 (§3); sources (§6) |
| `SCOPE-NOTE.md` | the ten records on `main` that state these results, each quoted, with the scope at which it is supported |

**Result.** Two parts.

1. **Counterexample.** An additive bijection on four binary cells meets every stated hypothesis of E(b)
   at horizon 2. Under held-at-use herald typing, or with single-tick effects, its prepare–measure
   fragment has no preparation-noncontextual model. One earlier record value is held only in a label
   cell, which the convention C-PM excludes from effects.
2. **Supported scope.** E(b) and E1 hold when the ontic record leaves out label reads and either
   (H4′) holds or heralds are ensemble-conditioned. (H4′) says that the part of the latest held record
   that C-PM allows determines every earlier available read, by one function for all preparations. The
   same label-free typing gives N4.3 and N4.4 their supported scope.

**Limits.** This does not refute OA-2 or OA-3 at the supported scope. The counterexample comes from the
label convention: it is not a witness of nonclassicality, says nothing about a physical observer or
about OI's own rules, and gives no route to quantum mechanics. (H4′) is a hypothesis, not derived. No
manuscript cites these results. Physical sourcing of measurement stays NOT PASSED.

## Verification status and remediation

Evidence layer: hand derivations written out in `AUDIT.md`. There is no kernel proof, and no
computation is retained. Nothing here is an established claim (§A.46 item 1).

| Claim or obligation | Current evidence | Accountable issue | What would close the gap |
|---|---|---|---|
| CX-1 and its two variants (`AUDIT.md` §2.1) | written proof; model reviews listed below | #1169 | a retained exact check of the three finite instances, or a kernel proof |
| E(b) and E1 at the supported scope (`AUDIT.md` §2.2) | written proof; model reviews listed below | #1169 | a retained independent proof check, or a kernel proof |
| N4.3 and N4.4 at the scope of `AUDIT.md` §3 | written argument; model reviews listed below | #1169 | a retained independent proof check, or a kernel proof |
| Scope readings of the ten records | quotations and blobs checked in review | #1169 | a new check if a listed record is superseded |
| Which herald typing E3 uses | open (OA3:124–128) | #1169 | a decision on the typing, with its reason |
| (H4′) | named hypothesis | #1169 | a derivation, or an owner decision to use it as a premise |
| Whether R-lin with (xiii) reaches a CX-1 configuration | open | #1169 | a proof, or an explicit instance for the actual rules |

#1169 comment 8124397101 lists these obligations as open. This table authorizes no work (§A.45 rule 3).

## Reviews

All reviews are by automated reviewers other than the writer. They are evidence of review, not
independent mathematical verification.

| Review | Object | Verdict | Text |
|---|---|---|---|
| r1, 15 November 2026 | `e14780ef` and `c350920c` | ACCEPT WITH CHANGES; CX-1 re-derived by hand | not retained; summary at #1277 comment 6894425720 |
| r2, 15 November 2026 | `aa23f214` | ACCEPT WITH CHANGES | as above |
| r2 addendum, 15 November 2026 | `41dd6440` | ACCEPT | as above |
| Landing review, 27 December 2026 | `eb1d04b7` | ACCEPT WITH CHANGES; twelve required changes, all applied, with its optional ones | `REVIEW.md` in this directory |
| Confirmation of those changes, 27 December 2026 | `25651dfa` | CONFIRMED WITH NITS; three required corrections, applied, with its optional ones | recorded on #1277 |
| Check of the last corrections | the commit after `25651dfa` | recorded on #1277 | recorded on #1277 |

Because the texts of the first three are not retained, nothing here rests on them.

## Off-`main` references (§A.42 item 8)

`AUDIT.md` §6 classifies each one. All are provenance. P0 r3 on draft PR #1268 is cited for the first
statement of a sufficient condition that `AUDIT.md` §1 states and proves itself, and for a
counterexample that this record reports and does not use. #1268 stays open.
