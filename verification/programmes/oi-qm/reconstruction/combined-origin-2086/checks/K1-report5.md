# K1, fifth round: can washing replace R6?
I derived all four from the bare wording first, then read TAGS.md. Paper only.

|Claim|Verdict|
|---|---|
|W1|right, if read as "all three half turns in a row, or none"|
|W2, inequality|right|
|W3|right, given R1 to R4|
|W4|right, but it isn't an origin of R6 (below)|

## W1
Half turns about x, y, z in a row do nothing to a free cell (each axis gets signs +,−,−), so they don't shrink any visible number. With three *independent* coins every visible number would be wiped out. So the coin must be shared by the three.

*Action on hidden numbers: derived, not assumed.* The half turn is 2D−1, where D is a contact with its recorder forgotten. D leaves the cell in a or a', so by R2 every output of D is a sum of products. On what isn't a sum of products each half turn is therefore −1, and J (all three) is −1. Powers of J stay bounded, so J²=1, and (1+J)/2 projects onto "cell ⊗ rest". Doing it on every cell projects onto the products of single-cell numbers. **So it holds for groups of any size.**

## W2
*My proof, without a scalar product.* Let L be any map from states to states that keeps all single-cell readings, and Φ=g(x⊗r). For any pair state with correlations s, s' (as in Φ), undo g and read across. The chance is (1±s±s'±±w)/4, w the hidden number. This gives |s|+|s'| ≤ 1+|w|. LΦ has s=s'=1, so w=1. Then g⁻¹LΦ has first part x and second part r, both sharp. By R2 it is x⊗r, so LΦ=Φ. ∎
TAGS's proof is right too. *Limit:* only tags of fully linked states are protected; an idle tag could fade.

## W4
**Commuting: right, also for groups.** Undoable contacts keep visible and hidden numbers of a pair apart (step 9, m=3). In a group, read the other cells first: what is left on the pair is hidden before and after. So one washing after many contacts is enough.

**But washing isn't what makes tables quantum.** With R1 to R5 and *no* washing, tables already evolve by themselves, by step 9, and are exactly those of n quantum bits. So for an observer who reads cell by cell:
- the only thing gained from "N is legal" is m=3, that is **R5**;
- R6 only says that hidden differences count as nothing. Washing makes them *be* nothing. This matters only for a *joint* device.

**Is it LT under another name?** Partly.
- "The state after N has no hidden numbers" *is* LT, by definition of N. That half is circular.
- "N, or any fading, is legal" is a real statement about dynamics. It is false for real quantum bits. It is equivalent to R5, not to LT.
- "It really happens, to every cell, before any joint reading" is an extra premise.

**It can't be observed in our world.** In quantum bits there is nothing hidden, so N does nothing. Real surroundings blur visible numbers.

**Corrections to TAGS.md.**
1. Not "one process replaces two conditions", but "legal fading replaces R5; actual, complete fading replaces R6".
2. "Within 2λ" is for pairs. For n cells the bound needs a factor depending on n.
3. One coin must govern all three turns: a finely tuned process.

Section 4(c) I didn't check.

## Best honest headline
> *Under R1 to R4 a hidden tag can fade without a visible trace exactly when a cell has three numbers. With two, the tag carries the link.*

This is a good reason for three numbers: links survive the loss of everything hidden. As an origin of local tomography it only moves the question: why should surroundings remove exactly what single cells don't show?

## Strongest objections
Everything needs exact undoing and R2. No world is known with R1 to R5 *and* hidden numbers, so the washing may have nothing to wash.
