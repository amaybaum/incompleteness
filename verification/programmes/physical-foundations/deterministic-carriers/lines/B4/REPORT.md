# Line B4: several copies of an observer, each with its own record

*Research record. This road changes a posit of the papers (one definite record in each run, Main 3.3). It is investigated here, not adopted. No quantum premise is used in the constructions or theorems; quantum theory enters only as the thing compared with.*

## 1. Answer

1. **A local deterministic law with finitely many values can show S > 2 without signals if observers come in copies.** The smallest example made here has 8 layers and gives S = 5/2 with a truly quantum table. The avoided Bell assumption is only (1), the single record.
2. **The same law shows the forbidden table just as well.** The negative control, also S = 5/2, needs the same 8 layers and a different matching table. The value 4 needs 2 layers. Nothing found in this road selects quantum values.
3. **Copies that never end and split equally are too expensive (exclusion).** If copies may end, four are enough for ever, but then assumption (4) is given up too (`reviews/X2`). If each copy is a pattern of its own and notebooks must agree when compared as wholes, the number of copies must grow exponentially with the number of rounds. In bounded or even steadily growing space this fails after finitely many rounds.
4. **Leaving the copies implicit does not help either (exclusion).** If the contents of the carriers fix the frequencies seen in a run, carriers of v cells with b bits each can be freely linked only up to n = 2vb + 1. Quantum theory has no such limit. This assumes that no chance enters through the start, that all links are free and that the medium between the carriers holds nothing.
5. **Linear laws over a finite field split observers by themselves, but without new records.** All copies carry the same record, and no pattern can choose a question. The different theory with one amplitude for each joint configuration goes beyond quantum theory: its linked pair allows no probabilities at all, or the value 4.

So this is a credible mechanism for S > 2, not a credible origin of quantum matter.

## 2. The law with layers [finite, C]

- One line of cells. Each cell has a right-moving slot, a left-moving slot and a resting slot. One rule, radius 1, for all cells. Not reversible. Values per cell are finite for each fixed number L of layers.
- A source sends a carrier with L layers to each side. The settings are tokens that come from outside and arrive one tick before the carrier. In the test the record is formed at tick 7 while the far setting starts 17 cells away.
- In each device, layer i forms its own record a_i. Messages travel back one cell per tick and meet.
- At the meeting, layer i of one side sees layer m(i) of the other. The permutation m is read from the two settings that the messages carry. Device layers do not see each other.
- Counting layers equally: E = (1/2,1/2,1/2,−1), S = 5/2, is quantum (angles 60, 60, 60, 180 degrees). E = (1,1,1,1/2), also S = 5/2, is not, and is rejected exactly.
- Frequencies come from **counting copies**. This is a premise about observers, not a consequence of the law. With L equal copies E is always a multiple of 1/L, so exactly 2√2 is never reached.

**Silence is not fine-tuned here** [Lean `silent`]. Any permutation leaves the counts on each side unchanged. The price is "each copy meets exactly one copy", which is written in.

**Everything silent is possible** [proof]. Take any two-sided table without signals and with rational entries, and L a common denominator. Give L·p(a|x) copies the record a, and likewise on the other side. The numbers L·p(a,b|x,y) have the right row and column sums, so a matching exists. For more parties the literature has a general theorem [memory].

**A fixed partner gives nothing** [Lean, `one_round`]. If m does not depend on the settings, S ≤ 2. Independent layers are just separate one-record worlds. Of all matchings for 8 layers 99.2 % give S ≤ 2, 0.5 % quantum values above 2, 0.3 % values beyond quantum [finite].

## 3. Price of copies [Lean `price`, `price_all`, `example_size`; U]

**Hypotheses.** (a) L copies on each side. Each keeps its identity, or all split equally and are numbered from the start. (b) In round t a copy's answer may depend on *all* settings and messages of earlier rounds and on its own present setting, not on the far present setting. (c) After n rounds copy i meets some copy m(i); m may depend on everything. (d) For every list of settings, all copies find at least k wins (a+b = xy) when the two notebooks are laid side by side.

