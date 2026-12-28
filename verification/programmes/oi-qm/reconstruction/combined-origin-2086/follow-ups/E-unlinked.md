# Can the hidden part of "unlinked" be replaced?
28 December 2026, strand E. On paper, no critic yet; tables of the new world checked exactly (`hands.py`).

**R2:** if a cell's own state is sharp a, the whole is a⊗(the rest).
**Visible part:** follows if every boundary state is extreme, which exact questions already give (e_a = 1 only at a). Every result on the rest then leaves the cell in a.

## Answer

| Candidate | Gives R2? | Local tomography (LT) in disguise? |
|---|---|---|
| (a) extreme boundary states + Rule 2 | **no**: handedness world | no |
| (b) a certain question can be asked without changing anything | **no**: the same world, also with Rule 2 | no |
| (c) a cell sure of a can be replaced by a fresh one in a, and no procedure ever shows it | **yes, for all observers can do**; with Rule 2 it *is* R2 | no: real quantum bits obey it |

So the hidden part can't be derived from the other conditions. It can be put in plain words: **a cell whose state is fully known keeps no memory of its past.**

## The handedness world
Each cell carries a hidden hand, + or −. One cell never shows it: a left-handed quantum bit looks like a right-handed one. Only *relative* hands count.
- *States of n cells:* one quantum state for each choice of relative hands, with chances. For left-handed cells the matrix is partly transposed.
- *Separately prepared:* all relative hands between the parts are equally likely. This is bilinear and treats cells alike.
- *Contacts and turns:* the usual ones, each cell in its own hand.

*What holds.* The frame; R1 (the cell is the usual ball); R3, also in company; R5. R4: from separate cells, sharp in x and z, a contact gives the correlations xx = zz = 1 (separate cells: sum at most 1). The third is −1 for equal and +1 for opposite hands, so 0 on average.

*What fails.* R2: the pair "a⊗b with surely equal hands" is a state, but not the product. LT fails too.

*Rule 2 holds.* Contacts for x, y, z in turn give a fresh recorder a quarter turn; its sense shows the relative hand. Do this with cell 1, then with cell 2, one recorder starting in z. It ends in −z for equal hands, in +z for opposite hands. The cells aren't changed (exact). So procedures show all relative hands, and then the tables fix the rest.

**Consequences.**
1. This world breaks *only* R2. So R2 is needed, even with both rules. INVENTORY note 2 knew no such world.
2. K1 rejected orientation tags because products came in both sorts, or in one glued sort. Here a product is the *even mixture* of both.

**Your check:** yes, the proof that contacts keep hidden numbers hidden uses R2 (`act1`, `turnR_hidden`: recording and forgetting kills hidden numbers). Here a contact does turn the hidden hand into a visible correlation.

## (b) in detail
*Statement:* if X surely answers "yes" to e_a, then recording a with a fresh recorder and forgetting the recorder returns X.
In the handedness world the contact does nothing at all to such an X, for either hand. So (b) holds and R2 fails. The idle sign passes (b) too. Asking *a* tests only a; the memory shows in other questions, asked later.

## (c) in detail
*Statement:* let a cell in X have the sharp state a. Let X′ be X with this cell thrown away and a fresh one in a put in its place. No sequence of contacts, one-cell laws and added separate groups, with single-cell readings on the way and at the end, tells X from X′.

**Theorem.** *Frame, R1, R3, R4, R5 and (c). Then everything such procedures show about n cells is exactly what n quantum bits show. Neither R2 nor Rule 2 is assumed.*

*Proof.* Call two states alike if no procedure tells them apart. All procedures, undone contacts and readings respect this. So the classes form a world with the same frame. A single cell isn't changed, since its readings separate its states. R1 and R3–R5 carry over; R4 speaks of visible numbers only. In the classes (c) says X = X′ = a⊗(the rest): R2. The theorem of `TABLES.md` applies. ∎

*Why it isn't LT:* real quantum bits obey (c), R1–R4, and break LT. In the handedness world (c) fails: a replaced cell loses its relation to the others, and two quarter turns show this.
*Idle signs* are allowed: nothing shows them.

**Gain.** R2 speaks of numbers nobody may ever see. (c) speaks only of outcomes, so each instance can be tested.
**Objection.** (c) quantifies over all procedures. And OI doesn't give it: a hidden state may well remember.

## Open
Experiments show *three* full correlations for a linked pair made from fresh cells. This excludes the handedness world. Whether it could replace (c), with Rule 2, isn't decided.

## With errors ε
*Outline, no constants:* if "sharp means unlinked" holds with rate δ, the hidden part of a pair is at most of order δ(const·δ(4ε)), so it vanishes with ε.
For fixed n this carries over with growing constants; later laws can't enlarge it, but exact LT is lost.
