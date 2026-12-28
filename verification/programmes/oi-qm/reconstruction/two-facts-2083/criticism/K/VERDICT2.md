# Verdict 2: the coordinator's new proof ideas (critic K, 28 December 2026, 07:35 UTC)
By hand; K/chk2.py is a small numerical check of three formulas in (i) (floating point, a cross-check only). I also read L3/OPEN.md, L1/STATEMENTS.lean, CellsLimits.lean and CellsStrong.lean as they stood at 07:34. No refutation.

| | Verdict |
|---|---|
| (i) Step I (a) to (f), coordinator | CONFIRMED WITH CHANGE (one place where the scalar product must be set up differently; a shorter choice of U) |
| (i') L3's shorter proof (OPEN.md) | **CONFIRMED. Use this one** |
| (ii) halving lemma | CONFIRMED |
| (iii) why the helper returns | CONFIRMED WITH CHANGE (three conditions to be named) |
| (iv) end of part A for one question | CONFIRMED; R isn't needed for one half of it |

## (i') L3's proof, each step redone
Let l0 = N(c*c), l = common length of n*c, c*m, n*m for unit n, m. *Hidden perpendicular to T:* s is +1 on T, -1 on H.
1. **Two constants.** Half turns about all axes make V1, V2, V12 perpendicular to each other and to c*c, and the form on each a multiple of the usual one. One contact with a blank start sends n*c to Bn*w and c*r to a*r (directions): all three lengths are equal. Right.
2. **Bound.** k(a, x) = 2 e_a(x), so N(a*b, y) = (l0-l) u(y) + 4l P(yes, yes | y) >= l0 - l for states y, hidden part or not. Right.
3. **X = h(a*b).** N(X, Y) = N(a*b, h^-1 Y) >= l0 - l for every state Y. N(X, X) = l0 + 3l gives l(3 - S) = |eta|^2. Right.
4. **Y** = half turn n_i on cell 1, half turn m_j on cell 2, then s. On H: (-1)(-1)(-1) = -1. Right.
5. **Sum over (1,2), (2,3), (3,1).** Cell 1: sum of 2(x1.n_i)^2 - |x1|^2 = -|x1|^2; the same for cell 2. Matrix part: t_k^2 gets -1, -1, +1 (k is in two of the three pairs), sum -t_k^2. So 3l - lS - 3|eta|^2 >= 0, that is -2|eta|^2 >= 0: eta = 0. Right.
6. h(a*b) lies in T for all sharp a, b; these span T; h is one-to-one, so hT = T, and hH = H since H is everything perpendicular to T. Right.

It uses: unmixed products only, n_j and m_j frames with M m_j = t_j n_j (any signs of t_j), m = 3, one record with a blank start (for 1), half turns, `Unlinked`. It doesn't use Rule 1, Rule 2 or the classification. h is ANY linear symmetry of the pair body.
**The three pairs need m = 3:** for m = 2 there is no s, as it must be. Check against worlds: T has no blank start, step 1 fails.
**This also replaces A2.md, steps 1 to 3** (Lie groups, irreducible parts, sign lemma). Worth saying in the account: shorter than the paper proof, and new in this round.

## (i) The coordinator's proof, (a) to (f)
- (a) right (six lines of A2 redone; the powers of k stay bounded because s is a symmetry of the pair body).
- (b) right, on paper. The table of the contact needs a proof for the pair alone, since CellsTable asks for `Setting`. (c) right.
- (d) **Change:** `moment_inv` needs a body with inner points. The states of a pair lie in the plane u = 1, so take the convex hull of the states and their negatives, or work with differences of states.
- (e) right: tr(rho U rho U^*) >= 1 - tr rho rho. The unmixed state has the length l0 + 3l with or without the centre being kept.
 *Shorter choice of U:* ONE reflection U = 1 - 2|d><d|, d = (v_1 - v_j)/sqrt 2, v_1 for the largest eigenvalue p_1. Then 2 tr rho rho - 1 >= (p_1 - p_j)^2. With q = sum of the other two, 1 - 2 tr rho rho + (p_1 - p_j)^2 >= q p_1, so q = 0. Two different j give rho pure. General d: tr(rho U rho U) = tr rho rho - 4 (variance of rho in d).
- (f) right.
Both proofs are right; only (i') avoids matrices.

**Step II** (Doing keeps hidden numbers hidden): right with `rel_val`. For a contact on the first two cells: condition on the readings of the rest (`natural`), the difference of the two pair vectors lies in H, h keeps H. From states to all vectors by `split`: right.

## (ii) Halving lemma
> V one-to-one and linear on a finite-dimensional real space, all powers V^k (k any integer) bounded. Then (i) some V^(k_j), k_j >= 1, tend to J with JJ = 1, J not 1, or (ii) some V^(q_j), q_j odd, tend to 1.

Confirmed. |U-1| < 1 gives |U-1| <= |UU-1| in any norm of operators with |AB| <= |A||B| (2(U-1) = (UU-1) - (U-1)(U-1)), so halving never loses anything. If it stops at V^k with |V^k - 1| >= 1, the limit J isn't 1 and JJ = 1. Both cases can hold at once; that does no harm. V r = -r excludes (ii).
The lemma speaks of V alone. On a LINKED recorder J J = 1 need not follow. Nobody uses it there; keep it so.

## (iii) Why the helper returns
Confirmed for a law L on ((cell 1, recorder, R), helper) if these are stated:
1. **Some sharp r is reversed** (the law records). Only this gives phi + phi' = 2D: with start r, given either answer cell 1 is in a or a', so (phi + phi')(X0) = a*s1 + a'*s2 with s1, s2 >= 0, for linked X0 too (`natural` with everything else unread, then `Unlinked`). L1's remark (B) is right: without a reversed direction there is no proof.
2. **phi reaches every state X.** One-to-one isn't enough by itself; it follows because the undone law also keeps states: L^-1(X*b1*z0) = phi^-1(X)*b*z0.
3. **phi is used with "everything else" = (actual recorder, R),** and there it needs its own fresh recorder and its own fresh helper.

Then q(phi X0) + q(phi' X0) = 0, both >= 0, so q(X) = 0. Right. In (i) of the lemma "the helper ends in z0 if cell 1 is in a or a'" is enough for an unlinked recorder: the chance depends only on the recorder's own state.
T1 word checked: cell 1 in a': x*z -> B^-1x*w -> B^-1x*w' -> S_b x*z' -> S_b x*z. L1's `blank_transfer` (law `g.turn`) is the same. It needs C to do nothing for a only on an unlinked recorder: the helper is in the sharp state w, w', z or z' each time C acts on it. (Corrected 07:40; I had asked for more.)
A limit of three-cell laws (L1's `word`) keeps all three conditions if J reverses a direction. Right.

## (iv) End of part A for one question
Confirmed. Put k = g^-1(n*y).
- y = c: for sharp y0, "a and not y0" has chance 0 at a and a', so for all x. Hence cond_(e_y0) and cond_(not e_y0) of g^-1(n*y0) are 0; the same with y0'. So cond_(e_y0) g^-1(n*c) = 0 for all sharp y0, so for all readings. **Neither R nor the test is used here.**
- y = v, a direction: the test gives R k = k, so cond_r k is a multiple of c. Its total is reading r of the recorder alone, which is e_a(n) y + ... = 0. So it is 0.
- Fact 1: u G (x*r) = B1(x)*p with e_a kept, B1(x) = e_a(x) a + (1-e_a(x)) a' + n, so G(x*r) = [mixture of a*p and a'*p'] + g^-1(n*p), and the last term shows nothing. The original contact may be used uncorrected, p = its end for a.

**b = a is allowed** in the word, so only the question of fact 1 is needed first.

**One step the assembly must not forget.** The test is needed for the LIMIT R_inf, not for R. In case (ii) of the halving lemma for B (odd q_j, B^(q_j) -> 1): the word gives (g R^-1 g^-1)(u*v) = B(u')*v'. B commutes with ', so for odd q (g R^-q g^-1)(u*v) = B^q(u')*v'. In the limit g R_inf^-1 g^-1 (x'*y') = x*y. The other two demands on R_inf (a symmetry; cond_r(R_inf z) = (cond_r z)') hold for odd powers and pass to the limit. The same g stays; only C is repeated.

## Most serious remaining risk
None of these steps is in doubt. What remains is formal: placing contacts on three cells (L1), above all condition 3 of (iii).
