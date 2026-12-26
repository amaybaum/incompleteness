# C1's own attempt at A4 (written before opening PROOFS.md, k*.py, A4.lean). Finished 14:4x UTC
Set-up: a_s=1, a_t=1/xi, W=sum K_mu^2, K_mu=(2/a_mu) sin(a_mu k_mu/2), g^2=4 pi alpha.
1. **Scalar.** Tadpole: dZ_mu = -g^2 a_mu^2 G0/2. Rainbow, momenta symmetrised: integrand W(k+p)/(W(k)W(k-p)), second order 2(W'_nu)^2/W^3 = [by parts, isotropic surface term cancels in s-t] W''_nu/W^2. With G0=3X_s+X_t: dc/c = -pi alpha [X_s(1-3/xi^2)+X_t(1+1/xi^2)], X_nu=int K_nu^2/W^2. Negative termwise for xi^2>=3; X_s=X_t gives 0 at xi=1.
   Two routes, own program: closed -0.28952, direct (no by-parts) -0.28955.
2. **Gauge parameter.** Lattice Ward identity sum K_mu V_mu = D(p+k)-D(p), both field types. Longitudinal part gives lambda g^2 D(p) int 1/W^2 plus terms of higher order: no speed shift. Holds for scalar and naive fermion.
3. **Fermion** (naive = staggered at this order): -0.8003. xi=1: 0.
4. **Real time, scalar, xi^2=3**: Euclidean closed form with xi^2 -> -xi^2; the singular parts cancel exactly at 3, leaving -(2 pi/sqrt3)<1/sqrt(A(12-A))> = -0.69935: also proved negative. Factor 2.4 from the Euclidean value: the number is scheme dependent, the sign isn't, here.
5. **Factorisation**: every one-loop graph carries T^aT^a, so kappa sum alpha_a C_a. Needs: one shape for all forces, no Yukawa couplings, massless, leading order.
6. **u-d** = kappa alpha_Y/3 needs the common shape. If the hypercharge field may have its own shape, kappa_Y can vanish.
7. **Light.** Photon shift from a scalar loop -0.0076 per charge squared (own); from a Dirac loop see own2.py. So matter against light is a separate condition: kappa_m sum alpha C - kappa_light. Matter-only tuning (4 numbers) doesn't give light's speed: with gluon, W, B there are 8 relative speeds for 5 matter species, 9 with the Higgs.
8. Link to OI: none. A weighted average is an extra premise for a deterministic rule. Verdict expected: open.
9. (own2.py) One Dirac loop shifts light by -0.0241 per charge squared (Euclid, xi^2=3), 0 at xi=1. Scalar kappa scanned: negative at 1.02, 1.1, 1.5, 2, 2.5, 3, 4, 9, 100.
10. (own3.py) **Counterexample to "kappa /= 0 in the class".** kappa is linear in the link covariance P. Add to P a term local in space and time in the time links only, <A_t A_t> = 4 pi alpha eps (positive, one shape for all forces). It lowers only the time coefficient, by 4 pi alpha eps (1/2 + 3 C_t), C_t = zone average of cos k_0/K = 0.0369 > 0; so it adds +3.84 eps to kappa. At eps = 0.0755 kappa = 0 at xi^2 = 3, for all charges and couplings.
Order of work: points 1-8 were written in the same step in which PROOFS.md was opened, from derivations and own.py finished before; 9-10 are own programs, 10 after opening it.
