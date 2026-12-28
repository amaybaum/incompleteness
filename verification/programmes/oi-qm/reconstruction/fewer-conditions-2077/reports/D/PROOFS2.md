Notation as in PROOFS.md and B. e = real skew 2x2 matrix, X, Z real; F = R, C, H. Visible = fixed by joint local readings. IC includes: readings F×e on (pair)×(cell) are linear in F, for every pair reading F, also after pair laws.

# E1. d=3: a law that turns over both balls can't have a third cell
Hypotheses. d=3; IC; C1p for the pair 12; pairs 12, 13 overlap and their laws may be used one after the other on the same states; pair 13 has a law h taking a product to the state with the visible numbers of a Bell state, and the inverse reading (complex or quaternionic pair, either orientation); all product readings >=0 after laws.
Claim. Pair 12 has no law g with g(a×b)=(R a)×(R'b) on products, where R is improper (det R=-1), R' any orthogonal map.
Proof. s=Bell(13)×b. For every result e3 on s cell 1 is certain in some a', cell 2 in b. This conditional state has only non-negative readings, so it is a pair state, and by C1p it is a'×b. So all numbers of s that readings (e1e2)g×e3 use are known, and gs has the visible numbers of (R on 1)Bell(13) × R'b. An improper R turns the Bell state's correlation matrix (det -1) into one with det +1, i.e. a rotation of the matrix +1 (proper turns are laws). For xx=yy=zz=+1 the singlet reading is (1-3)/4=-1/2. The singlet reading on 13 times e_{R'b} is linear in the visible numbers. So a probability is -1/2. QED
**Quaternionic pair.** Sp(4) contains e^{jt}·1. At t=pi/2 it maps each complex matrix A to jAj^-1 = conj(A): x,z unchanged, y -> -y on both cells, R=R'=diag(1,1,-1). Excluded, also if only one of the three pairs is quaternionic. Half way the numbers y1, y2 sit in hidden places (check4.py A).
Remarks. (i) The law is harmless on the pair alone: joint inversion of both balls keeps the two-qubit body (antiunitary). It is only the third cell that forbids it. The proof doesn't use connectedness, so it also excludes antiunitary laws of a complex pair, and the mirrored exchange of D4a.
(ii) What is used of the pair is only its action on products and C1p. Strong symmetry isn't used.
**Corollary.** Theorem J's premises (strong symmetry, balls, C2p, products, joint readings) with d=3, for every pair, plus IC and overlapping laws: pairs are complex. Local tomography isn't a premise but a result; by D4 the n-cell theory of pair laws is exactly n quantum bits (one orientation).

# E2. d=2: complex and quaternionic pairs do have third cells, for any number of cells
World Q(F). Visible letters 1,X,Z (disc), e unseen.
(a) Shared unit: n cells = Herm(2^n,F). r12×c3 = Kronecker product with the real matrix c3. This is well defined because c3 has no skew part. Pair law g -> g×1. States = density matrices over F, laws Sp(2^n), SU(2^n) or SO(2^n): every reading after laws >=0. Body and pairs exact.
(b) Private units: for each pair ij an own auxiliary space with units J_ij (F's imaginary units, real skew matrices), always completely mixed at the start. Laws of ij: exponentials of (skew)×1 and (symmetric)×J_ij. All orthogonal on one big space, so all readings >=0 for any number of cells and any order.
 Pair numbers sym×1 + skew×J_ij: 10, 16, 28 for R, C, H. Restricting a positive matrix to this algebra gives a positive matrix over F, so each pair is exactly the pair over F, also given any result elsewhere. IC holds as in (a).
 In (b) more holds, IC': ignoring cell 2 in r12×c3 gives a'×c3 for the pair 13, with a' the visible state of cell 1: the hidden numbers of 12 contain J_12, trace(J_12 J_13)=0 (checked: 0 of all products). So "a cell is complete towards every new partner" doesn't exclude them either.
So the aim as stated is false for d=2: R, C and H all survive a third cell. QED
Why d=3 differs: there w = xyz of a cell is visible as orientation, so all pairs share one unit; at d=2 each pair can own its unit.

# E3. What removes them at d=2
**LL.** If a pair law leaves cell 2 alone and changes cell 1 in the same way for every state of cell 2 (visible part of g(a×b) is Sa×b for all a,b), then S maps the ball onto itself.
C, H at d=2 violate LL: the law exp(t (X×1)J/2) keeps every b and maps (x,z) to (x, z cos t). The disc is shrunk, information leaves a cell with no partner taking part. Real pair: g(a×b) is a pure pair state with cell 2 certain, hence a product with a pure cell 1: LL holds. Complex pair d=3: visible part of cell 1 comes from a two-qubit unitary under which every b is kept, so g=U×1: LL holds. Quaternionic pair d=3: LL not needed.
**Theorem.** Theorem J's premises for every pair + LL + third cell (IC, overlapping laws): only real pairs (d=2) or complex pairs (d=3). With C*_3, or with "every motion of a cell conserves a reading" (T19), only complex pairs. Proof: Theorem J, E1, LL. QED

# E4. CU doesn't follow from C1p + IC
World (d=2). Three cells, auxiliary unit J (J^2=-1) used by one triple contact exp(t XXX J) only. Pair laws real. Numbers sym×1 (36) + skew×J (28); body = complex density matrices of three qubits read in the disc. Every pair is exactly the real pair (skew×J has no visible or pair part). IC holds. C1p holds also for three cells: three certain sharp readings confine to one rank-one projector. State s=|0><0| × (1 + (e×1)J)/4: cell 1 is certain, the pair 23 is completely mixed, but s isn't 0×(mixed state): the triple contact brings the difference into view (check5.py). So CU fails. The laws here generate SU(8), so s is a mixture of reachable states.
With pair laws only I have neither proof nor counterexample.
