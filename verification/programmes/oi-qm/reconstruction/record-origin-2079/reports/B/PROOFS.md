# B: proofs

## Theorem B (a visible trace gives a blank sharp start; no roundness, no turning, no continuity)
Hypotheses. K, c, questions e_z as in principle 1 (not a segment). Principle 3 for the pair. g is one contact for ONE sharp a with b (keeps e_a), e on the pair (one-to-one on the pair's body, linear), c (sharp r, reading f). Not used: a for other questions, f (linked systems), 4, 5, 6.
Write p = e_a(x), D(x) = p a + (1-p) a'.
(T) TRACE: for some x in K, g(x*c) and g(D(x)*c) differ in some joint reading "e on the cell, f on the recorder".
Conclusion: there is a sharp w with the recorder the same after g(a*w) and g(a'*w): requirement d.
(LT) "one-cell readings, taken jointly, tell all pair states apart" implies (T), because x*c and D(x)*c differ for x off the segment aa' and g is one-to-one.

Proof. g(a*y) = a*Uy, g(a'*y) = a'*U'y; U, U' are one-to-one on K, carry sharp to sharp and fix c. For x in K let n = x - D(x), T(y) = g(n*y).
1. Let y be sharp, h a reading that is 0 at Uy. "e_a yes and h yes" has a probability affine in x, >= 0, and 0 for a and a', so 0 at c and 0 for all x (x and 2c-x have the mean c). [K is symmetric about c.] So, given h, the cell is in a'. Same with U'y and a.
2. Taking h = "not e_{Uy}": given e_a yes, the recorder is Uy; given no, U'y. So the recorder alone ends in p Uy + (1-p) U'y, which depends on p only.
3. By 1 and 2, h(Uy) = 0 or h(U'y) = 0 implies: the unnormalised cell state given h is the same for x and D(x), i.e. T(y) shows nothing given h.
4. With r: f is 0 at U'r, "not f" is 0 at Ur, so T(r) shows nothing on the cell at all; the same for r' = 2c - r. So the cell part of T(c) is 0.
5. Take any sharp z, y = U^-1 z, z2 = U'y. Given "not e_z" and given "not e_{z2}", T(y) shows nothing; given e_z and given e_{z2}, T(y') shows nothing. T(c) = (T(y)+T(y'))/2, so T(c) shows the same given e_z and given e_{z2}: both are half the cell part of T(y).
6. By (T) some reading e on the cell gives v = (recorder part of T(c) given e) not 0; its total u(v) = 0 by 4. By 5, e_z(v) = e_{z2}(v) for EVERY sharp z.
7. Let z = c + t v be the sharp state in direction v, t > 0. e_z(c) = 1/2, so e_z(v) = 1/(2t), so e_{z2}(z) = 1/2 + t/(2t) = 1. By principle 1, z = z2. So Uy = U'y: w = y is blank. QED

Converse. If d holds with sharp w then (step 2 of THEOREM.md) g(x*w) = B(x)*Uw, g(x*w') = B'(x)*(Uw)' with B' = 2DB - B, so T(c) shows B(n) not 0 given e_{Uw}: (T) holds. So for each single contact, given 1, 3, b, c, e: (T) <=> d. LT is strictly stronger than d (real bits with the controlled reflection have d, not LT).

Where the classical bit drops out: it has LT and a, b, c, e, f, but every x equals D(x): n = 0, there is nothing to leave a trace. It fails only at "not a segment".

## Corollary (roundness without assuming d)
1, 3, LT, and for every sharp a a contact with b, c, e. Then d holds for all, so by result 39 K is a ball and turns are sequences of contacts; with 5 and result 40, n >= 3 cells are complex quantum bits. Results 39 and 40 are quoted. Principles 4 and 6 aren't used.

## B1. Classical one-to-one worlds
(i) Like bits. g(0,y) = (0,Uy), g(1,y) = (1,U'y), U, U' permutations of {0,1}; c means V = U^-1U' is the exchange, which has no fixed sharp state. So a set of conditions that hold TOGETHER in the world of bits with all permutations can't imply d. The class: every statement true in that world (one-to-one laws, conservation of information, exact repeatable answers, sharp cells unlinked, pairs stay pairs, LT, nothing hidden).
(ii) One recorder with 3 sharp states 0,1,2: V = (0 1) fixes 2. For k sharp states: c and not d possible for all k >= 2 by a V without fixed state (cyclic step), c and d for all k >= 3.
(iii) Recorder of N bits, laws built from two-bit one-to-one laws: all are affine over F2, g(x,y) = (x, My + x s + t). V y = y + M^-1 s, which fixes no y if s is not 0. So no sharp blank start at any N. With one genuine three-bit law (x,y,z)->(x,y,z+xy): blank for y = 0, records for y = 1. A "switch" needs a law that isn't affine.

## B2. Worlds without d
(i) Real bits. K = disc, pair laws = SO(4) by conjugation (one-cell laws SO(2)). g = |0><0| (x) 1 + |1><1| (x) J, J = [[0,-1],[1,0]]. Every sharp r is turned to its opposite: c holds with every r, d with none. A contact in SO(4) that keeps e_a is diag(U,U') with det U = det U', so V is a turn of the disc and c makes it the half turn: NO available contact of the pair has d. Rotating a gives all questions. 1, 3, 5, a, b, c, e, f hold. It is continuously joined to doing nothing (J_theta). T(c) = g(X (x) 1) = -(J (x) J) up to factor: no joint one-cell reading sees it.
Two caveats. The enlarged law group O(4) has the controlled reflection, with d; in the Lean frame Contact means any such symmetry, so there the world has a Record. And three cells reach SO(8), which contains (controlled reflection) (x) 1: with an idle third cell the blank start comes back.
(ii) ANY shape, one question, two cells. K any strictly convex body symmetric about c with m >= 2 numbers, e.g. x^4 + y^4 <= 1. Pair space V(x)V + H, H = a copy of N(x)V, N = {n: u(n) = e_a(n) = 0}, dim H = (m-1)(m+1); for m = 2, 9 + 3 = 12 numbers with the norm. H shows in no one-cell readings. g(a*y) = a*y, g(a'*y) = a'*(2c-y), g exchanges n*y and its copy. g g = 1. Body = convex hull of the products and their images. 3 holds: g(x*y) shows p a*y + (1-p) a'*y'; if one part is sharp there, x is a or a' and it is a product. b, c, e hold, every sharp start records, no start is blank. So one record without d says nothing about the shape.

## B3. The candidates
1 built up from doing nothing: V lies in a path from 1, so det V = +1; m odd gives an axis, hence d. m even fails: (i). For m odd a one-to-one law with det +1 suffices.
2 roles exchanged, "the contact also keeps a sharp question e_b of the recorder": start b stays b for a and for a', d in one line. It is d with a stronger wording.
3 every sharp start records: V = reversal, not d. Then (T) fails by Theorem B, so for m >= 2 LT excludes it.
4 unknown recorder: blank automatically, but (T), "it still leaves a trace in the pair", is equivalent to d.

## Theorem C (only the universal recorder stands in the way of d). UNEXPECTED
Hypotheses. 1, 3, and one contact g for a with b, c, e (sharp r). Also: contacts may be repeated; a fresh cell in state a may be used and discarded; limits of laws are laws; f and 5 where that fresh cell meets a recorder that is linked. Not used: LT, roundness, 4, 6.
Conclusion. Exactly one holds:
 (A) some contact got by repeating g (with corrections of the recorder), or a limit of such, has b, c, d, e;
 (B) some odd number k of repetitions gives V^k = reversal: then EVERY sharp start records perfectly.
Proof. Bringing the recorder together with a fresh cell in a by g^-1 applies U^-1 to the recorder and leaves the fresh cell in a, linked to nothing (3). So g1 = (U^-1 on the recorder) after g is available: a*y -> a*y, a'*y -> a'*Vy. g1^k has V^k in place of V. V is linear on the m directions, keeps a scalar product, and has eigenvalue -1 (direction of r). A record needs an eigenvalue -1, a blank sharp start needs an eigenvalue 1 (real eigenvectors, scaled to the boundary).
 - An eigenvalue of infinite order: its odd powers come as close to 1 as wanted; the pair symmetries form a compact group, so a limit of odd powers of g1 has -1 at r and 1 there. (A)
 - An eigenvalue of odd order q: take g1^q. (A)
 - All orders even, say 2^s times odd. If some s > 1, take the power 2^(smax-1) x (common odd part): the eigenvalues with largest s go to -1, the direction of r goes to 1. The old recording start r becomes the blank one. (A)
 - All s = 1: the common odd part k gives V^k = reversal, (B).
 In (B) no power has both: odd powers of the eigenvalues never reach 1, even powers never reach -1. Same for limits, since the group is finite. (Corrections by U only are meant; mixing in other laws may still help.) QED
Special case, one line: V twice = nothing, and some sharp start does not record perfectly => 1 + V is not 0, (1+V)v is fixed by V => d.
Classical bit: m = 1, V = -1, case (B). Real bits with J: case (B).

## Halving the contact gives determinant +1 without continuity
If g = k k with k one-to-one, linear, keeping e_a, then k(a*y) = a*U1 y, k(a'*y) = a'*U1' y, U = U1^2, U' = U1'^2, det V = (det U1'/det U1)^2 = +1. No roundness used. For odd m a V with det +1 that keeps a scalar product has eigenvalue 1: d. For even m it fails: the controlled J is the square of the controlled quarter turn J_45 (disc: 90 degrees). A bit has m = 1, det V = -1: its contact has no half. "m is odd" is then the unexplained part.
