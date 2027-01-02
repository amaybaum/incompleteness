# LEAN, N15, cards 2 and 3: two alike cells force 2.83, noting must disturb, kept answers use up the start
Four files, no errors, no sorry, no native_decide, only propext, Classical.choice, Quot.sound. 186 of 270 processor seconds in all. LIMIT's two reports were read before; these are proofs of its statements, not independent finds, except where marked *new*.

## 1. Two alike cells force the limit (`Alike.lean`)
**Result.** A cell is given by the averages x, p, y of its three questions.
- *Chances* (`chances`): if xx, pp, yy have one joint table and their product is always -1, "all three opposite" has chance (1 - xx - pp - yy)/4.
- *Two alike independent cells* (`alike`): x² + p² + y² <= 1. *Unlike* (`unlike`): xx' + pp' + yy' <= 1 and the three other sign combinations.
- *The link* (`link_quantum`), made from a cell and a blank one by "add 1 to 2, turn 1, add 1 to 2": averages xx = x, pp = x, xp = p, px = -p, yy = -1, all others 0. So S = 2(x + p) (`S_link`).
- **S <= 2√2** if two such cells can exist independently, for any two different questions per side (`limit`). Reached at x = p = 0.707, y = 0 (`reached`).
- *Two different links* (`two_links`): S·T <= 8; this needs a second table, with one cell turned.
- *One strong cell alone* (`alone_four`, `alone_fine`): x = p = 1 gives S = 4, and beside a blank cell no joint question has a negative chance. Two of them do.

**Put in by hand, and it is much:**
1. The sign rule: two different questions of one cell exchange with a minus sign. The -1 of the product follows from it (`sign_of_product`).
2. Which questions can be asked together, and that such a table exists for *every* two cells.
3. Independence: averages of combined questions multiply. And that no cell is one of a kind.
4. The contacts as changes of the four basic questions. That they keep all products is checked (`keep_products`), for both rules.

**Control: the ordinary rule** (no minus sign, product +1).
- Two alike cells with y even: also r <= 0.707 (`ordinary_two`). So for two cells the *limit of r* doesn't tell the rules apart. But cells with all digits known are allowed (`ordinary_ball`).
- *New:* the same contacts then give px = +p, and with questions x and p this link has **S <= 2 for every cell**, even r = 1 (`ordinary_link`). So the minus sign makes S > 2 possible, and two alike cells stop it at 2.83.
- r = 1/2 is always allowed, for any number of cells, by definite digits (`ordinary_half`). That r falls to 1/2 with many cells isn't in Lean.

## 2. Noting must disturb (`Clean.lean`)
**Result** (`disturb`). S <= 2 + 2e + 2(d0 + d1). d: chance that noting the first answer changed the second one, for A's act 0 or 1. e: how much A's act changes the chance that B's two digits differ. Without a signal the disturbance is at least (S - 2)/2 in total (`must_disturb`).
**Controls.** Reached at S = 4 in both ways: clean noting with a certain signal, and disturbance without a signal.

## 3. Kept answers use up the start (`Life.lean`)
- *One run* (`known`, `known'`): if B's answer to 0 is known in advance except for chance q, then S <= 2 + 4q + 2e. Here e is the signal in B's answer to 1.
- ***New, sharper count* (`life`).** T runs, B's answers to 0 all kept. Suppose that after *every* possible record the next run has S > 2 and shows no signal. Then all 2^T records occur, so N >= 2^T: **T <= log2 N, however little S exceeds 2.**
- LIMIT's longer life (4 runs per digit at S = 2.5) is no contradiction: there only the average over runs is above 2, and some single runs have S = 2.
- **Controls.** Two runs with S = 4 and exactly 4 states (`reached`); S = 2 needs one state (`two_is_free`).
- **By hand.** In earlier runs both sides asked 0; A's choices are independent of the start.

## 4. Never exact for ever (`Denom.lean`)
**Result** (`no_finite_world`). Two cells, each deciding whether the other is turned, acts done in turn. No finite one-to-one world gives the quantum chance of the start picture after every number of double acts, whatever its size, start weights, acts and reading.
**Why.** A finite world returns, so its chance is 1 again. The quantum chance never is (`never_back`): after n double acts its numerator is odd where 1 would need an even one.
**Control.** One of the two acts alone returns after two steps, and four hidden states follow it exactly for ever (`control_returns`).
**By hand.** The two acts as formulas with √2 (quantum rule put in). A decision that can be undone is needed. Not in Lean: when the first wrong chance comes, and how large it is. A wrong chance isn't a signal.
**Eight-state world:** `Note.lean` (card 1) has it with S = 4 and the signal shown by one clean note. `Renew.lean` has the stronger form, with a note cell per side and every list of acts.

## All together
Finite, reversible and secret for ever doesn't choose quantum (card 1). In this class the limit 2.83 comes from the sign rule **plus** independent cells of which there are at least two. The sign rule is assumed, not explained.

**Expectations** (SHEET-2.md, hashed): all came out. The sharper count in 3 wasn't expected.
