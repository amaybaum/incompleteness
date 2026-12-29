# S2, third task: answer to the critic (K1). No new calculation; new proofs are written out here.
## 1. Findings about my work, with final wording
| K1 | answer | corrected statement |
|---|---|---|
| 1 | **accept, withdrawn** | see section 4 |
| 2 | **accept** | see section 3 |
| 3 | **accept** | supply is assumption (A8): "for every ask made there is a batch that is fit for it: its display, joined with U, is within e of the late answer". Theorem 1 already used this silently. New answer 2: "with d=0, enough time AND enough fit supply there is no protection". Answer 5: "dirt protects if it must react on the record, or if there are too few clean cells to write on" |
| 4 | **accept** for the blind world | "No digits of U can be fixed by two separately held sets of cells beyond n of 2n." Proof below, which also counts the p-parts |
| 5 | accept as caveat (I claimed no exponential protection) | Stripped law: "at most n of 2n digits early; a random one of the 2n original digits is still named early with chance 1/2+1/(2d) for every n" |
| 6 | **accept** | "If asks can be made early (A1), are shown and kept (A4) and s is not foretold (A5), c equal preparations, independent given U, leave loss <= sqrt(ln2 H(U)/(2(c+1)))+e." Not for every world |
| 7 | **accept** | W5: "protects only if displays can neither be copied nor acted upon by an insider; the values (1-1/q)(1-2/q)/2 are for fixed contact lists, q=3,5, 3 to 5 cells". An insider allowed to act on the display gets loss 0 |
| 9 | **accept** | "no finiteness of the world, but J finite for part (b)"; J = bits about U in record AND apparatus together |
| 12 | **accept** | closed worlds may also protect by lack of supply, lack of time, or answers that never act |
| 13 | **accept** | "only b answers within the first n contacts", or c in the integers |
| wording | **accept** | say "limits early reading", not "protects the record"; answer 1: "until the deadline only one of the two answers can be had", not "completely"; "place versus kind" is about the listed classes only |

