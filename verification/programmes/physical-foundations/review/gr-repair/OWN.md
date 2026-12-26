# Own derivation (written before reading J1-ORDERS.md)
f = 1 - r^2/R^2 - 2m/r, m = G M/c^2 = g E_m, g = G/c^4, R fixed by Lambda.
Horizon: r_c = R - m - 3m^2/(2R) - 4m^3/R^2 - ...
A = 4piR^2 - 8piR m - 8pi m^2 - 20pi m^3/R - ... (sympy series)
s = sigma A/eps^2, s_H = 4 pi sigma R^2/eps^2:
 s = s_H [1 - 2 m/R - 2 m^2/R^2 + O(m^3/R^3)].
With g-mass-energy m(e) = a e + b e^2:
 slope  s'(0)  = -a b0, b0 := 2 s_H g/R (= 2 pi R/(hbar c) when sigma/eps^2 = 1/(4 l_p^2), i.e. 1/T)
 curvature s''(0) = -a^2 b0^2/s_H - 2 b b0.
 a=1,b=0: slope -b0, curvature -b0^2/s_H (concave, no convex sign).
 At e = 1/b0 the quadratic term is -(1/2)/s_H.
 First order (a=1) fixes the slope only; b is free, so curvature has any size and either sign.
 Second order (a=1,b=0) fixes the curvature; O(e^3) in m still free. Exact m=e fixes all.
 Share delta not carried to the mass: a = 1-delta, slope factor 1-delta.
Empty family, E = c^4 R/G: s = 4 pi sigma g^2 E^2/eps^2; ds/dE = 2 s_H/E = +b0; d2s/dE2 = 2 s_H/E^2 = +b0/E = b0^2/(2 s_H).
 Same magnitude of slope, OPPOSITE sign, curvature wrong in sign and by factor 2. In this family Lambda varies; not an exchange.
 rho V inside = c^4 R/(2G), half of that E.
General d: s ~ R^(d-1), first law ds = -b0 dE_m with b0 = 2piR/(hbar c); family E ~ R^(d-2) with ds/dE = b0 gives E=(d-1)/(d-2) s/b0 (d=3: 2 s/b0 = c^4R/G).
Heat: energy leaving hidden store -> black hole/mass in patch grows -> horizon area falls. Horizon area grows when energy crosses out of the patch into it.
