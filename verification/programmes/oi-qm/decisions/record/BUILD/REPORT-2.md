# BUILD 2: check of the two-worlds note and of two (four) rows of CRIT
## Verdict
**The two-worlds theorem holds. "Trivial" is a fair word for one kind of observer, but not for last round's whole result.** I found no error in the rows of CRIT that I checked. One sentence of the note is too strong and should be changed.
## 1. Two worlds
**Holds.** Without a self-term and with neighbours of different colour, "value now" of one colour and "value before" of the other form a world of their own, for any F. Lean says exactly this, with a control (self-term). OI's lattice rule (SM.md 219-226: nearest neighbours, center-free, on Z^d) is of this kind. Own check, exact, rings 4 to 10 with even length: no digit ever mixes the worlds.
**Also right:** facts that last exist (`fact_lasts`): one digit of the record at two places for ever, *if the digits of that world outside the record are known*.
**Is the limit then trivial?**
- *Yes*, if everything known at the start outside the records lies in **one** world. Then the other digit stays unknown for ever, for any F, and the pairing isn't needed. In Lean this needs no linearity at all.
- *No* in general. Last round's premise says only "of no cell are both digits known". One region may know the even digits, another the odd ones, a cell also a mixture of both. Check (line of 61 sites, q=3): left half knows world E, right half world O; at tick 10 the left record's digit "now" is fixed by 16 cells, and the right record's digit "before" by 16 others. So facts from **both** worlds exist side by side. That no record gives both digits then doesn't follow from the colours; it follows from the pairing.
**Too strong in the note:** "the odd world stays unknown for ever" and "an observer of the even world never meets the odd digit". Every cell has one digit of each world, so he does meet it, but masked by unknown digits. Right wording: "if nothing about the odd world is known at the start outside the records, nothing is ever learned about it". The same condition is needed for the exception "non-linear F allows decisions and a limit". For mixed starts and non-linear F nothing is shown.
**What survives of last round's section 2:** all of it as a theorem: at most half, for every linear law that keeps the pairing, any start with the premise, any fixed division. What must be **added**: on OI's coloured lattice the two digits of a record never influence each other, so the "kick back" does no work there for observers whose knowledge lies in one world. Which digit can become a fact is settled by the start, not chosen. "Limit without a store" is therefore weaker as news about OI's lattice than the report sounds.
**Lattices without colouring, odd ring:** the theorem doesn't apply. Near a record the picture still holds until waves have gone round: a digit first contains both "now" and "before" of the same site after (L+1)/2 ticks (L=3 to 11, exact). After that the limit really rests on the pairing. It still holds, for linear laws.
**Blocks as cells:** nothing changes in the two worlds; a block simply contains digits of both. The bound also holds (by hand): facts found in two *different* blocks of a fixed division pair to zero, whatever the block size. It says nothing about what one block alone fixes.
## 2. CRIT
| row | how checked | result |
|---|---|---|
| Section 3, local map of determinant other than 1 (q=3: x -> -x, p kept) | by hand and all 81 states | **holds, explicit:** h, copy, h, copy back gives x2 += x1 without any kick. Control without h: kicked in 54 of 81 |
| Section 5, "pairing contact between cells dropped": local rearrangements only | by hand | **holds:** any rearrangement leaves a show with q equally likely contents out of q^2; after it the partner is gone, and nothing was copied before. A true but poor example: such decisions act on one cell only |
| Section 5, "both questions dropped" | by hand | **holds:** p never influences anything and is never asked. Same remark: an idle digit |
| Section 5, one wholly known helper | my program of last round (N10/BUILD/rec.py, q=2, all cases) | **holds:** the pairing group (720) loses the limit |
| Extra: section 4, S = x1·x2^2, chance 1/q | all cases q=3,5,7 | **holds** |
**Unclear, not wrong:**
- Section 3 speaks of "two uses of h and two of h^-1". That is an upper bound; the example needs h twice.
- Section 5 calls exclusion "false" in three rows. It means "false in general without this demand"; the examples keep a limit partly because something is idle. One sentence should say so.
- I didn't check the quoted theorems of section 1 (Guralnick, Ljunggren) or the lemma of section 2.
**Fits with my own card:** exclusion needs contacts that can be used *freely* on every cell. OI's fixed law, running by itself, isn't in class C, as CRIT says; so the stop rule concerns class C, not OI's lattice.
Programs: v.py, v2.py; about 0.2 s. My first test on odd rings measured only the seam of the colouring (always tick 1) and was replaced by v2.py.
