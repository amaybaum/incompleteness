# OPP, first return: the secret can be kept for ever, cheaply, and also by worlds that are too strong
## Results first
1. **A finite reversible world with S > 2 whose supply never runs out exists** (PROVED below, tested). The proof needs only a finite list of chance tables that the acts permute. Program: nine-question game won 9/9 and S = 2.5, both again after 3,000 and 10,000 acts. Two shared pairs need at most 587,520 hidden states (about 19 bits).
2. **It explains nothing about 2.83.** The same construction with a link of S = 4 works equally well: no signal, S = 4 for ever. It even survives beside a quantum pair and when halves are brought together again (20,000 acts). **It breaks only when two such links are joined.** Ordinary digits pass too. By the plan's own stop rule, lasting secrecy doesn't count as an explanation.
3. **No conflict with last round's Lean theorem.** That theorem lets observers keep notes outside the world. Here notes are cells. With outside notes both strong worlds signal at once: read, turn, read shows the far choice with certainty (S = 4 link).
4. **What does get used up is not fresh digits but cells that have decided.** Touching such a cell gives signals, the shortest with 3 own acts after 1 far act on 2 own cells and one quantum pair (size 1/4). Undoing the decision first frees the cell.
5. **Even this isn't a law of nature:** a small quantum world with 2 cells per side has decisions *and* may touch the decider again, without limit (ALL ACTS of its finite list counted; plans sampled).
6. **The price of all this:** the hidden label *is* the quantum state (or its S = 4 counterpart). Everything is written in, and a far act changes the common label at once.

## 1. The layer world
Hidden state = (label, number 1..N). A label stands for a table of chances. Its N points show digits in exactly these proportions. Conditions on single acts:
- **L1** The list of labels is finite; each act permutes it.
- **L2** Each act carries the N points of a label one-to-one onto the N points of the next label.
- **L3** Digits of untouched cells stay, point by point; a pairing contact adds shown digits as it should.
- **L4** For every division of the cells into two sides: acts of one side don't change what the label means for the other (its chances now and after any of its own acts).
- **L5** Decisions: the act depends on a shown digit; the deciding cell is left alone until the decision has been undone.

**Existence of L2 + L3 (PROVED).** Chances are multiples of 1/N, and the table for the untouched digits is the same before and after. So the points can be matched group by group.
**No signals, right chances, any plan length (PROVED).** Start: all N points of one label. Without decisions, all points move together and always fill one label. A decision splits the points by the digit d of the decider. Later acts leave d alone, so the points with digit d always fill exactly the part "decider shows d" of their label. Chances are therefore those of the tables, given d. L4, with the decider counted on the other side, removes any dependence on far acts. []
**Un-deciding (PROVED).** Decide, far acts, decide back: both parts have the same label again and fill it. The decider is free.
**Consequence:** the number of decisions not undone is at most the number of cells. That is the only stock in this class.
**By hand:** the start (one label, numbers evenly spread: an uneven start, as the theorems demand), the list of tables, the matching (arbitrary), notes only in cells, chances meant at one time (nobody outside compares two moments).

| World (4 cells, CALCULATED) | S | plain, up to 60 acts | decider left alone | decider touched | read-turn-read, outside notes |
|---|---|---|---|---|---|
| one quantum pair | 2 (2.5 with two pairs) | 0 signals, 0 wrong | 0, 0 | 0 signals, 7 wrong | 0 for this plan |
| one S = 4 link | **4** | 0, 0 | 0, 0 | 3 signals, 12 wrong | **1** |
| two quantum pairs | game 9/9 | 0, 0 | 0, 0 | 2 signals, 12 wrong | game plan: 0.75 to 1 |
| ordinary digits | 2, game 8/9 | 0 | 0 | 0 | 0 |
| CONTROL spoiled matching | 2 | 0 | **52 signals** | 35 signals | 0 |

(150 random plans per entry.) **What does exclude something:** contacts between any cells, with *all* links alike. Two alike S = 4 links then give chances below 0 (go6.py; samples suffice here). That is last round's limit 3 for alike links, not secrecy over time.

Decide, far acts, decide back, then turn the decider: 0 wrong of 300 for both links; CONTROL without "back": 107 and 143 wrong, 29 and 28 signals.