**Conclusion.** 4ⁿ·2ᵏ ≤ L·7ⁿ. General form: if only g copies are satisfied, with L_A and L_B copies, then g·4ⁿ·pᵏ·qⁿ⁻ᵏ ≤ L_A·L_B·(3p+q)ⁿ for all q ≤ p.

- Idea: a copy that guesses its partner blindly is right with chance 1/L, and is then an ordinary one-record strategy. Such strategies win many rounds only with exponentially small chance.
- At S = 2√2 the best p, q give 0.0463 bits per round [proof, numerical]. For every S > 2 the rate is positive.
- Weights instead of equal copies do not help if the weights do not depend on the settings: copies below weight ε/L can be dropped, and the same bound follows up to a factor in ε [proof].
- A start with chance does not help: the bound holds for each start [proof].
- **Volume** [proof]. If each copy owns at least one bit of its own, L ≤ V·log₂q. In d dimensions with finite speed V grows at most like (time)^d. So for every S₀ > 2, and rounds of bounded or polynomial length, hypothesis (d) fails after finitely many rounds. With 2⁶¹⁷ (about 10¹⁸⁵) copies not all copies can see 12 750 wins in 15 000 rounds, which is S = 2.8 [Lean].
- **Control 1.** Reusing 8 layers with reshuffling for 400 rounds, every notebook alone shows S between 2.2 and 2.8. But any two notebooks contradict each other in more than half of the past rounds [finite]. Consistent memory is what costs.
- **Control 2.** If answers may use *later* settings the simple count is false (10 instead of 9 of 16 cases for two rounds) [finite]. This matters if copies are re-sorted later. An exponential bound should still hold by the known theorem on parallel repetition [memory], but my constant does not.

## 4. Content of carriers [Lean `content`, `bounded_carriers`; U]

**Hypotheses.** (a) n carriers fill c cells of q values. (b) They are tested out of reach of the preparer, everything else at the test being equal. (c) The frequencies seen in one run are a function of this content. This is the claim of the copies road; copies may be explicit or implicit. (d) For every pattern G of links there is a preparation such that test (u,N) shows more than 3/4 exactly when N is the set of partners of u.

**Conclusion.** 2^(n(n−1)/2) ≤ q^c. For carriers of v cells with b bits each: **n ≤ 2vb + 1**.

- Quantum theory satisfies (d) with values 1 and 1/2: carriers start in the balanced state, linked pairs make one exact contact, and u answers one question while the others answer the complementary one [checked for n ≤ 4, finite; general case standard].
- **It is nearly tight for the family of exact contacts** [finite, C; idea from memory]. A purely local description with 4n+4 bits per carrier, changed only by the carriers that touch, reproduces this family (60 random circuits, n = 4). So links are affordable up to any *fixed* maximum number of carriers, including three-party contradictions with one-record worlds.
- For general quantum states [proof, given unlimited contacts and joint tests]: the states with signs (−1)^f(x) contain 2^(const·2ⁿ) that are clearly different, so the content must be at least const·2ⁿ bits. With accuracy demanded exactly, one carrier with an irrational turn already needs more than any finite content.
- **Limit of the theorem.** If frequencies come partly from chance in the start, (c) fails and this count does not apply. Then only weaker bounds follow by counting.

So finitely many values per cell in bounded volume contradict exact quantum behaviour under (a) to (d). A kind of matter with bounded carriers can only imitate it up to a maximum size.

## 5. Linear laws over a finite field

**Cells hold field values (local, sums of solutions are solutions).**
- **Splitting is natural.** After pᵏ ticks every finite pattern, observers included, is replaced by copies of itself multiplied by constants [known fact; finite check mod 2, 3, 5].
- **The copies do not branch.** Each has the same record up to a constant. Where copies cross they pass through each other unchanged.
- **No choice of question** [Lean `no_question`]. A record is (part from the setting) + (part from the carrier). The setting shifts the record the same way for every carrier. A measurement "ask u or v" needs a product and is impossible.
- Copying a carrier value is linear and therefore allowed. Nothing is hidden, nothing excludes anything. There is one record in each run, so S ≤ 2.
- "Superposed worlds" say nothing: every state is s = w + (s − w), so every world w that solves the law is contained in every state [proof]. Without a size of components no decomposition is preferred.

