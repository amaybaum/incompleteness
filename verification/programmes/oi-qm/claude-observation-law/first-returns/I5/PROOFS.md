# PROOFS (I5)
Notation: log base 2. D(mu) = log|Omega| - H(mu) = departure from equal counting. "Uniform-preserving" = the law (a map or a Markov kernel)
sends the uniform law to itself. For a deterministic map on a finite set this is the same as reversible. For stochastic laws it means doubly
stochastic. For cellular automata on Z^d it is equivalent to surjective (known theorem, Hedlund / Maruoka-Kimura), which is strictly weaker than reversible.

## A. Knowledge budget (paper)
Omega = V x R finite, A a factor of R, any uniform-preserving kernel, any initial law mu_0, any t. No locality, linearity, dimension, homogeneity, determinism.
 (A1) I(V_t;A_t) <= D(mu_0).      (A2) H(R_t|V_t) >= log|R| - D(mu_0).
Proof. D(mu_t) <= D(mu_0) (data processing against the uniform law). D(VA marginal) <= D(mu_t) (same).
I(V;A) = H(V)+H(A)-H(VA) <= log|V||A| - H(VA) = D(VA). And H(R|V) = H(mu_t)-H(V) >= log|Omega|-D(mu_0)-log|V|. QED
(A2) is tight: V blank, R a uniform bit, V:=V+R gives D=1, H(R|V)=0.
Generalisation: if the law preserves a product law pi, replace D by relative entropy to pi (I(V;A) <= D(mu^VA || pi_V x pi_A)).
Weakest escapes. (i) D(mu_0)>0. (ii) Merging: for a deterministic map with at most K preimages, H(f(X)) >= H(X)-log K, so
D_t <= D_0 + t log K. ONE sink cell (alphabet q, reset each step) in an otherwise reversible world gives up to log q per step. (iii) An infinite
world with an incoming blank stream (D enters through the backward cone). (iv) a law whose equilibrium is not a product: correlations cost nothing there,
but by [SM 4.1.3 (i)] a ready holder still records nothing under an invariant law.
Boundary case: transfer without a copy is free: swap (v,h)->(h,v), uniform law: V_1 = source value, 1 bit, D=0, but I(V_1;H_1)=0.

## B. Lifetime in a closed noisy uniform-preserving world (paper; uses the known strong data-processing constant)
n binary cells; each step = any permutation of configurations, then independent flips with probability p. Then D_t <= (1-2p)^(2t) D_0 <= n(1-2p)^(2t),
since the binary symmetric channel contracts relative entropy to uniform by (1-2p)^2 and this tensorises (Ahlswede-Gacs). With (A1): b bits of coexisting
record live at most t <= ln(n/b) / (2 ln(1/(1-2p))). Logarithmic in size, whatever the design. Example n=10^80, p=10^-3, b=1: 4.6*10^4 steps.
Escapes: merging or an incoming ready stream. Independent flips are an added assumption (surroundings that are uniform, fresh and never return).

## C. Additive laws (paper, one line)
Any additive law on any graph, any abelian alphabet: Phi^t(s+delta) - Phi^t(s) = Phi^t(delta). So the physical effect of a signal never depends on a record or
background: no gating, routing, conditional action. Affine laws too. NOT excluded: difference decoding (record r, message m+r, m obtained by
subtraction), and durable memory beside waves: alphabet Z_6, x'=3*sum(nbrs)-before splits (CRT) into a Z_2 wave part and a frozen Z_3 part that never interact.
Escape: one non-additive cell.

## D. Radiation theorem (rising part Lean: Rise.lean `rise_forever`; rest paper)
Class: Z^d, abelian-group alphabet, x' = F(2d neighbours) - before, F(0)=0. F_e(v) := F(only the neighbour in direction -e is nonzero, =v).
(D1) If F_e(v)!=0 for all v!=0, and the present slice reaches at least as high in direction e as the previous one, the top layer rises by exactly one per step for ever.
(D2) If this holds for all 2d directions, no nonzero finite pattern stays in a bounded region (d>=1), and in d>=2 there is no moving object of bounded diameter either.
Proof. A cell just above the top T has exactly one nonzero neighbour (below), previous value 0, so next value F_e(v)!=0; higher cells stay 0. So D1. For D2 let T_t be the top
in direction e. Either T_(s+1)>=T_s for some s (rise for ever) or T strictly falls for ever; a zero slice followed by a nonzero one is a rise. In a bounded region neither is possible.
+e and -e cannot both fall for ever (the pattern would become empty). So for each axis one end rises at speed 1. If the diameter is bounded, all cells have |x_1|>=t-c and |x_2|>=t-c, L1 distance
>=2t-2c, but the cone allows only t+c. QED
(D3) If F_e=0 for all e, nothing ever leaves the smallest box around the pattern (a cell outside a box has at most one neighbour in it).
(D4) q=2 with isotropy: exactly one of D2, D3. So with two values, vacuum signals and compact durable objects exclude each other, for linear AND nonlinear laws.
The released rule (coefficient a unit) is in D2 for every q, d. Because it is linear this also covers defects on every background. For nonlinear laws only the background 0 is covered.
(D5) q=3 suffices: 48 of the 216 symmetric d=1 laws that radiate have an exactly recurring bounded pattern and an exact glider (exhaustive over laws, patterns of width 3, period<=26; exact recurrences
with zero margins are proofs). E.g. F(0,1)=0,F(0,2)=1,F(1,1)=0,F(1,2)=1,F(2,2)=0. Both linear radiating laws: glider, no bounded pattern, as D2 demands.
(D6) Law g: alphabet Z_4, x' = sum g(nbrs) - before, g=(0,1,0,3); released: (0,1,2,3). One table entry changed. An isolated 2 is durable in every d (it shows 0 to all neighbours). In d=1 a unit pulse of the same
checkerboard class passes and leaves with flipped sign (unflipped if no 2 is there); the 2 recoils by one cell (exact finite runs, 6 reads in a row; both signs).

