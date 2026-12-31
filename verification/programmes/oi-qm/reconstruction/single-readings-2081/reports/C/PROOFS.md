# C: proofs
Words. *Fully known* = extreme (unmixed) state. *Alike* = same joint statistics for all single-cell readings. LT = alike states are equal. RQB = real quantum bits. No quantum theory, complex numbers or one-to-one world is assumed except where test worlds are described.

**PD (fully known states differ locally):** two different fully known states of a group of cells are never alike.
**PS (no perfect secret in fully known states):** if a joint reading tells two fully known states apart with certainty, they are not alike. (PS follows from PD.)

## Theorem 1. 1, 2, 3, 5, 6 and PD give LT for every number of cells (principle 4 not used)
**Hypotheses, all of them.** Frame of THEOREM.md (finitely many numbers, compact convex bodies that span, product states, conditional states, fresh cells, laws can be composed). Principle 1. Principle 2 with a, b, c, d (blank start), e and f (undoing also when linked) for every sharp question. Principle 3 for a cell with any system. Principle 5: a contact acts on the state conditioned on any single-cell readings of the rest as on a pair by itself. Principle 6. PD for groups of n cells, every n. Groups are cells in a row, in any order.

*Proof.* Induction on n. For one cell LT holds: a difference v of two states not seen by any sharp question would give a sharp b on the line through c along v with e_b(b) = e_b(c) = 1/2, against principle 1.
Let R be a group for which LT holds, M = cell + R. In the space E(M) let T = span of the products x*s, and H = {z : every joint "reading of the cell, single-cell readings of R" is 0 on z}. Local readings separate T (LT for the cell and for R), and every element has the same local readings as some element of T. So **E(M) = T + H, direct**, and x, y are alike iff x - y is in H.
Take a sharp a, its contact g, the starts r, w; w' = 2c - w. By steps 1 to 3 of THEOREM.md (1, 2, 3 only): g(a*y) = a*Uy, g(a'*y) = a'*U'y; r' records too; g(x*w) = B(x)*z, g(x*w') = B'(x)*z' with z = Uw = U'w; S_a = B'B^-1 is the half turn about the line aa' (keeps a and a', reverses every direction at right angles).
Let A_y be the map of M: contact the cell with a fresh partner in y, throw the partner away. It is linear in the state and affine in y.
 1. *A_y sends H to H.* Condition on any single-cell readings of R (principle 5): the conditioned part of z in H is a cell vector that no question sees, so 0, and stays 0.
 2. *y = w.* The partner alone ends as in the pair (principle 5 with nothing read), that is in the sharp z. By 3 the whole is A_w(x)*z. The undone contact, partner in z, gives the partner back in w for the same reason. So A_w is one-to-one from the body of M onto itself (here f is used). The same for A_w'.
 3. *y = r.* Given the partner's answer the cell is in a, or in a' (step 3 of THEOREM.md). By 3 the state of M is then a*s1 or a'*s2. So A_r maps everything into T. With 1: **A_r = 0 on H**; also A_r' = 0 on H.
 4. r + r' = 2c = w + w', so A_w + A_w' = A_r + A_r' = 0 on H. Hence S = A_w' A_w^-1 is a symmetry of the body of M and **S = -1 on H**.
 5. On a product x*s, x sharp: the cell ends in the sharp S_a x, so by 3 the whole is a product, and R keeps its local statistics (5), so it keeps s. **S = S_a x 1 on T.**
 6. By step 4 of THEOREM.md K is a ball with d >= 2 numbers; the half turn has determinant (-1)^(d-1) and is a square by 6, so d is odd. Do the half turns about d perpendicular axes one after another: a direction i gets the sign (-1)^(d-1) = 1. Call the resulting symmetry of the body of M sigma. On T it is 1; on H it is (-1)^d = **-1**.
 7. Let x = t + h be fully known. sigma is a symmetry, so t - h is fully known too, and the two are alike. By PD, h = 0. The fully known states span E(M), so H = 0. LT holds for M. QED

**Corollary 1.** The same hypotheses give principle 4 (on T, a sequence of half turns is fixed by what it does to the free cell). So all six principles hold, and THEOREM.md gives n quantum bits.

