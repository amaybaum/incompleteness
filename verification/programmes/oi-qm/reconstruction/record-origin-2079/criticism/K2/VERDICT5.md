# K2, fifth verdict: D's world H (P8) and wiping (P9)

## P8, world H: CONFIRMED WITH CHANGE (paper; the rank is an exact computation)
Points attacked, all hold:
- **Listed states well defined.** The finest splitting of a pure vector into blocks is unique. A pair state can't be "flagged pair" and "part of a larger block" at once.
- **Closed.** m is continuous and is 0 when a pair splits. A limit of larger blocks is a listed state without a new flag. So the listed set is compact, and so is its hull.
- **Extreme.** All parts of a mixture giving a pure matrix have the same vector, hence the same blocks. For k flaggable pairs the numbers are all products of the h's, so the 2^k listed points are the corners of a simplex. (D says "a box"; as numbers it is a simplex. The conclusion stands.)
- **After a reading.** One cell of a flagged pair read or ignored: that flag drops out, the rest is listed. One cell of a larger block read: a pure vector, any new pair unflagged. A flag reading: probability h, the rest unchanged. "Not flagged": 1-h. Conditioning is linear on the numbers.
- **Independent preparation, regrouping, exchange.** The number for flagged sets inside both parts is the product, for a pair across the two parts 0. All cells are treated alike.
- **Principle 5, cell i flagged with a third cell k, contact on i, j.** A one-cell result on k, or ignoring k, has already dropped the flag (i,k); so the conditional pair moves exactly as a pair by itself. Flags of pairs not touched stay, and the contact can't split such a pair.
- **3.** Sharp on average forces the cell to be split off in every part: product with a state of the rest.
- **Observers** as for world T: yes, those of ordinary quantum theory; the flag can only be seen by a joint reading of the pair.

**Stronger than claimed (own proof, UNEXPECTED): in H no contact with b and c can be undone at all.** Let g be any symmetry of the pair body. The edges {vector fixed, 0 <= h <= m} form a six-parameter family of parallel edges and must go to parallel edges. An edge whose direction changes the matrix lies over one fixed two-dimensional subspace: too few. So h goes to a multiple k of h (plus something from the matrix), and the matrix moves by a unitary or antiunitary law with m(U psi) = |k| m(psi). The largest m is 1/2 on both sides, so |k| = 1 and products stay products: g acts on each cell alone, possibly after exchanging them. The first can't record, the second breaks b. So H has no `Contact` with b and c in the Lean sense, for any question.

**Main weakness (D states it in REPORT3, but not in P8; it must be in the statement).** The flags are never made by a contact: H breaks the paper frame's "all states come from products of sharp cells by laws and mixing" (THEOREM.md). A contact can't be changed to make them either: for the controlled NOT the needed h on x⊗y would be m, which isn't affine in x and y. Everything observers can build from products is ordinary quantum theory, where joint readings of single cells suffice and undoing works. World T doesn't have this weakness.

**Corrected wording:**
> "In the Lean frame, 1, 3, 5, a to d and P in full (pair, further cells, limits) don't give e: world H. There 'joint readings of single cells fix the state' fails, and no recording contact can be undone. H contains states that no law makes from products; whether P gives e without LT when all states must be so made is open."

Label: counterexample (LT, or something in its place, is needed in A's theorem). Not evidence that forgetting without dice could happen to anything an observer in H can prepare.

## P9, wiping: CONFIRMED WITH CHANGE (paper)
- **Case K1 = 0:** right. One question, any D. (k isn't 0, since 1 + a s_a is the mean of a⊗s_a and a'⊗s_a'.)
- **Case D = 2:** right, and also needs only ONE question.
- **Case D = 3, K0 = 0:** right; K0 = 0 is needed for every question used. Rows and middle argument rechecked.
- **Repair:** "E_a = -E_a" isn't proved and isn't needed. Say only: the images of n and -n are k and -k. The last step needs "M is not 0", which follows from extremality.
- LT is used throughout. Title should say "partial": D = 3 with K0 and K1 both not 0, D >= 4 with K1 not 0, and non-round cells stay open.
- check4.py: the turned contact gives chance -1/4, reproduced. It excludes that one pair of tables, not all choices.

**Addition (own, UNEXPECTED): one-sided wiping is impossible for D = 2, with one question.** Let a give s always and a' give t = U'y, angle phi between s and t, th = phi/2. "a with s'" and "a' with t'" never occur, so for x perpendicular to a the image is (a⊗s + a'⊗t)/2 + n⊗lam(1, p), p the pole of the chord s,t. Linear in y forces lam = al(1+cos phi) + be sin phi. Positivity of all joint chances is exactly |lam| <= cos th. At phi = 0 P makes the cell map a symmetry, so 2|al| = 1. Then |cos th ± 2 be sin th| <= 1 for all th gives be = 0. So at phi = pi the extra term vanishes and the image is a mixture, against P. With D's case 2 and A's Theorem A3: for D = 2, LT, one contact with b, c, P(pair) and P(limit) already gives e. For D >= 3 this argument leaves room (be may point in a third direction).

## Not checked
P(pair) for all questions giving "not wiped" in general; whether H's e-failure can be repaired by reachable flags of another kind.
