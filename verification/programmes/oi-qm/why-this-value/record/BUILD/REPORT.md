# BUILD, task 1: one world with everything
Files: lots.py (world), plans.py (all plans of one side), two.py (S = 4, two pairs, nine-question game), steer.py (steered contacts), SHEET.md (hashed; addition hashed before run 3). 25 of 150 processor seconds.

## Results
1. **Such a world exists.** Six two-valued cells, S = 82/29 = 2.8276, no signals, exact undoing, records and notes are cells, every contact kicks. But **the contact rule of quantum mechanics is written in**, and so is the pair. So this is no reason for either.
2. **With one pair, 2.83 isn't special.** Write in a pair with S = 4: the same world, with the same unsteered contacts, passes every test (PROVED; also run).
3. **Two equal pairs and joint questions bring the limit 2.83.** Two contacts per side are enough. Above 2 sqrt 2 some chance becomes negative, so no definite world of this kind exists (PROVED below, under named premises).
4. **Without any number written in:** pairs made only by contacts from blank cells stay at S <= 2 for the questions x and p, but two of them win the nine-question game always (without a link at most 8 of 9).

## The world (lots.py)
- **Cells:** half, record, note on each side. Each shows 0 or 1 at every time. x is what it shows; p is what it shows after a *turn*.
- **Hidden:** a table f with one signed whole number for each of the 64 combinations of shown values, and a lot number. There are M = 29 * 2^6 = 1,856 lots; combination z owns M f(z)^2 / (sum of squares) of them.
- **Contacts:** *pairing* x_R += x_S (table entries and shown values move along; p_S gets p_R). *Turn* of one cell: the table is multiplied by (1 1 / 1 -1) in this cell; the lots of its two values, all other cells fixed, are laid in a row and cut anew by the new weights. Only the touched cell can change.
- **Start:** pair table (5 2 / 2 -5) from a source, records and notes 0, lot uniform. With (12 5 / 5 -12) S = 478/169 = 2.82840. Exactly 2 sqrt 2 is impossible: counted chances are fractions.
- **1,856 lots last for ever** without steered contacts (PROVED: all chances stay multiples of 1/(29 * 2^6)). No fresh digits or blank room are used up. But at most six cells of results exist at a time.
- Size: 3,360 tables per side (up to the overall sign), 1,856 lots: about 34 digits together.

## Tests
| Test | Result |
|---|---|
| S, both orders of measuring | 82/29 (ALL CASES: 1,856 lots) |
| Every contact one-to-one; undoing returns table, lot and shown values | no failure: 1 plan of 14 contacts with all lots, 5 with every 16th (CALCULATED); PROVED from the construction |
| Shown values have the right counts | yes (that plan, all 64 combinations) |
| A contact here changes a shown cell there | never |
| No signal, unsteered contacts | ALL PLANS OF ANY LENGTH: closed after 12 contacts, 3,360 tables, 0 signals |
| No signal, with steered contacts (one cell decides whether two others touch) | all plans up to 8 contacts, 52,856 tables, 0 signals |
| Two answers of one half in two cells at once | Bell sum at most 41/29 (unsteered), 1.776 (steered to 8); more than 2 would be needed to have both. Separate plans: 82/29 |
| Ask x, note, undo, ask p | signal 0, Bell sum 41/29 |

**No signals, PROVED for any plan of any length:** every contact of A is a length-preserving map on A's part of the table. It leaves the sums over A's part unchanged, and B's chances depend only on them. Decisions are steered contacts, so they are included. The same for B.
**Controls:** (a) old world: note, undo, ask again gives signal 70/99. (b) Silent copy (value remembered outside the table): signal 20/29, Bell sum of both answers 82/29. (c) No link: 2 (all 16 tables).

## What undoing means here
- If the other side did nothing in between, everything returns, down to the lot.
- If B asks in between, A's undoing restores all chances, but not the single values: in 1,280 of 1,856 lots A's cells then show something else than without the act. Nobody can notice.
- Influence at a distance remains: if B asks p, his answer depends on A's question in 21/29 of the lots; if he asks x, in none (A first).

