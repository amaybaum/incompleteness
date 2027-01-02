# REUSE: which S remains between 2 and 4?
## Results first
1. **One given pair: up to 4 is allowed** (2 in one of the variants). One pair alone gives no reason for 2.83.
2. **Two independent pairs: S1*S2 <= 8. So equal pairs have S <= 2.8284.** PROVED on paper for every table, in all variants; the identity was checked symbolically. The quantum pair meets it with equality and survives any number of pairs. So no value above 2.83 survives for equal independent pairs, and 3 or more pairs add nothing for S.
3. **What decides:** one contact lets an observer ask the x-parity AND the p-parity of two halves together, and these parities agree with separate readings. If each half can only be asked singly, 4 survives any number of pairs (PROVED).
4. **This isn't a derivation of quantum mechanics.** The joint question is a property of the pairing contact (x_R += x_S, p_S -= p_R) that we wrote in. Only the value S with x and p on both sides is limited, not every table.
5. **Exceptions.** One single pair with 4 passed every test beside one pair with 2 (more were not tested); beside a quantum pair it fails. A source with correlated pairs can reach S = 3 in both of two pairs. So "independent" is a real premise.

## 1. Joint questions and forced relations (d = 2)
Askable on two cells: x1, x2, p1, p2 and the parities xx, xp, px, pp. After a contact x1+x2 sits on one cell and p1+p2 on the other, so **xx and pp can be asked together**; after swapping roles on one cell, xp and px too. Each couple has its own parity: Y = xx+pp and Y' = xp+px. The contacts say nothing more by themselves. Two consistent sets are known (QUOTED, from memory; each has a model):
- **plain relation** Y+Y' = 0: ordinary digits x and p, both definite, contacts just add them (Spekkens' toy world);
- **quantum relation** Y+Y' = 1: the magic square of Peres and Mermin.
**No relation** (Y, Y' unconnected) is treated as a third case. I didn't build a complete world for it. The theorem below doesn't need to know which case holds.

## 2. One pair
Write a=E(xx), b=E(xp), c=E(px), d=E(pp), S=a+b+c-d, y=average of (-1)^Y.
| Case | Largest S, given pair | Why |
|---|---|---|
| plain | 2 | a-d <= 1-y and b+c <= 1+y; the sum is 2 |
| quantum relation | 2+2\|y\|, so 4 | b+c <= 1-y instead; at 4 the pair needs y = -1 |
| no relation | 4 | y and y' chosen freely |
PROVED (paper), also CALCULATED on a grid of tables.
**Made by contacts from unlinked cells** (quantum relation; ALL CASES of the 1152 contact circuits on two cells; the unaskable third question of a single cell set to 0 by hand):
- both cells with one sharp question: S = 2. Contacts, swaps and flips alone never exceed 2;
- one cell with x AND p sharp: 4. But two equal such cells already give the chance -1/4. Two equal cells allow at most tilts of 0.707 in x and p, if both tilts are equal;
- one sharp cell and one tilted by 0.707/0.707: 2.8284. The tilted cell must be supplied; no contact makes it.
In general: if two pairs are made in the same way from separate unlinked cells, they are independent and equal, so section 3 applies: S <= 2.83 (PROVED under its premises). In the plain case S <= 2.

## 3. Two independent pairs (the proof)
Alice holds halves A1, A2; Bob holds B1, B2. Each asks either (xx, pp) or (xp, px) of their two halves: four plans. In each plan add the chances of two outcomes, one the complete opposite of the other:
| Alice asks | Bob asks | Alice's results | Bob's results |
|---|---|---|---|
| xx, pp | xx, pp | - - | + + |
| xp, px | xx, pp | + + | - + |
| xx, pp | xp, px | + - | - - |
| xp, px | xp, px | + - | + - |
Alice's x-parity times Bob's x-parity is the product of all four x-results. That is the same as (pair 1) times (pair 2), so its average is a1*a2, and likewise for all 16 products. Everything about single halves cancels between opposite outcomes; the parity-of-parities of one side cancels between plans (here "no signals" is used). What remains is

  0 <= 8 * (sum of the 8 chances) = **4 + (e11 - e12 - e21 + e22) - S1*S2**.

Each e is the average of a sign, so the bracket is at most 4 and **S1*S2 <= 8**. PROVED; the same line came out of the program with a separate symbol for every unknown term.
- **Why 2.83:** 8 = 4+4. The first 4 is the certain part, the second is the most that the parities can contribute. Two equal pairs share it, hence the root of 8.
- **Plain case:** the bracket is 0, so S1*S2 <= 4 and equal pairs have S <= 2.
- **Any number:** the bound comes from two pairs. The quantum pair obeys all contact rules, so its chances are never negative in any plan with any number. The remaining set for S is exactly 0 to 2.8284 in size (smaller values by mixing in blanks).
- **Beside one quantum pair** no independent pair can exceed 2.83 (8/2.83 = 2.83). In any set of independent pairs at most one can exceed it.
- **Without independence:** S1+S2 <= 6 (PROVED: the average of a product of two signs is at least sum of averages minus 1). It is reached by a source that hides which of two pairs has 4 and which has 2: smallest chance 0, ALL CASES with sides apart (quantum relation). Many correlated pairs: open.

## Controls (CALCULATED; quantum relation; "apart": all 36 choices of joint questions; "one owner": 4000 random contacts on all four cells, a sample)
| Two pairs | Smallest chance, apart | One owner |
|---|---|---|
| quantum, quantum | 0 | 0 |
| 4, 4 | -1/8 | -1/4 |
| 4, quantum | -0.052 | -0.104 |
| 2.9, 2.9 (four plans above only) | -0.006 | - |
| 4 and a perfect pair with 2 | 0 | 0 |
| 4, unlinked | 0 | 0 |
| unlinked, unlinked (four plans above only) | 1/16 | - |

## 4. Premises, and the one that decides
1. Chances are at least 0. 2. Independent pairs: chances multiply. 3. No signals: one side's chances don't depend on the other side's plan.
4. **Joint question:** xx and pp of two halves are both readable after one contact; the same for xp and px after a role swap.
5. **Same question, same chance:** a parity read through a contact has the chances of the parity of separate readings, for x and for p.
**4 and 5 together decide.** Countercontrol, PROVED: if every half finally gets only its own question x or p, each plan is a sequence of ordinary single questions. For independent pairs with 4 all its chances are products of numbers >= 0, so 4 survives with any number of pairs, without signals. "No signals" and "chances >= 0" alone therefore don't select 2.83. The kick side of the contact (p_S -= p_R) is what makes pp readable next to xx.
**Open:** whether 4 and 5 follow from "copies leave a mark and can be undone". Here they are written in. If a visible contact in OI spoils pp while reading xx, the bound falls away. Not covered: d > 2, noisy contacts, other questions than x and p.

## Credit and errors
Related and known, from memory, not checked: Landau's formula for S squared; Skrzypczyk, Brunner and Popescu 2009 (2.83 from joining pairs, with a rule for joint questions assumed). Novelty isn't claimed. BELL/ has worlds that reach 4 without signals for one pair (nlreach); nothing here contradicts them.
SHEET.md: the paper argument was found before the sheet was written, so the sheet is no blind forecast. The sheet foresaw neither the correlated source (S = 3) nor the lone pair with 4. Convention: y in t.out is the parity of xx and pp, minus the quantum "yy".
Files: t.py/t.out (identity, one pair, made pairs), u.py/u.out (contexts, controls). 1.4 processor seconds.
