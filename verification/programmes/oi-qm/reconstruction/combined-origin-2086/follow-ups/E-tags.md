# Can lost surroundings erase shared tags?
28 December 2026, strand E. On paper, no critic yet; exact check for real quantum bits in `tags.py`. The first attempt used only the question page and THEOREM.md, plus the steps of the account I already knew.

**Answer.** It depends on the number m of numbers per cell. With m = 3 tags can always be washed out, and what is left is exactly quantum bits. With m = 2 they can't fade at all: the tag carries the link. So "tags can fade without visible trace" replaces R5 and R6. Nothing in OI forces the fading.

**Words.** T: numbers of a pair shown by joint single-cell readings. H: hidden numbers. N keeps T and forgets H. *Legal*: states go to states. A *washer* is any law of a pair that changes no joint single-cell reading. Assumed throughout: the frame and R1–R4. Then some record g has a blank start, half turns S are undoable, each reverses H, and m is 2 or 3 (account, steps 2–7).

## 1. Three numbers: N is always legal
**W1.** *If m = 3, three half turns about perpendicular axes keep T and reverse H. "Do this with chance 1/2, else nothing" is exactly N. For n cells do it to each cell separately.* ∎

So surroundings that toss this coin and are never caught erase every tag in one step. No reading of single cells, alone or compared, notices.

## 2. Two numbers: no washing at all
Let m = 2, a = z, perfect start r = z, blank start x. Φ = g(x⊗r) is the fully linked state.

**W2.** *Every washer leaves Φ, and the hidden number in it, exactly as it is. So N is illegal, and so is any partial fading.*

*Proof.*
1. The half turns about x and z on either cell give 1, x, z and H different signs. So the nine product axes and H are perpendicular in the invariant scalar product.
2. g permutes the eight axes other than x⊗z, up to sign. So g(x⊗z) = α x⊗z + hidden W. If α ≠ 0, the correlation table [[±1,α],[0,1]] gives a negative chance. So α = 0 and x⊗z → W.
3. Let L be a washer, LΦ = Φ + η with η in H. g⁻¹η is perpendicular to the eight axes, so it changes neither cell alone.
4. So in g⁻¹LΦ the cell is surely in x and the recorder surely in r. By R2 this state is x⊗r. Hence LΦ = Φ. ∎

**W3, the price of fading.** Let s, s′ be the correlations (x,x) and (z,z), and w the hidden number, scaled so that |w| ≤ 1 and Φ has 1. *For every pair state* **|s| + |s′| ≤ 1 + |w|**.
*Proof.* After g⁻¹, "cell not x and recorder not r" has the chance (1 − s − s′ + w)/4 ≥ 0, up to signs. Half turns give the other signs. ∎

Φ reaches 2 = 1+1. Separate cells reach at most 1. So **a washed pair has no link of this kind left**. If the tag fades by a factor λ, the sum must fall to 1+λ.
*Check:* in real quantum bits, fading by 1 % with the visible numbers kept gives the chance −1/400; full fading −1/4.

## 3. The theorem
**W4.** *Assume the frame and R1–R4. Then N is legal ⇔ m = 3 ⇔ R5. If washing really happens, then for everything seen after it n cells are exactly n quantum bits; R6 isn't needed.*

*Proof.* The equivalences: W1, W2, step 8. Undoable laws keep T and H apart (account, steps 9–10), so g∘N = N∘g. So records stay perfect and undoable. Washed states with equal single-cell readings are equal: that is LT, so "alike in company" and R2 hold. Strong links are visible, so they stay. Step 11. ∎

|After washing, m = 3|Status|
|---|---|
|undoable records, unlinked sharp cells, strong link, "alike in company"|exact|
|the same when tags have faded by λ ≪ 1|states with equal readings are within 2λ|

Once washed, a pair stays washed: undoable contacts write no new tags. Laws that can't be undone might; then washing must be repeated.

## 4. Questions (b) and (c)
**(b)** "Strong link + hidden numbers ⇒ N illegal" is **false** in general: with m = 3 an idle hidden number would be harmless. True is: *tags that a blank-start record **writes** can't be washed out.* Such tags exist only for m = 2.

**(c)** With R4: **yes**, gN = Ng follows (W4). Without R4: **no**. In a world of the type of T every record sends whole directions into H. Then gN keeps them hidden, while Ng loses them. If N is legal there (it is if all pair states look separate), washing destroys undoing: two starts with equal chances of a become the same state for good. I didn't check this for world T itself.

## 5. What it means
> **Either tags wash out, and then a cell has three numbers and observers see quantum bits; or the tags carry the links, as in real quantum bits, and any fading weakens the links that can be seen.**

**Gain.** Two conditions (R5, R6) are replaced by one physical process.

**What is not explained.**
- *Why surroundings touch only tags.* Ordinary uncaught contacts also blur visible numbers. A washer must be blind to exactly what single cells show. This is an extra premise.
- *Why they are never caught.* If the surroundings return, the tags return.
- R4 and undoing stay assumed. Under R1–R4, "washable" is equivalent to R5; the new content is R6.

**From OI:** only a model. The one-to-one whole allows such surroundings; it doesn't force them.

**Test.** W3 can be tested without knowing the tag: |s|+|s′| = 2 in a two-number cell needs a full tag. If surroundings can be shown to scramble everything but the single-cell readings, two numbers are excluded.

**Strongest objections.** W2 and W4 need exact undoing and R2. W4 covers states and cell-by-cell readings of groups of cells, like the main theorem.
