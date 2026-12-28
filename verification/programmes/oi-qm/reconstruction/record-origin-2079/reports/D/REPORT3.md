# D, third report: attack on "P gives undoing"
## 1. The theorem (A3 and corollary)
**Holds; I found no counterexample and no gap.** L1, L2, L3 and A3 rechecked line by line on paper.
- *Extra extreme states:* harmless under LT, since the proof uses only products and t = g(x x r). Without LT they break it (world H below).
- *Few linked extreme states:* impossible. b, c and P make g(x x r) extreme and linked.
- *Recorder refilled from outside:* contradicts L2 (two contacts in a row leave the third cell in a mixture although all was fully known).
- *Small repair in L3:* "Q_y is the same for all y" doesn't need the no-influence argument. Q_y(x) x y is linear in y, so every sharp y is an eigenvector of one linear map (after any reading of the cell); y, y', z, z' with y+y'=z+z' then give equal factors.
- *Hidden weight:* P is demanded of ALL extreme states of pair and triple, including those no law reaches. Limits are a separate demand; I have no example where only P(limit) fails.
- P(beside) enters only to exclude wiping. Everything else is P(pair) and P(limit).

## 2. P for the isolated pair, contacts for ALL questions
**A's wiping example CX does not extend to all questions as it stands.** Its contact for Z, applied to the same kind of pair state for X, gives a probability of -1/4 (exact). More generally (PROOFS.md P9, round cells, LT, principle 5 not used), a contact that wipes the recorder for both answers and has P(pair) is impossible
 - for every D if nothing of the recorder's start is left in the pair (one question is enough);
 - for D = 2, all questions;
 - for D = 3, all questions, if the lost part goes only into numbers that depend on the recorder's start, as in CX.

**Open:** D = 3 with a mixture of the two kinds, D >= 4, wiping for only one of the two answers, cells that aren't round. So "P(pair) for all questions => not wiped" is likely but not proved. Label: partial theorem.

## 3. Which worlds meet P?
| World | LT | undoing | P(pair) | P with a further cell and limits | why |
|---|---|---|---|---|---|
| Quantum bits, undoable contacts | + | + | + | + | |
| Real bits | - | + | + | + | undoable |
| T (bits with a direction) | - | + | + | + | undoable |
| Exchange of cells | + | + | + | + | undoable, but b fails |
| Copying world E | + | - | - | - | x x r becomes a mixture of a x r and a' x r' |
| Q_eps, any eps > 0 | + | - | - | - | the chance eps makes a mixture |
| K-max with "read and write" | + | - | - | - | same as copying |
| A's CX (one question, isolated pair) | + | - | + | limits +; no third cell exists as it stands | recorder wiped |
| A's forgotten handedness | - | - | - | - | as A states, not rechecked |
| My F (one extra number with both signs, three cells) | - | pair +, linked - | + | - | the number is set to the middle 0 |
| **H (new): quantum bits, linked pairs may carry a flag** | - | - | **+** | **+** | the contact clears the flag; a cleared flag is as fully known as a set one |

**So: yes, there is a world with working observers in which P holds in every form, LT fails and undoing fails.** H (P8) meets 1, 3, 5, a, b, c, d for every question, and 4, 6 for free turning. Observers live as in quantum theory. Undoing already fails for an isolated pair (rank 16 of 17). A joint reading of the pair can show the flag, so the loss is real. *Label:* counterexample to "1, 3, 5, a-d, P => e" without LT.
*Weak side of H:* flags must be there from the start. No law makes them, so H breaks the paper frame's "all states come from products by laws and mixing". On the states reached from products everything can be undone. Whether that clause can replace LT for P => e is open.

**What P says physically.** It forbids dice, not forgetting: clearing a register loses a difference, yet leaves everything fully known. LT is what turns "no dice" into "no forgetting", since then there is no register that single-cell notes miss.

## Attack on my own results
H is quantum theory with a label put on by hand. P9 assumes round cells, while roundness is a conclusion elsewhere, so it can't be used in a chain that aims at roundness. No critic has seen P8 or P9.

## Next step
Prove or refute: with "all states come from products of sharp cells by laws", P gives undoing without LT.