**One field value for each joint configuration ("modal" theory; only possible or impossible).**
- This is not a cellular law: n two-valued carriers need up to 2ⁿ field values, against cells that grow like n.
- Linked pair u₁v₂ − u₂v₁ over the field of 2: "u here, v there" is impossible exactly if u = v [Lean]. **Any silent probabilities then give 0 to a pair that the theory calls possible, and 1/2 to every single answer** [Lean `no_full_probability`]. The only silent table left has the value 4 [finite]. The same loss occurs over the fields of 3 and 4 [numerical], and for every field by the same argument on three directions [proof].
- With "perpendicular" questions only, tables without full silent probabilities still occur over fields of 3, 7 and 9 [numerical for the search; Lean `four_zeros` for the pattern].
- **No probability-like rule** [Lean `weight_trivial`]. A weight that multiplies over independent carriers is 1 on every non-zero amplitude. That leaves "all possible outcomes count equally", and this sends signals: the near chances change from 1/2, 1/2 to 1/3, 2/3 with the far question [finite].

Linearity with finitely many values therefore does not lead to quantum theory. What is missing is a positive size that dynamics conserves.

## 6. Mechanisms

| Mechanism | Bell assumption avoided | Does it follow from the dynamics? | Verdict | Killer |
|---|---|---|---|---|
| Layers with a matching table | (1) single record | Splitting and matching are written in; silence follows from one-to-one matching | S > 2 shown | Negative control equally easy; price of copies |
| Reused layers with reshuffling | (1) | as above | Each notebook looks right | Notebooks contradict each other |
| Weights instead of copies | (1) | No; the meaning of weights is an extra premise | Same bound for fixed weights | Weights must become exponentially small |
| Independent layers, or any law read coarsely as several layers | none in effect | Yes, natural | S ≤ 2 | Partner does not depend on settings |
| Cells holding *sets* of values | (1) | Yes, simple | Links are lost: every pair of records meets | Even classical ties disappear |
| Linear cellular law | none | Splitting follows by itself | S ≤ 2, no questions | Additivity |
| One amplitude per configuration, finite field | (1) | Not a local law | Beyond quantum | No probabilities, value 4 |
| Implicit copies with local descriptions | (1) | Exact contacts only | Works up to a fixed number of carriers | n ≤ 2vb + 1 |

In all rows (2) free settings, (3) no influence in time and (4) all runs counted are kept.

## 7. What an observer there would find, and the strongest objections

- Correlations above 2 are lost beyond some number of rounds, or old notebooks disagree. Freely linked carriers have a largest number. Frequencies are fractions with a fixed denominator. Nothing prevents the value 4.
- **Who is an observer, and why count equally?** The law contains L patterns in one place. That each has an experience, and that counting them gives chances, is added by hand. In this law it replaces the Born rule by another premise.
- **Against my constructions.** The matching table does all the work. It is not a natural interaction, and typical tables give S ≤ 2.
- **Against my first theorem.** It assumes separate copies that keep their identity. Implicit copies escape it; only the second theorem then applies, and that one assumes that a run's content fixes its frequencies. A world with implicit copies *and* chance in the start escapes both, but then no notebook is a pattern of cells.

## 8. Recommendation

Stop this road as an origin of quantum matter: it needs unjustified fine-tuning (matching table, counting rule) and fails for growing size. Keep the two theorems as scoped exclusions. If depth is wanted, one proposition: *the price of copies holds with a positive rate also when copies split unequally and are re-sorted later, if no copy ends and all copies are satisfied.* Without these two conditions it is false (`reviews/X2`). Smallest case: two rounds, one copy splitting into two and another not splitting. Stop at a proof from the parallel-repetition theorem or at a law with polynomially many copies.

Files: `Copies.lean` (Mathlib, no sorry, standard axioms), `check.py` (about 2 s), `modal.py`, `work/` (table search). Checked by its author only.
