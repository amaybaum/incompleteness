# What survives small errors

28 December 2026. Round 5. Paper only; nothing here is checked in Lean. The author of this text wrote the statements, the critic checked them on 28 December 2026. Marks: **[c]** confirmed by the critic; **[c+]** corrected or improved by the critic, printed in the corrected form; **[K]** an argument of the critic, read by the author as second reader.

**The question.** The theorem assumes perfect records, perfect undoing and exact rules, and concludes that single-cell readings are enough. Real devices have errors. Which steps survive?
**Words.** A *sharp* state is a boundary state of a cell; for a cell this is the same as fully known. a′ is the opposite of the sharp state a. A *contact* lets a cell act on a second cell, the *recorder*. From a *blank* start the recorder records nothing. The *half turn* about a sharp question keeps its two certain states and reverses everything at right angles. *Nothing covert*: a sequence of half turns that does nothing to a free cell does nothing to a linked one. The *two rules*: everything done is made of undoable contacts, changes of single cells and fresh cells, and states never told apart in this way are the same. Rounds 1 to 4 are earlier stages of this work.
**Size.** ‖x − y‖ is at most 2 for two states; 2 means that some reading the states allow tells them apart with certainty. No law enlarges it. ε is a small error.

## 1. The assumptions with an error
| Assumption | With error |
|---|---|
| Chances kept | the chance of the question changes by at most ε, for every state of the pair |
| Record | "yes" with chance ≥ 1−ε after a, ≤ ε after a′ |
| Undoing | a law leads back up to size ε, also beside other cells, with one ε for all groups |
| A sharp cell is unlinked | chance of a at least 1−t ⇒ the whole is within δ(t) of "a beside the rest", δ(0) = 0. **The function δ must be given** (section 3) |
| A contact acts on a linked pair as on a pair alone | errors multiply with the number of contacts; kept exact here |
| Fact 1, strong links | the statistics keep a gap γ from all mixtures of separate cells |
| Fact 2, three balanced questions | each value off 1/2 by less than 1/4. This limit is exact |
| Two rules, about states never told apart | "states that N steps tell apart by at most τ are within f_N(τ)" **[c+]** |

## 2. Which steps survive
| Step | With errors |
|---|---|
| "Chance 0 at a and a′, so 0 for all states" | survives: at most t at both gives at most 2t everywhere **[c]** |
| "Certain, so a product" | survives with δ; this is the main loss |
| Repeating a contact many times | survives, section 4 |
| Fact 1 gives a blank start | should survive if γ exceeds the total error; not worked out |
| Exactly three numbers | for a fixed count of numbers and a given δ a threshold for ε exists; it may depend on these, and none is known **[c+]** |
| Nothing covert | breaks as worded, since its premise is never exactly met; needs its own error κ |
| "What single cells miss stays without effect" for one contact | section 7 |
| The same for groups, through the two rules | the second rule has a form with an error, but **the argument breaks**: the number of later contacts is unlimited, so small leaks add up **[c+]** |

## 3. Nearly sharp, so nearly unlinked?
Let a cell show a with chance 1−ε.
- **Quantum theory:** the distance from "a beside the rest" is at most 2√ε + ε (standard). A bound c·ε is impossible: √(1−ε)|00⟩ + √ε|11⟩ has the x-x correlation ⟨XX⟩ = 2√(ε(1−ε)). For a cell that is sharp in z, beside anything, it is 0. **[c]**
- **Visible part, round cells, any world:** given a reading of chance p on the rest, the cell's vector differs from p·a by at most 2√(pε). **[c]**
- **Hidden part, general bodies: no fixed rate.** Take quantum pairs with a further number h, |h| ≤ λ^(1/q), λ the smallest eigenvalue of the density matrix of the pair and q > 0 fixed. A sharp cell is exactly unlinked, but near sharpness h can be of order ε^(1/q), for any q. All undoable quantum contacts keep this body. So **for pairs alone** undoable records don't force a rate. Groups of three and more: open. **[c+]**

## 4. Limits aren't needed: a finite form of the repetition theorem
By repeating a recording contact, and by limits of this, one gets a contact with a blank start, or some odd number of repetitions reverses **every** start of the recorder. A finite number is enough.
> **[c+]** V is the exact symmetry by which the recorder differs after a and after a′, with V r = −r; the cell has m numbers, j = ⌊(m−1)/2⌋. For every whole number Q: either some k ≤ Q^j repetitions give an exact or nearly exact record **and** blank start (up to an angle π/Q), or some V^k, k ≤ Q^j, is within an angle π/Q of the complete reversal.

*Proof.* If V keeps a direction, k = 1. Otherwise V reverses some directions, r among them, and turns j planes or fewer by angles πα_i. By Dirichlet's theorem some k ≤ Q^j has all |kα_i − p_i| ≤ 1/Q with whole p_i. Halve k and all p_i while all are even. If k is odd, r is reversed; an even p_i gives a nearly blank direction, and if all are odd, everything is nearly reversed. If k is even, r is blank and a plane with odd p_i is nearly reversed. ∎ (Random cases tried by two programs: no failure.)

