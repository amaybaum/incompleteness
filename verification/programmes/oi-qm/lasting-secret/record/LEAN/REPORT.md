# LEAN, N15: lasting secrecy is possible, but it doesn't choose quantum; one clean note ends it
Two files, `Renew.lean` and `Note.lean`: no errors, no sorry, no native_decide, only propext, Classical.choice, Quot.sound. "Result" is LEAN; "By hand" isn't.

## 1. Endless secrecy with a finite hidden part (`Renew.lean`)
**The coordinator's claim is right for one look at the end, and incomplete in two places** (see "Two corrections").
**Result.**
- *One act* (`match_iff`): the N hidden cases can be matched one to one so that everything kept is kept in every case, **exactly if** the sums over the kept digits agree before and after. So the condition is also necessary.
- *Machine* (`machine_exists`): then there is a finite machine with states (picture, one of N) and one-to-one acts. Not only "unchanged" digits can be kept: an act may also change digits in a fixed way, for example copy one onto a note.
- *Nothing is used up* (`endless`): after any list of acts, the N cases show the digits exactly as often as the last picture says.
- *No signals* (`no_signal`, `no_signal_machine`): any list with acts of both sides in any order; two lists with the same acts of B give B the same chances.

**Two corrections.**
1. "No signals for any list" does **not** follow from the condition on single acts. The acts of A and B must also be exchangeable on the pictures. `control_order`: three pictures, every single act harmless, but A's act followed by B's act changes B's digit with certainty.
2. The chances hold for **one** look at all shown digits at the end; notes inside the world are included in it. They don't hold for a series of results remembered outside. For S > 2 they can't: last round's theorem forbids it.

**Example with S = 4** (`strong`). Per side a cell and a note cell. Acts: turn, and copy the cell onto the note, both sides, any order, any number. 64 pictures, 8 hidden cases, 512 states.
- Neither side's cell and note ever show anything about the other side's acts, for **every** list (`strong_secret_A`, `strong_secret_B`).
- S = 4 on the cells (`strong_four`) and also on the notes after more turns (`strong_four_notes`).
- Every act undoes itself. B's digits aren't constant: each cell alone is even (`control_even`).

**Meaning.** Finite, one-to-one, notes inside the world, secrecy for ever, nothing used up, and S = 4. So lasting secrecy of this kind doesn't choose the quantum limit.
**What is written in by hand.** The table of pictures: which answer the link gives, and that copying one answer and then the other leaves only an even digit on the note. The hidden matching acts at a distance (A's turn changes hidden digits by B's picture). Start: known picture, 8 cases equally likely. One note cell per side; no act whose choice depends on a shown digit.
**By hand, quantum case.** Pictures of simple contacts have whole-number counts for a fixed number of cells, so the theorem should apply to them. I didn't check this in Lean, nor is a world with a value strictly between 2 and 2.83 in the file.

## 2. One clean note is enough (`Note.lean`)
*Clean*: copying adds a shown digit onto the note cell and changes **nothing else**. The note is a cell of the world and is read once at the end. Nothing is remembered outside.
**Result for Bell** (`bell_note`). B copies, turns, copies onto the same note. Let D be the change of the chance of "yes" on this one digit when A does 1 instead of 0. Then **S <= 2 + 2D**. So S = 2.5 means a change of at least 1/4, S = 2.83 at least 0.41, S = 4 a certain signal. Acts needn't be one-to-one, nothing has to be repeated or undone.
**Result for every game** (`one_note`, `nine`). Finite hidden states, B's turns one-to-one, any number of questions and answer digits: **one two-valued note cell** is enough. If it never shows A's act for any list of B's acts, the score is at most that of fixed answer sheets (nine questions: 8 of 9).
**Why one is enough.** B collects the sum of any chosen answers on the same note. The chances of all such sums fix the chances of the whole answer sheet. Going back to the start is only repetition (`back_is_repeat`).
**Controls.**
- *No note cell isn't enough* (`control_no_note`): eight states, S = 4, and B's cell is even whatever A did, turned or not.
- *The bound is reached* (`control_reached`): the same world with one clean note shows A's act with certainty, S = 4 = 2 + 2.

**So the premise is sharp.** The world in 1 has notes, too, but its copying isn't clean: it changes the picture. Exactly this protects the secret. "Notes cost something" therefore means: *noting changes what later answers will be*. It doesn't mean that note cells are scarce.
**By hand.** That B's turns and copies are acts observers have. For "every game" the lists can be very long; for Bell it is three acts.

## Expectations (SHEET.md, hashed before)
All came out, including the missing condition in 1 and the one note cell in 2.
