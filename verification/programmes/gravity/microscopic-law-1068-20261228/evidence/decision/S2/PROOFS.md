# S2: proofs

**Setting.** Basic rule x_{t+1} = S x_t - x_{t-1} mod q on Z^d, d >= 2, q >= 2, even count, all ticks t in Z. R = Z/q.
Spacetime points are (t,n) in Z^{d+1}. Monomial tau^t z^n stands for the linear functional "value x_t(n)".
p = tau + 1/tau - sum_i (z_i + 1/z_i), A = R[z^±], M = R[tau^±, z^±]/(p).

**0.1 Dictionary.** M is free over A with basis 1, 1/tau. So a finite relation sum c_{t,n} x_t(n) = 0 holds in every run iff sum c_{t,n} tau^t z^n lies in (p). For U in Z^{d+1} let L_U in M be the span of its monomials.
Families of values on sets U_1..U_r are *independent* iff the sum L_{U_1}+...+L_{U_r} is direct. (Finite subfamilies suffice. The joint value is a homomorphic image of the uniform starting values, hence uniform on a subgroup H of the product of the single images H_j. Independence means H = product of the H_j. By duality a proper H means characters, one per U_j, not all trivial on H_j, with trivial product. That is a relation f_1+...+f_r in (p), f_j supported in U_j, not all f_j in (p).)

**0.2 Newton polytopes.** For G != 0 and a direction u with a strictly largest |u_j|, unique vertex v of supp G for u: the coefficient of pG at v + sgn(u_j)e_j is ± G(v) != 0. Hence conv(supp G) + O is contained in conv(supp pG), O = conv(±e_j). Only units ±1 at the vertices of O are used, so any q is allowed.

---
# Theorem A (two extended detectors)

> Let i != k be two of the d+1 spacetime axes (tick axis included), d >= 2, q >= 2. Let U, U' be sets of spacetime points, arbitrary (also infinite) in the other d-1 axes, whose projections to the (i,k)-plane lie in squares of W x W points. Let the offset m of the squares satisfy max(|m_i|,|m_k|) >= 6W. Then the values on U and the values on U' are independent.

**Special cases.** (a) i,k both spatial: the *complete records for all ticks* of two regions of width W at distance >= 6W are independent. Regions needn't be convex. (b) i = tick axis: the contents (two slices, W >= 2) of two *slabs* of thickness W, infinitely wide in the other axes, are independent if max(T,|shift|) >= 6W. (c) For d = 1 there is no remaining axis; the theorem fails there, as it must.

