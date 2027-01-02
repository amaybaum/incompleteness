# KF3: own proofs and measurements
Notation: x = values now, y = values one tick before, x' = next. m~n nearest neighbours, z_n = sum_{m~n} e^{ix_m}. A disturbance a at cell c: "a d_c".

## 1. The law (reworked)
For fixed x each cell does y -> x' = 2 arg z - y (or x' = y if z = 0; whether z = 0 depends on x only). This is a reflection or the identity, so its own inverse and length preserving. e^{ix'} conj z = z e^{-iy} (also 0 = 0 if z = 0). Summing over one chequerboard class gives W = sum z_n e^{-iy_n} exactly, class by class: E = const - Re W and P = Im W. Hence the density exp(-E/T + bP) is stationary. Correct.
*Exact tests (ex.py).* Rational points on the circle, d = 2 and 3, one cell with zero field: W of both classes and the inverse exact. Skipping 3 cells: E exact, P not.
*Search for more kept quantities.* Law over the prime field 2^31-1, one class, all charge-0 products of degree 2 and 4 from the 4 neighbours (x) and 2 or 3 cells (y); 248 and 468 independent sums over space, uniform or with signs, multiplied by +1 or -1 per tick. d = 2: exactly 2 (W and conj W), the same two with trivial signs, nothing else. Control d = 1 (linear): 12. Larger ranges, higher degree, d = 3 not searched.
*Two worlds.* On Z^d or boxes with even side the cells with n + t even and odd never influence each other: E, P separately kept, separate shifts and boosts. So the waves near k = 0 and near k = (pi,...,pi) are two worlds without any interaction.

## 2. Stronger theorem: pinning for ANY deterministic law of the pair form *(proved)*
**Hypotheses.** V any finite set of values (no group, no even count). e: V x V -> [0,inf) symmetric, zero exactly on the diagonal. Second-order state (y,x) -> (x,x'), x' an ARBITRARY function of the whole state (many cells at once allowed, need not be one-to-one), of limited reach r < L/2, commuting with shifts and the axis symmetries. E(y,x) = sum_n sum_{m~n} e(x_m,y_n) exact for all states. d >= 2, L >= 3.
**Theorem.** For every v0 let a minimise e(v0,.) over V \ {v0}. State y = v0 everywhere, x = v0 except a in cell c. Then the disturbance is in cell c at tick 0, 2, 4, ... and nowhere at odd ticks, for ever.
*Proof.* E = 2d e1, e1 = e(v0,a). If x'_n = v0 for all n, E' = 2d e1. If x' differs from v0 in a set S: a neighbour of c in S costs at least (2d-1)e1 instead of e1, any other cell in S at least 2d e1 instead of 0. So E' > 2d e1 unless S is empty (2d-1 > 1). Hence x' = v0. Next tick: all neighbours are v0, energy sum_n 2d e(v0,x'_n) = 2d e1, so exactly one cell j differs, by a value again at distance e1. The state is symmetric about c, so the law puts j at a cell fixed by all axis symmetries about c; within reach r < L/2 only c. Repeat. ∎
**Corollary.** If V is a group, e(u,v) = e(u-v) and sum s(x_m - y_n) with s odd is exact as well, then 2d s(a) = -2d s(a), so s(a) = 0. **So exact E and exact P of pair form with s(a) != 0 are impossible even if many cells move at once.** This answers F3's proposed second round.
*Covers:* Gaussian and Eisenstein integers of fixed length, integer vectors, any table, pseudo-random pairing that depends on visible values in a symmetric way. *Still open:* registers, energies with more than one zero, energies with own-cell or neighbour-neighbour (equal time) terms, laws without axis symmetry (the disturbance may then hop, first step of the proof still holds).

## 3. A third way exists: one hidden register per cell *(one-to-one, exact energy: proved; waves: simulated)*
Values j in Z/q, integer table e(j) = round(K(1 - cos(2 pi j/q))), register D in {0,...,Dmax}. c = nearest grid value to 2 arg z (fixed rule), h(j) = sum_{m~n} e(x_m - j).
 j' = c - j, D' = D + h(j) - h(j') if 0 <= D' <= Dmax; otherwise j' = j, D' = D.
For fixed x: applied twice to (j,D) it gives (j,D) back (the reverse move is allowed exactly when the move is; a refused state is fixed). So one-to-one, finite, reach one, all symmetries (also x -> x + c on the grid). E + sum D is a whole number, never negative, exactly kept. The register at a cell serves both chequerboard worlds in turn, so it couples them. (Creutz' "demon", from memory.)
P is not exact: refusals occur when the register is nearly empty, probability ~ (energy step from rounding)/T ~ 1/(q sqrt T).
| q (T = 0.25, L = 32) | 1024 | 8192 | 65536 |
|---|---|---|---|
| refused | 0.0029 | 0.00040 | 0.000053 |
| loss of P per tick | 1.6e-2 | 2.2e-3 | 2.5e-4 |
Total energy exact as an integer and run backwards to the start in all runs. Wave of length 16, q = 65536: Gamma = 1.05e-4; expected 1.25e-4 (half the P loss) + 0.2e-4. Dmax = 0: 99.9 % refused, everything frozen (control).
*Heuristic:* loss of P about 8/(q sqrt T); below 4e-60 at T = 1e-6 needs q about 2e63, 211 digits per angle, plus a register of about 200. So the same size as F3's proved bound, but the energy is exact for ever. It does not remove the hand-set T.

## 4. Loss of waves, own program (k3.c), no seed inflation
Twin runs: same thermal state with and without travelling waves of 1e-4 rad in six directions/lengths; the difference, projected on each wave, decays. Works for T <= 0.5; at T = 1 chaos (growth of the difference) spoils it, there I used the time correlation of the undisturbed thermal state (24000 ticks). E, P constant to 9 digits; E/N = T(1 + small) as equipartition demands.
| T | L | Gamma, wavelength 16 | Gamma/T^2 | wavelength 8 | 32 | speed shift (16) |
|---|---|---|---|---|---|---|
| 1 | 32 | 4.4(8)e-4 | 4.4e-4 | | 8(3)e-5 | -6.1e-3 |
| 0.5 | 32 | 9.2(7)e-5 | 3.7e-4 | 3.12(9)e-4 | 1.3(7)e-5 | -9.0e-4 |
| 0.5 | 64 | 9.0(6)e-5 | 3.6e-4 | 3.03(1)e-4 | 1.28(5)e-5 | -9.6e-4 |
| 0.25 | 32 | 1.99(7)e-5 | 3.2e-4 | 7.1(1)e-5 | noise | -2.1e-4 |
| 0.125 | 32 | 4.67(6)e-6 | 3.0e-4 | 1.6(1)e-5 | noise | -3e-5 |
(2 to 4 runs each, errors rough.) F3's formula: Gamma/T^2 = 2.83e-4 at wavelength 16. So the formula is good to 6 % at T = 0.125; the excess grows like T^2, i.e. the next term is of order T^4: Gamma = 2.9e-4 T^2 + 3e-4 T^4.
Directions, T = 0.5, L = 64, nu: axis 1.17e-3 (|k| = 0.39), face 1.18e-3 (0.56), body 1.11e-3 (0.68), axis 0.98e-3 (0.79): isotropic within about 10 %. Exponent between wavelengths 8 and 16: 1.74 (T = 0.5), 1.83 (0.25); 16 to 32: 2.8.
Control (5 % skipped, T = 0.125): Gamma = 0.054, 0.054, 0.066 at wavelengths 16, 8, 32.
**Speed and energy.** Shift about -3.8e-3 T^2 as k -> 0. No term linear in T: the first-order (Hartree) force is mean over neighbours of 3(d_m - mean d)<(xi_m - mean)^2>, and the thermal spread is the same for all 2d neighbours, so it vanishes *(proved for a symmetric Gaussian state)*. One wave of 0.5 rad, wavelength 16, T = 0: speed shift -1.5e-3, no loss.

## 5. The extrapolation
Typical thermal waves lose 1e-3 T^2 per tick. All simulated waves have w >= 0.057, that is w/(1e-3 T^2) >= 57. **So the regime "wave slower than the relaxation of the heat" (hydrodynamics), to which the target belongs (w = 5e-17 against 1e-15 at T = 1e-6), was never simulated by anybody.** Exponent 2 there and nu = c T^4 are theory. Support for T^4: (i) for k -> 0 the T^2 term closes (Lemma 6 of F3, checked: triangle inequality on the sphere); (ii) the next order is T^4 (seen above at finite k). c is unknown: F3's smearing estimate 5e-5; my T^4 term at wavelength 16 corresponds to 4e-3. nu = 1e-27 then gives T = 2e-6 or 7e-7. F3's 5e-13 assumes T^2 for k -> 0, against (i). Distance from the data: 5 to 6 powers of ten in T, 15 in k, 22 to 23 in nu.
