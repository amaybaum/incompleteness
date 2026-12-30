# OPP card 3: attack on LIMIT's theorem (REPORT-2, section 4)
## Verdict
1. **The theorem holds, and the proof is right.** One question does all the work: "are two cells opposite in x, p and y?" has chance (1 - v·v')/4. For two alike cells this forces x² + p² + y² <= 1, exactly the quantum cell. Program: possible exactly under this condition (0 exceptions in 4,000 random cells, all 60 joint answers).
2. **Independence isn't really needed; being alike is.** New: alike cells may depend on each other in any way. Then the limit is S <= 3 for 2 cells, 2.857 for 3, 2.833 for 4 (tables unchanged by exchanging cells; linear programme with rounding; for 2 cells PROVED and reached).
3. **"S x T <= 8" is too short.** S = 4 and T = 2.5 live side by side (product 10), if T uses decisions. Add: "one simple question per choice".
4. **One error:** the S column for ordinary digits is wrong. There a strong cell beside a blank one gives S = 2, not 4r (ALL CASES of four questions, two and three cells).
5. **Half circular.** The quantum rule for simple contacts goes in. What comes out is the step from "x and p between -1 and 1" to "x² + p² + y² <= 1", without angles or continuity.

## 1. The proof
- *Any number of cells, notes, decisions:* covered. If every start cell is quantum, the whole start is quantum, contacts and results that decide keep it so, and the known limit 2.83 applies. []
- *"No negative chance is automatic with hidden states":* right, but it cuts the other way too. A world with two strong cells isn't impossible; only **the contact rule can't hold** in it for every plan. The premise is: simple contacts act by the same rule on *every* start, also one that isn't quantum.
- *S x T <= 8:* for x = p = r, y = 0 the program gives r·r' = 1/2 at the edge (r = 1, 0.8, 0.75, 0.707: products 8.0). With unequal x, p: |x x'| + |p p'| <= 1 and |x p'| + |p x'| <= 1 give (|x|+|p|)(|x'|+|p'|) <= 2, hence 8 (PROVED). For links with decisions it fails: S = 4 link + two quantum pairs, 6 cells, 20,363 contacts between any cells, no impossible table (CALCULATED).

## 2. Attempts to break it
| Change | What happens | Label |
|---|---|---|
| Only one strong cell, all others blank | **S = 4 for ever.** The limit is gone | PROVED (LIMIT); my runs agree |
| Many S = 4 links that never meet | S = 4 each. The limit is gone | PROVED: no joint question, no condition |
| Nearly alike, r and r - d | r <= 0.707 + d/2: bends, doesn't break | PROVED |
| Two alike cells, any dependence | r <= 3/4, S <= 3 | PROVED, below |
| 3, 4 alike cells, any dependence | 0.7143, 0.7083 (S = 2.857, 2.833) | CALCULATED |
| Unlimited number of alike cells, any dependence | limit 2.83 | GUESS; route: such cells are mixtures of independent ones (literature, from memory), then the theorem |
| Ordinary rule, independent alike cells | many copies: definite digits, S <= 2 | PROVED in LIMIT for the strength; S = 2 then follows |

**Proof for two dependent cells.** Let c(ab) be the mean of "a of cell 1 times b of cell 2". Two questions: 1 - c(xx) - c(pp) - c(yy) >= 0 and 1 - c(xp) - c(px) + c(yy) >= 0. The sum is c(xx)+c(pp)+c(xp)+c(px) <= 2. Separate questions give c(ab) >= 2r - 1. So 4(2r - 1) <= 2. Reached with all four at 1/2 and y even (smallest chance 0). []

**Which premise works?** (a) the quantum sign rule: gives the number 2.83 rather than 2; (b) no cell is one of a kind *and* the like ones can be asked jointly: gives a ceiling at all. Independence only sharpens 3 to 2.83 for small numbers. Finiteness, reversibility, secrecy and long life do nothing.

## 3. Circular?
**Put in:** which questions go together, answers add up, the reversal, contacts acting the same way on every start, tables fixed by simple questions. That is all of simple quantum mechanics except the list of allowed starts.
**Comes out:** this list. For quantum contacts 2 copies suffice; for ordinary digits many copies are needed and the list is that of definite digits. So in both laws "alike cells everywhere" returns the law's own cells. It is a consistency result: it doesn't say why the reversal holds.
**Reached?** 2.83 needs a start cell with r = 0.707, put in by hand, and an uneven start (it is no fraction). Contacts from blank cells give only 2, or 2.5 with decisions. So this is a **ceiling, not an attainment**.
**Compared with the last rounds:** S1·S2 <= 8 for two equal, independent links (Cabello 2014) needs *no* sign rule, so for a given pair of alike links the old result assumes less. New for us: the limit sits in the cell, covers every link that contacts can make, for any number of cells, and at least partly survives dependence. I can't judge novelty in the literature.
**Ordinary digits and S:** without the reversal xx·pp = xp·px, so a strong cell beside a blank one gives four agreements whose signs multiply to +: S <= 2 at any r. LIMIT's r values stay right, "S = 4r" doesn't apply. Some other starts of two cells exceed 2 there (up to 2.88 in 60 samples; not checked for negative chances).

## 4. For the summary
- **May say:** "If simple contacts follow the quantum rule for every start, and if every kind of cell occurs at least twice, independently, and can be asked jointly, then no link made by contacts has more than 2.83; a single strong cell in the whole world would be enough to break this."
- **Mustn't say:** "The limit 2.83 follows from finite, reversible worlds with lasting secrecy", nor "from independent cells" without naming the quantum rule.

**Limits.** Forecasts (hashed before): r <= 3/4, products and side-by-side worlds right; the ordinary-digit correction was found on the way. The dependence results for 3 and 4 cells use my own small optimiser; its control for two cells gives the proved 0.75. Two programs were repaired (memory; a sign condition in go11.py whose first version gave 2 for the strong cell). go9 to go12; 43 of 130 processor seconds in all.