**Proof.** *Set-up.* Let R'' be the Laurent ring over R in the other d-1 >= 1 variables. Up to sign p = e(a+1/a) + e'(b+1/b) + g, with a,b the variables of the two axes, e,e' = ±1, and g = ± sums of (y+1/y) over the remaining variables. In lexicographic order g has leading coefficient ±1. So g and its powers aren't zero divisors in R'', and multiply non-zero elements to non-zero ones. This is where d >= 2 enters.
By symmetry (exchange, reflection) U projects into [0,W-1]^2 and U' into m+[0,W-1]^2 with m_1 = max|m_j| >= 6W, 0 <= m_2 <= m_1. Put s = m_2/m_1 in [0,1].
Suppose a relation f = f_U + f_{U'} = pG with G != 0. Write G_a for the layer of G at first coordinate a, a finitely supported function of the second coordinate with values in R''. For W <= a <= m_1 - 1 there is no source, so
(1) e G_{a+1} + e G_{a-1} + (e'(b+1/b) + g) G_a = 0.

*Step 1: splitting.* If two neighbouring layers a, a+1 with W-1 <= a < m_1 vanish, then all layers from W-1 to m_1 vanish by (1), G = G_- + G_+ with G_- left and G_+ right of the gap, and f_U = pG_-, f_{U'} = pG_+. Then both are zero in M, and the relation is trivial. So assume that no two neighbouring layers among W-1..m_1 vanish.

*Step 2: narrow band.* By 0.2 conv(supp G)+O lies in conv(supp f) in the plane. A point of the latter is l*m + w with 0<=l<=1, w in [0,W-1]^2. So y = x_2 - s x_1 = w_2 - s w_1. Hence on G the values of y lie in an interval of length at most (1+s)(W-1) - 2. (If this is negative, G = 0.)

*Step 3: fronts.* The lemma of the packet (section 2.1), with the first coordinate as time, applies to (1) for W <= a <= m_1-1, since the coefficient of the forward neighbour is a unit. For the lower edge min x_2: once it is attained on the later layer of a pair, it falls by 1 per layer from there on. As long as it is attained on the earlier layer, it rises by 1 per layer up to there. Falling changes y by -(1+s) per layer, so by step 2 it lasts at most W-2 layers. Hence the lower edge of G_a rises by exactly 1 per layer on W-1 <= a <= m_1-W. In the same way the upper edge falls for at most W-2 layers, and rises by exactly 1 per layer on 2W-1 <= a <= m_1. On I = [2W-1, m_1-W], with m_1-3W+2 >= 3W+2 layers, both edges move exactly along the diagonal: the top is Y+a, the bottom Y-k_0+a, with k_0 <= 2(W-1)-2 = 2W-4.

*Step 4: a diagonal strip can't last.* On I put K_a(k) = (-ee')^a G_a(Y+a-k), zero for k<0 and for k>k_0; K_a(0) != 0. Equation (1) at x_2 = Y+a+1-k gives, with D K_a = K_{a+1}-K_a,
(2) D K(k)_a = D K(k-2)_{a-1} + n g K_a(k-1), n = ±1.
For k=0: K_a(0) = h is constant, h != 0. Claim: D^k K(k)_a = (n g)^k h for all a >= min I + floor(k/2) with a+k in I. Induction: D^k K(k)_a = D^k K(k-2)_{a-1} + n g D^{k-1}K(k-1)_a, and D^k K(k-2) = D^2(constant) = 0. For k = k_0+1 <= 2W-3 this needs k+1+floor(k/2) <= 3W-4 layers, which exist. But K(k_0+1) = 0 on I, while (n g)^{k_0+1} h != 0. Contradiction. QED

**Remarks.** 6W isn't sharp. Exact ranks (section Calculations) give 2W-2 as the last dependent offset for records in d=2, W=2..6.

---
# Theorem B (an observer who keeps recording)

> Let B, D be finite, each inside a box of width W (all axes), at any distance from each other. The record of B for all ticks <= t and the record of D for all ticks >= t+14W are independent.

**Proof.** If the offset of the boxes is >= 6W along some axis, apply Theorem A(a). Otherwise B and D lie in one box V with at most 7W-1 layers. V is lattice-convex. By SM 4.1.2 (no return into a convex region) the contents X_s of V form a Markov chain, and X_s, X_{s'} are independent for |s-s'| >= 2(7W-1). In a Markov chain X_t independent of X_{t'} implies that (X_s)_{s<=t} and (X_s)_{s>=t'} are independent. B and D read functions of these. QED

**Corollary B1 (waves).** Let H, H' be bounded complex functions, mean zero, of the record of a box of width W during l ticks. C(n,s) = <conj(H) H'_{n}∘F^s> is zero for |n|_inf >= 6W at every s, and for every n if |s| >= 14W + l. So C^(k,s) = sum_n C(n,s) e^{-ikn} is zero for |s| >= 14W+l, for every k. The same for sums over places with arbitrary weights. By Theorem A(b) it also holds (single moments, |s| >= 6W) for functions of whole slabs of thickness W, i.e. for flat plane-wave detectors.
In words: with two readings, a signal over T ticks needs a detector thicker than about T/6 along *every* axis. If T is to grow like wavelength^3.5, so must the detector.

**Corollary B2 (islands dissolve; no memory).** At tick 0 let the content of a box V of width N have an *arbitrary* law, and let everything outside be even and independent of it. Then for 2T >= 3N the content of any box of width N at tick T is exactly uniform and independent of the content of V at tick 0. For a slab of thickness N the same holds for T >= 6N.
*Proof.* In the even count the content c of V at 0 and the later content c' are independent (packet Theorem 1; Theorem A(b)). So given c = any value, c' is uniform. The new law is a mixture of these conditional laws. QED

---
# Theorem C (r readings): structure of all dependences

Boxes: beta_j = (t_j,n_j) + [two ticks] x [0,W)^d, j=1..r; g_j = tau^{t_j} z^{n_j}. The collection is *dependent* if the contents aren't jointly independent, *minimally dependent* if every proper subcollection is independent.

**C0. Domain.** For q = l prime, Q = M is a domain. A is a unique factorisation domain. If tau^2 - S tau + 1 were reducible over Frac(A), a root would lie in A and be a unit c z^n, so S = c z^n + c^{-1}z^{-n}. But S has 2d >= 4 distinct monomials, also for l = 2. So the polynomial is irreducible, A[tau]/(tau^2-S tau+1) embeds in the field K = Frac(A)[tau]/(...), of characteristic l. The monomials tau^t z^n form a group G isomorphic to Z^{d+1} in K* (tau^t z^n = 1 would put a binomial into (p), contradicting 0.2).

**C1. Composite q reduces exactly to primes.** *A collection is independent mod q iff it is independent mod l for every prime l | q.*
Proof. By the Chinese remainder theorem let q = l^k. If sum a_j g_j = 0 over Z/l^k with not all a_j zero in M (their coefficients taken in the basis below), let l^i be the largest power dividing all of them, a_j = l^i a'_j. M is free over Z/l^k, so sum a'_j g_j = 0 mod l^{k-i}, hence mod l, and some a'_j != 0 mod l. Conversely multiply a relation mod l by l^{k-1}. QED
(The two-slice content of one box involves only 1/tau and 1 times distinct z^n, which are independent over Z/q. So a_j != 0 in M iff a_j has a non-zero coefficient.)

**C2. Theorem.** *Fix r >= 2, W, and a prime l. There are a finite set Lambda of rational vectors in Q^{(r-1)(d+1)} such that for every non-degenerate relation sum a_j g_j = 0 mod l between r boxes (all a_j != 0, no vanishing proper subsum), in particular for every minimally dependent collection,*
(g_1/g_r,...,g_{r-1}/g_r) = lambda_0 + l^{kappa_1} lambda_1 + ... + l^{kappa_h} lambda_h, h <= r-2, kappa_i >= 0, lambda_i in Lambda (written with exponent vectors).
Proof. (A minimally dependent collection has such a relation by C1, since a vanishing proper subsum would make a proper subcollection dependent.) The a_j come from a finite set (F_l-polynomials supported in one box). For each choice of (a_j) apply Derksen-Masser [DM1, Theorem 3], with n = r-1: the non-degenerate projective solutions over G lie in finitely many sets {pi_0 phi^{l1}(pi_1)...phi^{lh}(pi_h)}, h <= n-1 = r-2, pi_i over the radical of G, phi = Frobenius to a power of l. Take exponent vectors. QED
r=2: finitely many offsets (agrees with Theorem 1 of the packet and Theorem A). r=3: offsets lambda_0 + l^kappa lambda_1: finitely many rays, and on each ray only times that grow geometrically.

*Independent second route for a weaker form* (no citation; h bounded by some M(r) instead of r-2). z_1..z_d is an l-basis of K (tau is separable over F_l(z): the discriminant S^2-4 is non-zero, and for l=2 the derivative S is). (i) G ∩ K^l = G^l: from tau^m z^n in K^l, taking d log, m(z_i-1/z_i) = -n_i(tau-1/tau) for all i. In the basis 1,tau this forces n_i=0, m=0 (for l=2 use tau+1/tau = S and d>=2). (ii) With tau^l = U tau - V', U = (tau-1/tau)^{l-1} in A non-zero, U^l a = sum_e z^e b_e^l, 0<=e_i<l, b_e in A+A tau, degree of b_e <= deg(a)/l + const. (iii) Given a non-degenerate relation, write g_j = h_j g'_j^l, h_j exponents in [0,l). Then sum_j b_{je} g'_j = 0 for each e, (b_{je}) from a_j h_j. If the matrix b has rank 1, b_{je} = beta_j k_e, and we get a non-degenerate relation sum beta_j g'_j = 0 with coefficients in a fixed finite set; by (i) the h_j/h_r are determined by (a_j). So iteration follows an eventually periodic path in a finite set, and k such steps give n = alpha + l^k (n' + beta) with alpha, beta from a finite set of rational vectors. Stop when |n'| <= 2 (finite set) or when the rank is >= 2. (iv) If the rank is >= 2, the relations among the g'_j are spanned by relations of minimal support, all of size < r, with coefficients (minors) from a finite set. Split them into non-degenerate pieces. The pieces connect all r indices, since otherwise a proper subset I would satisfy sum_{I} a_j g_j = 0. Induction on r along a connecting path gives the form. QED

**C2'. Linked boxes, q = l prime.** Join two boxes if they occur together in a non-degenerate relation. Every relation splits into non-degenerate ones, so the joint law of the r contents is the product over the connected components. So if i and j can't be separated in this way ("linked"), their displacement is a sum of at most r-1 displacements of the form C2, hence again of this form with finitely many vectors and at most (r-1)(r-2)+1 terms.

**C3. Corollary (rarity).** *For fixed r, W, q the number of minimally dependent collections of r boxes, up to common translation, with all offsets <= X is at most C (log X)^{r-2}* (for C2 with h <= r-2; the second route gives C(log X)^{M}). Outside these collections and their supersets the r contents are jointly independent, for every q. For prime q the lags T <= X at which two of r boxes can be linked at all number at most C(log X)^{M(r)}. So they have density zero.
Proof. It suffices that each value v = sum l^{kappa_i} lambda_i is a sum over a subcollection with all kappa_i <= log_l|v| + C. If not, there are values v^(nu), with subcollections from which no part with sum zero can be dropped, and largest kappa minus log_l|v^(nu)| -> infinity. Pass to a subsequence with fixed lambdas where the differences kappa_1 - kappa_i are constant (i in J) or tend to infinity. Let c = sum_J l^{kappa_i-kappa_1} lambda_i. If c != 0, |v| >= |c| l^{kappa_1}/2 eventually, contradiction. If c = 0, J can be dropped, contradiction. QED

**C4. Corollary (no isotropic front).** *Let Theta be the set of limit directions of displacements (n_i-n_j, t_i-t_j), unbounded, of two boxes in minimally dependent collections of r boxes of width W (r, W, q fixed; for prime q also of two linked boxes in the sense of C2'). Theta is closed and countable. So for d >= 2 and any c > 0 there isn't even a dense set of directions theta in S^{d-1} with (c theta,1)/|.| in Theta.*
Proof. The displacement is a linear image, of the same form. Take a sequence with displacement -> infinity and argue as in C3: after dropping parts that cancel exactly, the limit direction is c/|c| with c = sum_i l^{-m_i} lambda'_i, a finite sum with m_i in N and lambda'_i in a finite set. There are countably many. (Composite q: one prime at a time, by C1.) Closed by the diagonal argument. A closed set with a dense set of directions on the sphere {c theta} contains the whole sphere, uncountable for d>=2. QED

*Limit of C4.* For q with two different prime factors, boxes can be linked by a chain that uses different primes. Then l^kappa / l'^kappa' takes a dense set of values, and limit directions could fill arcs. C3 (density zero) still excludes a lasting wave, C4 isn't claimed for such chains. For prime powers, chains of non-minimal collections aren't treated either.

**C5. Existence.** For l | q and P = l^m: (q/l) * [x_{t+P}(n)+x_{t-P}(n) - sum_i (x_t(n+Pe_i)+x_t(n-Pe_i))] = 0 mod q. So 2d+2 single cells at three moments are dependent, for composite q through the values mod l. The complete records of the 2d+1 single cells 0, ±Pe_i are dependent as well. So Theorem A doesn't extend to 2d+1 observers.

**Open.** (1) Is there a minimally dependent collection of fewer than 2d+2 boxes with all mutual distances arbitrarily large? For single cells the note below gives r >= 2d+2. For boxes it is a conjecture, tested only for r=3 (calculation 2). (2) Networks of three or more observers with unlimited recording: coefficients then have unbounded degree in tau, and C2 doesn't apply. (3) The set Lambda can depend on W and r without a useful bound.
*Note to (1): every non-zero multiple f = pG has at least 2d+2 terms.* The sphere of directions is divided into 2d+2 cones, by the sign and the axis of the largest |u_j|. Each interior direction in general position has a unique vertex of f. Suppose one vertex w belongs to directions in the interior of two different cones. The set of directions with unique vertex w is open and convex, so it contains a point in general position on a wall between two cones. There the face of p has two terms. The face of f is the product of the faces of p and G. The outermost terms of such a product (along the wall edge) don't cancel, so the face of f has at least two terms, a contradiction. So the cones have 2d+2 different vertices. With C5 the number 2d+2 is exact. QED

---
# 3. Admissible collective quantities

**Definition (fixed before the search, no wave mentioned).** Fix W, l, r first; they may not depend on distance, time or wavelength. A *reading* is a function H of the record of a box of width W during l ticks; the same H is used at every place and tick. An *admissible collective quantity* is a sum over r'-tuples of boxes, with arbitrary weights (these may depend on places, so plane-wave sums are allowed), of products of readings. A test for a wave uses at most r readings in all. (l can be absorbed: a box of l ticks has a relation set of the same finite kind, so C2-C4 hold with finitely many more coefficients. *Shows a wave*: for a dense set of directions theta there are boxes, linked as in C2-C4, whose displacement/time tends to c theta, one c for all; and it does so at a set of lags of positive density.)

**Result.** By B1 (two readings; every q) and C3 (r readings; every q for minimally dependent collections, prime q for all linked ones) no admissible quantity shows a wave that lasts. By C4 even the rare exceptional signals don't have one speed in all directions. With r = 2 even l = infinity is allowed (Theorem A, B) and thickness W along one axis suffices.
(Proof for l > 1: a_j then is an element of M spanned by the finitely many monomials of the reading window; there are finitely many, and DM1 applies to each choice. C1 also holds for such windows U = box x interval: if f is supported in U and f = pG mod l, then by 0.2 G mod l can be lifted with p*G~ supported in U, so f - pG~ = l f' with f' supported in U. Hence a_j = l^i a'_j can be chosen with a'_j in L_{U_j}.)

**Why a restriction is needed.** Let i be the map from residues to the representatives 0..q-1 minus their mean, and W the wave rule on real pairs. Define Phi_t(x) = W^t( i( F^{-t} x ) ). Along every run x_t = F^t x_0, Phi_t(x_t) = W^t i(x_0): an exact solution of the wave rule, with waves with cos omega = (1/d) sum cos k_i and one speed for long waves. But W could be replaced by any other dynamics. The wave sits in the definition of Phi: it computes the start backwards, from a region that grows by one cell per tick on each side, needs to know t, and then calculates the wave itself. So a wave seen this way says nothing about the rule. Admissibility excludes it since W is fixed.

---
# 4. Reading by a device of cells

**Definitions.** Device box V, target region T_0 disjoint from V, environment E = rest. Prepared state v at tick 0, target a, environment e. The device *reads* f(a) at tick t if some decoder of the content of V at tick t gives f(a), for all a and all e allowed.

**R1 (no choice, no nonlinear reading).** V_t = L_V v + L_a a + L_e e with fixed linear maps. For known e, the information on a is exactly a modulo ker L_a. It is the same for every preparation v. So f is readable iff f is constant on the cosets of ker L_a. If a non-constant f (such as "is the value zero?" or a square) is read, then a linear quantity on which f depends is given away as well. Device states can't switch, trigger or gate what is read.
**R2 (unprepared surroundings).** With e free and unknown, V_t determines exactly the linear image L_a a modulo the image of L_e. In the even count for e nothing beyond that is available either (V_t is uniform on a coset).
**R3 (short reading is possible).** d=2, V = 3x3 box, a = value x_0(2,0) next to it. x_1(1,0) + x_{-1}(1,0) - (three inner neighbours at tick 0) = x_0(2,0). All terms on the left are in the content of V at tick 1, except x_{-1}(1,0), known from the preparation. So a prepared device reads its neighbour after one tick, for any surroundings.
**R4 (no lasting record).** Let V and T_0 lie in a box of width N, E outside it even. By B2, for 2t >= 3N the content of V (indeed of the whole box) is uniform and independent of a and v, for every preparation. So the reading and the device's own state are gone after 1.5 N ticks. By B2 with slabs this holds for t >= 6N even if the prepared body is thin along one axis only.
**R5 (copying)** against a completely unprepared world is excluded by SM 4.1.2 (`no_copy_unready`); cited, not reproved.
So an observer made of cells in an even world lives at most about as long as an influence needs to cross it. Theorem B grants the observer an outside notebook; a real one is weaker.

---
# Calculations (exact ranks mod q, d=2; sheets 1-3, sealed; 15 s in all)
1. Full records of two boxes, all offsets 0<=m2<=m1<=2W+1: last dependent offset 2W-2 for q=2, W=2..6 and q=3, W=2,3. Unchanged for a longer window (W=2,3,4). Never at 12 = 6W for W=2. Controls: d=1 dependent at all distances (4,8,12); five single-cell records at ±P dependent for q=2, P=2,4 and q=3, P=3, independent for q=2, P=3 and q=3, P=2,4.
2. Three boxes 2x2, q=2, offsets up to 4 and up to 6: relations with minimal pair separation 2: 37 characters in both; none at separation >= 3. A control with random forms shows only overlapping boxes.
3. Slabs: last dependent T = 2 (W=2, length 6,12,24) and 3 (W=3, length 6,14); independent of the length. q=3, W=2: 2. With the sideways coupling removed: dependent at every T tested (4,8,12).
