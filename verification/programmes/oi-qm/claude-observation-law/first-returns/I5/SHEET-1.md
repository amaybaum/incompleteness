# SHEET-1 (I5) - predictions before any run
World M_d ("flipping mirror"): Z^d, each cell = 1 static bit m + 2d mover bits. Collision, only if exactly one mover (direction a)
in the cell: (a,m=0)->(a,m=1) ; (a,m=1)->(-a,m=0). Otherwise nothing. Then each mover steps one cell along its direction.
Environment: static bits iid, P(m=1)=p. Command c in {0,1}: source cell 0 emits / does not emit one mover (+x), m_0=1 after emission.
P1 local rule is a bijection and commutes with the full signed-permutation group, d=1,2,3. (exact)
P2 d=1,2,3: for EVERY environment on L cells the mover passes cell L first at (post-collision) time t = L + 2*#ones(cells 1..L). (exhaustive L<=8)
P3 afterwards static bit of cell x is 1 - old m_{x+1}  (x between source and mover), forever.
P4 information of one cell about c (c equiprobable) = 1-h(p) = departure of one cell from uniform; 0 at p=1/2, though arrival is certain.
P5 use: the second mover's arrival time = L+2*sum(1-m_{x+1}); in blank surroundings 3L if a first mover came, L if not.
Controls: C1 inactive law (no collision) -> c never recorded; C2 relay (static bit never changes; passes) -> arrives, nothing retained;
C3 irreversible stamp (m->1, passes): non-injective; info at p=1/2 = h(3/4)-1/2 = 0.311 > 0 (escape from the budget).
P6 released rule (d=1,2; q=2,3; torus) : response to a perturbation is identical for all backgrounds (additive). M_1 must violate this (counter-control).
P7 separation: ring shift, V=k cells reading everything, uniform law: M_t=0 at each t<N-k, yet V determines k source bits. Swap (v,h)->(h,v):
   M=1 bit, yet I(V_t;H_t)=0 at all times. So (C4) neither necessary nor sufficient for a record.
P8 bound I(V_t;A_t) <= D(mu_0||uniform) holds for random permutations and random doubly stochastic maps (0 violations beyond 1e-9), violated by a non-unital map.
P9 noise: D(t) <= (1-2p)^2 D(t-1) for bit-flip noise p on n bits + any permutation. 0 violations; equality approached for weak departure.
Decision: any failure of P1-P3, P6 falsifies the construction / no-go. Verdict void if a control behaves unexpectedly.
