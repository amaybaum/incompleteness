# K1 own work, before opening C (not edited later)
2.1 TRUE. Shorter than expected, and 6 isn't needed for principle 4:
  (i) turnR (half turn of a linked cell) maps states to states and is invertible with an inverse that also maps states to states: fwdR(w).bwdR(z)=1, the same with w',z' (uses e, f, 3, 5; not 4).
  (ii) Let S be a sequence of half turns that does nothing to a free cell. By 5, condR r (S x) = condR r x for every single-cell reading r of the rest. So S x and x have equal single-cell statistics.
  (iii) S is a symmetry of the body: fully known x goes to fully known S x. PD: S x = x. Fully known states span. So S = 1: principle 4. Uses 1,2,3,5,PD.
  (iv) With 6: six principles, so LT (Round 2, Lean).
  Same thing seen from hidden numbers: with m odd the product of m perpendicular half turns is t+h -> t-h; PD kills h.
2.2 TRUE. Equal statistics: psi(a)^2 = phi(a)^2 for all real product vectors a. These are polynomials: (psi-phi)(psi+phi)=0, no zero divisors, so psi=+-phi. Any n, any real dimension.
2.3 TRUE. T: (a,b,c) and (a,b,c') with c' the mirror image of c about z, c not +-z: extreme, different (a x c), equal in all single-cell readings. R: q(psi,f), q(psi,f') with <YY> nonzero. More cells: put beside a product.
2.4 TRUE. LT fails: h hidden, take the longest chord x-y of the body in direction h. Its ends have parallel supporting planes (separate the interior of Omega from Omega - lambda h). The affine f with f=1, 0 on them is a reading. LT => trivial.
2.5 TRUE only if "per cell" means the n-th root of d_n = dim E_n (or log d_n / n) and compared with one cell. d_(n+k) >= d_n d_k (products independent, principle 1), so d_n^(1/n) tends to its supremum >= m+1; one failure d_n > (m+1)^n stays for ever. Real bits: 3, 3.16, ... -> 4. d_n/n grows always.
PD against NC / principle 4:
  - PD => 4, given 1,2,3,5. 4 => PD only with 6 (via LT). Given 1,2,3,5,6: PD <=> 4 <=> LT.
  - NC without PD: world T with D=2 and proper turns only (VERDICT1).
  - PD => NC for invertible laws that keep single-cell statistics (same proof). For others not: toy world of two discs, body = hull of products and the two points c.c +- eps(h+tau), h hidden, tau a visible correlation. PD true, LT false; the symmetry that exchanges the two points returns all products. (No contacts there.)