**Rough count, not a bound [c+]:** with error ε for each contact the total is about 2kε + π/Q, so of order √ε for m ≤ 3. If contacts can be undone only nearly, V is only near a symmetry. For a ball the distance is of order ε; for other cells this isn't shown.

## 5. Half turns nearly reverse what single cells miss
**Lemma [c+].** Let x, y be states of a pair with the **same single-cell readings** and η = x − y. The contact keeps chances and records right up to ε from two opposite starts r, r′; the blank starts w, w′ are opposite too; first undoing and then doing the contact with partner w returns the linked cell up to ε′. δ is increasing and concave. Then the half turn S satisfies **‖Sη + η‖ ≤ 4δ(4ε) + 2ε′**.
*Proof.* With start r, recorder and cell disagree with chance at most 2ε at a and a′, so at most 4ε for every state. Let this split into parts u and v for the recorder's two answers, of chance p and 1−p. Given the answers, x is within pδ(u/p) + (1−p)δ(v/(1−p)) ≤ δ(4ε) of a mixture of "sharp cell beside cell 2"; the same for y, with the same mixture. So the contact leaves at most 2δ(4ε) of η. The same for r′. As r + r′ = w + w′, the effects with w and w′ are opposite up to 4δ(4ε). S is "undo with w, then do with w′". ∎
If "undone" means the other order, contact first, put ε′/(1−ε′) for ε′ **[c+]**.

**With "nothing covert" up to κ [c+].** Let three half turns about perpendicular axes return every state of a pair up to κ. Three uses of the lemma and division by 2 give
> **‖η‖ ≤ 6δ(4ε) + 3ε′ + κ.**

What single-cell readings of a pair miss is then small. With δ(t) ≈ 2√t this is 24√ε + 3ε′ + κ: it says something below about ε = 1/144, if ε′ and κ are small. (The author redid the critic's improvement by hand: right.)

## 6. What can't be bounded
**For pairs alone** there is no bound on the size of the missed part without "nothing covert" or the two rules, even at ε = 0 **[c+]**. Example: quantum pairs with an idle number h (one that no contact shows), |h| ≤ λ, the smallest eigenvalue of the density matrix. Records and undoing are perfect. At the evenly mixed state h reaches ±1/4, and a reading with chance 1/2 + 2h would tell these two states apart with certainty. "Nothing covert" and the two rules both exclude this number. No full world of this kind is known. So one should bound **what the missed part can do**, not its size.

## 7. Recommended theorem: "small leak"
> Exact questions, three numbers per cell, a contact acts on a linked pair as on a pair alone. For every sharp question there is a contact with a blank start; chances, record, blank start and undoing, free and linked, are right up to ε. "Sharp means unlinked" holds with the function δ. Let h be any law of a pair that another law undoes up to ε. **If two states of a pair agree in all joint single-cell readings, then after h all joint single-cell readings differ by at most C·√(δ(4ε) + ε)**, where C depends only on the count of numbers of a pair.
>
> *Not proved. The size is a guess. That some bound exists which goes to 0 with ε, for fixed δ and fixed counts, follows by a limit argument on paper* **[K]**.

So the open task is an **explicit** bound.
- **At ε = 0** the leak is 0. This is proved in Lean, for every one-to-one law that keeps the states of a pair. It needs neither "nothing covert" nor the two rules.
- **The limit argument [K]:** if the leak stayed above some number while ε → 0, the bodies and laws would have limits without error, but with a leak, against the exact case. The author read it and found no gap.
- **First step:** the lemma of section 5.
- **Second step:** the exact proof uses a scalar product that every undoable law keeps. Nearly undoable laws nearly keep it. **[K; confirmed by the author, redone by hand]** Let D be the dimension of the pair's space, B the hull of the states and their negatives, h a law and h̃ another with ‖h̃h − 1‖ ≤ ε < 1. Then h is one-to-one and h⁻¹ = (h̃h)⁻¹h̃ enlarges by at most 1/(1−ε), so (1−ε)B ⊆ hB ⊆ B. The volume factor of h lies between (1−ε)^D and 1. Hence the second moments of B, and with them the scalar product, change at most by factors between (1−ε)^(D+2) and (1−ε)^(−D): about (D+2)ε.
- **Third step, open:** write out the rest of the exact proof with errors. It has finitely many steps. At its end stands 2|η|² ≤ (errors), with η the part that single cells miss, hence the square root in the guess.
- **No better than linear, pairs alone [c]:** replace a perfect contact, with chance ε, by one that turns the idle number of section 6 into a visible one. The chance of "both yes" is then different by ε/2, while undoing fails by at most 2ε.
- **Not examined:** many contacts, larger groups, facts 1 and 2 in place of the blank start.