## Written in by hand
1. The table with signs, its change at a turn, chance = square. **This is the quantum rule** (its real, whole-number part).
2. The pair's numbers 5, 2, i.e. the value 82/29.
3. The new cut reads the shown values of all cells, also the distant ones (this is the link).
4. The lot is uniform and known to nobody. **It isn't protected by a law, but by the list of contacts:** there is no contact with table or lot.
5. Nobody knows a shown value except through a contact that is entered in the table (control b shows why).
6. Steered contacts need more lots: M = 58 * 2^T for at most T turns. So with them the world is finite only for a limited number of turns. Run with T = 5: no failure (4 plans; samples).

## Which weaker rule would do?
For one pair the squares aren't needed. It is enough to write in **how contacts permute questions**: a turn swaps x and p; pairing gives x_R += x_S, p_S += p_R; with signs for the third question y ("x and p together"). A pair is then just a list of nine correlations T_ab between -1 and 1, with even answers on each side. Any such list works.
**PROVED:** unsteered contacts of one side ask its half at most one of x, p, y. All joint chances are then (1 + or - T_ab)/2 times powers of 1/2, never negative. The lots can be cut as before, because a turn keeps the summed weight.
**S = 4** (T = 1, 1, 1, -1): run with 64 lots on four cells: S = 4, 30 plans of 15 contacts one-to-one and undone, no failure. Signals 0. The two answers together never give more than 2. So kicks, undoing, copies as contacts, no signals and the limit on observers don't exclude 4 for one pair.

## Where 4 breaks
**Claim (PROVED).** Premises: (i) two equal, independent pairs; (ii) one side can ask its two halves jointly "are the x equal?" and "are the p equal?" and get both answers (one pairing contact, one turn); (iii) these answers have the statistics of the separate answers multiplied, and their product that of the two y answers (up to a sign); (iv) no chance is negative. Then S <= 2 sqrt 2.
Proof. The chance that A gets signs s and B gets s' is 1/16 times [1 + sums of s_a T_ab^2 s'_b and of the squared one-sided means]. Signs for y: minus the product of those for x and p. Take A (+,+), B (-,-), then the reverse, and add: the mixed terms with y cancel, one-sided means of y only lower the sum. What remains is T_xx^2 + T_xp^2 + T_px^2 + T_pp^2 <= 1 + T_yy^2 <= 2. S is a sum of four such numbers, so S <= 2 sqrt 2. []
Exact runs, smallest chance: 82/29 and 478/169: 0; S = 2.832: -79/250000; S = 3: -1/64; S = 4: -1/8.
- **Not a derivation:** premise (iii) is the quantum contact rule for joint questions. But the value 2.83 no longer has to be written in; and no square rule or table f is used.
- Without equal copies or without joint questions the argument says nothing.
- **Steered contacts limit even one pair:** S = 4 gives a negative chance from 4 contacts on, one side being enough (then S <= 2.857; see REPORT-2.md), with 8 contacts S <= 2.82845 (all plans to 8). That it tends to 2 sqrt 2 is proved in REPORT-2.md.

## Pairs made by contacts
From blank cells, unsteered: all T are 0, 1 or -1, so S is a whole number, and as S <= 2 sqrt 2, S <= 2 (PROVED). A value like 82/29 must come from the source or from steered contacts (the latter not run).
Nine-question game (Peres-Mermin square, played by two sides): two pairs made by turn and pairing, two records per side: won with chance 1 in all 9 cases (exact). Control without the contact between the halves: 1/2. Best without a link: 8/9 (ALL CASES). Here nothing numerical is written in, only the contact rule.

## Limits
- "Smallest" isn't proved: I found no smaller one, but didn't search. Without notes four cells are enough.
- Places are only names: contacts exist only within a side. Moving apart isn't programmed, and the new cut acts in one step at any distance.
- The lots world was run with one pair; for two pairs and the game only the exact tables were calculated.
- The table for all cells grows quickly with their number (order m^2 digits unsteered, see last round).
- Literature: that joint questions on several pairs limit S is known in other forms (from memory, not checked). All results hold only for this class of worlds.
