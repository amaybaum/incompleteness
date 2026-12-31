# Setting
Cell: accessible state (1,X,P), convex body. Pair: accessible states form a compact convex set Omega in the coordinates 1; x1,p1; x2,p2; the 2x2 correlations; and k further numbers. Laws act on accessible states, respect mixtures and keep normalisation. V1,V2 = the two (x,p) planes. e_a = sharp reading along unit vector a, probability (1+a.s)/2. J = quarter turn.

# Theorem 1 (uniqueness). Hypotheses
 H1 continuous local rotations of (x,p) are reversible laws on each cell (hence the body is a disc), and all e_a are readings; readings on the two cells can be made jointly; all products a⊗b of local states exist.
 H2 a pair state is fixed by the joint local statistics plus exactly ONE further real number (k=1).
 H3 there is at least one reversible pair law that is not a local rotation/reflection, exchange, or sign change of the further number, or a composition of them. (One single law, need not be continuous.) Laws can be composed, with each other and before readings.
Conclusion: up to scale and sign of the further number Y, Omega = density matrices of two real qubits (real symmetric 4x4), Y = sigma_y⊗sigma_y; the connected law group is U(2) (either cell) or SO(4) inside the real quantum group.
Not assumed: agreement properties of Y, flips, purity rules, continuity of the pair law, linear microscopic law, hidden values.

