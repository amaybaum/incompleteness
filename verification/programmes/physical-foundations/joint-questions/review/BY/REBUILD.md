# BY: rebuild before opening B2

**Set-up.** Choices x (at P) and y in {Z, X} (at C) are free: independent of the preparation. In one and the same preparation, with K present, a run gives a (P), b (C), k (K), all ±1. E is an average. S = E(ab|0Z) + E(ab|1Z) + E(ab|0X) − E(ab|1X). ε_x = share of k ≠ b in runs (x, Z).

## T1. True. Proof
Needed: (i) in the runs where C is asked X, the joint law of (b, k) doesn't depend on x; (ii) the joint law of (a, k) doesn't depend on y.
1. |E(ab|xZ) − E(ak|xZ)| ≤ 2ε_x, because ab and ak differ (by 2) only if k ≠ b.
2. By (ii) E(ak|xZ) = E(ak|xX).
3. So S ≤ 2(ε_0+ε_1) + E[a(k+b)|0X] + E[a(k−b)|1X] ≤ 2(ε_0+ε_1) + E|k+b| + E|k−b|, the last two averages being over one law of (b, k), by (i). |k+b| + |k−b| = 2 always. Done.

**Hidden consequence.** If x can't be read from C and K also when C is asked *Z*, then the share of k ≠ b can't depend on x: ε_0 = ε_1 = ε and the bound is 2 + 4ε. Unequal shares only occur if P's choice *is* legible in the (Z, K) pair. The proof doesn't use silence there.

**Tight.** Full silence: with chance 2ε the arithmetic box (S = 4) with k a fair coin, else a = b = k = 1: S = 2 + 4ε for 0 ≤ ε ≤ 1/2. Unequal shares, only (i), (ii): box with k = −b for (0,Z), k = b for (1,Z), k = −b for X gives (1, 0) and S = 4; mixtures reach 2 + 2(ε_0+ε_1) everywhere up to sum 1. Among quantum worlds it need not be tight.

**Each condition needed** (each time ε = 0 and S = 4, single answers silent):
- without (i): a = k fair, b_Z = k, b_X = (−1)^x k. C and K together read x.
- without (ii): arithmetic box with k = b whatever is asked. P and K together read y.
- without the copy: k a separate coin, ε = 1/2.
- without free choice: trivial. If S is taken in *other* runs, where K was not made, nothing follows unless making K is invisible to P and C; in quantum theory it isn't.

Steps 2–3 are the usual argument that a question whose answer is recorded elsewhere has a joint law with the other one (one-sided joint law, hence S ≤ 2, Fine). Expected literature: monogamy of no-signalling correlations.

## T2. True in this form
Plan: a finite tree of contacts, next one chosen from earlier results, none touching K; K is read at the end. Assumption: reading K and any one contact elsewhere, next to each other, can be exchanged without altering the joint chance of results, in every context (after every history). Then induction on the depth of the tree moves the reading of K to the front: chance(k, results) = chance(k)·chance(results | k), with chance(k) the same for all plans. So "Z had the value k from the moment of copying" fits every plan, and a first question Z returns k if the copy is faithful.
Limits: (1) it concerns the time *after* the copy was made. It doesn't say Z had a value before. (2) It gives Z a value, not X, and allows that value to be disturbed or to steer later results. (3) A plan that touches K (undoing the copy) is outside; quantum theory then restores the X pattern. (4) It is a compatible description, not a proof that the value exists.

## T3. True
Contents ω fix all answers; fresh chance is part of ω. P asked x and C asked y give answers that are the same in either order in each ω. Asked first, b depends on (y, ω) only; asked second it is the same, so b = b_y(ω). Likewise a = a_x(ω). For each ω the sum a_0(b_Z+b_X) + a_1(b_Z−b_X) is ±2. Averaging with a law of ω that doesn't depend on x, y gives S ≤ 2. **Half suffices:** let P go first; then a = a_x(ω) already, and only "b isn't altered by P's earlier contact" is used. Needed: with order independence only in the chances, a hidden message gives S = 4. This is Bell's theorem.
