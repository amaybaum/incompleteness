# What survives small errors
R, 28 December 2026. Paper only, one author, no critic. **Everything is new and unchecked unless a round is named.**
Size: ‖x − y‖ ≤ 2 for states; 2 means some reading the states allow tells them apart with certainty. A law never enlarges it.

## 1. The hypotheses with an error
| Hypothesis | With error |
|---|---|
| Statistics kept | the chance of the question changes by at most ε, for every state of the pair |
| Record | "yes" ≥ 1−ε after a, ≤ ε after a′, from the start r (and reversed from r′) |
| Undoing | a law leads back up to ε in size, also beside other cells, **with one ε for all companies** |
| Sharp means unlinked | chance of a ≥ 1−t ⇒ whole state within δ(t) of "a beside the rest", δ(0) = 0. **The function δ must be given** (section 3) |
| Pair stays a pair | errors multiply with the number of contacts; keep it exact at first |
| Fact 1 | a gap γ between the statistics and all mixtures of separate cells |
| Fact 2 | each value within 1/4 − μ of 1/2. Exact limit 1/4 (Round 4, K2) |
| Counting | "never told apart" has **no** useful form with an error: small differences add up over many contacts |

## 2. Which steps survive
| Step | With errors |
|---|---|
| "Chance 0 at a and a′, so 0 for all x" | survives: ≤ t at both gives ≤ t at the centre, so ≤ 2t everywhere |
| "Certain, so a product" | survives with δ; the main loss |
| Repetitions and limits (Theorem C, theorem 5) | **survive; section 4.** Cost: number of repetitions × ε |
| Fact 1 against universal recorders | survives if γ exceeds the total error |
| Exactly three numbers | unchanged below some threshold, not computed |
| Principle 4 ("does nothing to a free cell") | breaks as worded: its premise is never exactly met |
| Six-line proof (many powers of one law) | survives, with a square root of the error |
| Group of all pair laws, irreducible parts (theorem 7) | **breaks at once**: nearly undoable laws form no group. The new short proof in L3/OPEN.md survives, section 7 |
| Counting | **breaks at once** |

## 3. Nearly sharp, so nearly unlinked?
Let a cell show a with chance 1−ε.
- **Quantum theory:** distance from a⊗(rest) is at most 2√ε + ε (standard: gentle measurement). Not better: √(1−ε)|00⟩ + √ε|11⟩ has ⟨XX⟩ = 2√(ε(1−ε)), a product with a sharp Z-state has 0. So c·√ε, **not** c·ε.
- **Visible part, round cells, any world with principle 5:** given a reading of chance p on the rest, the cell's vector differs from p·a by at most 2√(pε) ≤ 2√ε. (Given that result, the cell shows a with chance ≥ 1−ε/p.)
- **Hidden part, general bodies: no rate.** Take quantum pairs with a number h, |h| ≤ m^(1/q), m the smallest eigenvalue of the two single-cell states. The body is convex and closed, and a sharp cell is exactly unlinked. But h can reach ε^(1/q), for any q. Some δ(t) → 0 exists for each fixed body (compactness). Whether undoable records force a rate is open.

## 4. Limits aren't needed: a finite form of Theorem C
**Lemma.** V a symmetry of a cell with m numbers (angles in a scalar product that the symmetries keep), V r = −r, j = ⌊(m−1)/2⌋. For every whole number Q there is k ≤ Q^j such that, up to an angle π/Q, V^k has only the factors +1 and −1 on suitable axes, and either both occur (a record **and** a blank start) or only −1 (universal recorder).
*Proof.* If V has the factor +1, take k = 1. Otherwise it has −1 on some axes, r among them, and turns by πα_1 … πα_j. By Dirichlet's theorem some k ≤ Q^j has all |kα_i − p_i| ≤ 1/Q, p_i whole. Divide k and all p_i by 2 as long as all are even; the errors only shrink. If k is odd, r is reversed; an even p_i gives a nearly blank direction, and if all are odd, everything is reversed. If k is even, some p_i is odd: r is now blank and that plane is nearly reversed. ∎ (3,000 cases tried by program: no failure.)
With error ε for each contact the total is about 2kε + π/Q. For m ≤ 3 (one angle) Q ≈ 1/√ε gives a loss of order **√ε**. The same trick serves the reversal R in theorem 5, step 1, with a worse exponent. It may shorten package A in Lean.

## 5. A first step that is short
**Lemma.** Principle 5 exact; a contact for a with record starts r, r′ and starts w, w′, r + r′ = w + w′; statistics kept and record right up to ε; the effect of the contact with partner w on the linked cell can be undone up to ε′; δ concave. Let x, y be states of a pair with the **same single-cell readings**, η = x − y. Then the half turn S of cell 1 satisfies
 **‖Sη + η‖ ≤ 8 δ(4ε) + 2ε′.**
*Proof.* Start r: recorder and cell disagree with chance ≤ 2ε at a and a′, so ≤ 4ε for all. Given an answer of chance p, the pair is within δ(4ε/p) of a sharp cell beside cell 2, and cell 2's state is the same for x and y. As pδ(4ε/p) ≤ δ(4ε), the contact leaves at most 4δ(4ε) of η. The same for r′. Since r + r′ = w + w′, the effects with w and w′ are opposite up to 8δ(4ε). S is "undo with w, then do with w′". ∎
**With principle 4 up to κ** (three perpendicular half turns return a linked cell up to κ), three uses give
 **‖η‖ ≤ 12 δ(4ε) + 3ε′ + κ**: what single-cell readings of a pair miss is small. With δ(t) ≈ 2√t this is about 48√ε, useful below ε ≈ 1/600.

## 6. The coordinator's candidate
How large is the part that single-cell readings miss? **Without principle 4 there is no bound, even at ε = 0.** Example with pairs only (Round 4, A2): quantum pairs with an idle number h, |h| ≤ smallest eigenvalue. Records and undoing are perfect; h reaches ±1/4 at the evenly mixed state, and a reading with chance 1/2 + 2h would tell the two apart with certainty. Only the counting rule removes h. So one must bound **what the missed part can do**, not its size.

## 7. Recommended theorem (not proved)
> **Small leak.** Principles 1 and 5 exact, three numbers per cell, for every sharp question a contact with a blank start; statistics, record, blank start and undoing (free and linked) right up to ε; sharp means unlinked with a given function δ. Let h be any contact of two cells that some law undoes up to ε. If two states of a pair agree in all joint single-cell readings, then after h all joint single-cell readings differ by at most Δ(ε), where Δ(ε) → 0 as ε → 0 and depends only on δ and the count of numbers of a pair.

- **Why:** at ε = 0 it is step 3 of Theorem 4 (Round 4), hidden stays hidden. It needs neither counting nor principle 4.
- **First step:** the lemma of section 5. **Second:** L3/OPEN.md (07:34; I checked its last lines by hand): three inequalities give l(3−S) ≥ 3|η|², while l(3−S) = |η|². With errors t they give 2|η|² ≤ C·t: only finitely many steps, one square root. **Gap:** the proof uses a scalar product that every undoable law keeps; nearly undoable laws keep it only nearly, and the bound for that is missing.
- **Expected size:** √(δ(4ε) + ε), so about ε^(1/4) if δ(t) ≈ √t. A guess.
- **No better than linear** (pairs only): replace a perfect contact with chance ε by the contact k′ of Round 4 (A2), which shows the idle number. The chance of "both yes" then differs by ε/2; undoing fails by at most 2ε.
- Larger groups, and facts 1 and 2 in place of the blank start: not examined.