## Proof
(0) Y. The span of joint local statistics is invariant under the local rotations T2; by complete reducibility Y can be chosen to transform by itself; a connected compact group acts trivially on one number, so Y is rotation invariant. On products Y(a⊗b) is bi-affine and invariant, so constant; shift it to 0. Hence local statistics never determine Y.
(1) Group. G = closure of the group of all laws restricted to Omega: compact. Suppose g in G does not normalise T2; then T2 and gT2g^-1 generate a connected compact group larger than T2. If g normalises T2 it permutes the weights (±1,0),(0,±1),(±1,±1); lattice automorphisms keeping this set are flips and exchange. After composing with those and with rotations, g keeps local vectors a,b. A state whose local vectors are extreme has product correlations (e_-a⊗e_c = 0 and e_c⊗e_-b = 0). So g is the identity up to Y->±Y+const, excluded by H3. So Lie algebra g is larger than t2.
(2) First order. For Z in g and any t: E(exp(tZ)w)>=0 for product readings E and product states w. Where E(w)=0, i.e. e_-a⊗e_c or e_c⊗e_-b on a⊗b: E Z w=0 and E Z^2 w>=0. Products and product readings don't see Y, so the first condition concerns the 9x9 block. Its solution space has dimension 16 (exact rank mod a prime as upper bound, 16 explicit solutions) = {1,J,Bx,Bp}⊗{1,J,Bx,Bp}, where B_w: 1->w, v->(v.w)1. Normalisation leaves 7: J⊗1, 1⊗J, J⊗J, J⊗B_w, B_w⊗J.
(3) Weights. Split Z under Ad(T2); each part lies in g. Write its Y part as a functional r (block->Y) and a vector c (Y->block). G has an invariant inner product and an invariant state m=1+y0 Y (T2-invariance).
 - weight (0,0): real part of eigenvalues of gamma J⊗J is ±gamma (J⊗J squares to +1 on correlations): unbounded unless gamma=0; Y->Y and 1->Y vanish by boundedness and Zm=0.
 - weights (±1,±1): no block part; second order gives (a^T R b)(−a^T C c')>=0 for all signs, so R=0 or C=0; skewness then kills both.
 - weight (0,±1): Z = J⊗B_w + (r,c), r,c in V2. Z^2(a⊗b) = -a⊗(|w|^2 1+(w.b)w) + (r.b)c. Conditions:
     (i) e_-a⊗e_b': |w|^2+(w.b)(w.b')+(r.b)(c.b')>=0;  (ii) e_a'⊗e_-b, worst a'=a: (r.b)(c.b) <= -(|w|^2-(w.b)^2).
   With n=Jw/|w|, b=b'=n: (r.n)(c.n) = -|w|^2. Skewness: c=-kappa r, kappa>0. The form (r.b)(c.b)+|w|^2-(w.b)^2 on unit b is <=0 and 0 at n, so its mixed term vanishes: r.w=0. So r=rho Jw, c=-(1/rho)Jw, rho the same for all w (difference of two solutions with equal w has w=0, which forces r=c=0). This is exactly the generator eps⊗(w.sigma) of real quantum theory with Y rescaled by rho. If w≠0, Zm=0 gives y0=0.
 - weight (±1,0): same with rho'. J⊗B makes V1 and V1⊗V2 isometric, B⊗J makes V2 and V1⊗V2 isometric, so rho^2=|V2|/|Y|, rho'^2=|V1|/|Y| are equal: rho'=±rho. With the wrong sign the bracket of the two kinds has a non-zero block part of weight (±1,±1), impossible by the case above; with the right sign it vanishes (Lean wrong_sign, commute).
 So after Y->Y/rho, g is u(2) (one of two) or so(4), in the real quantum representation.
(4) States. U(2) and SO(4) are transitive on unit vectors of R^4. So the orbit of one product state is the set of all real pure states: Omega contains all real density matrices. The readings "law, then product reading" include every projector on a real vector, so all w in Omega have <psi|w|psi> >=0 for real psi: Omega is contained in them. QED

# Corollary 2 (dichotomy). Disc cells, H1: with k=0 (local tomography) every reversible pair law is local or an exchange. Proof: (3) with r=c=0 forces w=0, and step (1). QED (Known for discs in the local-tomography literature.)

# Theorem 3 (CHSH)
(a) Disc cells with readings e_a, ANY pair state non-negative on product readings: |CHSH|<=2 sqrt2. Correlation E(a,b)=a.Tb with |a.Tb|<=1 for unit vectors (add the probabilities of e_a⊗e_b and e_-a⊗e_-b, and of e_a⊗e_-b and e_-a⊗e_b: 1±a.Tb>=0). CHSH = a.T(b+b')+a'.T(b-b') <= |b+b'|+|b-b'| <= 2 sqrt2. Two-valued readings of a disc are mixtures of e_a and constants. QED
(b) Under H1-H3 the value 2 sqrt2 is reached: Omega contains the real state with XX=PP=1. So CHSH>2 is forced and sharp.
(c) Without the reversible law nothing is forced: mixtures of products (any Y=0) have CHSH<=2.

# Proposition 4 (where the classical toy leaves the road)
Toy: cells {(x,p)}, Y=y1y2, y=xp. A local quarter turn x->p,p->-x sends y->-y, Y->-Y. By (0) continuous rotations force Y to be invariant under it. So hidden values y=xp are incompatible with H1; conversely the toy satisfies H2, H3, is Bell-local and has 10 pair coordinates. Same point as signs: in real quantum theory XX=PP=1 implies Y=-1 but XP=PX=1 implies Y=+1 (rotate cell 2 by a quarter turn: XP=1, PX=-1, Y=-1; then flip p1, which reverses PX and Y); in the toy both have Y=+1.
QED

# Proposition 5 (k=1 is needed)
Cells = real qubits, pair = all complex density matrices of two qubits, with sigma_y readable only jointly. H1 and H3 hold (complex laws included), k=15-8=7. So "readable agreement" plus rotations plus interaction does not single out real theory unless further pair numbers are limited to one.

# Proposition 6 (third system)
Inside real theory take a further cell R. Readings x_i, p_i, Y_iR = y_i y_R generate, for all cells i, the real matrices commuting with eps_R = i sigma_y of R; this algebra is the complex matrix algebra with i = eps_R. Hence if every cell's relation is compared with ONE common R, and only laws commuting with eps_R are used, then relative to R each cell has a third reading, its body is the ball, Y_ij = Y_iR Y_jR, and pair states are fixed by local statistics: complex quantum theory. (x_i p_i Y_iR = ± eps_R.) State dictionary: rho -> (1/2)[[Re,-Im],[Im,Re]].
So the needed physical statement is: "there is a common reference R to which the hidden relation of every cell can be compared, and which no law or reading used disturbs". Real theory permits it but does not enforce it.