## Theorem 2. PS is enough in place of PD
Extra hypothesis (NR): every affine function on the states of a group with values in [0,1] is a possible joint reading. It is needed only for the function F below.
*Proof.* Up to step 6 nothing changes. Suppose H is not 0. P(x) = (x - sigma x)/2 is the part in H. C = P(body of M) is compact, convex, symmetric about 0, and spans H. Take an extreme point h of C; its preimage is a face, which contains a fully known x = t + h. Let q be linear on H with q <= 1 on C and q(h) = 1. F(y) = (1 + q(P y))/2 has values in [0,1], F(x) = 1, F(sigma x) = 0. x and sigma x are fully known, alike, and told apart with certainty: against PS. QED

## Theorem 3. PD holds in real quantum bits, for every number of cells
A fully known state of n RQB is a real unit vector up to sign, i.e. a form Q(a1,...,an) linear in each real vector ai, up to sign. The chance of "all yes" for the questions a1,...,an is Q(a1,...,an)^2. It is known for unit vectors, so for all vectors. If Q^2 = R^2 as polynomials, then (Q-R)(Q+R) = 0, and since a product of two nonzero polynomials isn't 0, Q = R or Q = -R. QED
So LT fails in RQB only for mixtures, e.g. (1+YY)/4 and (1-YY)/4. PD and PS are strictly weaker than LT. (1, 2, 3, 4, 5 hold there. The proof of Theorem 1 stops at step 6: d = 2, the sequence of two half turns reverses the cell and leaves H alone.)

## Statement 4. PS (so PD) is false in T, for every D >= 2, and in R
T, pair, fixed vector z. Take a unit u at right angles to z; n1 = n2 = u, and n12 = u or -u. Local readings see n1(n12.z) = 0, n2(n12.z) = 0 and n1 x n2: the same. The block n1 x n12 is u x u or -u x u. F = (1 + (u x u).N)/2 lies in [0,1] and is 1 and 0. Both are fully known by definition of T. [check.py: D = 2 and 3 exact]
R: take psi with <YY> = 1. The tags 11 and 22 give two extreme states with the same local readings; F = (1 + slot11 - slot22)/2 is 1 and 0 and in [0,1] on all states (only one slot is filled in an extreme state).

## Theorem 5. "No perfect secret" for ALL states is LT in other words
Hypothesis NR. Statement: LT <=> no two states that a joint reading separates with certainty are alike.
*Proof.* => is clear. <=: let x, y be alike and different, v = x - y, W = body minus body: convex, compact, symmetric, with inner point 0 in {u = 0}. Take s >= 1 with s v on the boundary of W, and q linear with q <= 1 on W, q(s v) = 1. Write s v = x1 - y1 with states x1, y1. F = q - q(y1) is 0 at y1 and 1 at x1; q(p) - q(y1) <= 1 and q(x1) - q(p) <= 1 give 0 <= F <= 1. x1 and y1 are alike and told apart with certainty. QED

## Theorem 6. Facts per cell
Let N(n) = count of numbers for the states of n cells. Hypotheses: states of a group that no joint reading tells apart count as equal; two groups can be read jointly; regrouping. Then N(m+n) >= N(m)N(n) (products of independent states are independent, seen by joint readings of the two groups), N(n) >= N(1)^n, and N(n) = N(1)^n iff LT for n cells (the span of products has N(1)^n numbers and local readings see exactly N(1)^n).
**Statement:** LT for all n <=> the n-th root of N(n) comes as near as you like to N(1) for some arbitrarily large n. *Proof.* If N(k) >= N(1)^k + 1 for one k, then N(jk+i) >= (N(1)^k+1)^j N(1)^i, so the root stays above N(1) by a fixed amount for large n. The other direction is clear. QED
So a failure of LT can't be small: extra numbers in one group make the hidden share go to 1 for long rows. RQB: N(n) = 2^(n-1)(2^n+1), root -> 4, not 3. T: N(2) = 3D^2 + 1 > (D+1)^2 for D >= 2; the root grows without limit.

## Statement 7. Without the blank start (partial)
1, 3, 5, a contact with b, c, e and *every* start recording (case B of Theorem C: g(a*y) = a*Uy, g(a'*y) = a'*(Uy)'). Let x be sharp with e_a(x) = 1/2, x' its opposite, y sharp. PD forces g(x*y) and g(x'*y) to differ locally, for every sharp y: both are fully known (a sharp product is extreme by 1 and 3, g is a symmetry) and different. T violates exactly this (they are alike). RQB with J (B1-recorders, B2) satisfies it. Whether an odd number d >= 3 is possible in case B with PD: **open**. So d can't yet be removed from Theorem 1.

