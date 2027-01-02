# C1 · The three-body argument, complete in Lean

*Corrected after the attack by CX (`../CX/REPORT.md`, part 2, G1 to G4) and the Lean audit LX (`../LX/REPORT.md`, findings 11 and 16). "CX" and "LX" mark what comes from there.*

**Words.** *Pair sign*: constant product XX·YY·ZZ of a pair. *Triangle*: product of the signs of pairs 12, 13, 23. *Even / odd*: triangle +1 / −1. *Note*: an answer written down and kept beside the run. Tags as in the brief.

## Answer
1. **Question 11: yes.** From eight rules in words, the whole argument is checked by machine, construction included: the triangle is −1 [Lean `triangle_odd`]. For like bodies every pair is odd [Lean `like_bodies_odd`]. Nothing quantum is assumed. Averages may lie in any ordered commutative ring, so also in the reals.
2. **What is new against #2184.** The construction is in Lean. Silence is named in the theorem. Gentleness is split into two rules, and one turned body suffices. The chance ¼ isn't used. Already in #2184: one quarter turn is enough, and only the product of three separate signs counts, so no free turning and no like bodies. Keeping notes instead of sorting isn't weaker: a rule that holds beside every note says the same as the rule for sorted runs (CX).
3. **Silence was unnamed in the sign theorem and in the assessment's row "odd sign".** What is seen on two bodies mustn't depend on the question put to the third. The longer reconstruction of #2184 does name it (its assumption 5; CX). Without it an even world obeys everything else [Lean].
4. **No rule can be dropped.** For each of the eight there is an even world that breaks only this one [Lean, 9 worlds]. All eight hold together in a 16-preparation table computed from quantum theory [Lean for the rules, finite for the origin of the table; CX finds the same table with own matrices, numerical].
5. **Question 10: gentleness on the compared pair alone isn't enough.** An even world ("careful links", CX) obeys the other seven rules. Its reading of ZZ leaves XX, YY, ZZ of the pair as they were, also beside everything else, and the two single Z answers alone and together. It fails in one point: the Z answers of the pair don't keep their **relation to the third body and the notes** [Lean, 42 preparations]. Each of the other rules is just as necessary.
6. **With errors:** the rule errors, counted by use, add up to at least 2 in an even world [Lean]. So some rule is off by at least 2/41 ≈ 4.9 %. An even world with every statement within 1/15 ≈ 6.7 % exists [finite, CX]. These errors are losses in *averages*, on the scale from −1 to +1. For a statement that should be sure, the chance of a wrong answer is half of that: 2.4 % and 3.3 % (LX).

All rules are supplied. None gets a physical cause here.

## The interface (`Three.lean`)
A world has preparations (acts done and notes kept are part of them), two tests (one single question per body; a full comparison of a pair with one question to the third body), and acts (quarter turn; read ZZ of 12 into note n; read ZZ of 23 into note m). A test gives averages that add up and respect ≤; no finiteness, no linear states, no reversibility. The interface itself supplies one thing more: a full comparison can be read in one run beside a question to the third body, for every preparation (CX). Each rule allows an error e.

| Rule, in words | Uses (different statements) | Where |
|---|---|---|
| **Start**: some preparation has X sure on all three | 6 (3) | beginning |
| **Extended sum rule**: a comparison has the average of the product of the two single answers, also times the third answer and notes, for every preparation | 17 (13) | every step; once on the untouched bodies, 12 times after a reading |
| **Silent**: a pair doesn't show what the third body is asked | 2 (2) | ZZ of 13 beside X₂; ZZ of 12 beside Y₃ |
| **Constant product** | 3 (3) | 23 beside X₁; 13 beside X₂; 12 beside Y₃ after the turn |
| **Gentle, same pair**: XX, YY, ZZ of the read pair stay, also beside the third answer and the other note | 4 (2) | XX₁₂·X₃ at the first reading, X₁·XX₂₃ at the second |
| **Gentle, overlapping**: answers to Z, Z on the read pair and one question to the third body stay | 2 (1) | n·Z₁Z₂ when 23 is read |
| **Repeatable**: the note equals ZZ afterwards | 4 (2) | both readings |
| **Quarter turn** of body 1: X answers as Y did, Y as −X, Z as Z, also in products with the rest | 3 (3) | once, at the end |

