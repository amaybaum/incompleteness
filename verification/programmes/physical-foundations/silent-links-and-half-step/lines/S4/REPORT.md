# S4: can silent links be quantum-compatible?

**First return, kept as it came.** As coded here, moves inside one tick can carry a message along a crowded row (review [`../../review/OA`](../../review/OA/REPORT.md), E1). The corrected law is in [`../../depth/W`](../../depth/W/REPORT.md).

*Research record by one AI participant, no second reader. Nothing adopted.* Tags as in the common brief.

**Fixed before computing.** *P1:* there is one deterministic law, finitely many values per site, links of unlimited range that depend on the state, and one stated start, such that the records of every arrangement of readers have exactly the chances of one Hilbert-space description, and two independently prepared pairs both have S > 2, also after their partners are crossed. *P2 (opposite):* joint tests, S > 2 and finitely many contents exclude each other. *Smallest example sought:* two pairs, a finite list of directions, a comparison that names one of four relations. *Smallest counterexample sought:* a far act that changes some chance (known digit, used pointer, second group, refusal, delay, returned digit). *Stop:* P1 proved for all contents, or one signal.

## 1. Answer
1. **P1 holds, by construction.** World W (section 2) gives S = 14/5 for each of two independent pairs, and again 14/5 for the crossed halves, with every run counted. No arrangement of readers in it can send a message. All its tests have one Hilbert-space description.
2. **It is quantum theory of a restricted kind, written in as a table.** The law shows possibility, not natural origin. Its silence rests on two things I supplied: a hidden supply that no contact touches, and a table in exact balance.
3. **Silence doesn't select the quantum value.** A twin world with the same structure has S = 4 for both pairs, or your control 1, 1, 1, ½, and is just as silent, also under crossing. Only the Hilbert-space test rejects these.
4. **P2 holds for one more ingredient.** S > 2 together with parity tests, or with three-party links and crossing, needs unboundedly many contents. No supply of digits with rational chances can then be exact.
5. **"No speed limit" isn't "no time".** If each site reads a bounded number of cells per tick, however far away, the answers of n parties must wait a number of ticks that grows like log n. Otherwise the exact n-party table fails.

## 2. World W
**Cells** (x, y), finitely many values each [C; coded in `cell.py`].

| Cell | Values |
|---|---|
| content at x | empty, one of 30 directions, or "linked with relation r" (24 relations) |
| record, plan | 8 records; a queue of commands: a question, a comparison with the right neighbour, a move, or a choice between two by the last record |
| hidden column under x | the partner's place in binary, one bit per cell; a stream of digits 0 to 99, moving up one cell per tick |

*Directions:* ±x, ±y, ±z and all (±3, ±4, 0)/5 with places exchanged. *Relations:* signed exchanges of the axes that quantum theory allows for fully linked pairs.
**One tick.** Plans and digits move up by one. The commands that have arrived are carried out from left to right.
- *Question n.* On direction d the record is + for 50 + 50 d·n of the 100 digit values, on a linked half for 50. The half then holds ±n. If it was linked with relation T, **the partner's content becomes the direction ±Tᵀn in the same tick, at any distance.**
- *Comparison.* It names one of four relations, with 25 + 25 d·T_v d′ digit values each (25 each if a partner is elsewhere). The two become linked by it. Partners elsewhere are updated at once: a direction, or a link with relation T₁T_vT₂.

**Start.** The digits are independent and even, and independent of everything else. All other cells are arbitrary and may be fully known.

**Results.**
- *Contents = states* [finite, exact, all contents]. The 54 contents are pure quantum states. Every chance and every far update is the quantum one: 720 questions on a link, 21,600 + 17,280 + 13,824 + 576 comparisons. Every test leaves the tested carriers in one pure state, so by induction this holds for any number of carriers and tests [proof]. Independent control: 60 random histories agree with matrices [numerical].
- *Every embedded reader* [proof, U for all rules of the visible cells, C for the law]. A digit used at tick t was at depth t before and has met nothing. So for **any** rule of the visible cells, with decisions, moves, copies, cooperation and old notes, the records are those of an adaptive quantum experiment. Hence they are silent. The same follows without quantum words: acts on different carriers can be exchanged, and *exchangeable acts are silent for every plan with decisions, in every order* [Lean `silent`]. Exchange: [Lean `exch_qq`, `exch_crossing`, `exch_ring`], 5,400 cases complete and 1,500 random ones [finite].
- *Values* [Lean `S_pair`, `S_crossed`, closure and counts in `Pair.lean`]. In the cell law with settings from the start: 2.82, 2.81, 2.81 in 4,000 runs [numerical].
- *Far influence:* B's record depends on A's question in 1/10 of the runs for one question and 7/10 for the other, together 7/10 [finite]. At least 2/5 is needed for S = 14/5.
- *Coins are enough:* with 20 other directions and 8 relations, eight fair two-valued digits per test give S = 11/4 exactly [finite].

**Why the earlier exclusions don't apply.** #2125 assumes definite digits and true comparisons; a linked half has no definite answers here. #2126 assumes that a comparison acts only on the compared digits; here it also reaches the far partners. #2149 E5 needs all tests; W offers a finite list.

## 3. The questions asked
**(a) Secret signs.** *Use up:* yes. *Renew for ever:* yes, by a stream from an unbounded hidden column. *Nobody holds them beforehand:* true for all matter of W, because no contact shows, copies or sets a waiting digit; the independence is a statement about the start.
**Not in a closed finite world:** n exactly fair independent digits need 2ⁿ different starts [Lean `fresh_needs_starts`]. In a ring a used digit returns, and an old note then gives a signal: guessing right rises from 1/2 to 1 [finite].

