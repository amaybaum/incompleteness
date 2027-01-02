# CRIT, task 4: does secrecy follow from kicks?
## Results first
1. **No. Kicks alone don't give secrecy; kicks of the pairing kind even exclude it.** If a copy kicks by the value of a digit in the note (p_S -= p_N), the kick is sometimes zero. Then the reader has the value and the pair is whole. With S > 2, "ask, wait, ask again" then shows the far side's act with chance **at least k(S-2)/8**, k = chance of a zero kick (1/d for an even digit). PROVED for every definite world with the premises in section 1, any link.
2. **Kicks that are never zero don't help either, if the hidden part doesn't remember each copy separately.** In a finite reversible world a repeated kick comes back to the start: n copies onto n fresh notes cancel it. PROVED.
3. **What is needed:** the hidden part must react to the FACT that a copy was made, in every state in which a distant act would change that answer, and must keep an entry per copy. A digit pushed around in ordinary cells can't do that; a joint record of pair and notes can (N12, BUILD-2).
4. **An exact one-step test for "no signals in any plan"** exists: finite, for plans of any length (section 2). It ties law and start together. The law alone does it only at the price S <= 2.
5. **Completely even start: S <= 2, whatever the links.** So S > 2 needs unknown digits AND blank cells. PROVED. (Unexpected, found because a test came out empty.)
6. **"No signals in any plan" doesn't pick S.** S = 4 passes with asking, noting, undoing and deciding.
7. **Finite return doesn't by itself break secrecy.** It breaks secrecy that rests on "never comes back"; size in section 4.

