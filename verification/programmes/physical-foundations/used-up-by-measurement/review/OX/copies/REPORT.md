# Two equal pairs give 2√2: independent check (OX)

**Answer.** `copies_bound` is right. I redid it from finite distributions, so that no step is left on paper (`TwoCopies.lean`, standard axioms, no sorry). Equal and independent pairs, silence, and joint questions with the right statistics are each needed. Near-side structure is supplied, but not quantum theory as a whole.

## 1. Premises in physical words
Near side holds carriers 1 and 3, far side 2 and 4. c(a,b) = mean of near answer × far answer, answers counted ±1.

| Premise | What it says | Without it |
|---|---|---|
| Joint question | X₁X₃ and Z₁Z₃ can be asked together, in one run | S = 4 (world Z) |
| Sum rule | Each comparison, asked in that joint run, has beside the two far answers the same law as "product of the single answers" in the *other* run, where X₁ and X₃ (or Z₁ and Z₃) are asked singly. No would-be answer is assumed | S = 4 [Lean `reached_with_error`, error ½] |
| Independence | the two pairs side by side have product statistics | S ≤ 3 for equal pairs, reached [Lean `dependent`, `dependent_pairs`] |
| Equal pairs | what can be prepared once can be prepared twice | both S = 3 possible [Lean `different_pairs`] |
| Silence | the mean of the *product* of the two comparisons doesn't change when the far question on pair 1 changes, pair 2's being fixed. Two equalities; not needed for all four far pairs | S = 4 [Lean `without_silence`] |

Not needed: fair answers, far side first, half-step, a sign, local tomography. Only means enter; equal laws are more than enough. A constant sign in the sum rule changes nothing.

## 2. Sharpest forms [Lean]
- Two different independent pairs (`bilinear`): (c₁₁+c₁₂)(c′₁₁+c′₁₂) + (c₂₁−c₂₂)(c′₂₁−c′₂₂) ≤ 4.
- Equal pairs (`quadratic`): (c₁₁+c₁₂)² + (c₂₁−c₂₂)² ≤ 4, so S² ≤ 8. Reached.
- Pairs with any dependence (`dependent`): S + S′ ≤ 6.
- Would-be answers (`existing`): if each near carrier has both answers in every run (they may depend on the far act) and the same product of comparisons is silent, one of the two pairs has S ≤ 2; for equal pairs S ≤ 2. Reached. No new silence is needed.

**The chain** for equal, independent, silent pairs: 4 → 2√2 → 2. The first step is made by the joint question *with* the sum rule, the second by the existence of both near answers in one run. Each number is reached.

## 3. Is quantum theory smuggled in?
**In part.** The premise says that two comparisons fit together although the single questions don't. That pattern is a real piece of quantum structure, and it is supplied. It isn't equivalent to quantum theory: the sign-free law T fits it too, with S ≤ 2 [reading of line Q], and no angle, sign or state space enters. The number 2√2 comes from independence (products) and silence.
For carriers that the far side steers, the sum rule is a near-side statement: for every preparation of carriers 1 and 3, the comparison has the same mean as the product of the single answers.

**With errors** [Lean `with_errors`]. If each comparison's mean beside the far answers misses the product by at most ε, and the visible change is at most η, then **S² ≤ 8 + 16ε + 4η**. For η = 0 this is reached for every ε from 0 to ½. So there is a bound below 4 exactly for ε < ½. If the comparison disagrees with the product in a share δ of the runs, ε = 2δ, and δ < ¼ is enough.

**Where the worlds fail**
| World | Earliest premise that fails |
|---|---|
| Z, Z with T, the 1,225 survivors | the joint question: both comparisons together would depend on both bits of one half, which the one-bit condition forbids for every finite plan. One comparison alone isn't excluded, and gives no bound |
| #2152's carriers with any link | silence, once S > 2: both answers exist, and the product is visible (`existing`) |
| L* twin (S = 3) | silent and repeatable, so joint question or sum rule must fail; I didn't locate where |
| L* (S = 9/4) | the theorem says nothing |
| `box_world` | it has one pair only. By `two_boxes` it can't be placed beside a copy with these questions |
| odd ledger | none in one shared ledger; its letters give S ≤ 2 |

*Held back:* a section that compares this theorem with section 7.4 of arXiv 2009.04994, with its Lean file and program. The two don't agree as we read them. It stays with the owner until they decide how to proceed.

## 4. Open
A mechanism for the joint question with the sum rule. A proof for turned pairs without symmetry. Whether the bound is new: arXiv 2009.04994 has 2√2 numerically; Barnum and others (2010) get quantum correlations from full local quantum theory and silence [memory].

*Reproduce:* compile `TwoCopies.lean` with Lean 4.33.0 and Mathlib. CPU about 45 s.
