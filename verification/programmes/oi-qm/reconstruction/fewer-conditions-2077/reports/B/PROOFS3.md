Setting of R7/R8. Cell body K = ball in R^d by R7. H = numbers of a pair that no joint local reading shows, 0 on products.
Premises used: (Q). (Rec) for linked cells: partner in w leaves the whole pair as it is; partner in r or r' records; contacts linear; r+r'=w+w'. A contact on one cell doesn't change the statistics of the other cell. A pair selected by partner results is a pair state. **C1p**: both cells certain => product (weaker than CU: CU => C1p). **N1**: a sequence of half turns that does nothing to a free cell does nothing to a linked one. Not used: CU, reversibility, continuity, local tomography, strong symmetry, C2p.

# T1. Theorem
Let S_a, S'_b be the half turns of cells 1, 2 (partner in w'), acting on H. Then
 (1) (1+S'_b)(1+S_a)=0 on H for all a,b.
 (2) I := span of all (1+S_a)H. On I every S'_b=-1, on H/I every S_a=-1. So a hidden number feels the proper turns (even products) of at most one of the two cells.
 (3) d odd + N1: H=0. **Pairs are fixed by joint local readings.**
 (4) any d, turn group compact, turns = even products: C*half => C*.
Proof. S_a maps H to H (visible part of S_a h is the visible action on 0; products go to products, and these span M). (1): as in R8, S_a=2D_a-1 on the whole pair, D_a=(E_r+E_r')/2. After recording a on cell 1 and b on cell 2 with two fresh partners and reading these, both cells are certain (the second contact doesn't change cell 1's statistics), so each selected state is a product: H=0. Summing: D'_b D_a H=0. (2): (1+S'_b)I=0. I is invariant: S_c(1+S_a)x=(1+S_c)(1+S_a)x-(1+S_a)x. (3): take d perpendicular questions. The product of their half turns is +1 on every axis of a free cell, so 1 on H by N1. On I the product for cell 2 is (-1)^d=-1: I=0. Then S_a=-1 on H, the product for cell 1 is -1: H=0. (4): types are (l,0) or (0,m); C*half leaves (0,0). QED
Lean B3.lean `no_hidden`: step (1) => (3) for any number of further numbers and any odd lists. Hypotheses there: (1) and N1.

# T2. What the worlds do
**Quaternionic pair, qubit cells.** Natural record of a: rho -> P rho P + P'rho P', S_a = conjugation by sigma_a. Linked cells have a full, reversible (Rec) contact: P_a x 1 + P_-a x X on H^8, with w,w',r,r' in the real x,z disc of the partner (the matrix product with real partner states is unambiguous). Exact: (1) holds on all 12 numbers; S_a isn't -1 on all, so CU fails; S_xS_yS_z=-1 on all 12, so **N1 is exactly what it violates**. (S_xS_yS_z is conjugation by i.) So CU doesn't follow from Rec+C1p+C2p+reversibility+repetition. With a partner that is a full ball and Bell states between 1 and 3 the pair falls already by D's E1.
**Complex pair in discs, d=2.** Real contacts P x 1+P' x X, shared unit, any number of cells: Rec, C1p, C2p, N1, repeated records all hold. |0>(|0>+i|1>): cell 1 sharp, hidden y2≠0: CU fails. So at d=2 CU can't be derived from these.
**d=5, SO(16).** The covert laws are scalars, so even products of half turns act as the ordinary turns; its 100 numbers have type (skew,skew), both non-trivial: contradicts (2). So no (Rec) contact can keep its pair bodies: with the natural record, g1g2h1h2 survives records of g3 and h3, giving two sharp cells and a hidden number (state outside the body).
**Private sign s.** Numbers s·1 are fixed by half turns that don't touch s: contradicts (1). Two sharp cells with s partly known are possible: C1p fails.

# T3. HALF chooses odd
HALF: the half turn S_a is some procedure T on a free cell (affine K->K, memoryless) done twice.
**On a ball: HALF <=> d odd.** T^2=S_a is onto K, T(K) in K, so K=T(T(K)) is contained in T(K): T is onto, an automorphism fixing the centre, T in O(d). S_a has eigenvalues +1 once, -1 d-1 times; det S_a = det(T)^2=1, so d-1 is even. Conversely d-1 even: quarter turns in (d-1)/2 planes. QED
No reversibility or continuity in the premise. A helper doesn't get round it, as long as both halves are the same procedure with fresh helpers.
**GRAD**: a reversible record contact of the pair can be built up from "nothing" by reversible laws of the pair. Real pair: impossible. g orthogonal 4x4. Off: g(x⊗w)=x⊗w1 for all x (up to a common sign). Then g(x⊗w')=Lx⊗w1', w1' perpendicular to w1, L the half turn on the disc, a reflection. det g=det(L)=-1. Laws connected to the identity have det +1. Complex pair: possible (connected group). But with a third real bit as bystander det(g⊗1)=+1, and pair laws generate SO(8): GRAD can be evaded, HALF can't.
