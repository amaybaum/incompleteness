# K1: critique of S1 and S2 (copying and protection)
Read: S1, S2 (reports, second reports, programs). Own programs: a.cpp, b.py, d.cpp, e.py (outputs *.out). 6.6 s of 170. SHEET-1 hashed first; all three suspicions stood.
**No theorem on which the main line rests fell** (S1 A, S2 Theorem 1, stripped-partner law). What falls: S2's Theorem G as worded, and several headlines.

## Findings, worst first
1. **BLOCKS the claim "the missing gentle contact is explained"** (S2/CROSS C, last row of the table "WORKS", and "the hand-made list shrinks to one rule plus its boundary (4) and the start").
   Take a full cell (x,p) and a bare value b, and the contact b -> b+x with nothing else changed. It is one-to-one, keeps the pairing on the full cell exactly (ALL CASES, e.py), and is a gentle reading.
   So "pairing while the partner is present, freedom after it left" does NOT exclude it. It is missing only because the list (1)-(4) leaves out every contact from full to bare, and the by-hand list names only "no contact that joins two bare values".
   With it: chance to name the record 1 after 2 moves instead of 1/2; two records 1 after 4 instead of 1/4 (ALL CASES, a.cpp).
   The same holds for the blind world (m += x keeps the pairing) and for S1's C. The row "contacts preserve the pairing" excludes the gentle contact only if EVERY digit in the world has a partner.
   *Repair:* add "a full cell never acts on a bare one except by losing its partner" to the bill; say the gentle contact is still excluded by hand.
2. **Theorem G fails as stated for d >= 3; needs repair** (S2/CROSS B: "The decision copies a ... then all answers go into one transcript"). A decision tells only a function of a.
   Counterexample: cells a,u0,u1 in {0,1,2}; W_s exchanges a and u_s; decision "if a=0, flip a clean kept bit", a stays as it was. All of G's conditions hold. Best chance to name (u0,u1) over all adaptive plans (6 and 9 steps, same value):
   **7/9**, and **4/9** if the record is put back, not 1 (ALL CASES, b.py). Controls: d=2 gives 1; a decision that separates all values gives 1.
   *Repair:* "for bits, or if the offered decisions together separate all values of a (e.g. shifts of a are offered)". Otherwise only the function decided on is transcribed. "Decide is at least read gently" becomes "read that function gently".
3. **Headlines of S2/REPORT leave out supply; needs repair.** Answer 2 "d=0 with enough time: no protection at all", answer 3, answer 5 "dirty memory protects only if the dirt is forced to react on the record", and the list "at least one of (i)-(v)".
   Counterexample (closed, finite, one-to-one, every contact gentle, d=0, unlimited time): contacts cell += u_s and cell += cell; one clean cell, r cells with values unknown to all. Late: any one s is answered for sure.
   Early: PROVED chance to name both bits <= 1/2 for ever. For each u the final cells are a one-to-one image of 2^r equally likely starts, so the chance is <= (2^(r+1) states) x 1/4 x 2^-r. Reached.
   ALL WORDS for r=2: 1/2; control with two clean cells: 1. The dirt never touches the record. S2's own Theorem 2 paragraph says this, so the report contradicts itself.
   Theorem 1 itself is right: it presupposes a fitting batch X_i for every ask. *Repair:* make supply an assumption (A8), add "(vi) too few clean cells", and add it to answers 2, 3 and 5.
4. **What counts as a "transcript" is put in by hand in the linear and blind worlds; needs repair** (S1 E, S2 "blind world"). S-SETTING: an insider knows what the cells it holds fix. An insider holding the record cell holds x AND p, so all 2n digits, from the start.
   The limit n arises because only x-parts are called displays. In the blind world x and p can be exchanged and neither acts on anything, so nothing marks x as "shown". "A late s can choose any functional, its value appears" has no observable meaning there.
   *Repair:* define a transcript as what can be held in two separate places. S1/CROSS Theorem P(3) then gives "at most n" honestly. The wind law and the stripped law don't have this problem (N = values that act).