## 2. Cheapest attacks
| Attack | Cells, acts | Size | What blocks it |
|---|---|---|---|
| **Ask 0, note outside, undo, ask 1** | 1 own cell, 3 acts | at least (S-2)/2: 1/4 at 2.5, 0.41 at 2.83, 1 at 4 (PROVED) | notes are cells; copying leaves a mark |
| same for the game, three columns | 5 acts | at least 1/2 for some two rows (PROVED if each side's parities are always right) | same |
| **Touch a decider** | S = 4: 2 cells, 2 own acts; quantum pair: 3 own acts | 1/2; 1/4 (ALL CASES up to 5 own acts of 6 kinds; sizes depend on the matching) | undo the decision first, or treat a decision as a contact that permutes labels |
| Undo a turn with the used helper | 1 cell, 2 own acts | 1/2 (last round) | layer worlds have no helpers |
| Fill the notes | one cell per standing decision | then the row above | un-deciding |
| Wait for return | one full period | none if notes return too | L1, L2 |
| Borrow the far cell, or bring both halves together | 2 cells | none for a quantum pair, nor for one S = 4 link if its yy agreement is +1. With yy even it gets an impossible table after 5 acts; two S = 4 links after 26 | L4 for every division |
| Check the stock | 1 | whole choice, if the number can be read | number and label unreadable: a premise |
| **Turn c, c decides a turn of a, turn c** | 2 cells, 3 acts | no signal, but quantum chance (2+root 2)/4 is no fraction | nothing: **no evenly counted finite world has it exactly** (PROVED). The error can be tiny in a large world |

**Proof of the first row.** Let b0, b1 be both notes and P_a their chances after far act a. Then S <= 2 P_0(b0 = b1) + 2 P_1(b0 not b1) <= 2 + 2(size of the signal). If copying spoils the second answer with chance at most e: S <= 2 + 2(signal) + 4e. **So S > 2 without signals means: copying a result must disturb the other answer** (e >= 0.125 at 2.5, 0.21 at 2.83). This holds for any world in which the undoing is otherwise exact, also infinite ones. [] For whom to notice: roughly 1/size² repeats, a few dozen.

## 3. Un-deciding inside a finite list
Two cells (c, a) per side, 40 states (Witting's configuration, known), acts = turns of order 3 about each. Counted completely: 25,920 different acts; all chances multiples of 1/12; some acts leave c alone and change a only if c = 1 (real decisions, not exchangeable in order); others turn c. The 40 yes/no questions admit no fixed answers (ALL CASES; CONTROL with 8 of the 40 full sets: they do), so an evenly shared pair beats every world without influence at a distance. Its layer world: 48 points per label, 150 plans up to 40 acts, 0 wrong, 0 signals. Whether this works for many cells is a GUESS: no. With the usual turns, exact deciding leads to infinitely many tables (from memory).

## 4. Where quantum rules can hide
- **List of tables:** here everything. S = 4 passes when S = 4 is written in. Ask: who made the list?
- **Chances:** "N points in these proportions" is the chance rule by hand.
- **Which digits stay:** L3 is harmless; "the decider stays" bans plans.
- **What counts as an act:** a finite list of turns keeps chances fractional; halfway turns are excluded silently. Decisions by an act or by the observer aren't the same.
- **Start:** one label = blank links. Mixed over all labels, S <= 2 (last round).
- **Time:** chances at one time only. An outside diary breaks it.

## 5. Tests I will apply (tester ready, up to 5 cells, decisions on both sides)
T1 one-to-one over *all* states, notes and helpers included. T2 leave out the far acts: own chances of all digits together unchanged. T3 decide, touch the decider. T4 decide, far acts, decide back. T5 read, turn, read with outside notes: a signal must appear if S > 2, otherwise something is hidden. T6 run long, then game and S again. T7 replace the quantum list by S = 4 and by ordinary digits: what still works isn't an explanation. T8 mix the start: S must fall to 2. T9 turn-decide-turn: chance 0.854? T10 count the stock, name what is used up. T11 name each far entry changed at once. T12 spoil the law: the test must fail.
**I accept only after a test:** "never runs out", "no signals for all plans", "decisions allowed", "the law refills the stock", "2.83 follows from secrecy".

## 6. Limits
Single-cell labels are common to the whole world: no space, no motion, no self-running law was built. Section 1 is a proof on paper, not checked by others or in Lean. L4 was tested by plans, not listed for all cases. No verdict on OI or quantum mechanics. Forecasts (two hashed sheets) all came out; the size (S-2)/4 in the first sheet was improved to (S-2)/2 afterwards, as was 1/6 to 1/2. A control in go3.py failed to run at first and was repaired. The after-long-life runs use a random plan followed by its reverse. Files: tester.py, layer.py, go1.py to go6.py (go6 without forecast); 16 of 130 processor seconds.
