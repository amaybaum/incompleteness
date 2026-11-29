# Q4 corrections: finding → record trace (DRAFT, not adopted)

Authority: owner decision Q4, #1477 comment 7251598127 (`amaybaum`, 2026-11-29T06:01:19Z). It authorizes five records
for findings A–C of the scientific delta re-review, under the owner's constraints quoted there: "State the precise
conditions established by GR §8.5(b)"; "Preserve the distinction between horizon calibration, the area-law coefficient
and the entropy bound"; "Introduce no stronger scientific claims or unrelated editorial changes"; "Keep all five
records in a separate, independently reviewable commit"; and, for C, "verify that the qualification applies to the
precise entropy-bound claim being made, rather than mechanically importing the qualification of the area-law
coefficient". H = `feca0cd4368d8845ea9570f77844df19098b81d8`.

Source of the findings: `evidence/reviews-20261128/scientific-delta-rereview-12ee265f.md` on
`tools/a1-evidence-reviews-20261128` (at `1c33b4864eab5b8e96e55b4b9098ad8df33b3d9d` and, with the same blob, at
`97bd77ee55143136a826a57bd5e11beea0bd269c`), sha256 `1959045756fc468661496c77cc3000065414e109fcef892bed1693da2c6a069f`,
Findings A–C.