5. **"Protects single-digit questions exponentially" is too strong; needs repair** (S1 answer 7, end of mixed law). True only if s is drawn from ALL d^(2n)-1 combinations.
   For the 2n original digits, the transcript of all x names a random one with chance 1/2+1/(2d), for every n. ALL CASES, bits, n=1,2,3: 3/4,3/4,3/4 against 2/3,3/5,5/9 for random combinations.
   So a question must itself be about 2n digits long. The same caveat belongs to the stripped law. In the plain wind law only whole strings and sums are protected exponentially (S1 says so); for the sum it is the excess over guessing that falls, not the success.
6. **S2 answer 4 is false as written; needs repair**: equal preparations defeat protection "in every world, protecting or not". In S2's own W1 (record locked until a late key) any number of equal records gives nothing early. W5 and W6 are not covered either.
   *Repair:* "in every world where the asks can be made early (A1), shown and kept (A4), with s not foretold (A5)"; add e to the bound.
7. **W5 ("display cannot be copied") was searched only for fixed contact lists; needs repair** (lock2.py follows vectors, no branching). An insider that may act on the display does: ask 0, see u0, ask 0 again (opens), ask 1. Loss 0 for every q.
   So W5 assumes that no insider ever acts on a display. By S2's own Theorem G that is another form of copying. State it. "Any number of contacts" is not "any plan".
