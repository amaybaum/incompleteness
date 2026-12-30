# LIMIT, card 2: can links stronger than quantum live for ever?
**Yes, one of them.** A finite reversible world with notes in cells, unlimited undoing and no signals can keep a link with S = 4 for ever, and contacts can even *make* it. **But two alike, independent ones can't:** then S <= 2.83. The limit already sits in the single cell.

*Class.* Two-valued cells; simple contacts with the quantum sign rule; digits compared at one time. *Strength r of a cell:* x and p both have average r (chance (1+r)/2 each), y is even.
## 1. The coordinator's world is right, for any number of notes
- 1,680 pictures repeated. **For any number of blank note cells no chance is negative (PROVED):** a simple question to link + blank cells is, up to a factor, a simple question to the link alone. All 60 pure answers for two cells have chance >= 0 (ALL CASES).
- **General (PROVED):** every finite set of pictures that is closed under its one-to-one acts, has no signals and no negative chances gives a finite world that is right for ever (rational chances: even start; others: uneven start). My 3(a) is only one case. So finiteness and long life never select quantum mechanics.
- **Notes disturb enough by themselves:** a kept note and the later digit stand side by side, so e = 0, and my result 1 gives d0+d1 >= 1. For S = 4 the secret needs no further help. This closes my open point: S = 4, disturbing notes and unlimited undoing fit together.
## 2. A strong link is one strong cell
**Contacts make S = 4 from unlinked cells (PROVED; ALL CASES).** Start: cell 1 with x = 0 *and* p = 0 for sure (r = 1), cell 2 blank. Then: add 1 to 2, turn 1, add 1 to 2. Result: S = 4, the coordinator's link up to renaming.
- 72 pictures and 288 hidden states with two cells, 1,680 and 13,440 with three; whole numbers, no signals, no faults (288 and 15,120 contacts). In general S = 4r.
- Control: only blank cells, S = 2. Blank cells never make a strong link: start and contacts are then quantum.
- No conflict with 0910.1840 (QUOTED): there *all* no-signal states occur. Here two strong cells must not both occur.
## 3. Where it breaks
| Added | Smallest chance | Label |
|---|---|---|
| a second alike, independent strong cell | (1-2r^2)/4, so r <= 0.707 and **S <= 2.83** | PROVED; ALL CASES |
| three alike cells | same limit; from r = 0.707 down everything is quantum, for any number | PROVED |
| two unlike links, S and T | **S x T <= 8**: beside S = 4 only links with T <= 2 | PROVED for links made as in 2 |
| a question between x and p | -0.21 at r = 1 | PROVED |
| an undoable decision (with one blank cell) | -0.10 after 3 acts | CALCULATED |

**Why two alike cells suffice.** Ask them jointly whether all of x, p, y are opposite. Chance: (1 - x^2 - p^2 - y^2)/4. If it can't be negative, x^2 + p^2 + y^2 <= 1: the exact quantum limit of a cell.
## 4. Theorem and what it is worth
**PROVED.** Cells start independent of each other, every kind occurs at least twice, all acts are simple contacts, and no plan ever has a negative chance (automatic in a world with hidden states). Then all start cells are quantum, everything stays quantum, and *every* link made by contacts has S <= 2.83, for ever. 2.83 is reached by a cell with r = 0.707 and a blank one.

**The choice between the two laws decides the number.** With ordinary digits (no reversal) n alike cells allow only r <= 2^(-(n-1)/n): 1, 0.707, 0.630, 0.595 (ALL CASES n <= 4; as an upper limit PROVED for all n). With many copies r goes to 1/2, where ordinary digits explain everything. The quantum rule stops at 0.707 from two cells on.

**So a candidate reason for 2.83:** not finiteness, not secrecy, not undoing, but **"links are made from independent cells, and no cell is one of a kind"**, together with the quantum rule for simple contacts.

**What is missing**
1. The quantum sign rule is written in; it is half of the answer. Why this law and not ordinary digits stays open.
2. Independence at the start and "at least two alike" are premises. One single strong cell in the whole world would break the limit without any contradiction.
3. The premise "every plan is right" includes joint questions between any two cells.
4. The two-copies argument is close to the known one for two equal links (last round). New here, as far as I know: a strong link is a single strong cell, so the limit moves from the link to the cell. Literature not searched.
5. 1110.5482 needs a continuous contact, which our finite worlds lack. Here two copies do that work, but only because the simple contacts are given.
6. **Unresolved:** contact rules other than the two simple laws; dependent starts.

Forecasts (hashed first): all four right; the ordinary-digit row was not forecast. Programs d.py, e.py, coordinator's strong.py. About 13 of 150 processor seconds in all. Repairs: d.py first used wrong plans for S in one column (showed 2 instead of 4); corrected.