Goal link (§A.47): A1 retirement (#1169, #1477). These records decide whether the edit set states the horizon
calibration, the area-law coefficient and the entropy bound at appendix-a:117, Structure:467 and ch14:144 with the
conditions under which the corpus establishes them; they decide no other question.

Records: `q4-edit-records.json`, in the form of `q3-edit-records.json`, with `finding` "delta re-review finding A|B|C,
Q4" and `row` `X-70` (the H-count row, as D420–D437).

## The conditions GR §8.5(b) establishes

GR §8.5(b) (GR:627 at H) states (C1′) ħ = c³ε²/(4Gσ), (C2′) ε = 2√σ l_p and (C3′) S = A/(4 l_p²) under one set of
conditions: "H-count holds for the hidden sector of 𝒮, H-slope, H-frame and the H-Hawking conditions hold at its
horizon, the emergent description has local boost structure there … and the symmetric detailed-balance rate ratio
holds". GR:615 and the theorem-level statement (GR:677) give the same list. The three results share the conditions but
are distinct: (C2′) is the algebraic rearrangement of (C1′) ("It inherits that relation's conditions and nothing else",
GR:655); the 1/4 of (C3′) additionally uses the boundary count of one mode per ε² (GR:657).

The records state the list in the book's own form, ch07:260 ("H-count, H-slope, H-frame, H-Hawking, local boost
structure at the horizon and the symmetric detailed-balance rate ratio"), with GR's "the H-Hawking conditions", and cite
[GR §8.5(b)]. ch07:104 and ch07:106 give the same set as "H-slope, H-count, the horizon and frame conditions, local boost
structure at the horizon and the symmetric detailed-balance rate ratio".

## Finding A: appendix-a:117 and FULL:5566

| Record | Site | Old → new |
|---|---|---|
| D438 / D439 | appendix-a:117 / FULL:5566 | "is a self-consistency condition that fixes only" → "is a self-consistency condition, conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]), that fixes only" |

The clause concerns the horizon calibration alone: ε and ħ, "algebraically one relation", which is (C1′) with (C2′).
GR §8.5(b) gives both its conditions, and GR:655 gives (C2′) no others. The condition goes on the calibration clause
itself, so the clause states it, as the classification's criterion requires. The next sentence, on the 1/4, keeps its
own condition ("conditional on H-slope and the further conditions of [GR §8.5(b)]") and is not changed. The two results
stay in separate sentences with separate conditions.

## Finding B: Structure:467

| Record | Site | Old → new |
|---|---|---|
| D440 | Structure:467 | "and the area-law coefficient;" → "and the area-law coefficient, conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]);" |

The sentence names two results, the horizon calibration (C1′) and the area-law coefficient (C3′), and GR §8.5(b) gives
both the same conditions, so one statement after the pair covers each without conflating them. The citation [GR §3–§5]
stays; [GR §8.5(b)] is added where the conditions are stated. The condition is the one Structure:451–504 state as
"H-slope and the further conditions of [GR §8.5(b)]", spelled out.

## Finding C: ch14:144 and FULL:3746

| Record | Site | Old → new |
|---|---|---|
| D441 / D442 | ch14:144 / FULL:3746 | "the entropy bound follows from the framework's commitments at the substratum level," → "the entropy bound follows from the framework's commitments at the substratum level, under the conditions of the horizon calibration (H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio; [GR §8.5(b)])," |

**The claim.** The sentence's subject is "the Bekenstein-Hawking entropy bound (Chapter 7 §7.5)", which "limits the
information content of any region", and the clause edited says that this bound "follows from the framework's
commitments at the substratum level". The claim is about the bound, not the coefficient.

**The bound's own conditions in the corpus.**
- Structure:453 states the bound and its condition: "any horizon entropy in OI's framework is bounded by $A/4$ under
  the conditions of the horizon calibration stated below".
- ch07:61 has the emergent theory satisfy the Bekenstein and Bousso bounds "once $\hbar = c^3\epsilon^2/(4G\sigma)$ is
  fixed", that is, given (C1′).
- Chapter 7 §7.5 (ch07:90–96), the section the sentence cites, obtains S = A/(4 l_p²) from the boundary count with
  ε = 2√σ l_p "fixed in Section 7.4", that is, from (C2′).

In each statement the bound in its Bekenstein-Hawking form, in Planck units, depends on the horizon calibration through
l_p and ħ. It does not depend on the 1/4 alone. The calibration's conditions are those of GR §8.5(b) (C1′, C2′). So the
bound's precise condition is "the conditions of the horizon calibration", Structure:453's phrase, and the record uses
it. That these conditions are the same list as the area-law coefficient's follows from GR §8.5(b), where (C1′)–(C3′)
share one set. It is not imported from the coefficient.

**What carries no further condition.** That the entropy of a bounded region is finite and scales with boundary area is
input E3 (Substratum:80; ch02:60, "a theoretical bound rather than a direct observation"). E3 is assumed, not derived,
so it does not "follow" and is not what the sentence claims; it gives no grounds for leaving the clause unconditional.
H-count includes finiteness of the total system and the conserved energy shell (GR:88 with the 427 records applied; GR §2.3), so the record shows the
finiteness dependence that the finding requires.

**Not changed.** "any region" is not narrowed to horizons, and "at the substratum level" stays. The finding names only
the missing condition, and Q4 authorizes no further change. The computational-bound clause after it is not touched.

## Checks

Run from git objects only, on the 427 records of §32.2 (P's 401 less the four withdrawals, re-cut by
`stale-edit-records.json`, with O-13's records, the Q2 records with the D251/D252 re-cut and the Q3 records) and these
five.

- IDs: D438–D442 are contiguous after D437. None occurs in P (whose `retired_ids` is empty), in O-13, in G1's list, in
  Q2 or in Q3. `git grep` over every ref tip under `verification/` and `evidence/` finds no D438–D449.
- Each `old` occurs exactly once at H, on its declared line and at its declared byte span. None overlaps any of the 427
  records' splices or another Q4 record. Each `old` still occurs exactly once with the 427 records applied.
- Mirrors: appendix-a:117 and ch14:144 are each byte-identical to exactly one FULL line at H. D439 and D442 have the
  `old` and `new` bytes of D438 and D441 (§A.14). With all 432 records applied, each `new` lies on exactly one line of
  its chapter and one line of FULL, and the two lines are byte-identical.
- Counts: 427 → 432 records, 425 → 430 splices, 46 → 48 files (`book/appendix-a-prediction-status.md` and
  `book/ch14-quantum-computing.md` added). The two retained records D032 and D039 are unchanged.
- Under P's checker regexes (`edits_check.py`: `PTR`, `ASSERTS_FINITE`, `INF`, `REG`, `CAPS`, `STRONG_ONLY`,
  `SCOPED`), every `new` has the same matches as its `old`. No register phrase (§A.32/§A.33), no new capitals, no
  infinity or finiteness assertion and no "A1" is added.
- `.tex`/PDF regeneration for Structure and the book follows the execution's build step. It is not part of these
  records.
