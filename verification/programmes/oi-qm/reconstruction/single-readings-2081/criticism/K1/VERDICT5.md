# K1, fifth verdict: D's second result
| | Verdict | Layer |
|---|---|---|
| 5.1 two or three numbers | CONFIRMED | paper; proof rederived; very short |
| 5.2 | CONFIRMED, **and it can be made stronger: NC isn't needed for the blank start** | paper; T1 and T2 of Round 3 reread, T2 rederived |
| 5.3 | CONFIRMED WITH CHANGE (the rule of the game must be stated) | paper; c2.py read, not rerun |
| 5.4 | YES, NC can be replaced by Undo + Count, nothing is left over | paper, new (below), one author: me; needs a second reader |

## 5.1
Lemma right: with a blank start w, g(n*c) = B(n)*(w - c) for n with e_a(n) = 0. Two blank axes give two values of the same thing with different second factors, so 0, but B is one-to-one. Needs 1, 3, b, c, e, m >= 2. The composed law J J' has m - 2 blank axes; it acts on linked pairs, so the returned helper needs the repair of K-helper.md (it is there). So m <= 3.
Consequence: H + NUR gives m = 3 at once (4.1 needn't quote anything for "three"). No published classification is used. This is a real gain on Round 2. Good for Lean.

## 5.2 and 5.4: stronger form (UNEXPECTED)
**"H + F1 give a blank start for every question (with a returned helper). No NC, no Undo, no Count. With F2 a cell has exactly three numbers. Then principle 4, or PD, or Undo + Count gives LT for every group and quantum bits."**
Proof of the new part. D uses NC here only as (R): "reversing a cell twice does nothing", to get B B = 1 in T2. Without (R):
1. Suppose no question has d. By Theorem C every question has a universal contact. T2: for questions a, b the word W does nothing if cell 1 is in a, and B on cell 2 if it is in a'; B fixes b; R^-1 h(n) = -h(B n), with h(n) = g_b^-1(n*c) one-to-one and R the reversal of cell 2 made with the contact for a.
2. Use the contact for a an odd number k of times in place of once. It is still universal, R becomes R^k, and by the formula B becomes B^k.
3. The powers of B lie in a compact commuting group. Some limit of ODD powers has an order that is a power of 2 (A's J0; if the finite part has odd order, the limit 1 is reached by odd powers).
4. If this limit isn't 1, a power of it has order 2: it reverses a direction and keeps b. The same power of W is a contact for a with a blank start. Contradiction. So with this contact for a, B = 1.
5. Now D's argument runs: the universal contact u and its inverse send N*V to invisible numbers, so F1's pair looks like e_a(x) a*r' + (1 - e_a(x)) a'*r. Contradiction to F1. (Steps 4 and 5 are done for u and for its inverse separately.)
So one question has d; T1 gives it to all; ball, turns, 5.1, F2: m = 3.
Last step: d and m = 3 are all that A's Theorem 4 needs besides Undo + Count (VERDICT4); or principle 4 (A, theorem 2); or PD (PD.lean).
Check against known worlds: real bits: B = -1 on N, W has d, no contradiction, F1 true; F2 fails. T: B = 1, F1 false. World Y has B = 1 and breaks 5. Classical bits: F1 false.

## 5.3, corrected
"Rule: afterwards ask the recorder the question of its start; 'yes' counts as a, 'no' as a'. For quantum bits, every procedure is right in at most 5/6 of the cases, averaged over six starts and both answers. World T reaches 1."
- If the start is announced afterwards and ANY question may be asked, 5/6 is wrong: a half turn about the axis (1,1,1) gives (1 + sqrt(2/3))/2 = 0.908.
- The bound uses quantum theory (reversal of half of an opposite-answers pair).
- Real bits: right. They are part of quantum bits, so no bound that all quantum bits meet is broken by them. They are caught only by something they lack.

## Are F1 and F2 observed facts?
- **F1:** links stronger than any mixture of products are observed (Bell experiments, two-cell gates). To count as F1 one must also grant: both cells were fresh and unlinked, it was one contact that records perfectly and can be undone, reading one cell doesn't influence the other, no selection of cases. "Perfect" and "can be undone" are idealisations.
- **F2:** three questions with 50:50 are observed for spins and light. One must also grant that the system is a smallest cell and that the questions are sharp. Without this F2 doesn't exclude real quantum theory: two real quantum bits together have three such questions with four answers each.
- F2 is close to "a cell has at least three numbers". It is a count put in by hand, though a visible one.

## Six tests (F1 + F2)
1 plain: yes. 2 independent reason: they can be shown by an inside observer, but don't follow from being one; T and real bits lack one each. 3 not equivalent: neither equals LT; given H and one of (4, PD, Undo + Count), F1 + F2 <=> LT with m >= 2. 4 not circular: right; F1 speaks of one pair and one contact. 5 can fail: T; real bits. 6 excludes both rivals: yes, one each, at visible places.
**Label: sufficient conditions, two of them open to positive test. LT is then supported by observation, not explained.** Better than NUR in one respect: an experiment can confirm them; NUR can only be refuted.

## Most serious objection
Something about hidden numbers must still be granted: principle 4, PD, or Undo + Count. No observed fact in F1, F2 replaces it. And H (a perfect undoable record for every question, also linked) carries most of the weight.

## Wording to use
"Suppose exact questions, no hidden links of a sharp cell, contacts that treat a linked pair like a free one, and for every sharp question a perfect record that can be undone. Then two facts that can be shown in the laboratory, one link stronger than chance and three mutually undecided questions, together with 'whatever never shows doesn't count' and 'every contact can be undone', make single-cell readings enough. This confirms the assumption, it doesn't explain it."
Known (memory): universal NOT with 2/3; three undecided questions as the mark of complex against real for one bit. The combination: not known to me.