## 1. Kicks against secrecy
**Premises, all by hand:** (a) definite world: B's answer to question b is a function q_b(z) of the hidden state z; (b) a copy adds q_b to a blank note and changes z to T_s(z), where s is the note's other digit, unknown and independent of z, and unchanged; (c) asking the same again, with nothing in between, gives the same answer: q_b(T_s z) = q_b(z); (d) T_s = "nothing changes" with chance k > 0. The pairing contact meets b-d with k = 1/d.
**Proof.** A acts first with setting a, z becomes g_a(z), her result is a function of z. Were q_b(g_a z) = q_b(z) always, both sides would have fixed local answers and S <= 2. Replacing one by the other costs at most 2 P(change) per setting pair. So the four P(change) add up to at least (S-2)/2 and one is at least (S-2)/8. Plan: B copies q_b, A acts or not, B copies again. If A is quiet the notes always agree. If she acts they differ at least when s gives no kick and q_b changes: k(S-2)/8. Nothing can cancel, since the other cases only add differences. []
- Size: d = 2: 0.052 quantum, 0.125 stronger rule. Quantum ~0.10/d. One-sided error, so fresh pairs in turn make it as sure as you like (first hit after about 10 d pairs on average, quantum value).
- **Kick never zero:** for fixed s, T_s is one-to-one on finitely many states (from b, c and reversibility), so T_s repeated n times is the identity for some n. n copies with the same s restore z, and all n notes show q_b. Chance at least P(s)^n > 0. The same signal follows. []
- **Exact consequence of no signals:** the chance of "copying b is harmless in z, and A's act would change q_b(z)" is 0. This sharpens last round's "at least in some states".
- *Where the proof stops:* when T depends on WHICH note it is, i.e. the hidden part keeps an entry per copy, or when the pair's state moves into the note. Quantum bookkeeping is of the first kind.
**Examples, ALL CASES:**
| world | S | signal |
|---|---|---|
| link x_B += a·b, copy with kick on p_B only; B copies m first (OPP's row, now with an even kick) | 4, copy included | 1 |
| link alive only while p_A + p_B = 0, so the kick does cut it; d = 2..7 | 4 | 1/d |
| same, kick always +1: 1 .. d-1 copies / d copies; d = 2..5 | 4 | 0 / 1 |
The first row is the plain counterexample: the kick falls on a question the link doesn't use.
**For one side or both together:** all plans above are one-sided. If both may pool what they know, it only gets worse (N12: received <= known together).

## 2. Weakest condition
**Test (PROVED).** Notes are cells, every reading is a contact, decisions are contacts steered by notes. W = all (signed) distributions reachable from the start by contacts of A and by B's contacts sorted by result, with all their sums. "No signals to B in any plan" holds exactly if for every w in W and every single contact g of A: w and g(w) give B the same chances in all plans of B alone.
*Enough:* strike out A's contacts one at a time, from the last. *Needed:* a w that fails is a point in a plan where A's doing or not doing g shows. [] W has at most as many dimensions as there are states, so it can be calculated without a limit on plan length. Check against plans of up to 4 questions: 1,500 random 8-state worlds, 592 without signals, 0 disagreements (CALCULATED).
| condition | about | enough? | needed? |
|---|---|---|---|
| contacts are the only access | law | no (first row above) | yes, otherwise "plan" says nothing |
| A's and B's contacts commute as moves of the hidden state | law | **yes, for every start** (a reading is a contact, so A can't change what it writes) | no; it forces S <= 2 |
| no signals for EVERY start | law | is the same as: A never changes any answer of B; S <= 2 (known: `rob_iff_local`) | no |
| order of A and B invisible in all joint tables, nothing acts backwards | law + start | **yes** (put A after B: she can't matter) | no: a = u, b = u + "who was first" has no signal, but the order shows on comparison |
| even unknown supply | start | no (rows above) | some uncertainty is needed if S > 2 (all known: signal in a share (S-2)/2). Exactly even isn't: unevenly entangled quantum pairs |
| shared digits in no cell | law | no: BUILD's u was in no readable cell, note + undo gave 70/99 (N12) | not as such; needed is the reaction to each copy (section 1) |
| copying disturbs wherever a distant act would matter | law + start | not shown | **yes**, if S > 2 |
**The law can't do it alone and the start can't do it alone, if S > 2.** The law must keep the start's balance through every step: that is the content of the test, and it isn't derived here from anything.
**Start (PROVED).** Let P_a(eq) be the chance that B's two answers are equal after A's act a. Then S <= 2 + 2(P_0(eq) - P_1(eq)), because S <= E_0|q0+q1| + E_1|q0-q1|. A one-to-one act leaves a completely even start as it is, so P_0 = P_1 and S <= 2. The same if the start is even on a set that A's acts don't leave. So links need blank cells to show S > 2. Check: 3,000 random worlds, formula 0 exceptions; S > 2 in 1,334, none with an even start (CALCULATED).

## 3. Does it say anything about S?
**Not by itself.** Example with S = 4: the hidden part keeps the list of contacts and draws each result from the stronger rule given that list. Undoing a question without a note strikes it from the list; with a note it stays, and the other question becomes a fresh coin (a kick in effect).
- ALL CASES in the range tested: B's plans of 2, 4, 5 steps from {ask 0, ask 1, note, undo}, every timing of A's act (ask 1 and note; up to 4 steps also with undo): 40,752 cases, no signal. S = 4 in both orders, also if B first asks the other question and undoes it.
- CONTROL, undoing also forgets a noted question: signals up to 1/2.
- *By hand:* the pair is given, not made; the stronger rule is written in; one open question per side; notes can't be asked their p, and can't be un-noted.
The same construction works for any rule that has no signals as a table of chances, for the contacts that rule covers. So a limit below 4 can only come from WHICH contacts exist (making, joining, p of notes): task 3, not from secrecy.
What does follow: S > 2 forces uncertainty, blanks, the limit on observers (N12) and a hidden memory per copy.

## 4. The long run
- **If the test of section 2 holds, secrecy never breaks**, returns included, since the plan's length is unlimited. When everything comes back, B's notes are blank again too (PROVED).
- **If it rests on "this note never returns":** let the true start or environment differ from the ideal by at most e per run (largest difference in chances). Then the signal is at most e per run and K e after K runs (PROVED). An environment of n two-valued digits visiting all states evenly gives e of order 2^-n (GUESS for real laws; some reversible laws return far sooner).
- **If it rests on kicks by a d-valued digit:** at least (S-2)/(8d) per run, now, not only after a return (section 1). For a leak below 10^-20 per run d must be above about 10^19.
- **Used-up supply comes first.** Each run uses about 1.6 unknown digits; OI's count allows about 2·10^122 runs (N12). After that digits repeat: reusing a known one gives 70/99 in BUILD's world. A return of the whole state is far later for a typical law (about 10^(10^122) steps; GUESS).
- **Blanks run out as well:** in a world mixed completely evenly, S falls to 2 and the secrecy question disappears.

## 5. Checks and limits
Random definite worlds with S > 2: 1,334, bound k(S-2)/8 never broken, smallest ratio 2; control without the factor 1/8: 228 broken (CALCULATED).
**Failed expectation:** my first version of this test produced no world with S > 2 (twice), because all starts were completely even; hence result 5. No other expectation failed.
**Not covered:** answers with chance that isn't in the hidden state; asking that isn't repeatable (an error r lowers the bound by r); whether a local law on a lattice can keep an entry per copy. Not in Lean. Nothing here is a verdict on OI or quantum mechanics.
Files: SHEET.md, SHEET-2.md (hashed before the runs), k.py, k2.py, k3.py; 41.6 of 130 processor seconds. k2.py's P6 was in SHEET.md; its code was written after k.py had run.
