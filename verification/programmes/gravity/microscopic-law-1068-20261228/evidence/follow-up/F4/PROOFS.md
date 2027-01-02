# F4: proofs and calculations (one author, not yet criticised)
Notation: d >= 2, z = 2d neighbours, periodic box L >= 3. Values in G = Z_q; y = before, x = now, m~n neighbours. e: G -> {0,1,2,..} even, e(0)=0, e>0 otherwise; s: G -> Z odd. For a cell with neighbours x_m: h(y) = sum_m e(x_m-y), p(y) = sum_m s(x_m-y). Each cell has a register state w in a finite set Omega with energy eps(w) >= 0 and momentum pi(w). State of the world: (y,x,w).
E_tot = sum_n [h_n(y_n) + eps(w_n)], P_tot = sum_n [p_n(y_n) + pi(w_n)].
**Signs.** After a tick (y,x) -> (x,x'). Because e is even and s odd: E_pair' = sum h_n(x'_n), but **P_pair' = - sum p_n(x'_n)**. So P is kept in a cell iff -p(x') + pi(w') = p(y) + pi(w).

## 1. The coordinator's rule *(proved on paper)*
Omega: D_E in 0..M_E, D_P in -M_P..M_P, eps = D_E + c(D_P), c even, c >= 0, c(0)=0, pi = D_P. Proposal: y' = R-y, D_P' = D_P + p(y) + p(y'), D_E' = D_E + h(y)-h(y') + c(D_P)-c(D_P'), R any function of the neighbours. If out of range: y'=y, D_P'=-D_P, D_E'=D_E.
**Theorem 1.** One-to-one, reach one, equal axes, finite; E_tot >= 0 exact in all states; P_tot exact except in rejecting cells, where the cell's contribution p+D_P changes sign. The even count and exp(-E_tot/T) times the even count are stationary for every T.
*Proof.* Fix x. Theta: D_P -> -D_P. Let U be the proposal. (Theta U)² = 1: the second application gives y''=y; the same momentum step Delta = p(y)+p(y'); D_P'' = -(-(D_P+Delta)+Delta) = D_P; D_E''=D_E since c is even. Ranges are symmetric under Theta, so A = {accepted} is mapped onto itself by Theta U. The rule is Theta(Theta U) on A and Theta on the complement: a bijection. Energy: by construction, or trivially (c even). Momentum: signs above. Stationary: one-to-one plus exact E_tot. ∎
**Consequences** *(proved)*. No slow heating: the calm Gibbs state is stationary, and from any start the wave energy never exceeds the total, sum h_n <= E_tot, for ever.
**But rejections are not rare.** *Heuristic, confirmed:* Delta is a rounding step of order 2d grid units, D_P has width sigma. In the Gibbs state D_E is of order T, the needed energy of order (|p|/d + T/sigma)·|Delta| *(cost c = T D²/2sigma²)*, so rho ~ |Delta|·(1/sqrt T + 1/sigma), T in grid units: **first order in 1/q**. Multiplicities g(D_E) don't help here: a pair y, y' with different weights g must reject the surplus |g-g'|, again first order. Each rejection destroys momentum, so there is friction, independent of k. Friction of 1e-59 per tick needs about 190 or more digits per angle: no gain over plain rounding.

## 2. Exact E and exact P together are impossible with finite registers *(proved on paper)*
**Theorem 2.** Let the update be cell by cell (x'_n, w'_n depend on neighbours' x, y_n, w_n), one-to-one, Omega finite with any eps >= 0 (min 0) and any real pi. Let a have the smallest e(a) among a != 0 and s(a) != 0. Then E_tot and P_tot are not both exact in all states.
*Proof.* Fix x. The change of E_tot is a sum of functions of separate variables (y_n,w_n), so each is a constant; summing over all (y_n,w_n), a bijection, the constant is 0. (This step is F3's.) Same for P: the constant times q|Omega| is -2|Omega| sum_y p(y) = 0 as s is odd. So E and P are kept cell by cell. Take x = 0 except x = a in one cell c, and n a neighbour of c: h(0) = e(a), h(v) >= (2d-1)e(a) > e(a) for v != 0, p(0) = s(a). Among the w with eps(w)=0 choose one with largest pi if s(a)>0 (smallest if s(a)<0); y_n = 0. Energy e(a) forces y' = 0, eps(w')=0. Momentum forces pi(w') = pi(w) + 2s(a), beyond the extreme. Contradiction. ∎
So **some P-violation is unavoidable**, whatever the partner state. *Not excluded:* infinitely many register states, several cells moved at once.
**Corollary 3 (absolute cold).** With exact E only: start y = 0, x = a in cell c only, all eps(w)=0. The disturbance never leaves cell c. *Proof.* Neighbours of c: energy e(a), so y'=0, eps=0 by the estimate above (as long as the value v in c has e(v) <= e(a), i.e. v = 0 or minimal). Cell c: its neighbours are 0, its total 2d e(v)+eps = 2d e(a) is kept, so v is 0 or minimal. All other cells have energy 0. Induction. ∎ F3's Theorem 3 is thus not cured by registers at zero temperature. It is escaped only by *warm* registers, which supply energy for rounding steps.

## 3. The counting rule *(proved on paper)*
Fix x. For a register with eps, pi and an involution Theta (eps kept, pi -> -pi) let F(E,P) = {(y,w): h(y)+eps(w)=E, p(y)+pi(w)=P}, a = |F(E,P)|, b = |F(E,-P)|. States that would keep both: F'(E,P) = {h+eps=E, -p+pi=P} = Theta F(E,-P).
**Theorem 4.** (i) Order every F(E,P) by p(y), then by a fixed order of y and labels; r = 0..a-1. Rule ("reversed rank"): the state of rank r goes to Theta of the state of rank r - ceil((a-b)/2) in F(E,-P) if a >= b, and of rank r + ceil((b-a)/2) if a < b; states without partner go to Theta of themselves (y stays). This is one-to-one, reach one, equal axes, keeps E_tot always and P_tot except for the partnerless ones, max(0,a-b) in F(E,P).
(ii) **No one-to-one rule keeping E cell by cell has fewer P-violations:** at least max(0,a-b) in F(E,P).
*Proof.* (i) States with partner: an injection between F(E,P) and Theta F(E,-P); say a > b. F(E,P) fills all b places of F'(E,P) and has a-b partnerless states. Their Theta images lie in Theta F(E,P) = F'(E,-P), which has a places; b of them are taken by F(E,-P). The two shifts are inverse to each other (same rounding), so the a-b free places are exactly the images of the partnerless states. (ii) P-keeping states of F(E,P) go injectively into F'(E,P), which has b elements. ∎
(Implementation error on the way: rounding (a-b)/2 differently for the two signs made labels collide in odd cases; found by the backwards test, repaired.)
So y' = 2S/z - y only up to a few grid steps; the offset depends on the registers.
**Why this helps.** Take e(g)=g², s(g)=g for the representative |g| <= q/2, register D_E >= 1 with label 1..D_E^(f-1), D_P = D with cost kappa D² (a square law, all integers). While all differences stay below q/2: h = h0 + p²/z, p in S + zZ, S = sum x_m. So a and b are sums of **one smooth function on two shifted lattices**: a = sum over u in S+zZ, b = sum over u in -S+zZ of
 psi(u) = (A - B(u-u*)²)_+^(f-1), B = kappa + 1/z.
**Lemma 5** *(proved)*. With m = f-1 >= 2 and I = integral psi/z: |a-b| <= 2 z^(m-1) (2 zeta(m)/(2 pi)^m) ∫|psi^(m)|, hence |a-b|/I <= C_m (z sqrt(B/A))^m, C_m = 4 zeta(m) m! pi^(-m) ∫|P_m| / ∫(1-v²)^m.
*Proof.* Euler-Maclaurin for compact support, psi^(m-1) absolutely continuous: error = z^(m-1)∫ (B_m({.})/m!) psi^(m), |B_m({.})|/m! <= 2 zeta(m)/(2 pi)^m. Scale v = sqrt(B/A)(u-u*); Rodrigues: (d/dv)^m (1-v²)^m = ± 2^m m! P_m(v). ∎
With W = sqrt(T/2kappa)/z (width of D in lattice steps), A ~ fT: z sqrt(B/A) ~ 1/(W sqrt(2f)). So rejections fall like a **power of 1/W that f makes as high as wanted**. (Average over the Gibbs state and the upper caps M_E: heuristic; caps weigh about exp(-M_E/T).) Consistent with Theorem 2: never zero.

## 4. Loss *(heuristic)*
var p = dT, var D = T/2kappa. The register shares momentum: **speed factor sqrt(var p/(var p + var D))**, equal in all directions, for waves slower than the register.
Forward rank order (mode 3) leaves D almost constant; p and D then exchange momentum only by random steps, <step²> about 2: Gamma = <step²>/(4 var p) = 0.25/T, k-independent for waves faster than the slow relaxation of D. Only waves slower than this relaxation would be free of friction, with large loss.
Reversed order (mode 4): the deviation of D changes sign at each visit, D follows P within about one tick, its noise is a total time-difference. So Gamma ~ k²/T times a number I can't derive (estimates: 0.06 to 0.5 for nu T; measured 0.003 to 0.02).

## 5. Simulations (seals SHEET-1..5; 60.2 of 65 s)
Integer heights (equal to finite q as long as no difference reaches q/2; largest |p| was 200 in calm runs). Seeds 0.5 to 4 sqrt T. Loss from the drift of |x|²+|y|²-2cos(w) Re(x y*) per mode. E_tot exact to the last printed digit in all register runs; backwards runs of 100 to 300 ticks return every number (modes 1 to 4, d = 2 and 3, also with 1 to 2 % rejections).
| d=2 | T | W | rejections | Gamma at k = 0.20 / 0.39 / 0.79 | speed factor (theory) |
|---|---|---|---|---|---|
| plain, ties up | 1000 | – | – | energy x 20 in 400 ticks | |
| plain, ties to even | 1000 | – | – | +0.49 per cell per tick (theory 0.5) | |
| coordinator's | 1000 | 4 | 2.2e-2 | 3e-3 / 6e-3 / – | irregular |
| coordinator's | 16000 | 4 | 2.3e-2 | 3e-3 / 5e-3 / – | |
| without D_P | 1000 | – | 6e-3 | 5e-3 / 8e-3 / – | |
| counting, forward | 1000 | 4 | 3e-6 | 3.5e-4 / 3.5e-4 / – | 1.000 |
| counting, forward | 250 | 2.8 | 0 | 8.3e-4 / 8.3e-4 / – | 1.000 |
| **counting, reversed** | 60 | 1.4 | 4e-6 | 4.6e-6 / 7.6e-6 / – | 0.894 (0.894) |
| same | 120 | 1.9 | 2e-7 | 1.5e-7 to 1.8e-6 / 2.3e-6 / 1.4e-5 | 0.894 (0.894) |
| same, L = 128 | 120 | 1.9 | 3e-7 | 1.3(3)e-6 / 1.8(4)e-6 / 1.6e-5 | 0.894 |
| same | 250 | 2.8 | 0 | 3(2)e-7 / 0.9e-6 / 7.5e-6 | 0.895 (0.894) |
| same | 250 | 1.4 | 1e-6 | 1.5e-6 / 1.3 to 4.8e-6 / 1.3e-5 | 0.970 (0.970) |
| reversed, two register sets | 250 | 2.8 | 0 | 3e-6 / 1.2e-5 / – | 0.816 (0.816) |
d = 3, L = 24, T = 250, W = 1.9: Gamma = 0.7(4)e-6, 2.1e-6, 2.35e-5 at k = 0.26, 0.52, 1.05; three axes within 3 % (k = 1.05); speed 0.9254 (theory 0.926).
Axis and diagonal: speed within 0.1 % at similar k; loss follows k.
Local exponent of Gamma: 3.0 to 3.5 between the two larger k; about 0 to 2 between the two smaller, with errors as large as the values. A k² (or friction) floor plus a steeper part fits; k⁴ alone does not. Large seeds heat the registers during the runs (up to double).
**Staggered waves** (k near the corner, exact twins in the basic wave rule): Gamma = 4e-4 to 3e-3 at T = 60, frequency 2 to 7 % off: strongly damped.

## 6. Digits *(far extrapolation: T from 250 to 1e25)*
nu about 0.006/T (T in grid units, e = g²): nu = 1e-27 needs T = 6e24, 82 digits of energy. F3's units: T_F3 = 2 pi² T/q². So q has 46 digits (T_F3 = 0.03, the square law needs only that no wrap occurs), 53 (2e-6), 64 (5e-13). Rejections: rho about 100 (2 pi W)^(-f) at f = 8 (fits W = 1.4, 1.9). rho = 1e-59 per tick needs W = 7e6 (f = 8), so D_P 30 digits, D_E 89, its label 7 x 89 = 620. **Total 600 to 850 digits per cell**, mostly label. A better weight than D_E^(f-1) might give about 400 (not worked out).
Two angles with plain rounding: 420 (proved), about 240 (heuristic). So the registers save angle digits but not total capacity.

## 7. Failed predictions
Mode 3 loss ~ k² (it is friction). Mode 4 as a bad control (it is the best). Plain rounding growth 0.5 (100, from always rounding ties up). Rejections of the coordinator's rule falling with T at fixed W (constant: the term T/sigma dominates). Friction = rho there (0.2 to 0.4 rho). Local exponent 2 to 3 (3.0 to 3.5).
