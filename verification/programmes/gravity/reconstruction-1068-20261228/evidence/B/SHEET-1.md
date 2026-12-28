SHEET-1 (world W-RND and controls). No gravitational effect is calculated here; this fixes the exact rank test of Theorem 1.
Cell state (p,y) in {0..q-1}^2. Rule: x'_n = G(sum of neighbours of y, representatives 0..q-1) - p_n mod q; (p,y)->(y,x'). Reach 1, reversible, nonlinear.
Rounded: G(s)=floor((s+1)/3). Variants floor(s/2), floor(2s/3). Positive control: G(s)=s in d=1 (functions of one-way movers are conserved).
All starts allowed. Quantity asked for: real density h of w adjacent cells, any function, conserved total.
Test: d=1 rings, unknowns q^(2w); rank mod prime of random rows; trivial space = constants + (g(shifted)-g), dimension q^(2(w-1)).
Expected by Theorem 1 reasoning: excess 0 for non-injective G if q is not too small; excess > 0 for control. Small q could differ (the finite proof needs large q).
