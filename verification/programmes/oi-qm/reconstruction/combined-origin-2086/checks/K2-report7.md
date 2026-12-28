# Round 7: closed stock instead of condition 1

**Verdict.** Theorems 1 and 2 are right; Theorem 3 is right after one addition to the family. One claim in "The exact gap" is too strong; the clause isn't harmless.

## Theorem 1
- *Made states closed:* yes.
- *Undoing T:* uses F3 **and F1**. T doesn't change the chance of any reading of the known cell (F3); readings fix its state (F1), so it stays b.
- *Taking away a sharp cell:* only M° keeps the rest made, unless all cells are sharp.
- "Nothing superfluous" should read "nothing too strong": the equivalence doesn't show that all three are needed.

**With capacity.** Sound. What no procedure shows is a linear subspace; products, conditional states and laws respect it, compactness survives, K doesn't change. Add: *afterwards every procedure on a part counts as a reading of it*; then F1 holds. If F1 already covers whole groups, there is nothing to identify.

## The clause
It doesn't carry local tomography, even with S and M°: real quantum bits obey all three. But it has content. It excludes numbers that appear only when a cell is mixed, such as h in `CAPACITY.md`, which S allows. In words: *what can be prepared with helpers, later read or ignored, can also be prepared, as a mixture, without them.* Simply dropping other states won't do: the rest of a made group might be one.

## Theorem 2
Right. Condition 3 isn't needed; (Q) supplies the record.

## The exact gap
- "M° for pairs alone closes step 2" holds for free cells only. That U_t can be undone beside one more cell needs three cells; beside R, more.
- Row 1: step 1(B), "the result is Bx⊗s", is also a gap.

## Theorem 3
- **Missing in the family:** *tags commute with X, Y, Z, and tags of pairs without a common cell commute.* Otherwise readings of separate groups disturb each other. The proof uses only tags sharing cell 1, so it stands. With this it is a frame world with 2–5.
- Say which states are meant: those reached from products by laws and readings.
- *Commutators:* fine: limits of undoable laws that leave cells 2–5 sharp.
- *Six cells:* after "yes" on cell 6, ττ′ is certain, whether or not cell 6's tag commutes with it.
- *Program* (0.3 s): all eight sign patterns break S; Z after the turns is 1, against 0 for fresh cells. The quaternion pair is right too (Lie algebra of dimension 36).

**Fair headline:** "Closed stock, M° and the clause replace condition 1. Whether closed stock with 2–5 suffices is open; one family of possible counterexamples fails."

***

# Second attempt: Theorem 4
**Verdict.** The lemma and all three steps are right. "Nothing is hidden" needs one more step.

**Lemma.** All identities hold. On "yes", recording leaves exactly the part of cell 1 with Z=1, whatever the recorder's tag is. So S applies even if helpers' tags don't commute with s. Two wordings:
- For more than two values of s take f=π/2 at all others.
- "Fully random" must mean: products give the tags one fixed trace, which gives every value of s a chance, and is independent for separate groups.

**Steps.**
1. Right; likeness makes c the same for all pairs.
2. Right. The sign of s can be seen, since ⟨Z⟩ after two partial turns contains s linearly. So exchange gives 0.
3. Right.

**The gap.** ε_ij=ε_j alone still allows a hidden sign: in the start w (X=1), ε_j could be random. The contact would then turn cell 1 by ±, and the recorder would know which.

*Repair.* Cell 1 has one partner in a′ (tag α) and recorders 2, 3 in w. Apply the lemma to the turns with αε₂ and αε₃: ε₂ε₃+ε₃ε₂ is a number. By the theorem the partners can be chosen different, so ε₂ and ε₃ commute and are independent. So ε₂ε₃ is a number, and each ε_j is a plain sign. The contacts are controlled flips up to that sign. Then nothing is hidden and step 2 holds. ∎

*Program* (0.1 s): identities and the "yes" branch confirmed.