**Proof.** X sure: XX₁₂·X₃ = +, so X₁·XX₂₃ = +. Read ZZ₁₂ → n, ZZ₂₃ → m. Then ZZ₁₃ = nm, X₁YY₂₃ = s₂₃m, X₂YY₁₃ = s₁₃nm. Turn body 1: XX₁₂Y₃ = s₁₃nm, YY₁₂Y₃ = −s₂₃m, ZZ₁₂ = n. Their product is −s₁₃s₂₃, and it must be s₁₂.

**Comparison.** Written before I opened the older proofs (`ACCOUNT0.md`; silence was still missing there, and Lean found it). Same skeleton as `sign_bound` and DX. `sign_bound` hides silence: one number stands for the same average in several tests.

## Which rule excludes the even triangle?
- **The bound alone** [Lean `even_bound`]: sum rule, silence, constant product and the quarter turn, with no gentleness, give 2⟨X₁X₂X₃⟩+⟨ZZ₁₂⟩+⟨ZZ₁₃⟩+⟨ZZ₂₃⟩ ≤ 3 for *every* preparation of an even world. So a weaker condition that is enough is: **one preparation above 3**. That it is the weakest isn't proved (LX). Gentle reading is one way to get it.
- **Exact form** [proof]: sum rule and constant product leave one possible law for a full comparison. A table of single answers fits the even triangle exactly if none of these laws has a negative chance. After two gentle readings one chance would be −1/2 (given the notes and Y₃) [finite].
- **World "fresh links"** [proof; 32 preparations Lean]. A body has an arrow r, or two bodies are joined by a rotation M (average of a·b is a·Mb). A comparison draws D = diag(x,y,z) with xyz = +1, chance (1+r·Dr′)/4 or (1+tr(DᵀM))/4, and leaves the fresh link D. Chances are ≥ 0 because every rotation has tr ≥ −1. This allows free turning, any number of bodies, and all pairs even. It is the older Even world. CX tried to break it and couldn't. **But it isn't gentle to its own pair:** if Z of body 2 is sure, reading ZZ₂₃ takes its average from 1 to 0 (CX). My 32 preparations contain no such body, so I had missed it.
- **World "careful links"** (CX; own rebuild). The same, but an arrow along Z stays, and then the other body of the pair is read in Z too. All single Z answers of the read pair stay, alone and together [Lean `careful_alone`; `careful_sharp` shows a body sure in Z]. Seven rules hold [Lean `careful_ok`, 42 preparations; finite, 66 preparations from five starts]. Only "gentle, overlapping" fails [Lean `careful_fails`]. *Limit:* quarter turns of body 1 only. For slanted arrows this recipe isn't gentle. Whether an even world can have free turning *and* this gentleness on the pair is open.
- **So swapping links can't show the sign** [proof]: links 12 and 34 and a comparison of 23 give s₁₄ = s₁₂s₂₃s₃₄, which is true for like bodies of either sign. Links between two bodies and full comparisons always close in rings of even length. One needs an agreement that *three* bodies hold at once. Here a reading makes it that is gentle beside the third body.

**Level of gentleness.** Averages are enough, not whole laws. The first reading needs G1. The second needs the averages of X₁·XX₂₃ with body 1 linked, and of n·Z₁Z₂: beside another body and beside a kept note, so G4 for averages (I had written G3). This is the demand line B has to meet. G0, G5 and G6 aren't needed: each pair is read once.

