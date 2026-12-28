# Why would a fully known cell have no memory?

The first condition of the main theorem says: *a cell in a boundary state can be exchanged for a fresh one in that state, and nobody ever notices.* Of the five it is the only one about the world and not about an apparatus. This file collects what is known about a reason for it. **No reason from OI was found.** Marks as in `RESULTS.md`.

## The same thing in other words

**Exchange.** *If two cells of a group are in the same boundary state, exchanging them changes nothing, also for the rest of the group.* This is equivalent to condition 1 (paper, 2; **Lean** `unlinked_iff_exchange`). In words: such cells have no identity beyond their state. As a derivation it would be circular; as a physical statement it is fair and can be tested.

**A test.** Give a cell a history with others and bring it back to a known state. At random, replace it by a new one in that state, or only pretend to. Then let all cells meet and read them jointly. With an error t in the known state, quantum bits allow a change of order √t. A clearly larger change refutes condition 1.

## Weaker statements

| Statement | Excludes the hidden hand | A cell is never half known | Gives condition 1? |
|---|---|---|---|
| No apparatus, however large, foresees the *cell's own* answers better | **no** | no | no; it holds in every world of the frame |
| Resets from outside | no: only the cell that was reset has no memory | no | no |
| **Closed stock**: if *every* cell of a group is in a boundary state, the state is the product | yes | yes | open whether with conditions 2 to 5 |
| After an answer is recorded, the cell is as new; and asking what is certain changes nothing | yes | no | for the two states of certainty only |

**Closed stock** has a plausible reason: inside a closed world "fresh" can only mean "found in that state". There is no other source of cells. In the hidden-hand world freshness is only ignorance, and it runs out. But a one-to-one whole never loses a cell's past; the statement demands that the past moves to where no inside procedure meets it.

## One cell holds one bit

(paper, 2.) Assume:
- a certain "yes" and a certain "no" exist for one question (condition 2);
- **asking what is certain costs nothing**: some record gives the right answer whenever it is certain, and then changes nothing that any procedure can show;
- **n cells hold at most n bits**, counted in the long run with vanishing error.

> *Then a group whose cells all have certain answers has no memory: no procedure tells it from separately prepared cells with the same answers.*

This excludes three-level cells and the hidden hand. It is the nearest approach to a reason that was found, because a limit on what a cell can hold is a natural idea for an embedded observer.

**What is missing**
- **One cell known, the rest not.** The argument needs all cells known. A set of pair states exists that keeps the limit and still remembers; whether it belongs to a full world is open.
- **Boundary states without a certain question** aren't reached.
- **Capacity counted with certainty isn't enough.** Counterexample: quantum bits with a hidden sign that can only be read with errors.
- **OI doesn't give the limit.** Finitely many hidden states per cell give *some* finite capacity, log₂N bits. The premise says more: no code does better than asking the one question on every cell. A choice of units can't supply that.
- **An obvious reason fails.** "Every preparation of n cells is spread evenly over at least the share 2⁻ⁿ of the hidden states" would give the limit in one line, and a one-to-one law keeps it. But quantum bits forbid it: questions at 45° contradict it. So the limit must concern what *insiders can reach*, not how the whole is made.

## How far do closed stock and capacity carry?

(paper, 2.) Call a state *made* if laws that can be undone produce it from separately prepared, fully known cells.

- **A known cell beside a made rest is linked to nothing.** This follows from closed stock: undo the making of the rest; now all cells are known; so the group is a product; make the rest again.
- **What closes the gap.** Closed stock together with two further statements gives condition 1, and with conditions 2 to 5 n quantum bits:
  - *every state is a mixture of made states* (what can be prepared with helpers that are later read or ignored can also be prepared, as a mixture, without them);
  - *a known cell doesn't hide what is missing about the others*: if a made group has a known cell, the rest is made.

  Capacity can stand in for closed stock, if laws that can be undone take the state of certain "yes" to every boundary state. Then the conclusion holds up to what procedures show. None of this is local tomography in disguise: real quantum bits obey all three.
- **A known cell adds no room.** States of n cells with one cell known hold at most n−1 bits. This doesn't close the gap: a larger body of states can have the same capacity.
- **Counterexamples in the form of matrices fail.** Take worlds of bits whose contacts carry hidden signs. If the signs commute or anticommute in a fixed pattern, six cells are enough to bring them out and break closed stock. If the signs are arbitrary matrices, nine cells suffice: closed stock forces them to be plain numbers, so nothing stays hidden.

- **Two authors reached the same gap independently.** The second also proved a version about what observers can *make* (paper, 2):

> *Suppose known cells share no memory; if nothing is missing about a whole, nor about one of its cells, nothing is missing about the rest; and every boundary state of a cell can be reached from certain "yes" or certain "no" by laws that can be undone. Then, with conditions 2 to 5, from known cells, by such steps, one can make exactly the pure states of quantum bits, and by mixing them all their states.*

  "Nothing is missing" means here: the state could have been made from known cells by laws that can be undone. Whether other states of groups exist that nobody can make stays open.

So where there was one statement, there are now three with a plain meaning. The first, *known cells share no memory*, has the partial reason given above. The main gap is this one: *if nothing is missing about a whole, nor about one of its cells, nothing is missing about the rest.* Whether the first alone suffices with conditions 2 to 5 is open; for the worlds of matrices above it gives the second step of the main proof.