**(b) Joint tests.** World T keeps the list of Pauli relations: row g, column = carrier, one letter per cell, one sign per row. n carriers need n rows, so about 2n² bits, twice that with a helper list, lie in hidden columns, with a fixed number of bits per cell. A test finds the first row that conflicts, multiplies the other conflicting rows by it, replaces it by the question and takes a fresh digit as its sign. *Where a fixed number of reads isn't enough:* finding that row, and the sign of a product, which is a parity along a whole row.

| Test | World T (Pauli questions) | World W |
|---|---|---|
| three-party table | yes [finite, all settings] | no three-party links |
| nine-question square | yes, in one place, any order [finite] | yes, as a game between two places: always won; without far influence at most 8 of 9 [finite] |
| crossing, repeated questions | yes [finite: 150 histories of 8 tests] | yes, all contents |
| two groups and one used pointer (X7) | right: records multiply to −1 [finite] | no such pointer; a used device carries only its record |
| S | at most 2 per pair [proof: the averages are 0 or ±1 and S ≤ 2.83] | 14/5 |

T was run as a list algorithm, not coded cell by cell. T and W can stand side by side as two visible kinds of matter in one law; no test mixes them.

**(c) Smallest extra ingredient.** One tilted question in each of two directions, with its own share of digits. It survives composition with finitely many contents **if every joint test is complete**, that is, names one pure state of the pair. It fails in two cases [proof; Lean for the last step]:
- parity test alone on a tilted carrier with a fresh one, repeated;
- three-party links with a tilted question on one member, then crossing.

Both reach the chances 4^k/(4^k+1) for every k. A finite content can't hold them [Lean `no_finite_content`]. No digit with q equally likely values gives them all, however many are read [Lean `no_digit_alphabet`].

**Delay theorem** [Lean `delay`, U]. n places each ask X or Y in the same run. Each answer is settled by at most D settings; which ones may depend on the state. If the quantum n-party relations hold in every run, then n ≤ 12D² + 3. With k cells read per tick and answers after t ticks, D ≤ (k+1)^t [proof]. T and W avoid this because one tick carries out all commands in order. Related results on shallow circuits are known [memory: Bravyi, Gosset, König; Watts and others].

## 4. The five achievements in W
| | |
|---|---|
| 1 a far dependence exists | yes |
| 2 a far act changes a microscopic state | yes, in the same tick, whenever a half is linked |
| 3 it changes observable frequencies | no [proof; Lean for the general step] |
| 4 a reader can send a message with it | no reader made of W's visible cells; yes for someone who knows a waiting digit |
| 5 one quantum description of all results | yes, exact |

**Control 1, 1, 1, ½.** W can't hold it [Lean `no_control`]; `qcompat.py` rejects it as quantum. The twin world holds it silently [finite].

## 5. Mechanisms
| Mechanism | Silent? | Who breaks it, and how the preparation is reached | Verdict |
|---|---|---|---|
| W: directions, links, hidden stream | yes, all readers | only someone with a contact to waiting digits; the law has none | **stands**, written by hand |
| Twin world, any odd table | yes | as W | stands; not quantum |
| T: list of relations | yes | as W | stands; S ≤ 2 |
| Stream closed to a ring | until the first return | anyone with an old note | fails |
| Digits carried by devices | no | the maker who copied the digit: 1/2 becomes 1 | fails |
| Tests refused on linked halves | no | B sees whether A acted | fails |
| Contact without a digit that shows anything of the content | no [Lean `digit_free_contact`] | any reader | fails |
| One table entry off by 1/100 | no | any reader: 1/200 per run | fails |
| Tilted questions with parity tests | not the issue | needs unbounded contents | no exact finite form |

## 6. Written in by hand
| Item | Kind |
|---|---|
| Independent even digits at the start | extra; the common start law, typical for that law |
| No contact with waiting digits | property of my law, without a reason |
| Balance: opposite directions have shares adding to 100, links have 50 | extra. It follows if the contact is unchanged when content and digit are both reversed; that symmetry is again a choice |
| Shares 50 + 50 d·n, relations, four-way comparison | **quantum theory in disguise** |
| Tests and moves as commands instead of contacts between carriers | extra |
| Links read a binary address and act in the same tick; commands in order | extra; needs reads that grow with distance and number |

## 7. Strongest objection to my own result
W is a hidden bookkeeper for a piece of quantum theory, with a random source nobody can reach. Any restricted theory without signals could probably be hidden like this; the twin proves it for S = 4. So W answers "can such a world exist?" and not "why should ours be so?". X2's test is still unmet: carriers don't serve as devices or as supply. If waiting digits were matter that can be handled, W would signal at once. Readers in the coded law are thin: they follow plans and choose by one record. The theorem covers richer visible rules, but I built none.

**Smallest missing assumption.** *Every contact that shows something of a content mixes in, in exact balance, a digit that nothing in reach has met.* W obeys this; nothing found here makes a law obey it. The quantum value needs a second assumption, since the twin obeys it too.

## 8. Recommendation for depth
**Proposition to decide:** *Take W without commands. Devices, supply and tested halves are all carriers of one kind, with one contact and independent starts. Either two pairs keep S > 2 for every pattern and stay silent, or some pattern of known carriers signals.* Smallest cases: one supply carrier in a known direction; one used supply carrier that meets a second pair. **Stop** at a signalling pattern for every balanced contact table of a stated finite list, or at one table proved exchangeable.
Second, smaller: which natural condition separates the twin world from W? Candidate: preparations that no single question tells apart stay alike in comparisons.

**Files.** `law.py`, `cell.py` (the worlds); `check.py` (about 25 s) and `check2.py` (5 s), both "all as expected"; `Silent.lean`, `Pair.lean` (Mathlib, no `sorry`, standard axioms).
