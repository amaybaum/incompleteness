# Does limited capacity explain "a fully known cell has no memory"?
28 December 2026, strand E. On paper, no critic yet, no programs run.

**Answer: in part.** Capacity counted *with small errors*, plus one harmless-looking premise, gives: *if every cell of a group has a certain answer, the group has no memory.* Capacity counted *with certainty* gives nothing. If only one cell is known and the rest isn't, the step is missing.

## Forms
The n cells carry the message. Fresh cells may help, but cells already linked to the n must be counted (otherwise dense coding breaks the rule).
- **P (certainty):** no procedure tells more than 2ⁿ preparations apart with certainty.
- **S (sum):** for every list X₁, X₂, … and every procedure that guesses the number, Σ chance(guess i | Xᵢ) ≤ 2ⁿ.
- **A (long run):** with error tending to 0, at most n(1+o(1)) bits fit into n cells.

S implies A: guessing one of 2^{nR} messages succeeds with chance at most 2^{n−nR}, which tends to 0 for R>1. S implies P.
**Quantum bits obey all three:** Σ tr(EᵢXᵢ) ≤ Σ tr Eᵢ = 2ⁿ.

## The extra premise
**(Q) A certain question costs nothing.** *Some record of e gives the right answer whenever e is certain, and then changes nothing that any procedure can show, also beside linked cells.*
Condition 3 promises the right answer only for a and a′. (Q) isn't the memory condition: the handedness world obeys (Q) and has memory (`UNLINKED.md`).

## Theorem (proved on paper)
> *Frame, conditions 2 and 3, (Q), and S or A. Let X and X′ be states of n cells in which every cell surely answers e, with the same answers. Then no procedure tells X from X′. In particular both look like the product of a's and a′'s.*

The same holds for other questions got from e by undoable one-cell laws, a different one for each cell if wanted.

*Proof with S.* Say all answers are "yes". Suppose a procedure tells X from X′ with chances adding up to 1+t. Record e on each cell with fresh recorders and read these. If all say "yes", use that procedure; by (Q) nothing was spoilt. If another pattern comes, guess the product with that pattern. The list is X, X′ and the 2ⁿ−1 other products. The sum is (2ⁿ−1)+(1+t) ≤ 2ⁿ, so t=0. ∎

*Proof with A.* Use many separate groups of n cells. Each is a channel with 2ⁿ−1 perfect letters beside a two-letter channel. If t>0, the latter has capacity C>0. Together they carry log₂(2ⁿ−1+2^C) > n bits per group. ∎

**What it gives**
- **n=1, part of (1b):** a is the only state with certain "yes". Three-level cells are excluded.
- **n≥2, part of (1a):** the handedness world is excluded: 8 states instead of 4.
- Conditions 4 and 5 aren't used.

## Form P gives nothing (counterexample)
**Noisy-sign world.** Quantum bits; each cell also has a hidden sign, and only relative signs count. Separate cells have equal or opposite signs with chance ½. Contacts ignore the signs. One further law, not undoable, compares two cells. It uses them up and returns fresh ones, the first in a with chance (1+λ)/2 for equal signs, (1−λ)/2 for opposite ones, otherwise in a′; 0<λ<1.
- Frame, 2–5 and (Q) hold.
- *P holds:* changing signs multiplies the chance of any course of events by a positive number. So a perfect list would stay perfect with all signs equal, and then has at most 2ⁿ members.
- *(1a) fails visibly:* "a⊗b with equal signs" differs from the product by λ/2.
- *S and A fail,* as the theorem says.

If each cell shows its *own* sign with such errors, P still holds and (1b) fails.

## What is still missing
1. **One cell known, the rest not.** Capacity of the *pair* can't decide this. Take quantum pairs with an extra number |h| ≤ (4λ/3)(1−tr ρ²). Every list keeps the sum ≤ 4.
   *Proof:* let a reading be tr(Pρ)+ch, and put σ=(1−ρ)/3. Positivity at σ gives tr(Pρ) ≤ tr P − 3|c|q(σ), where q is the bound on |h|. Always 3q(σ) ≥ q(ρ). So each reading is at most tr P. ∎
   Yet a⊗c allows h≠0, while a⊗b doesn't. This is only a set of pair states. I don't know whether it extends to a world with undoable records and many cells.
   *Attempt that failed:* include the forgotten cells, turn the rest into sharp cells, apply the theorem. This needs the rest to be known as quantum bits already, so it is circular.
2. **Boundary states without a certain question.** (1b) follows fully only if undoable one-cell laws take a to every boundary state. S alone, for one cell with all conceivable readings, just says that K has a centre of symmetry; a square passes.
3. **Is (Q) needed?** Undecided. Signs that records merely pass on to the recorder don't escape: a second recorder gives answer and sign.

**Shared-axis cells** aren't a test: they are balls, listed as obeying (1).

## Standing of the reason
Stated without condition 1 and without quantum chances: *one question already exhausts a cell, and asking what is certain costs nothing.* The idea "one cell, one bit" is known (Zeilinger, Brukner; from memory).
**Strongest objection:** OI may motivate *some* finite capacity, but not that it equals what the one question e shows. That is a new premise. So it can't replace condition 1 yet.
