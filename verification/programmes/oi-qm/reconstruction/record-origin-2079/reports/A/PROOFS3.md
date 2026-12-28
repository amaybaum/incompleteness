# Proofs, third task: "a contact adds no uncertainty" (P) in place of "undoable"
Standing: principle 1; LT (joint readings of single cells fix states; principle 3 follows, Lean, R3); contacts one-way (g linear, pair states to pair states; principle 5 gives ext_R, one-way and natural). b: e_a of the cell is kept, so g(a⊗y)=a⊗Uy, g(a'⊗y)=a'⊗U'y. c: a sharp r and a reading that tells Ur from U'r with certainty; then Ur=s, U'r=s' are sharp and opposite. "Extreme" = not a mixture of other states. For a cell, extreme = sharp.
- **P(pair)**: g carries extreme pair states to extreme pair states.
- **P(limit)**: so does every limit of repetitions of g. (It follows from P(pair) if limits of extreme pair states are extreme.)
- **P(beside)**: g on two cells carries extreme states of these and ONE further like cell to extreme states.
- **NW** (not wiped): U isn't constant and U' isn't constant.

## L1. A linear map T: K→K that carries sharp to sharp is constant or a symmetry of K
If the linear part kills a direction v, the chord through c along v has sharp ends y, y₁ with Ty=Tc=Ty₁, so Tc is extreme. c is an inner point, so T is constant. If T is one-to-one, T(K) is a full body in K with its frontier in the frontier of K, so T(K)=K. ∎ By P(pair), U and U' are each constant or a symmetry (a⊗z extreme ⇒ z extreme).

## L2. P(beside) + b + c ⇒ NW
Suppose U≡s (U' is alike). Take a sharp x other than a, a'; p=e_a(x) lies strictly between 0 and 1. t=g(x⊗r) is extreme. The chance of "e_a yes and e_s no" after g(·⊗r) is linear in the cell state, ≥0, and 0 at a and a', so 0 at c, an inner point, so 0 on all of K. The same for "e_a no and e_s yes". So in t the recorder says yes with chance p. If its marginal were sharp, t would be a product (3), and the first chance would be p(1−p)≠0. So the recorder's marginal ρ isn't sharp. Now take a third cell: a⊗t (cell 1 in a; cells 2, 3 in t) is extreme: a is extreme, so every part of a mixture has cell 1 in a and is a⊗(state) by 3. The contact on cells 1, 2 gives a⊗s⊗ρ (local readings, LT). It is a mixture, since ρ is one. Contradiction. ∎

## L3. Two slices keep the partner whole [first half in Lean: partner_kept]
Let U, U' be symmetries of K. Then a limit P=P² of repetitions of g has the form Q⊗1, with Q: K→K linear, Q²=Q, Qa=a, Qa'=a'.
*Proof.* U and U' keep an invariant norm, so on the slices P is idempotent and one-to-one, so P(a⊗y)=a⊗y, P(a'⊗y)=a'⊗y. For sharp y the recorder marginals of P(x⊗y) and P(x'⊗y) add to 2y, so both are y (extreme). By 3, P(x⊗y)=Q_y(x)⊗y. For fixed x, y→P(x⊗y) is linear and gives every sharp y back. By T6 (mirrored) no reading of the cell depends on y, so Q_y=Q. P²=P gives Q²=Q. ∎
So if anything fades, it fades in the cell alone.

## Theorem A3
**Hypotheses.** Principle 1, LT, one-way g with b, NW, P(pair), P(limit). **Statement.** g maps the pair body one-to-one onto itself (e).
*Proof.* L1 and NW: U, U' are symmetries. L3: P=Q⊗1. P(limit): x⊗y extreme ⇒ Qx⊗y extreme ⇒ Qx sharp. By L1 Q is constant or a symmetry; Qa=a≠a'=Qa', so it is a symmetry; Q²=Q gives Q=1. So P=1 on products, and by LT everywhere. T1(iii): g is onto, and one-to-one. ∎
c, roundness, dimension, links and a second kept question aren't used here.

## Corollary (complete theorem)
**Hypotheses.** Principle 1; LT; regrouping of the frame; for every sharp question a one-way contact with b, c, principle 5 (one-way), P(beside), P(pair), P(limit). **Then** each contact is undoable, also when linked, and systems of n cells are exactly n complex quantum bits.
*Proof.* L2 gives NW; A3 gives e. f: T5(a), whose premise is LT for pair+R: ext_R is onto, its inverse is a limit of its repetitions and extends g^{-1}. So g is a `Contact` with b and c, and `three_conditions` (Lean, R3/Few) applies. ∎ (The step up to `three_conditions` is on paper.) Conversely quantum control satisfies all hypotheses, since a one-to-one onto map keeps extreme states extreme.

## Counterexample CX: P(pair), P(limit), b, c, 1, LT for one pair, but the recorder is wiped
Cell: unit ball, numbers X, Y, Z; a = +Z. Pair tables T[i,j], i,j∈{1,X,Y,Z}, T[1,1]=1. Let A = all tables
 1 + ZZ + q(Z1+1Z) + k₁XX+k₂XY+k₃YX+k₄YY with q²+k₁²+k₂²+k₃²+k₄² ≤ 1 (a five-dimensional ball).
Pair body: all mixtures of products and of A.
*Allowed.* For questions u, v of the two cells: 1+u_zv_z+q(u_z+v_z)+k(u,v) ≥ (1+u_zv_z) − sqrt((u_z+v_z)²+(1−u_z²)(1−v_z²)) = 0, because the root equals 1+u_zv_z. So all joint chances are ≥0 and conditional states are cell states.
*Contact.* g is linear with 11→11+ZZ, Z1→Z1+1Z, XX→XX, XY→XY, YX→YX, YY→YY, XZ→YX, YZ→−XX, and the other eight →0.
- g is the identity on A. A sharp product goes to a point with q=x_z and q²+|k|² = x_z²+(x_X²+x_Y²)(y_X²+y_Y²+y_Z²) = 1, the frontier of A.
- A consists of the pair states where e_a on both sides always agree, so it is a face, and its frontier points are extreme in the pair body. So P(pair) holds; g²=g, so P(limit) holds.
- b holds; g(a⊗y)=a⊗a, g(a'⊗y)=a'⊗a' for ALL y: perfect record, recorder wiped, rank 6 of 16. e fails. [check3.py, exact]
*Limits of this example.* One question, isolated pairs. As it stands it doesn't extend to linked cells: from two such pairs (1,2), (3,4), the contact on 1, 3 and answers +X on 2 and 3 leave cells 1, 4 in 1+Y₁Z₄+X₁X₄, which isn't in the pair body.
**Open:** whether P(pair) for every question, with principle 5, already gives NW.

## Which premise excludes what
- Measure-and-note world (only mixtures of products): P(pair) on products already excludes it. A perfect record with P makes g(x⊗r) extreme and not a product (L2), so P with b, c forces linked extreme states. Nothing about their existence has to be assumed.
- "Wipe the recorder, then copy coherently" (quantum: xy → the fixed isometry applied to x): P holds on all products, fails on linked extreme states of the pair. In CX it holds on these too.
- Forgotten handedness (M1): P fails (a⊗t→a⊗c), and LT fails.