## E. Integer waves (paper)
Law x_(t+1) = S x_t - x_(t-1), S any finite-range translation-invariant integer operator on Z^d with Fourier symbol S(k). All frequencies are real iff S real, |S|<=2.
Theorem. This happens only for S = 0, +-1, +-2, or S = +-2cos(b.k) for one vector b. Proof. S real: coefficients satisfy a_(-b)=a_b. Parseval: a_0^2 + 2 sum a_b^2 <= 4 (sum over
half the nonzero b). Nonconstant: one pair +-1 with a_0=0 (allowed); one pair with a_0=+-1 gives max 3; two pairs with a_0=0 give mean of S^2 = 4, so |S|=2 almost everywhere, hence constant,
contradiction; everything else exceeds 4. QED  Then omega=+-b.k (or shifted by pi): rigid shifts along one line. No isotropic wave cone in d>=2, for any range.
Several components / first order in time, M(z) in GL_n(Z[z,1/z]), all |eigenvalues|=1 (paper sketch, uses Laurent's theorem on torsion points): at roots of unity z the eigenvalues are algebraic integers with all conjugates on
the unit circle, so roots of unity (Kronecker); each component of det(lambda-M(z))=0 has dense torsion points, hence is lambda^a = zeta z^b. Finitely many fixed velocities, no isotropic cone.
Escapes: real-valued cells (normalised rule, 1/d is not an integer), rounding (nonlinear), collective waves of many cells (nonlinear lattice gases, known literature), amplitudes only mod q (no real amplitude then).

## F. Flipping-mirror world M_d (paper + exhaustive)
Cell: static bit m, 2d mover bits. If exactly one mover (direction a): (a,0)->(a,1), (a,1)->(-a,0). Then movers step. Reversible, homogeneous, nearest neighbour, commutes with the full point group, any d>=1.
One mover on a line of static bits m_1..m_L: it passes cell L after L + 2*(number of ones) steps; afterwards cell x holds 1-m_(x+1). Proof. Induction: behind the mover at x, m_(x-1)=1. If m_x=0: pass, m_x=1. If m_x=1: m_x=0, back,
cell x-1 (1) turns it round and becomes 0, now x passes and becomes 1: 2 extra steps, m_(x-1)=0. QED
Surroundings iid with P(1)=p, command c equiprobable: P(cell=1|c=0)=p, P(cell=1|c=1)=1-p, I(c;cell)=1-h(p) = departure of one cell. Arrival is certain for every p; at p=1/2 the record is empty.
Limits: valid for one mover (a second one needs 3L steps on a line that was blank, checked for L<=6); a third catches the second and a reflected mover can overwrite the record.

## G. (C4) and records are independent (exact)
Infinite shift (uniform law), V = k consecutive cells, fully read: V_(t+1) = (fresh bit, shifted V_t). Markov at all orders, so (C4) fails, yet V holds the last k source bits. Finite ring N=8,k=3: M_t=0 for t<=4, 1 bit from t=5.
Swap, uniform law: M_1=1 bit (C4 holds), I(V_t;H_t)=0 always: nothing is ever held beside what it is a record of.

## H. Runs (18.4 of 130 processor s). Attempted 9, succeeded 8, failed 1.
t1 0.06s: 1268 environments, 0 failures; I = 1, .5310, .1887, 0 at p=0,.1,.25,.5; merging variant 1, .7583, .5488, .3113.
t2: released rule 240 cases, 0 background-dependent responses (mirror world: dependent). A1 4000 cases 0 violations, erasing copy violates (I=1,D=0). B 400 cases 0 violations.
t3: 16 laws q=2,d=2: 8 grow (12..16 layers in 16 steps), 8 never leave the box (all 255 patterns 2x2, one third of 4095 on 2x3). 13 stable integer symbols in range 1, as predicted.
t4: pulse-pulse, reads, removal search, q=3. t5: q=3 gliders, count memory, A2 4000 cases 0 violations. t6: diagnosis of failed prediction. t7: record 2 with disturbance.
Lean Rise.lean: 1st compile failed (name clash), 2nd passed; axioms propext, Classical.choice, Quot.sound; no sorry.
