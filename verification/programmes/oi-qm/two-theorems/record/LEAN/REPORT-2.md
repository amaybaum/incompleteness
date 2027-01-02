# Second report: what is new
Everything compiles without errors, `sorry` or `native_decide`; only the three usual axioms.

## Theorem B is now an equivalence: `Full.lean` (about 21 s; everything in one file)
Premises as in the first report: tables on the questions I, X, P, Y for any number of cells; fresh independent cells with one of X, P, Y definite; one real 16 x 16 matrix for the contact, usable on any ordered pair and leaving the other cells alone; five prescribed rows (total, X1, X2, P1, P2); no negative chance for pairs of answers of two different cells.

- **`exactly_two_iff`** (no turn): these premises hold for a matrix C **if and only if** C is the ordinary matrix `rule 1` or the quantum matrix `rule (-1)`.
- **`turn_iff`**: with a turn X <-> P, Y -> eY as a further act, *e any real number*: the premises hold if and only if e = 1 or e = -1, and C = `rule e`. That e is a sign is now a result, no longer a premise (`turn_any`). The start is Y1 = Y2 = 1, the acts are contact, turn of cell 1, contact.
- **`both`** (also alone in `Exists.lean`, 3 s): each rule, with its own turn, gives no negative chance for any number of cells, contacts and turns. One proof for both: all entries of a reachable table are 0, 1 or -1, and two such entries not 0 whose questions are compatible fix the entry of the product. For the quantum rule the signs are those of products of Pauli matrices, for the ordinary rule all are plus.

The six starts of the premises are included. Tables of other cells (for instance x = p = r, y = 0) are **not** included in `both`; for r > 1/2 the ordinary rule fails there, and this is only on paper.

## Theorem A: the ceiling is reached under its own premises (`Contact.lean`, 6 s)
**`reached`**: a small model (cells = points (x, p) of the unit disc, two alike independent links, no signals) meets all premises of `ceiling` and has S = 2 sqrt 2. So the premises can't give a smaller bound. The model carries only the averages and the one table used in the theorem; it isn't offered as physics.
`Contact.lean` differs from the version hashed in the first report (kept as `Contact.v1.lean`) only by this addition at the end.

## Inventory
| Statement | Status |
|---|---|
| A: contact gives the joint table of the two agreements, for any distant links | Lean, `joint` |
| A: bound 2 sqrt 2; bound reached; S = 4 violates exactly "no signals" | Lean, `ceiling`, `reached`, `strong_signals` |
| A: "no signals" for the pair from "no signals" for one link and linearity | Lean, `quiet_of_mixtures` |
| B: exactly two matrices; both occur; turn tied to the rule | Lean, `exactly_two_iff`, `turn_iff` |
| B: rows for X1X2 and P1P2, contact can be undone, every question goes to one question | Lean, consequences (`inPart`, `law`; both rules are their own reverse, seen from their form) |
| Examples without local tomography, with unlike cells, with a missing row | paper or enumeration, not Lean |
| Which further cells remove the ordinary rule | paper, not Lean |
| That the premises describe a physical system | not a mathematical statement; open |

## Limits
- Both theorems are statements about the premises as written in the files. A reader should check the definitions `Table`, `act`, `bring`, `turn`, `Made`, `NoNeg`, `Rows`, `rule` (Theorem B) and `Theory`, `Link`, `Link.e`, `table` (Theorem A); the proofs then need no reading.
- Used in Theorem B and not known to be avoidable: cells with definite Y as starts; every cell usable on either side; bystanders untouched; the table of separate questions fixes the state; exact rows. Nothing is said about rows that hold only approximately.
- The only use of unlimited length is the step `only_pi` (a supremum over all words). The flips, the four open signs and their values come from fixed, short words.
- The compile runs of `Full.lean` used up to 21.0 s of processor time, one second above the 20 s set for single runs.