**Proof for finding 4 (linear and blind world).** T1, T2 = all functionals (x and p) held in two disjoint sets of cells, traced back; w(T1,T2)=0. K = the initially known apparatus functionals, w(K,K)=0, K blind to the record. J = functionals of U fixed by T1+K and also by T2+K. For r=t1+k, r'=t2+k' in J: 0=w(t1,t2)=w(r-k,r'-k')=w(r,r')+w(k,k')=w(r,r'). So J pairs to zero, dim J<=n. PROVED (d prime, rest uniform given K).

## 2. The complete list, and limited clean supply
**List (PROVED as the reverse of Theorem 1).** If every early transcript misses some late question by more than g>0, for m questions or for finite J, at least one holds:
 (i) late answers use something not reachable early; (ii) too little time for the asks and the putting back; (iii) putting back fails with chance d >= max(g'/(m-1), 8g'^3/(27 ln2 J)), g'=g-e;
 (iv) answers cannot be kept or shown; (v) s is foretold; (vi) **too little fit supply**: fewer usable batches than the asks need.
 Also, given A1, A4, A5: fewer than about ln2 H(U)/(2g'^2) equal preparations. These are necessary, not sufficient; J infinite is a further escape for infinitely many questions, not for finitely many.
**Theorem S (what F clean digits can buy, d=0; PROVED).** Finite cells, one-to-one law. X = all cells of all insiders pooled, with everything that has reached them; R = record, returned exactly at the end for every start. Then
 **I(R:X') <= F, with F = log|X| - H(X|R)** = clean digits plus correlations with the record; and the chance to name U from X' is <= p_max * 2^(F0) (F0 in bits),
 p_max = best blind guess, F0 = log2|X| - Hmin, 2^(-Hmin) = largest chance of a single X-state given a record state.
 *Proof.* For each r the final X' is a one-to-one image of the initial X. So H(X'|R)=H(X|R), and I(R:X')=H(X')-H(X'|R) <= log|X|-H(X|R). Also P(X'=y|u) <= 2^(-Hmin) for all y,u, so the naming chance is sum_y max_u P(u)P(y|u) <= |X| p_max 2^(-Hmin). QED
 Number of insiders, order, adaptive plans and time do not enter: cells deciding on cells are part of the one-to-one map. K1's world: F0=1, p_max=1/4, bound 1/2, reached. Reached in general if gentle copying of any digit is offered: min(F,J) digits are known.
 If the record is not returned, Theorem 2 is the bound: I(U:X')+I(U:R') <= I(U:XR)+F, now with the record's own clean digits in F.
**An observer that must renew for ever.** Let each answer have a digits, all m answers together m*a, all contacts gentle, d=0.
 - Without keeping results: copy the answer, use it, undo the copy. The same a clean digits serve for ever. No inflow is needed, and early knowledge stays <= a digits. So renewal does NOT by itself force enough supply to break protection: a <= F < J is a consistent window. (PROVED, if the undoing contact is offered and the use of the answer leaves it unchanged; whatever the use writes down costs its own clean digits.)
 - Keeping results costs a digits per run, by Theorem S applied to all records so far. With inflow f digits per run and unlimited storage, insiders who save instead of recording hold m*a clean digits after about m*a/f runs and then read any later record in full. So poverty alone does not protect for ever where clean cells keep arriving and can be saved. If all storage within reach holds less than J digits, the whole record can never be in a transcript, whatever the inflow (a transcript of c digits tells at most c).
 - Protection by leaving waste is independent of this: in the wind law and the stripped law the bound holds with ANY amount of clean deciding memory. There sustainable observers and limited early reading are compatible without poverty.

## 3. Theorem G, corrected; "place versus kind"
**Theorem G'.** Finite closed world, one-to-one, contacts repeatable, enough time, enough fit clean supply (A8). The answer to s appears by a word W_s as a value a_s of a cell. Let h be the joint function of a that the offered decisions can separate while leaving the decider and everything W_s touched as it was, the outcomes being kept. Then one transcript holds h(a_s) for ALL s, and the record is unharmed.
 If h separates all values of a (always for bits with a non-constant decision; also if shifts of a are offered that can be undone), all answers are in it. *Proof.* As before: decide, undo W_s by a power, next s. Nothing more than h is claimed. QED
 K1's example: h = "is a zero", three values, two answers: h of both is transcribed; chance to name both with the record put back (2/3)^2 = 4/9, as K1 calculated.
 Useful reading: **what answers can decide without reaction is not protected; only the part of an answer that never decides anything can be.** ("Decide" is reading that function gently.)
**What remains of place versus kind.**
 - PROVED: under G's conditions a hidden part does not protect anything that can decide without reaction. With reaction on a partner that is present: broken for pairs mod a prime with the full linear menu (Theorem F, citing classifications) and for bits with the listed menus.
 - PROVED by two examples: if waste leaves and nobody can catch it, answers may act and early reading stays limited.
 - NOT claimed: that leaving waste is necessary. Closed worlds also escape by lack of supply, by time, by answers that never act, or perhaps by poorer menus (open). The general sentence "place can, kind cannot" is withdrawn.

## 4. The missing gentle contact
I **withdraw** "explains the missing gentle contact", the word WORKS in the last row of table C, and "the hand-made list shrinks to one rule". K1 is right: b -> b+x onto a bare value b keeps every full cell's pairing and reads x gently.
**Correct weaker statement.** (a) PROVED: if EVERY digit has a partner and EVERY contact is linear and preserves the pairing, the gentle contact cannot be built by any word; and (Theorem F) no other two-cell contact can be added without creating it. In that world answers decide nothing.
 (b) In the stripped law, the blind world, and S1's laws the gentle contact is absent because it was left out by hand. To the bill of the stripped law: "**a full cell never acts on a bare one except by losing its partner**; bare cells may act on full ones". This one-way rule is an assumption, not a consequence of the pairing.
 (c) An obvious rescue fails: demanding that the pairing also count partners that have left does forbid b -> b+x, but it equally forbids the ordinary contacts among bare values and their decisions, which the law needs.
So the open problem stands: find a natural law from which the one-way rule follows. The bound for the stripped law itself (at most n of 2n digits, with its menu, unknown movers and nobody downwind) is unaffected.
