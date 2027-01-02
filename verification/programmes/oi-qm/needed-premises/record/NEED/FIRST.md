# NEED, stage 1: which premises are unavoidable? (38.1 s of 90 used. Files: Core.lean, ghz.py, ghzb.py, chsh.py, chsh_sep.py, plan5.py, sep6.py, exact.py)
"Needed" = every definite world without it misses the chances named. "Half" = B's half; *s* = A's question. All cases = every plan of the stated size, all notes, floating point 1e-6.
| | "Without it" means, as weakly as I can | Result | Basis |
|---|---|---|---|
| P1 | B's digits have the same chances for both *s*, given the start | **needed**, one pair | known (Bell; Fine) |
| P2 | x, p of two **independent** pairs are all that is linked to A, and only they decide how a comparison changes things | **needed**, 2 pairs, XX then PP | Lean, OLD/Span.lean |
| P3 | no act or note on some halves changes, or depends on, a half it doesn't touch | **needed for 5 acts; open for the target's 4** | Lean core + exact chances, below |
| P4 | one X note leaves the later P answer with its old fit to A | **needed**, 2 acts on one half | Lean `two_notes` |
| P5 | whoever knows the whole start knows all results: no chance, no unknown digit | **needed**, 1 act | trivial: both results must occur |
| P6 | a reader knows x and p of one cell, and (a) and (f) hold for comparing with it too | **needed**; but not if (a), (f) are asked for halves only | Lean `two_notes` |
| P7 | the whole state of two halves is x1, p1, x2, p2 (chance allowed) | **needed**, 4 acts, given that a separate question leaves the other half's digits alone | Lean core + paper |
| P7+ | the memory for this has a fixed size per half | **not needed for the target**; only for ever more halves and longer plans | known: Zurel-Okay-Raussendorf; Karanjai-Wallman-Bartlett |
| P8 | nothing "picks" the quantum chances | **not a premise of this kind** | reading |

**a. P3: yes, B can do it, and links from the source aren't enough.** The argument holds *s* and A's answers fixed, so P1 links are constants in it. Fixed digits at a half against anything on the others allow at most 2 (Lean `untouched`; known: Clauser, Horne, Shimony, Holt). Quantum mechanics gives **1 + 5√2/6 = 2.1785** (exact arithmetic), with A's answers all fitting x+p; other answers only change signs of notes:
- **Shortest with comparisons at the end: three halves, five acts.** XX12, PP13 (both notes "agree", chance 3/8). Then X3 or P3 against XP12 followed by X1 or PX12, chosen by the note.
- **Shortest with separate questions only at the end: three halves, six acts,** no decisions. PX12, XX13, PP23 (all "agree", 3/16). Then x1·p3 + p1·p3 + x1·x2·x3 − p1·x2·x3 has mean 1/3 + 2/3 + 2√2/3 + √2/6. Fixed digits: at most 2.
- **Not within the target:** up to four acts, one half against decided plans on the others never exceeds 2, and after two comparisons all separate questions fit fixed digits (all cases). This is no world: whether one without P3 passes all four-act plans is open. Four halves don't do it in four acts either, by the first of these tests.
- **With certainty (Greenberger, Horne, Zeilinger; Mermin), halves that start even, separate questions at the end:** three halves never, by any plan (all groups). Four halves after 7 acts: X1, X2, XX34, PP13, XP12, PP34, PX13, then four questions, so 11 acts. Up to six first acts never, for four and five halves (all groups). Contradiction: Lean `four_halves`.
- **So links between B's halves are needed.** The source doesn't lay them if pairs are independent. Either comparisons lay them, or all halves are linked from the start and comparisons switch them. The proof doesn't decide which.

**b. P4 and P6 are one lemma:** if two notes u, v of B together don't show *s*, their fits to A add up to at most 2. So nobody can have both notes with the quantum fit. No digits, truth or reversibility are assumed (core: Fine; #2115, #2120). P4: u = the X note, v = P asked afterwards. P6: u, v = XX and PP with the known cell. Two known digits are enough; flags don't matter. If the known cell has its own rule, only (a) or (f) fails there. So P6 says: **the comparison law can't hold alike for a fully known cell.**

**c. P5.** Without chance and with all notes kept, *n* acts X1, P1, X1, … have 2^(n+3) possible results with A's three. So at least *n* + 3 unknown two-valued digits: 7 for four acts (counting; enough? open). Undone notes give digits back (#2120). Real chance replaces this supply. But x and p, if definite after A's question, must still be unknown to every reader (`two_notes`). Even digits alone never give 2.83 exactly, since (2+√2)/4 is irrational: uneven start chances or real chance are needed.

**d. P7.** XX, PP, XP, PX must have an odd sum. P1, X2, XP, PX must give PX = p1 + x2 in all 16 digit states. So the same digits need different notes after different histories (kind: Peres, Mermin). At least one more digit must tell the histories apart. Three acts: open. Any finite number of digits passes this test at three halves.

**e. P2, P8, shorter list.** P2 carries over: the target contains (f), silence and independent pairs. It isn't a consequence of P1 (Lean: digits linked to *s* alone fail). For hidden dependence between pairs: open whether kicks then suffice without a mark. P8: the target already fixes the chances. Known (#2118, #2126): 2.83 is the ceiling for two alike independent pairs; nothing found excludes less.
**Shortest list I can defend. To add:** (1) A's question reaches B's digits (P1); (2) a further mark linked to A (P2); (3) digits that tell histories apart (P7 weak); (4) unknown digits or chance (P5); (5) links between B's halves (P3), proven only from five acts. **Bans that follow** from *S* > 2, (f) and silence: P4, P6. **Drop:** P8, P7+.
(3) doesn't follow from (1), (2), (4): flag rules 1 to 3 of #2126. (5) doesn't follow from (1) to (4): all four rules for two halves, with the pair's mark copied into both halves (reading, not run). (2) doesn't follow from (1): see above. For (1) and (4) I have only arguments. That the five are enough isn't shown.
