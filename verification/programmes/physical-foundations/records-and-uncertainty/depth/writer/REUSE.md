# A device can pass every single-use test and fail after one reuse

Extension developed in opposition. The exclusion reviewer proposed the sharp two-use example and its linear test. The coordinator generalized the test to arbitrary permutations. The stock and exclusion reviewers then checked the general statement, and the device reviewer independently attacked the concrete example. See the opposition folder and correction record for exposures. This is an analytical result with formal and computational components.

Use exactly the H,C laboratory of CONTACTS.md and the fair start law. In each trial, count every invocation of an added permutation F on s sites, including invocations in any preparation of the apparatus. The rest of the allowed word consists of H and C, including their compositions and routing. A hit means that at least one full site value can be inferred with certainty from separate readable exterior records on a positive branch. A judge may examine all those records. No universal controlled implementation of arbitrary scoring is assumed.

## The one-use test

Write Q for the local parity on the indicated wires. Compute the bit

$$
\delta(x,y)=Q(F(x)+F(y))+Q(x+y).
$$

One invocation suffices for a hit **if and only if** the relation $\delta(x,y)=0$ is not transitive. Reflexivity and symmetry are automatic. When it is transitive, every target of size k still has exactly $2^k$ equally likely contents conditional on each supported full exterior q, for any fixed word with at most one use. Less evidence, mixing or admissible adaptive leaves retain the point ceiling. The conditional support need not be affine in this general case.

**Proof of attack.** Use s equal pairs and apply F to one bank. For rows $g_x=(x,F(x))$, $Q(g_x+g_y)=\delta(x,y)$. Nontransitivity supplies x,y with $\delta(x,y)=0$ and z with $\delta(x,z)\ne\delta(y,z)$. Thus $d=g_x+g_y$ has zero Q, and $B(d,g_x+g_z)=1$. This is the collision of CONTACTS §4 without doubling. At most 2s active carriers and probability at least $2^{-2s}$ suffice.

**Proof of protection.** Before the invocation every two rows differ by a zero-charge vector. Since Q adds across disjoint sites and the other sites stay unchanged during F, the final charge of any difference is exactly the defect on the two inputs to F. Later H,C preserve it. On the $2^n$ distinct equiprobable final rows, zero charge of a difference therefore defines an equivalence relation, including when some local inputs repeat. If rows X,Y are equivalent, then for every row Z the two bits $Q(X+Z),Q(Y+Z)$ coincide. Polarization gives $B(X+Y,X+Z)=0$. Hence every singular difference annihilates all differences.

Let A be the span of differences of q profiles and let its dimension be r. There are at most $2^r$ q profiles. Within a profile all differences are pure p, singular, and therefore in the dot-product annihilator $A^\perp$. There are at most $2^{n-r}$ rows per profile. Their product is exactly the row count. Both bounds saturate. Thus q is uniform on one translate of A, and at each such q, p is uniform on some translate of $A^\perp$.

Let exterior projection of A have rank $r_E$. For each fixed exterior q, there are $2^{r-r_E}$ equally likely target q values. With the full q known, the projection of $A^\perp$ onto the k target p positions has dimension $(n-r)-(n-k-r_E)=k-r+r_E$, by taking the kernel on the exterior alone. Thus the complete target has exactly $2^k$ equiprobable alternatives. This also proves why the restriction is robust under any finite supply of auxiliary pairs and permitted evidence.

Together with CONTACTS §4 this gives three mutually exclusive regimes. An affine B-preserving permutation never exposes a site. Any other permutation with a transitive zero-defect relation needs exactly two calls. A nontransitive relation needs one. The cost counts uses of F, irrespective of the price of synthesizing a large apparatus or finding the revealing word.

## A two-site example with unconditional preparation

Write $q=(a,b),p=(u,v)$. Add the involution

$$
F(q,p)=(q,p+(a+b,b)).
$$

Its defect on pairs is the Boolean OR of the two differences of q. The zero relation is equality of visible profiles. On every single invocation even an enlarged apparatus faces the full uncertainty bound. But on two blank sites execute, **from left to right**,

$$
H_1,\ F,\ H_2,\ C_{2\to1},\ F,\ H_1,\ C_{1\to2}.
$$

For every u,v the result is $((0,0),(v,u+v))$. There is no selection, no nonlinear decoder and no branch that fails. The second site carries *all* displaced information. F pays for this by moving outside the reciprocal symmetry. The identity and the OR test are checked in Sharp.lean. This is a strong counterexample to evaluating reliable preparation from devices tested only in isolation.

The same test detects a nonlinear three-site example. Keep q and add to p the vector

$$
(a+b+c+bc,\ b+c+ac,\ c+ab).
$$

The defect is the OR of the three q differences, checked in Sharp.lean for all pairs of profiles. The operation is an involution. With c initialized at zero and the third site otherwise left alone, the previous word again works on the first two. The three-site example is an extension of the pair-contact class. Neither example demands a fundamental conservation law.

One-use protection depends on which *other* contacts are simultaneously allowed. An extra affine symplectic contact can preserve the arbitrary-words half bound by itself while failing to preserve Q on directions. The one-use reduction above assumes the other gates preserve Q on differences. All gates used in the displayed attacks act on ordered wires in the same material. Nothing here tests or predicts distant signalling.
