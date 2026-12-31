# B, second task: proofs
Notation as in PROOFS.md. N_b = directions n with e_b(n) = 0 and total 0, dimension m-1. C12^a = contact for a, cell 1 is the cell, cell 2 the recorder. Always directed that way; no exchange of cells is used, only that each ordered pair of cells may have a contact. "Universal" = after correction by U: a*y -> a*y, a'*y -> a'*y' for all y (y' = 2c - y).
Frame: 1, 3, 5, one-to-one contacts also when linked, composition, limits, fresh cells. cond_i(q) = unnormalised state of the other cells given reading q on cell i. By 5 it commutes with contacts not touching cell i. m >= 2.
R_j = reversal of cell j: contact with a fresh cell in a'. On products it is y -> y'. On linked cells it is some law, possibly with an effect on hidden numbers.

## T1. One blank start serves every question (no extra assumption)
Hypotheses: some question b has a contact g with b, c, d, e, f; question a has a universal one. Claim: a has a contact with b, c, d, e, f with the help of one fresh cell 3, which returns to its start.
Proof. By THEOREM.md steps 1-3 (only this one g is used): g(x*w) = B(x)*z, g(x*w') = B'(x)*z', B'B^-1 = S_b = half turn about b: +1 on b, -1 on N_b. Start cell 3 in z and do: g^-1 on (2,3); C13^a; g on (2,3); C13^a. With cell 1 in a: x*z -> B^-1x*w -> B^-1x*w -> x*z -> x*z. With cell 1 in a': x*z -> B^-1x*w -> B^-1x*w' -> S_b x*z' -> S_b x*z. So the law is a*x -> a*x, a'*x -> a'*S_b x, helper in z both times; for a general cell 1 the helper is in z with certainty, so unlinked (3). Blank start: b. Recording start: any sharp r in direction N_b. e_a is kept; every step can be undone, also when linked. QED

## T2. D's word in general
W = C23^b (C12^a)^-1 (C23^b)^-1 C12^a C13^a, all universal. Cell 1 in a: nothing. Cell 1 in a': F = g R2^-1 g^-1 R2 R3 on cells 2, 3, g = g_b. F(b*y) = b*y, F(b'*y) = b'*y. So e_y on cell 3 stays certain for every x, by 3 F(x*y) = B(x)*y; since this is bilinear and m >= 2, B doesn't depend on y. B is a symmetry of K that fixes b, b'.
So **what cell 1 = "a'" does to cell 2 is B; b is a blank start; helper 3 may be in any state and comes back.** W records iff B r = r' for some sharp r.
What B measures: put x*y = n*c, n in N_b, h(n) = g^-1(n*c). By D's P1, h(n) is hidden and not 0. F(n*c) = B(n)*c says
  **R2^-1 h(n) = -h(B n).**
B = 1: the hidden number changes sign when cell 2 is reversed. Real bits: it doesn't (J x J), so B = -1 on N_b.
If R2 done twice does nothing also to a linked cell (principle 4 for this one sequence), then B B = 1, so either B = 1, or B reverses a direction and W has b, c, d, e, f.
Without this, powers and limits of W work too, unless B has finite odd order.

