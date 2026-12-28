# Round 6: what `bits_of_five` means

**Verdict.** The theorem means what its name says, for cells with at most three numbers. Three fields can go; two restrictions must be said aloud.

## (a) Fields of `FiveRecord`
**Conditions 1–5, unchanged:** `unlinked`; `e, a, a', yes, no`; `G, r, f, rec_yes, rec_no`; `path, cont, start, finish, path_keeps`; `w, w_ne, w_ne'`.

**Redundant:** `yes_only`, `no_only`, `not_segment`. They follow from `unlinked, yes, no, w_sharp, w_ne, w_ne'`. I proved this in Lean (`Extra.lean`, 5.3 s, standard axioms).

**Stronger than the paper**
- `small`. That every cell has three numbers (steps 6, 7) stays on paper. Shared-axis worlds start at m=5, so this theorem never meets them.
- `quiet` for all t. The paper asks for it at the end only.

**Frame of the paper, as fields**
- `coh`, `path_coh`: F3 for the contacts used. A real premise.
- `follow`: "a law followed by a reading is a reading". But `Law` contains every admissible undoable one-cell map, whether or not anyone can perform it. If the paper's laws are only those that can be built, `follow` asks more. The proof seems to need it only for laws made from the given contacts.
- `Labels`: like cells; `groups` adds that every system is a group of cells.

**Weaker than the paper:** that cell readings fix a cell's state isn't assumed.

## (b) `AreBits` and `Notes`
Yes, for every n≥1 and both ways. ρ is linear and one-to-one, and the image of the states is *exactly* the set of density matrices. One rule for cell readings serves all n, so the maps for different n fit together. `Notes` covers every bracketing.

Not contained: which entangled readings or laws of n cells exist; that every 0≤E≤1 is a reading. So say "states and cell-by-cell readings", not "all of quantum theory".

## (c) Control
Honest. `QW` has the density matrices of every group of bits, all effects as readings, and partial traces. The path is the real controlled turn, |0⟩⟨0|⊗1+|1⟩⟨1|⊗(turn by πt), ending in the controlled flip, given beside every group; the quiet start is |+⟩. Coherence, labels and unlinked states hold for all sizes.

## (d) Trivial or contradictory?
Neither. The control excludes a contradiction. One-number cells are excluded by a, a′, w; the record excludes a contact that does nothing.

## (e) What may be said
> "Machine-checked in Lean: suppose a cell has at most three numbers, and cells in boundary states are linked to nothing. Suppose one question with a certain yes and a certain no is recorded perfectly by a contact that can be undone, arises gradually and acts on its two cells only, and one further sharp start of the recorder stays quiet all the way. Then the states of n cells, with their cell-by-cell readings, are exactly those of n quantum bits, for every n. That a cell can't have more than three numbers is proved on paper, not in Lean."

Avoid "the main theorem is verified in Lean".
