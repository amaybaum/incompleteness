# C, fourth stage: records
Files: check4.py, check4c.py (exact), check4b.py (float search only). No Lean. Paper, not criticised. R7's proof: I found no error; it can be weakened a lot.

## 1. R7 with weaker premises
**(a) The common midpoint of the cell is a conclusion.** Needed for the cell: each recorded question has e_a=1 only at a, e_a=0 only at a'. E_w'=S_a is a symmetry of K, so it fixes the centroid c of K. Its fixed points are the line aa' only, so every such line passes through c; then R7 step 4 works. What stays is one identity about the PARTNER, which may be a fixed pointer of another kind: r+r'=w+w'. (w, w' needn't be sharp.) A classical pointer has no such identity between different sharp states.
 General weight: (r+r')/2 = p·w+(1-p)·w*. Then E_w* is 1 on the line aa' and -p/(1-p) across it, so **p<=1/2** whenever K isn't a segment. p=1/2 gives the half turn. p<1/2 isn't enough: for any body K, centrally symmetric with smooth, strongly curved boundary (not round), a small p works for all a: x⊗r -> e_a a⊗r+(1-e_a)a'⊗r', x⊗r' reversed, x⊗w -> x⊗m, x⊗w* -> S(x)⊗m, m=(r+r')/2 (irreversible contact; by compactness K lies between two ellipsoids of revolution with poles a,a').
**(b) "off" can be replaced by "undoable".** Enough: e_a is intact for every partner state, and for w the cell is changed by a map B with an inverse K->K. On the directions across aa', E_w' = -B, so E_w'·B^-1 = S_a. For a reversible contact it is enough that it also leaves the partner's question w/w' intact: x⊗w goes to B(x)⊗w.
**(c) d questions are enough. UNEXPECTED.** Let d questions be recordable, their lines spanning all d dimensions, not splitting into two mutually orthogonal groups, and two of them at an angle that is an irrational multiple of π (invariant inner product). Then K is a ball and all turns are limits of finite sequences.
 Proof. The half turns about lines 1,2 generate all turns SO(2) of their plane. Induction: SO(U) is there and a further line r isn't in U and not orthogonal to U; the half turn S_r carries U to U' with U∩U' of codimension 1 in U, and SO(U), SO(U') generate SO(U+U'), one dimension more. At the end SO(d) acts on K, so K is a ball. QED
 For d=3: three questions. (Q) is needed for these questions only, not for all boundary points. One question: T_m survives. Angles all rational: the group may be finite and K need not be round.

## 2. What a reversible record contact looks like (balls of d1,d2 numbers, k=0)
Premises: g reversible; e_z of cell 1 intact for every partner state; perfect record for ready states r,-r.
**Theorem 7.** Up to one-cell symmetries: there is a question w of the partner that is also intact, and with x⊥z, y⊥w
 1, z, w, zw fixed; x⊗1<->x⊗w; 1⊗y<->z⊗y; x⊗y -> Q(x⊗y), Q antisymmetric in each cell's indices, Q²=1, |Q(x⊗y)| <= 1 as a matrix (operator norm).
 Conversely every such Q gives a reversible contact nonnegative on all products.
Proof. z⊗y -> z⊗y, -z⊗y -> -z⊗Uy (L1; first map normalised to 1), Ur=-r. Dually span{1,z}⊗everything and its complement are kept. For input (a,y) the reading at angle θ from z gives: allowed iff |ψ(v,y)|² <= (1+v.y)(1+v.Uy) for all v, ψ=α+Xv for input x⊗(1+y). ψ vanishes at v=-y and v=-Uy, so for each pair of components its matrix M satisfies the light-cone condition twice: M in aut ∩ U·aut. Hence M has a number λ, a boost part along Fix(U), and an antisymmetric A. Since the record leaves no x-part on cell 1 for r and -r, λ=0. Injectivity needs Fix(U)≠0. For unit w in Fix(U), x⊗w -> R_w x⊗w and x⊗1 -> R_w x⊗w for each such w, so Fix(U) is one line; normalise R=1. Then g² sends x⊗(1+y) to a state with pure cell x, so to a product: U²=1, so U=-1 off w, and g²=1. The antisymmetry in cell 1 follows with the roles exchanged. QED
**So the answer to "is g T_m?" is NO, by a new contact.** d=5, z⊥ and w⊥ = two planes each, Q = Σ ε_ab J_a⊗J_b with ε=(+,+;+,-). It isn't J⊗J2 for any J,J2 (Q of a product has rank 2; minor -288/625). Positivity: the matrix of norms (ε_ab|x_a||y_b|) has Frobenius length 1.
**But three cells exclude it.** The contact on 12, 23, 13, start three times (0; 3/5,0,4/5,0): one reading has probability **-50927/273800** = -0.186 (exact). Two contacts or a chain of three cells show nothing negative in the search. So the pair alone doesn't fix the contact, a ring of three does here. Whether a ring excludes EVERY Q except J⊗J2: open.
**Theorem 8 (two questions, no turns).** Two such contacts on one cell that record z and z'≠±z, both doing nothing at the same partner state w and nothing when the answer is "yes" => d1<=3. Holds for all Q of Theorem 7, new one included.
Proof. State g g'(a⊗y), a⊥z,z', z'=cz+st. Cell 1 is a, so L1 gives s·Q(t,y)+Q(N)=a⊗β, N=Q'(a,y) without its z part ζ, β=cy+ζ. Apply Q, contract with y (antisymmetry): Q(a,ζ)·y = s·t. Since |ζ|<=s and all norms are <=1, the t-row of Q(a,·) is orthogonal on w⊥, for every unit a⊥z,t. By antisymmetry Q(t⊗y) has length 1 in each of these d1-2 directions. But Q is symmetric (antisymmetric in both cells) with Q²=1, so it preserves length: d1-2=1. QED (Search: lowest -0.22 for d=5, both contacts; d=3 nothing.)
 d1=2 is impossible with k=0: Q would be 0. So d1=3.

## Together
Three recordable exact questions as in 1(c) (in general d of them) + reversible contacts, neutral at one partner state w and for the answer "yes" + partner of the same kind, with r+r'=w+w' + pairs fixed by joint local readings => ball, d=3, all turns, continuous interaction, the complex two-qubit pair (with stage 1, Theorem 1). Finitely many contacts; no turn, roundness or continuity assumed.

## 3. Is reversibility needed?
- For R7 itself no: S_a comes out reversible although g needn't be.
- Rec alone doesn't give it: CNOT-type record followed by loss of phase of the partner (keeping the record question) satisfies (off) and (record) for both ready states and is irreversible. It destroys the partner's question w.
- Rec + joint sharpness after any number of steps: yes, for k=0, by stage 1, Theorem 3 (also with recurring contacts in one fixed order). After ONE step only: open.
Known? (memory) Closed infinite reflection groups: Eaton-Perlman. Half turns from exact questions: Alfsen-Shultz. Theorems 7, 8: no source known to me.
**Most valuable next step:** remove k=0 (allow the hidden number: real pairs), and prove that a ring of three leaves only J⊗J2.
