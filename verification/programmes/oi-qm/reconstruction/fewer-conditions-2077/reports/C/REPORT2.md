# C, second stage. Files: C2.lean (parts 1, 2, 4), C2b.lean (part 3), lean2.out (both runs), check2.py
No error found in L1, L2 or Theorem 3 while formalising. L2 became simpler: no irreducible parts are needed for the purity step.
All compiled theorems: no sorry; axioms propext, Classical.choice, Quot.sound (`reflection`: propext only).

## 1. `pure_forces_product` (any dimension): COMPILED
Assumed of each cell's space (structure Sp): a symmetric bilinear form over Rat with <u,u> >= 0. No dimension, no definiteness, no vector-space laws. Assumed of the state: a bilinear X and 0 <= 1+<u,α>+<v,β>+X(u,v) for all unit u,v. Further: <α,α>=1, and the second cell has at least one unit vector. Conclusion for ALL u,v: X(u,v)=<u,α><v,β>.
Angles are replaced by the unit vectors ((t²-N)α+2tp)/(N+t²), p⊥α, N=<p,p>, any rational t≠0, so p needn't be normalised (`circle`).
Not covered: real numbers. The argument uses only ordered-field operations, so it reads the same over R, but Lean checked it over Rat. No instance (Q^n with the usual product) is constructed in Lean.

## 2. `gate_pure`, `gate_product`: COMPILED
Assumed (structure Gate): a linear map of the pair of cell vectors (a,b) with a linear inverse, both keeping "|a|<=1 and |b|<=1". The cells may be mixed. Conclusion: a product of two pure cells goes to a pure first cell; with 1, any allowed state with these cell vectors is the product.
Idea: if the image weren't pure, it could be moved a little both ways inside the ball; back-transformed, a pure a would be the midpoint of two different points of the ball.
Improvement over L2: no representation theory here, it is enough that the law acts on the cell vectors alone.
Not covered: that a law normalising the turns acts on the cell vectors alone (paper, irreducible parts; d=2 weights in Core.lean); the second cell separately (same proof, names exchanged); that the map is then "turn/reflection of each cell, possibly exchange" (paper: |Aa+Cb|=1 for all pure a,b gives A^TA=κ, C^TC=1-κ with orthogonal ranges, so 2d<=d unless A=0 or C=0).

## 3. Persistent sharpness: COMPILED EXCEPT THE INCLUSION
`persistent` (C2b.lean): from "after N steps the image of B contains B shrunk by D about its centre" to **1 <= D·|λ|^N**, for any type of states. The reading enters through q(x,y)=|f(x)-f(y)|, so complex λ is allowed if |λ| and q are rational. The largest q on B is assumed to exist and be positive.
"For all N => |λ|>=1": `no_shrink` in Core.lean (first stage), for |λ|=p/q, natural p,q, integer D. The two are joined on paper, not in one Lean theorem. A single rational version was written but not compiled.
**The inclusion is NOT in Lean.** My 40 s were used up by two attempts that ran out of time. The draft is kept as inclusion_NOT_COMPILED.txt and proves nothing.
Paper proof of a simpler version, every d, axis products only, constant d²+2d in place of d+2:
 x/(d²+2d) = Σ_i[α_i e_i on cell 1] + Σ_i[β_i e_i on cell 2] + Σ_ij[X_ij e_i e_j], each with weight 1/(d²+2d). Every bracket is a mixture of four products ±e_i ⊗ ±e_j with weights (1±x)/4 >= 0, since |x|<=1.
 Exact check: d=1..4, 10 random x each (check2.py). It gives |λ|^N >= 1/(d²+2d), enough for "all N" and needing certainty on axis pairs only. The better d+2 uses singular values (paper only).

## 4. `reflection`: COMPILED (integer matrices, kernel computation)
(X⊗J)(1⊗J)^T = X⊗1. Conjugation by X⊗1 leaves 1⊗b and X⊗b unchanged and sends Z⊗b to -Z⊗b, for b in {1,X,Z}: a reflection of cell 1 alone. It sends J⊗J to -J⊗J: the hidden number flips. (X⊗1)²=1.
So in the real pair a reflection of one cell is a composition of allowed laws and is noticed by the hidden number, although turns aren't. (det(X⊗1)=+1 on R^4, so it lies in the connected group; hand computation, not in Lean.)
Not covered: that X⊗J and 1⊗J belong to the pair group (T18).

## Paper: "the same contact at every step" can be weakened a lot
Setting as in Theorem 3 (k=0, d>=2, every contact maps B into B). Contacts Φ_1, Φ_2, ... act in ONE fixed order, turns in between allowed.
**Theorem 3'.** If at infinitely many times N any two sharp readings, one per cell, can both be certain (start state may depend on N and on the readings), then
 Σ_j -ln|det Φ_j| <= (d²+2d)·ln(d+2).
 (a) Every contact that occurs infinitely often is exactly reversible. So a fixed finite list used in any single order is enough; "in all orders" isn't needed.
 (b) If all contacts differ: at most (d²+2d)·ln(d+2)/(-ln(1-δ)) of them have |det|<=1-δ. d=3: at most 24.2/(-ln(1-δ)), e.g. 229 contacts with a volume loss of 10% or more.
 (c) A contact chosen at random at each step, independently and with fixed probabilities, counts as one fixed contact (its average).
Proof. By L1 the image of B after N steps contains all products, hence B/(d+2). Volumes: product of |det Φ_j| >= (d+2)^-(d²+2d). Each |det|<=1 because Φ_j(B) ⊂ B; turns have 1. So the sum is bounded, and a contact that recurs for ever has |det|=1, so Φ(B) has the volume of B, lies in it, and equals it. QED
Robust: certainties 1-ε with ε below the first-stage bound also suffice for (a). The hulls of such near-products never lie in a hyperplane, and by compactness their volume has a positive minimum.
Consequence: the first stage's Theorem 4 holds with "a finite list of contacts, each used again and again, at least one not made of turns, reflections, exchange".
Not covered: k>0; a contact used only finitely often may be irreversible; contacts with ever new partners.
Correct standing: paper, not criticised.

## CPU
Lean 40.0 s (share used up), other as in the ledger.