**Smaller contradictions?**
- *Two bodies:* none [proof]. Renaming Y of one body changes the pair sign and only runs the quarter turn backwards.
- *Two directions:* with XX and YY only there is no product to fix. Single Z questions serve for one step only (ZZ₁₂ and ZZ₂₃ give ZZ₁₃), but the comparison ZZ is needed.
- *No turns:* settled bits with Y = XZ obey the rest and are even [Lean]. Half turns don't help: they keep every pair sign, and these bits have them [proof]. The quarter turn is used for one fact only: XY·YX·ZZ has the sign opposite to XX·YY·ZZ.
- A quite different argument with fewer uses of the sum rule: not searched.

## The worlds (`worlds.py`, `Models.lean`)
| World | Triangle | Breaks only |
|---|---|---|
| quantum bodies (exact amplitudes) | −1 | nothing |
| settled X, Y, Z | +1 | constant product. Lean excludes the signs (+,+,+); other signs fail because the start shows +,+,+ for every pair [proof, from the table; LX] |
| settled bits, Y = XZ | +1 | quarter turn |
| only Z can be made sure | +1 | start |
| labels: comparisons kept apart from single answers (after DX) | +1 | sum rule; it holds for untouched bodies [finite] |
| comparison by two single readings | +1 | gentle, same pair |
| fresh links; careful links (CX) | +1 | gentle, overlapping |
| notes are fair coins | +1 | repeatable |
| body 3 answers Z reversed if body 2 is asked X or Y | +1 (−,+,−) | silent |

Written by hand to test logic, not candidates for nature. In two of them (Y = XZ; only Z sure) there is one preparation and every act does nothing.

## Outside, inside, and the step between
- *Assumptions imply the result*: Lean. *A model meets them*: Lean for the table, as a list of chances. *An inhabitant can do it*: **not shown.** Needed is a contact that reads ZZ and nothing else, and spares the neighbour's ZZ.
- *Inside:* every error in the list can be counted, and only those in the table matter. If they sum to less than 2 with the given multiplicities, the triangle is odd. No look at hidden contents is needed.
- *Outside:* nothing is said about contents. By DX the odd result excludes contents settled body by body.
- *Better equipment* can only lower the errors. *Other bodies* don't matter. *Repeated use* isn't touched.

**Three origins of the sign**
| | In the law | Hidden | Made by the contact |
|---|---|---|---|
| the theorem | unresolved | unresolved | unresolved: it fixes the sign of a constant product and doesn't say why the product is constant |
| fresh links (even) | inapplicable: no XX, YY, ZZ before the contact | excluded: no opposite result exists | supported: the step is the draw of D; the sign xyz = +1 is written into it by hand |

## Relation to the literature [source: the last round's `LITERATURE.md` only]
- *Höhn 2017:* three carriers are all odd, or one odd and two even: exactly triangle −1. His fact "XX·ZZ and XZ·ZX are opposite", from a rule on incompatible questions, is what our quarter turn supplies.
- *Dakić and Brukner 2011:* even changes on 12 and 23 make pair 13 odd, chance −1/6. The same triangle, from limited information, local tomography and continuous changes of pairs.
- Ours has neither local tomography nor a pair turn, but gentle reading beside others. I claim no new insight into the sign, only separated premises and a machine check. Priority wasn't searched.

## What fell
"Only ZZ of the overlapping pair is spoiled" in fresh links; "it needs less than we said" (mostly known); 2/13 as a useful value, which also needed Y of body 2 renamed in the meddling world (all CX). My first list of seven rules, without silence.

## Attack this first
1. Does the rule **gentle, overlapping** already contain the three-body agreement? It is stated for single answers Z₁Z₂, with the sum rule as bridge to ZZ₁₂.
2. Do the rules say too much by asking "for every preparation"? Only the statements counted above are used.
3. "Fresh links" for all turns and many bodies is on paper. Careful links has quarter turns of one body only.
4. `quantum_ok` checks a table. That the table is quantum rests on `worlds.py` and on CX's matrices.
5. The gap between 2/41 and 1/15. In the mixture one preparation is one preparation in each of 22 worlds, chosen by a hidden label; notes don't show the label.

`check.sh` rebuilds everything except CX's numbers (`../CX/own2.py`), about 47 CPU seconds; log in `check.log`. CPU used 139 of 145 seconds.