## T3. When B = 1 for all questions
Hypothesis (*): all contacts universal and B = 1 for all a, b, also with contacts replaced by their inverses.
(i) R2 is -1 on g(n*c) and +1 on g(n*v), v a direction (from F = 1). The visible part of g(n*v) has no one-cell part (PROOFS.md, steps 2, 3) and so lies in N(x)directions, where R2 is -1: it is 0. **So g carries all of N_b * V into hidden numbers.** A pair has at least (m-1)(m+1) of them. If the contact may also be used with the cells exchanged, at least 2m(m-1): m(m-1) that are odd under R1 and even under R2, and as many the other way round. D's T_m has exactly 2m(m-1) hidden numbers.
(ii) W is the identity for cell 1 in a and in a'. So x2, y3 stay certain for all x1, and by 3 W(x1*x2*y3) = B'(x1)*x2*y3, B' a symmetry (not depending on x2, y3, by linearity). Hence, for every b,
  C12^a C13^a (n1*x2*y3) = C23^b C12^a (C23^b)^-1 (B'_b n1*x2*y3), n1 in N_a.   (1)
(iii) Let z = C12^a C13^a (n1*x2*y3), not 0. Then cond_3(q) z = C12^a(cond_3(q) C13^a(n1*y3) * x2) = 0 by (i). The two contacts commute on products up to a symmetry of cell 1 (argument of (ii)), so cond_2(q) z = 0.
cond_1(q) z: take x2 = b or b' in (1). (C23^b)^-1(x2*y3) is a product x2*y, C12^a(n*x2)*y shows nothing on cell 1 by (i), and C23^b commutes with cond_1. So cond_1(q) z = 0 for x2 = b, b'. The left side of (1) doesn't contain b, and b is free: so it is 0 for every sharp x2, hence for all.
**So z isn't 0, but no reading on one cell, whatever its result, leaves a trace of z in the state of the other two.** This is a number of three cells that no pair state shows.

## T4. Theorem: d can be deleted if a helper is allowed and nothing is hidden beyond pairs
Hypotheses: m >= 2 (principle 1), 3, 5; for every sharp question a contact with b, c, e, f; repetition, limits, fresh cells; and
 (2L) the state of three cells is fixed by the states of two of them given readings on the third (for every choice of the third);
 (R) reversing a cell twice does nothing to it, also when it is linked (one instance of principle 4).
Conclusion: every sharp question has a contact with b, c, d, e, f, at most with a helper cell that is returned.
Proof. Theorem C: every question has a contact with b, c, d, e, f, or a universal one. If one question is of the first kind, T1 serves all. If all are universal, (*) contradicts (2L) by T3(iii). So B isn't 1 for some a0, b0 (or an inverse contact); by (R) it reverses a direction; W is a contact for a0 with d. Now T1 serves all questions. QED
By results 39 and (with LT or the further principles) 40, 45 the reconstruction goes on: K is a ball.
**The classical bit** meets 2L, R, 3, 5, b, c, e, f. It drops out only at m >= 2: N = 0, there is no n1, and B is always 1.
2L is strictly weaker than LT: real bits meet it. Operators on three real bits contain Y on 0 or 2 cells, so every one has a cell without Y, and a reading there leaves a trace.

## T5. World Y: B = 1 for all questions, no helper ever helps; it breaks only the "for every result" clause of 5
Cells: quantum bits, of which only Z and X can be read. Start states: real sharp states, disc K (m = 2). Contacts for every direction a of the disc: g_a = (1+s_a)/2 (x) 1 + (1-s_a)/2 (x) Y. Bodies: hulls (closed) of what these laws make from products, for any number of cells.
- Y maps every disc state to its opposite: a, b, c, e, f with a universal recorder.
- In the basis where Y is diagonal (signs s_i), Y on cell 2 is s2, and g_a does: if s2 = -1, flip s1, with a phase. So every law is a linear one-to-one map of bit strings (all-plus string fixed) times phases. All pure states have equal amplitudes; so <Y..Y> = 0 on any set of cells, single cells show exactly the disc. 1 holds. 3 holds: a pure quantum state whose cell 1 is in a is a product.
- **No contact with d, with any number of helpers.** A contact a*y -> a*Uy, a'*y -> a'*U'y with U, U' both turns has V a turn of the disc that takes r to r': the half turn, no fixed state. If U or U' were a reflection, it would have to exchange the two strings of cell 2 for all others; but the all-plus string is fixed. Limits don't change this (finitely many string maps for each number of cells).
- **5 fails:** exact numbers (ychk.py): cells 2, 3 after g_b: <Y2 X3> = -1, though Y2 alone is 0. So given a result on cell 3, cell 2 is in a state outside the disc. The next contact 1 -> 2 then shows <s1 X3> = -1, where the rule of 5 gives 0.
So T4 fails without the clause "for every possible result" of 5.

## T6. D's world T against T4
T has 1, 3, 5, b, c, e, f, R and universal recorders for all questions with B = 1, so by T3(iii) 2L must fail. It does: start n1*c*c (n1 perpendicular to a), C13 brings n1 to label 101, C12 to label 111. The resulting numbers aren't 0. A reading on any cell contracts label 111 with z, and n1 rotated by R^T is perpendicular to z: 0. For k recorders the same with the label 1...1.
**Minimal premise for T4.** Only this is used of 2L: for some question a, some x, and x2 = y3 = c, the states C12 C13 (x*c*c) and C12 C13 (D(x)*c*c) differ in the state of two cells given some result on the third.