8. **S1 consequence (a): V is not defined well enough; needs repair.** "Everything else may be correlated with U in any way" together with V = "visible start and wind". If a spare X field holds a second copy of U (n=1, k=2, d=2), the bound says 1/2 and the truth is 1 (S1's own control K4).
   (a) holds only if V includes the hidden spare X fields; then it says nothing against copies. *Repair:* V = start of C, wind AND spare X fields; or assume that spare fields are independent of U given C and wind.
9. **S2 "needs no finiteness" needs J finite; needs repair.** U = endless fair bits, open record, question s = one bit: after any finite number of asks loss 1/2 remains at some s, with d=0. Also, "J is the bits about U in the record" is wrong if the apparatus is correlated
   (record = U+K, K in the apparatus: 0 bits in the record, J = H(U)). Theorem 1 defines J correctly; answer 2 doesn't.
10. **"Waste can always be read by someone" (S1/CROSS answer 2, title of W) is more than is proved.** W gives: two GIVEN records that leave indistinguishable matter leave tokens that some freely arranged network can tell apart. Full reading is open (S1 says so further down). *Repair the headline:* "never becomes indistinguishable".
11. **S1/CROSS Theorem L(2), "whatever is done inside"; needs repair.** The inflow must be independent of (U,A_T) for EVERY plan inside. If the outside reacts to what A sends out, that is not implied by independence under one plan. It is enough that inflow gives nothing about U given A_T, for every plan.
12. **S1 answer 4 "without an unreachable place it breaks" is a limit of B's conditions, not of closed worlds.** Closed worlds that escape: S2's blind world, the one-clean-cell world of finding 3, and W2 until its deadline. Each breaks (iii) or lacks time or supply. S2 repairs clock and clean cells in B; the headline still needs it.
13. **S2 "only b answers are ever had" (W2 with c<b):** c runs mod n, so after n contacts c=0 again and further answers come. *Repair:* "within the first n contacts", or c in the integers.

## Verdict per theorem
| item | verdict |
|---|---|
| S1 Theorem A | **holds**, given matter in row 0 only, disjoint pairs in step 3 (S2's repair), step 2 never touching X or h |
| (b)-(f) | **hold**; (c)-(e) need U uniform and independent of the visible start (S2). Own law simulation, n=k=d=2, adaptive to 4 contacts: (c) 9/16, (d) 5/8, equal to the formulas; control without exchange: 1 |
| (a) | holds after repair 8 |
| S1 B, C, Lemma, D | B after S2's repair; others **hold**. C counts the record itself as "outside the transcript" |
| S1 E | proof **holds** as linear algebra; its meaning needs repair 4 |
| Mixed law | holds after S2's repairs and 5 |
| S1/CROSS W, L, P | W **holds**, headline 10 (network remark not checked); L(1),(3),(4) **hold** if carriers cross one for one, L(2) after 11; P(1)-(4) and "m copies need (m-1)g clean digits" **hold** (rechecked by hand). P2 **holds** by hand; "243 settings" are 81 with an idle fifth letter |
| S1/CROSS check of O1 | not checked |
| S2 Theorem 1 | **holds.** First-failure step: up to the first failure r is the start, so it is a failure of the ideal run; batches may be correlated. Choice: k asks above J/k would exceed J. Pinsker is used in the right units (bits, ln2/2). Best guess from N is at least as good as the random Y' |
| closed formula, answer 3 | **hold**: minimum at x=(ln2 J/(8d^2))^(1/3), value 1.5(ln2 J d)^(1/3); k=ceil(x) is allowed as only (k-1)d enters. For e=0 and enough batches |
| Corollaries 1-3, Lemmas 1-2, Theorem 2 | **hold**, with A1, A4, A5 in Corollary 1 |
| S2 F | **holds** given the cited theorems. I rechecked by hand: no other doubly transitive group of degree d^4 with d prime; the other-translation-group step; three-cell rescaling. d=2 also below, with less offered |
| S2 F, bits | **holds, own certificate without the big classification.** Offered linear group has only 72 elements, not all 720, so the calculation covers a poorer menu than the theorem. Translations + it are primitive (orbits 9 and 6). All 5840 non-affine contacts give a cycle of prime length <= 13, hence all even permutations (Jordan). 36 affine ones: closure 20160 contains the gentle contact. 12 keep the pairing. 5888 and 5876 confirmed. Control: no certificate in the offered group (200000 words) |
| "Without shifts 362", "122/114/8" | not checked; the argument for the last 8 (outcome 1 tells x and the kick) holds |
| S2 G | **fails for d>=3**, holds for bits (finding 2) |
| blind world | arithmetic holds; meaning needs repair 4 |
| stripped-partner law | **holds.** Exchange "if exactly one is empty" is its own inverse; one-to-one if controllers and targets are disjoint in each sub-step. Emptiness of movers must be independent of U |

## My complete search of the stripped-partner law (bits, a.cpp)
One move = ANY of the 720 pairing-preserving maps of two cells, then strip and refill; every adaptive plan; insiders pooled. (S2's search counts each elementary gate as a contact, so its 4-5 contacts cover few strips.)
- one record + one unknown spare, up to 6 strips: 1/2. Two records, up to 5 strips: 1/4. This covers two insiders, one record each, who work apart and then combine: their plans are among the pooled ones.
- Controls: clean refill 1 (3 strips), 1/2 for two records (4 strips); extra contact bare += x: 1.

## Put in by hand but not declared
- No contact from full to bare cells (1). Which part of a pair is a "display" (4). Fitting supply for each ask (3). No insider acts on the W5 display (7). Finite J (9).
- "One kind": the stripped law has cells with an empty/full flag plus movers, and the flag decides which contacts are allowed. Kind has become a state of the cell; it has not disappeared.
- Pattern of empty and full movers known to insiders and independent of U; an empty mover must be there when one wants to strip.

## Wording
- "Protects the record": it is protected against being READ in full, not against being spoiled. One early contact by anyone destroys the late usefulness of the rest. Say "limits early reading".
- "Completely until a deadline" (S2 answer 1): one of the two answers can be had early, so not completely.
- "Every apparatus" (S1 A): every apparatus in row 0, with that menu. "Place can, kind cannot" (S2): limits of the listed classes; S2 marks the general form as GUESS, its short answers should too.

## Not done
S1's O1 check; poorer menus of S2; W5 values; Theorem F for odd d beyond reading; scattering and random-walk estimates only by plausibility. No quantum theory used.
