# Opponent OX, second round: DA1c (one-to-one law with bounded reading)

**Verdict.** *The Lean theorem stands, and it isn't empty.* *The table of hypotheses in words is weaker than Lean:* world Q meets every row as written and has S = 4. One condition must be added in words; the cost table and some OI entries must be weakened. Answer 1 is right once "any content" includes the cells that B's *contacts* use.

## 1. Lean against prose
- **Nothing hidden:** no single hypothesis contains S ≤ 2; the conclusion needs them together.
- **Weak witness.** In `fair_ok` the link lists a cell, but the answer never uses it. *Better* [Lean `busy_ok`, `Witness.lean`]: all nine hold, S = 2, and x changes B's answer in **every** run with y = 1. So real far influence is allowed; only S > 2 is excluded.
- **Missing row (the main gap).** `NotesSilent`, `NoDead` and `FarSilent` speak of contacts made while *all* far cells they touch hold the known content `far0`. The table doesn't say that these cells must be known. `Exchanged` covers only the cells the *answer* reads.
- **Contacts depend on the half and known cells only** in Lean, never on waste, notes or the past. The words must say "answers *and contacts* read and change at most k cells".
- **B's record must last too.** In Lean it *is* the answer. The row `Lasting` names only A's.
- **`N` is everything left in the device**, all of it readable. An unreadable rest must be counted as part of the half.

## 2. Worlds tried
| World | Outcome |
|---|---|
| **Q** [finite, 364 chains of contacts]. The half holds (m, x). Asking y shows m + x·y; the rest goes into one far cell with an unknown even digit e, which comes back. The answer reads only the half, k = 0 | S = 4, one-to-one, any two contents of the half told apart, B's notes silent, A sees nothing. **All nine rows as worded hold.** It fails `FarSilent` in Lean: with e known, A sees the ask in half of the runs. It lives on "this one cell is never exchanged" (way 3 or 4) |
| **Links that follow the content** (S4's W writes the new address into the half at each move) | [proof] every exchange succeeds and changes nothing: the waste stays in the cells the link reads, so `Exchanged` fails. If B can read the address, a far move is a message to him, so it must be hidden from all contacts. Not an unlisted way (2 with 4), but it must be **named** |
| Adaptive choice of the k cells | no escape: the search stops at known contents |
| Waste or notes read later | by the *answer*: no escape with bounded reading. By a *contact*: escape, unless contacts are bounded |
| **L**, no link at all: b = m; B's note and its copies are turned when A's ordinary news arrives | S = 4. It belongs to way 6, with B's record in place of A's |

## 3. List of ways out
As negation of the Lean hypotheses the list is complete. The wording needs: way 3 "*some cell that takes part in a contact*, not only a device, isn't known well enough"; way 4 "or the link moves along with what is exchanged"; way 5 "an answer *or a contact*"; way 6 "either record".
The example worlds are correct for the properties proved. `stuck_ok` and `seen_ok` are models of a missing hypothesis, not worlds shown silent for everybody. `copies` is right as counting, but "`Lasting` then follows" is too strong: at most k cells may change in *everything* that happens until the records meet. Bounded reading doesn't bound writing, since many cells may read the same one.

## 4. Cost and size
- (S − 2)/(8m), (S − 2)/4, 3436·m², 215 and 0.0037 follow from their formulas.
- **m is understated.** Step 1 adds the cells of B's contacts, at most |H|k per kind, but the table uses 2|H|k only. With three kinds, |H| = 5 and k = 2 give 50, not 20, and 6 times the runs.
- 3436·m² holds for a *known* holder. Finding him first costs, by a simple bound, about 4 × 10⁹ runs in that example.
- An unknown partner's address belongs to |H| and k. So "the size of the world doesn't enter" holds for one known pair only.
- Message (3) has no lower size. Section 2 says so; the answer should too.

## 5. Quantum completions and OI
- *Quantum column:* acceptable as "open". W under way 1 is right; it also uses unread digits and moving addresses.
- *OI, way 2 "hardly":* the digit is read only by someone who knows the neighbour's earlier value and other inputs. So this rests on way 3.
- *OI, way 5 "no with bounded degree":* only if answers take a fixed number of ticks. In T ticks an answer can read (d + 1)^T cells: 16,807 for d = 6, T = 5. If T grows with distance, way 5 is open.
- *OI, way 6 "no":* too strong; say "not shown" (section 3).
- *"Needs way 3 or 4":* add "or answers whose duration grows, or records that don't last". "H-Bell is neither proved nor refuted" is right.
