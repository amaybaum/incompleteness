# PROOFS (G)
Notation. Node rule N: cell n holds whole numbers a_c(n), c in {+-e_j}. A(n)=sum_c a_c. Node map: if d|A then R: a_c -> A/d - a_{-c}, else tie map T. Then streaming s: a_c moves one cell along c.
N has T=1 ("pass"). W is T=-P ("turn back with sign", P swaps c and -c) on difference fields a_c(n)=x_t(n-c)-x_{t-1}(n) (critic of I1, F). J_j=a_{+j}-a_{-j}, s_j=a_{+j}+a_{-j}.
R fixes A and every J_j and flips the traceless part of the s_j (block E). Blocks: A1 = A, T1 = J, E.

## P1. Exact balances of N (paper, one line each)
A: density A, flux J. J_i: density J_i, flux diag(s_1..s_d) (each number keeps its direction while it moves). E=sum a_c^2: flux a_{+j}^2-a_{-j}^2. All local, all exact.
So (A,J,diag s) is an exact, symmetric set of d+1 balances. But it is LINEAR in the wave: it changes sign with the wave, and its "energy" slot is A, not E.

## P2. No exact wave momentum in N, d>=2 (paper; calc)
Theorem. Let Q be a sum over cells of a finite-range, translation-invariant density f = f2 + o(|a|^2), f2 quadratic. If N conserves Q, then the sum of f2 is beta*E.
Proof. (1) Take a real direction with rational entries, state lambda*a+b, lambda in dZ large, b whole and finite. b makes any chosen finite set of nodes divisible or not. Order lambda^2 gives: f2's sum q obeys q(s R_D a)=q(a), R_D = R on D, 1 elsewhere,
for every D. (2) D empty: q is kept by pure streaming. A product a_c(n)a_c'(n+r) with c!=c' changes its offset at every tick, so finite range forbids it. Left: products of equal c. (3) D={n}: every block B_r between two different cells
obeys R B_r = B_r. B_r is diagonal in c by (2); the entry (c,c') of R B_r, c' not +-c, is B_r(c',c')/d, so it must vanish. Hence B_r=0 for r!=0. (4) On-site block diag(beta_c) commutes with R; R has entry 1/d between non-opposite directions, so all beta_c are equal. QED
Same argument, order lambda: the only linear ones are A and J_1..J_d. An explicit dependence on time does not help (step 2 with q_{t+1}(s a)=q_t(a), period p: same). NOT covered: densities of growing range, dependence on position, limits d=1 (there sum(a_+^2-a_-^2) is exact).
Meaning. The momentum of a wave is quadratic (it does not change sign with the wave) and odd under inversion. E is even. So N has none. Calc: exact ranks modulo 2^31-1, all quadratic sums with offsets <=1 and <=2 (d=2: 78 and 206 unknowns), nearest offsets (d=3: 135): conserved = E, A, J only.
Failed prediction, explained: on a 4-cell-wide torus d=3 shows 3 more (J_i(n)J_i(n+e_i)); they are the conserved line sums wrapped round the torus and vanish at width 5 and 6.

## P3. The same for W, d>=2 (paper; calc)
Let w be the latest values of one parity class, E=1/2 w.Lw (L = graph Laplacian). An acting cell does r_n: w -> w - (1/d)(Lw)_n e_n. Residues of S_n can be prescribed at will on a finite box: S_n contains x(n+e_1), so solve in order of n_1 (needs d>=2).
As in P2 the leading quadratic form w.Bw is kept by every single r_n: 2(Bw)_n(Lw)_n/d = B_nn (Lw)_n^2/d^2 for all w, so row n of B = (B_nn/2d) row n of L. B symmetric, lattice connected: B=beta L. Not even translation invariance is used.
Linear: l_n (Lw)_n=0, so l=0: W has no linear conserved sum at all. Calc: d=2 offsets <=2 (53 unknowns) and d=3 offsets <=1 (57): exactly 1. Control (all divisible): 18.
So the moving carrier of W (Lean, I1) carries exact energy and no exact momentum. Holds for whole numbers; the finite alphabet version is not covered.

## P4. All cube-symmetric linear tie rules (paper + calc)
Whole-number, linear, square-keeping, cube-symmetric T: signs on A1,T1,E, whole entries: exactly 1, -1, P, -P. Sound at 1/sqrt d needs A and J kept: only T=1.
Calc, exact ranks: number of conserved quadratic sums, of them odd under inversion. d=2 offsets<=2: 1/0, 1/0, 1/0, 11/0; d=3 offsets 0,+-2e_1,+-e_1+-e_j: 1/0, 1/0, 1/0, 6/0. Control without ties: 4 odd (d=2), 1 odd (d=3).
T=-P has extra ones: built from loop sums, frozen and zero on W's states. A first d=3 run had an empty control (range too short); it was repeated.
## P5. Any tie rule (paper step + calc, d=2)
tau any cube-symmetric, square-keeping tie rule, also non-linear, whose large-amplitude limit tau_inf is not R. Compare two states with the same leading part, node n divisible or not: y.B'(tau_inf(a)-R a)=0 for all values y of any other cell. So the cross-cell blocks B' vanish on U=span(tau_inf(a)-Ra), which contains A1, T1 or E.
And Q must be kept by the linear law. Calc for that law with one block removed, offsets <=2 (118, 58, 118 unknowns) and <=3 (226, 106, 226): odd conserved sums 0 in all six cases; control 4.
Hence: exact square energy + reflection when divisible + any such tie rule => no exact wave momentum with offsets <=3 (d=2). Escape: tie rules that come ever closer to the reflection as amplitudes grow, and extra registers.

## P6. Bound matter in N carries neither A nor J (paper; found independently by the critic of I1, F)
For s in {+-1}^d let A_s(n)=sum_j a_{s_j e_j}(n). Its sum over the plane s.n=m moves to m+1 every tick (I3). A body that stays within C of v*t touches this plane for ever only if s.v=1. If |v|_1<1 all these sums vanish; adding cells: A_tot + s.J_tot = 0 for all s, so A_tot=0 and J_tot=0. QED
Consequences. (a) J is not the momentum of slow matter: it is always zero there. (b) If a slow body is still a slow body after a wave has passed, the wave leaves with exactly the A and J, plane by plane, it came with: slow matter cannot take up J. (c) J_i is conserved on each single lattice line along i. J_i never reaches a neighbouring line.
A force between bodies that do not share lines cannot appear in J. (d) A body with A_tot!=0 has velocity J_tot/A_tot, fixed for ever, and |v|_1>=1.

## P7. What the sound carries (calc, one run per case; N, d=2, wavelength 64 per axis, amplitude 8)
P=sum(a_+^2-a_-^2) along the wave, T=600 ticks. Axis, sigma=2: P/P0 = .787 .629 .489 .373 .301 .225 at 100..600; (amplitude)^2 = .790 .606 .473 .379 .304 .234; exp(-k^2 t/4) = .786 .618 .485 .381 .300 .236. sigma=.35: the same within .02.
Diagonal: P/P0 between .990 and 1.005 for 600 ticks. E and J exact in all runs. So the momentum of an axis wave disappears while energy is exact; along a diagonal it stays, protected by the moving planes.

## P8. Six numbers per cell in N, d=3 (paper)
The six ports are permuted by the cube group as the six links of SM Theorem 7: one copy, and one number leaves through each link (the "single-link reading" of GR 3.1). But: an internal linear map commuting with streaming is diagonal in c, and commuting with R forces it to be scalar (as in P2 (4)). So no internal symmetry group larger than +-1.
The node map treats A1 and T1 alike (kept) and E differently: 4+2, not 3+2+1. SM's H-cust (one hop matrix, multiple of 1, for all directions) fails, since each number hops in its own direction.

## P9. Exact wave energy forces the hold (I3 4c) - and what follows
A one-cell whole-number step w that keeps the wave energy exactly solves (w-u)(w+u-S/d)=0. So at a non-divisible cell w=u. This leaves the form x'=F(x)-x_before of ledger item (xiii). With P3: exact wave energy in the smallest state means W's kind of rule, no momentum, no linear conserved sum, no generic sound.

## P10. Mirror world M (paper, one line)
Number of movers exact. (a,1)->(-a,0) and (a,0)->(a,1): a compensating on-site charge f needs f(1)=f(0) and a+f(1)=-a+f(0). Impossible. No such momentum.

## P11. Search for moving bodies in N, d=2 (calc, exhaustive in the box)
3x3 cells: up to 6 units +-1 (68.9 million seeds up to sign), up to 4 units +-1,+-2 (7.8 million); 48 ticks; extent below 7. No moving body except units flying in parallel. All standing bodies are of the ring kind and have A=J=0. Finite search, no theorem.

## Runs. 10 metered runs, 34.0 of 45 s, all finished. Sheets 1-3 written before their runs (additions marked). Void/empty: d=3 part of ties.py control (repeated in t3.py). Missed prediction: P2, 4-wide torus.
