# S5: a general recipe for messages through silent links

Propositions fixed before computing: **P1** (closed laboratories), **P2** (budget), **P3** (far cell decides), **P4** (OI's class). Counterexamples looked for: a closed reused source that outlasts its digits; a partner rule for any distance with finitely many values and no far cell that decides. Files: `Budget.lean`, `Recipes.lean` (Mathlib, standard axioms, no gaps), `check.py` (2 s).

## 1. Answer
**There is a recipe, but no universal one.** It beats every world in which (a) the pair source is closed or reused, (b) a secret digit can be known by anyone before the question, or its cell exchanged for a known one, or (c) a far cell that somebody can touch decides who is linked with whom. It fails against a world built for the purpose (W6). That world needs six written-in features (section 5).

- **Unreadable is not enough.** A closed source with *m* two-valued digits is silent for at most *m* runs with S > 2, even if nobody ever looks inside. Notes and the known law suffice.
- **So silence for ever needs a steady supply of unknown digits**: at 2.83 at least 0.414 bit per run.
- **"Finitely many values" costs something new.** The two halves can't name their partner when there are many pairs. The partner is written in other cells. Touching such a cell off the straight line between the halves is a message to whoever meets with both answers.
- *How much of this is known* [memory]: P3 is close to "jamming" (Grunhaus, Popescu, Rohrlich); P2 is the reverse side of certified randomness (Pironio et al.); the majority method is standard learning theory. OI's papers already say that hidden digits limit the number of runs. Ours: the exact forms, and the use on embedded sources.

## 2. Theorems
*Table* of a run: both answers for all four pairs of settings, fixed by the hidden state. It may depend on the whole history. Settings are independent of the start.

1. **Budget** [Lean `budget`, `cells`; U]. *H*: possible start states of all cells that affect the answers, with positive weights. If after every possible history the next run has S > 2 and no answer shows the far setting to readers who keep all notes, then *n* such runs need |*H*| ≥ 2^n. For *m* cells with *q* values: n ≤ m·log2 *q*. This holds however close S is to 2.
2. **Mean form** [proof]. Same silence, S only on average: entropy of the start ≥ Σ (mean S − 2)/2. *Reason:* a silent table is a mixture with weight ≥ (S−2)/2 of a table whose single answers are even; the reader learns that much per run. Runs may be sorted and compared in any way: comparisons are only further notes.
3. **Majority method** [Lean `halving`; the rest proof]. Predict with the majority of the starts that fit the notes. Errors for one answer over all runs ≤ log2 |*H*|. With settings tossed evenly and told later by ordinary news, the expected number of wrongly known entries for one side's answer is ≤ 4·log2 |*H*|. In every other live run he knows beforehand which question is live, asks it, and names the far setting with certainty. The share of live runs is ≥ (S−2)/2, in one direction or the other.
4. **Closed for T ticks** [Lean `closed_region`]. Reading sets may depend on the state. If the known part reads only itself, links included, it is fixed by its own start, whatever is outside. The same start then gives the same hidden digits. A closed finite source also returns to an earlier state by itself, at latest after |*H*| ticks [proof], so nobody has to prepare anything.
5. **Known before the question** [Lean `sender_writes`]. If the *sender* knows a live digit before asking, she can write any bit into the far answer. It isn't enough that the receiver is ignorant.
6. **Twins** [Lean `twins`]. Two pairs with equal digits, *unknown to all*: ask the second with 0 as reference. The two far answers differ exactly where the link acts. At S = 2.83 the best question gives ≥ 0.104 per twin pair, so 43 twins for 1 % error [proof]. A true comparison of the secret digits *at the source*, before the halves leave, makes twins; no comparison at the far end is needed.
7. **Spent digits are known digits** [Lean `spent_is_known`]. A one-to-one contact that writes a digit into a blank note leaves the cell it came from in a state fixed by the note. So a second link head, placed upstream, turns fresh digits into known ones, unless the law marks them as spent.
8. **Cut** [Lean `cut_shows`]. If S > 2 with the link whole and ≤ 2 with it cut, some joint chance moves by ≥ (S−2)/8 (0.104 at 2.83; about 860 runs for 1 % error).
9. **Partner** [Lean `partner_not_in_halves`]. Halves of *k* cells: among more than q^(2k) pairs, two have equal contents in both halves. Linking these straight or crossed looks the same in the halves. If the source can do both with the same end places, cells outside the halves decide.
10. **Straight line** [Lean `straight`]. News from X reaches every meeting place no later than news from both ends exactly if X lies on the segment between them (Euclidean). For one-step-per-tick news on a lattice the allowed set is also thin: 7 cells for diagonal ends, a diamond of 25 for ends 6 apart on an axis [finite].
**8 to 10 together** [proof]: if one act at X off that set cuts or restores the link, silence fails. With both ends in one hand, *every* far X will do.
11. **Straight threads fail too, for one class** [proof]. Suppose each thread needs its own mark in every cell of its line, lines follow their ends at once, and one cell can be crossed by more lines than it can tell apart. Take a smallest set of lines that don't all work. One line in it works exactly if another isn't there. The end of that other line lies off the first line, so moving it is a message.

## 3. Whoever builds the source: which digits can he know?
- **All that come from cells he has prepared, or from the same start twice.** The law acts on values; it can't see whether anybody knows them. A digit that is even over many runs has a definite value in each run, and the same value placed knowingly gives the same pair.
- **He needs known cells, and he has them:** *n* noted results need *n* blank cells (in a one-to-one law). If a blank can be put where the source takes its secret digits, he controls them. So "readers with notes" and "secrets from ordinary matter" exclude each other [proof, if the exchange is possible].
- **What makes this fail:** (i) unknown digits flow in for ever; (ii) secrets come from a kind of matter that can't be noted, exchanged or shielded. **Chaos isn't a third way.** Inside a closed room it only spreads the room's own digits, and theorem 1 counts these. The same holds for dependence spread over a room, or over a symmetry of the whole world with *g* elements: at most log2 *g* runs.

## 4. OI's class: next = f(present, links chosen by the state) − before
- **A link end can be read whenever it acts** [Lean `end_is_read`]: hold the cell it acts on, know that cell's value before and its other inputs. Links chosen by the state change *which* cell shows it, not whether. A digit that acts only on cells with inputs unknown to all stays hidden.
- **SM 3.1** [Lean `ring_read`; finite, 55,940 cases, rings of 4 to 6]: a site is *always* read by its right neighbour, whichever link is laid. The holder needs one earlier and two present digits of three known cells.
- **But known cells don't last there** [proof; finite on the ring of 9]. The left neighbour is always added. With even, independent surroundings, a known patch of *w* cells becomes even cell by cell; after *w* ticks nothing is certain. The additive law loses two digits per tick (16, 14, … 0). In the cubic lattice a clean radius D keeps a secret at the centre known for exactly D ticks; afterwards 6 to 216 outside digits enter (first 8 ticks), uneven with time.
- **So for these two rules:** while a laboratory lives, it can read and prepare the link end; when it can't, it also has no notes. Such inflow protects nothing that anyone could record.
- **Other laws have walls** [finite, two values, f(left, right)]: four and-like rules keep two adjacent 0-cells for ever. There a laboratory can close itself. Then sections 2 and 3 apply in full. (The additive rules have no walls; for the four remaining rules none was found up to 6 cells.)
- Main 3.3 lets a preparation lay links but gives no rule for the partner. Theorems 9 to 11 are demands on any such rule.

## 5. Worlds tried
| World (law) | Silent at first sight | Attack and how the reader gets it | Verdict |
|---|---|---|---|
| **W1** ring of 7 cells, one-to-one non-additive rule, supplies the digits; S = 3 | each run exactly, for an even start | notes only, 2^14 possible starts; far settings told later | after ≤ 21 runs the table is known; then 1,366 bits, 0 wrong [sampled, 60 starts] |
| **W2** SM 3.1 | S = 2 out of reach | three neighbour cells | end always read; patch dies |
| **W3** additive inflow, one site read by both | one question | patch from the start law; else none | known for D ticks. Without a patch no lasting reader |
| **W4** dust lane, digits from far outside | yes | second head upstream, the same device | digit kept or exchanged: certain message; marked as spent: 0 |
| **W5** W4 + thread of arrows | each answer alone is even | walk one half round and back; a partner cuts at distance 40, or lays a thread across | S 4 → 0, chances move by 1/2 |
| **W6** W4 marked + addresses, two pairs, S = 4 each | 125 plans × 49 far plans: 0 | none found | **survives, as expected** |

**W6 stands only with all of these, each written in by me:**
1. endless, exactly even dust from outside that nothing but a link head reads;
2. spent dust is marked, and no contact unmarks it;
3. every question burns a digit, needed or not. Otherwise one's own lane shows whether the far side has asked (signal 1);
4. the half holds two digits (r and r + far setting) and no contact shows both (else signal 1); each half is asked once;
5. no true comparison of two halves (else signal 1);
6. halves name each other's place, both ways. Otherwise a far device with the same address disturbs a pair held in one hand (1/2). With *k* cells this reaches at most q^k places, and halves mustn't move.

*Why it is silent* [proof]: a changed far setting is undone by turning the one dust digit that nobody else ever sees. W6 isn't quantum (S = 4), and its contacts are a list, not a lattice rule.

## 6. The escape: cells outside all laboratories
- **How many must be unknown?** One even, independent digit per live question is enough if it enters as a sum. With *k* digits of bias ε each the signal is ε^k [proof]. If it doesn't enter as a sum, partial knowledge already signals in general.
- **Can readers collect them?** They needn't be quick. It is enough that the digit reaches B before ordinary news from A. So cells near B don't protect a pair that is far apart. Drawing the digit when the pair is made gives collectors the most time.
- **Do outsiders disturb the correlations?** Not if the digit is drawn once, at the first question, and passed on by the link. If both ends read the outside cell separately, a touch in between breaks the correlation, and theorem 8 makes this a message to anyone holding both ends.

## 7. Strongest objections to these results
- **The budget is large for real laboratories.** A closed room of 10^25 cells could hide 10^25 runs, and the majority method needs all possible starts written down and a memory outside the source. For large sources theorem 1 is a statement of principle. It is practical for small or additive sources only.
- If the notes lie in the same closed room, there is no contradiction: *n* runs also need *n* note cells. A finite universe is **not** excluded.
- Theorem 9 needs more than q^(2k) pairs. A few hundred digits per half name every place in the visible universe. It excludes "any distance", not practice.
- Cutting needs a contact that changes a deciding cell in one act. Several small steps dilute the signal.
- W6 answers the literal question "can such a world exist?" with a cheap yes for a listed set of contacts. The open question is why a law should have such features.

## 8. Smallest missing assumption
**There is matter that feeds every new pair with at least 0.414 bit nobody has, and that inhabitants can't blank, copy, shield or use again; although they, and their notes, are made under the same law.** In OI's additive rule and SM 3.1 the first half can hold only where notes don't last. Second, separate gap: a rule that finds the partner without a touchable cell off the straight line.

## 9. Recommendation for depth
**Exact proposition.** One rule for all cells, the same everywhere; readers may occupy any place; some pattern keeps notes for ever in surroundings of even digits (a wall). *Then a pair source can be placed inside such walls, or a known digit put in the place of the secret one, and S > 2 gives a signal.* Smallest case: the and-like rules above plus a link rule that reads through walls.
**Counterexample looked for:** a uniform rule with walls whose link head pulls its digit from outside the wall, with no pattern that catches this digit earlier.
**Stop** when such a rule exists for two pairs, or a proof covers all rules whose link ends read a bounded number of cells, or after 45 minutes.
**To look up:** jamming and where the jammer may stand; certified randomness read as a budget for deterministic worlds; partner naming with finitely many digits.
